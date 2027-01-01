package com.vibecoding.musicplayer.playback

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.media.MediaPlayer
import android.net.Uri
import android.os.PowerManager
import android.os.SystemClock
import androidx.core.content.ContextCompat
import com.vibecoding.musicplayer.data.PlaybackSnapshot
import com.vibecoding.musicplayer.data.PlayerFormatting
import com.vibecoding.musicplayer.data.RepeatMode
import com.vibecoding.musicplayer.data.SleepTimerMath
import com.vibecoding.musicplayer.data.SleepTimerMode
import com.vibecoding.musicplayer.data.SleepTimerState
import com.vibecoding.musicplayer.data.Track
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch

/**
 * Pure queue-navigation math extracted for deterministic JVM unit tests.
 */
object QueueNavigator {
    data class StepResult(
        val nextIndex: Int?,
        val newShuffleOrder: List<Int>,
        val newShufflePos: Int,
        val restartCurrent: Boolean = false,
    )

    fun computeNext(
        trackCount: Int,
        currentIndex: Int,
        shuffle: Boolean,
        shuffleOrder: List<Int>,
        shufflePos: Int,
        repeatMode: RepeatMode,
        manual: Boolean,
    ): StepResult {
        if (trackCount <= 0) return StepResult(null, emptyList(), -1)
        if (!manual && repeatMode == RepeatMode.ONE && currentIndex in 0 until trackCount) {
            return StepResult(currentIndex, shuffleOrder, shufflePos, restartCurrent = true)
        }
        if (shuffle) {
            val order = if (shuffleOrder.size == trackCount) {
                shuffleOrder
            } else {
                PlayerFormatting.buildShuffleOrder(trackCount, anchorIndex = currentIndex.takeIf { it in 0 until trackCount })
            }
            val pos = if (shufflePos in order.indices && order[shufflePos] == currentIndex) {
                shufflePos
            } else {
                order.indexOf(currentIndex).coerceAtLeast(-1)
            }
            val nextPos = pos + 1
            return if (nextPos < order.size) {
                StepResult(order[nextPos], order, nextPos)
            } else if (repeatMode == RepeatMode.ALL) {
                val reshuffled = PlayerFormatting.buildShuffleOrder(trackCount)
                StepResult(reshuffled.firstOrNull(), reshuffled, 0)
            } else {
                StepResult(null, order, pos)
            }
        }
        val nextIdx = currentIndex + 1
        return if (nextIdx < trackCount) {
            StepResult(nextIdx, shuffleOrder, shufflePos)
        } else if (repeatMode == RepeatMode.ALL) {
            StepResult(0, shuffleOrder, shufflePos)
        } else {
            StepResult(null, shuffleOrder, shufflePos)
        }
    }

    fun computePrevious(
        trackCount: Int,
        currentIndex: Int,
        positionMs: Long,
        shuffle: Boolean,
        shuffleOrder: List<Int>,
        shufflePos: Int,
        repeatMode: RepeatMode,
    ): StepResult {
        if (trackCount <= 0) return StepResult(null, emptyList(), -1)
        if (currentIndex in 0 until trackCount && positionMs > PlayerFormatting.PREV_RESTART_THRESHOLD_MS) {
            return StepResult(currentIndex, shuffleOrder, shufflePos, restartCurrent = true)
        }
        if (shuffle) {
            val order = if (shuffleOrder.size == trackCount) {
                shuffleOrder
            } else {
                PlayerFormatting.buildShuffleOrder(trackCount, anchorIndex = currentIndex.takeIf { it in 0 until trackCount })
            }
            val pos = if (shufflePos in order.indices && order[shufflePos] == currentIndex) {
                shufflePos
            } else {
                order.indexOf(currentIndex).coerceAtLeast(0)
            }
            val prevPos = pos - 1
            return if (prevPos >= 0) {
                StepResult(order[prevPos], order, prevPos)
            } else if (repeatMode == RepeatMode.ALL) {
                StepResult(order.last(), order, order.lastIndex)
            } else {
                StepResult(currentIndex.coerceIn(0, trackCount - 1), order, 0, restartCurrent = true)
            }
        }
        val prevIdx = currentIndex - 1
        return if (prevIdx >= 0) {
            StepResult(prevIdx, shuffleOrder, shufflePos)
        } else if (repeatMode == RepeatMode.ALL) {
            StepResult(trackCount - 1, shuffleOrder, shufflePos)
        } else {
            StepResult(0, shuffleOrder, shufflePos, restartCurrent = true)
        }
    }
}

/**
 * Lightweight process-wide audio engine powered directly by Android's native
 * [MediaPlayer] (zero ExoPlayer overhead, zero cover-art allocations).
 */
class PlaybackController private constructor(private val appContext: Context) {

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private val audioManager = appContext.getSystemService(Context.AUDIO_SERVICE) as AudioManager

    private val _state = MutableStateFlow(PlaybackSnapshot())
    val state: StateFlow<PlaybackSnapshot> = _state.asStateFlow()

    var onSessionChanged: (() -> Unit)? = null
    var onTrackError: ((String) -> Unit)? = null
    var onPlaybackEvent: ((String) -> Unit)? = null
    var onSleepTimerExpired: (() -> Unit)? = null

    private var mediaPlayer: MediaPlayer? = null
    private var prepared = false
    private var preparing = false
    private var prepareToken = 0L
    private var pendingSeekMs: Long = 0L
    private var loadedTrackUri: String? = null

    private var shuffleOrder: List<Int> = emptyList()
    private var shufflePos: Int = -1

    private var positionJob: Job? = null
    private var sleepTimerJob: Job? = null
    private var focusVolume: Float = 1.0f
    private var sleepFadeVolume: Float = 1.0f
    private var hasAudioFocus = false
    private var resumeOnFocusGain = false
    private var noisyReceiverRegistered = false

    private val audioAttributes: AudioAttributes = AudioAttributes.Builder()
        .setUsage(AudioAttributes.USAGE_MEDIA)
        .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
        .build()

    private val focusChangeListener = AudioManager.OnAudioFocusChangeListener { focusChange ->
        scope.launch {
            when (focusChange) {
                AudioManager.AUDIOFOCUS_GAIN -> {
                    hasAudioFocus = true
                    focusVolume = 1.0f
                    applyEffectiveVolume()
                    if (resumeOnFocusGain) {
                        resumeOnFocusGain = false
                        play()
                    }
                }
                AudioManager.AUDIOFOCUS_LOSS -> {
                    hasAudioFocus = false
                    resumeOnFocusGain = false
                    if (_state.value.isPlaying) pause()
                }
                AudioManager.AUDIOFOCUS_LOSS_TRANSIENT -> {
                    hasAudioFocus = false
                    if (_state.value.isPlaying) {
                        resumeOnFocusGain = true
                        pause(abandonFocus = false)
                    }
                }
                AudioManager.AUDIOFOCUS_LOSS_TRANSIENT_CAN_DUCK -> {
                    focusVolume = 0.25f
                    applyEffectiveVolume()
                }
            }
        }
    }

    private val audioFocusRequest: AudioFocusRequest =
        AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN)
            .setAudioAttributes(audioAttributes)
            .setOnAudioFocusChangeListener(focusChangeListener)
            .setWillPauseWhenDucked(false)
            .build()

    private val becomingNoisyReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            if (intent?.action == AudioManager.ACTION_AUDIO_BECOMING_NOISY) {
                scope.launch {
                    if (_state.value.isPlaying) pause()
                }
            }
        }
    }

    fun applyInitialPreferences(shuffle: Boolean, repeatMode: RepeatMode) {
        val current = _state.value
        if (current.shuffle == shuffle && current.repeatMode == repeatMode) return
        _state.value = current.copy(shuffle = shuffle, repeatMode = repeatMode)
        if (shuffle && current.tracks.isNotEmpty()) {
            rebuildShuffleOrder(anchorIndex = current.currentIndex.takeIf { it in current.tracks.indices })
        }
    }

    fun setQueue(
        tracks: List<Track>,
        startIndex: Int = 0,
        autoPlay: Boolean = false,
        initialPositionMs: Long = 0L,
    ) {
        releasePlayer()
        val validIndex = if (tracks.isEmpty()) -1 else startIndex.coerceIn(0, tracks.lastIndex)
        val initialDuration = tracks.getOrNull(validIndex)?.durationMs ?: 0L
        val clampedPos = initialPositionMs.coerceAtLeast(0L)
        pendingSeekMs = clampedPos
        loadedTrackUri = null

        val prev = _state.value
        _state.value = prev.copy(
            tracks = tracks,
            currentIndex = validIndex,
            isPlaying = false,
            isPaused = validIndex >= 0 && !autoPlay,
            positionMs = clampedPos,
            durationMs = initialDuration,
            hasError = false,
        )
        if (prev.shuffle) {
            rebuildShuffleOrder(anchorIndex = validIndex.takeIf { it >= 0 })
        } else {
            shuffleOrder = emptyList()
            shufflePos = -1
        }
        if (tracks.isEmpty()) {
            stopServiceIfRunning()
        } else if (autoPlay && validIndex >= 0) {
            playTrackAt(validIndex, seekMs = clampedPos)
        }
        onSessionChanged?.invoke()
    }

    fun appendTracks(newTracks: List<Track>, autoPlayIfIdle: Boolean = false): Int {
        if (newTracks.isEmpty()) return 0
        val cur = _state.value
        val existingUris = cur.tracks.mapTo(HashSet(cur.tracks.size)) { it.uri }
        val uniqueNew = newTracks.filter { existingUris.add(it.uri) }
        if (uniqueNew.isEmpty()) return 0

        val wasEmpty = cur.tracks.isEmpty()
        val combined = cur.tracks + uniqueNew
        val nextIndex = if (wasEmpty) 0 else cur.currentIndex
        val nextDur = if (wasEmpty) uniqueNew.first().durationMs else cur.durationMs

        _state.value = cur.copy(
            tracks = combined,
            currentIndex = nextIndex,
            durationMs = nextDur,
        )
        if (cur.shuffle) {
            rebuildShuffleOrder(anchorIndex = nextIndex.takeIf { it in combined.indices })
        }
        if (wasEmpty && autoPlayIfIdle) {
            playTrackAt(0)
        }
        onSessionChanged?.invoke()
        return uniqueNew.size
    }

    fun updateTracksMetadata(updatedByUri: Map<String, Track>) {
        if (updatedByUri.isEmpty()) return
        val cur = _state.value
        if (cur.tracks.isEmpty()) return
        var anyChanged = false
        val mapped = cur.tracks.map { t ->
            val replacement = updatedByUri[t.uri]
            if (replacement != null && replacement != t) {
                anyChanged = true
                replacement
            } else {
                t
            }
        }
        if (!anyChanged) return
        val curTrack = mapped.getOrNull(cur.currentIndex)
        val dur = if (cur.durationMs <= 0L && curTrack != null && curTrack.durationMs > 0L) {
            curTrack.durationMs
        } else {
            cur.durationMs
        }
        _state.value = cur.copy(tracks = mapped, durationMs = dur)
    }

    fun removeTrackAt(index: Int): Track? {
        val cur = _state.value
        if (index !in cur.tracks.indices) return null
        val removed = cur.tracks[index]
        val remaining = cur.tracks.toMutableList().apply { removeAt(index) }
        if (remaining.isEmpty()) {
            setQueue(emptyList())
            return removed
        }
        val wasPlaying = cur.isPlaying
        when {
            index < cur.currentIndex -> {
                val newIdx = cur.currentIndex - 1
                _state.value = cur.copy(tracks = remaining, currentIndex = newIdx)
                if (cur.shuffle) rebuildShuffleOrder(anchorIndex = newIdx)
            }
            index == cur.currentIndex -> {
                val newIdx = index.coerceAtMost(remaining.lastIndex)
                releasePlayer()
                loadedTrackUri = null
                pendingSeekMs = 0L
                _state.value = cur.copy(
                    tracks = remaining,
                    currentIndex = newIdx,
                    isPlaying = false,
                    isPaused = !wasPlaying,
                    positionMs = 0L,
                    durationMs = remaining[newIdx].durationMs,
                    hasError = false,
                )
                if (cur.shuffle) rebuildShuffleOrder(anchorIndex = newIdx)
                if (wasPlaying) playTrackAt(newIdx)
            }
            else -> {
                _state.value = cur.copy(tracks = remaining)
                if (cur.shuffle) rebuildShuffleOrder(anchorIndex = cur.currentIndex.takeIf { it in remaining.indices })
            }
        }
        onSessionChanged?.invoke()
        return removed
    }

    fun insertTrackAt(index: Int, track: Track) {
        val cur = _state.value
        val insertIdx = index.coerceIn(0, cur.tracks.size)
        val updated = cur.tracks.toMutableList().apply { add(insertIdx, track) }
        val newCurrent = when {
            cur.currentIndex < 0 -> 0
            insertIdx <= cur.currentIndex -> cur.currentIndex + 1
            else -> cur.currentIndex
        }
        _state.value = cur.copy(tracks = updated, currentIndex = newCurrent)
        if (cur.shuffle) rebuildShuffleOrder(anchorIndex = newCurrent.takeIf { it in updated.indices })
        onSessionChanged?.invoke()
    }

    fun reorderTrack(fromIndex: Int, toIndex: Int): Boolean {
        val cur = _state.value
        if (fromIndex !in cur.tracks.indices || toIndex !in cur.tracks.indices || fromIndex == toIndex) {
            return false
        }
        val list = cur.tracks.toMutableList()
        val item = list.removeAt(fromIndex)
        list.add(toIndex, item)
        val newCurrent = when {
            cur.currentIndex == fromIndex -> toIndex
            fromIndex < cur.currentIndex && toIndex >= cur.currentIndex -> cur.currentIndex - 1
            fromIndex > cur.currentIndex && toIndex <= cur.currentIndex -> cur.currentIndex + 1
            else -> cur.currentIndex
        }
        _state.value = cur.copy(tracks = list, currentIndex = newCurrent)
        if (cur.shuffle) rebuildShuffleOrder(anchorIndex = newCurrent.takeIf { it in list.indices })
        onSessionChanged?.invoke()
        return true
    }

    fun clearQueue(): Pair<List<Track>, Int> {
        val cur = _state.value
        val prev = cur.tracks to cur.currentIndex
        setQueue(emptyList())
        return prev
    }

    fun playTrackAt(index: Int, seekMs: Long = 0L) {
        val cur = _state.value
        val track = cur.tracks.getOrNull(index) ?: return

        if (cur.shuffle) {
            val posInOrder = shuffleOrder.indexOf(index)
            if (posInOrder >= 0 && shuffleOrder.size == cur.tracks.size) {
                shufflePos = posInOrder
            } else {
                rebuildShuffleOrder(anchorIndex = index)
            }
        }

        if (!requestAudioFocus()) {
            onTrackError?.invoke("audio focus unavailable")
            return
        }

        releasePlayer()
        val token = ++prepareToken
        preparing = true
        prepared = false
        loadedTrackUri = track.uri
        pendingSeekMs = seekMs.coerceAtLeast(0L)

        _state.value = cur.copy(
            currentIndex = index,
            isPlaying = true,
            isPaused = false,
            positionMs = pendingSeekMs,
            durationMs = track.durationMs,
            hasError = false,
        )

        startForegroundPlaybackService()
        registerNoisyReceiver()

        val mp = MediaPlayer()
        mediaPlayer = mp
        try {
            mp.setAudioAttributes(audioAttributes)
            mp.setWakeMode(appContext, PowerManager.PARTIAL_WAKE_LOCK)
            if (track.isRemoteStream) {
                mp.setDataSource(track.uri)
            } else {
                mp.setDataSource(appContext, Uri.parse(track.uri))
            }
            mp.setOnPreparedListener { player ->
                if (token != prepareToken) return@setOnPreparedListener
                preparing = false
                prepared = true
                val actualDur = player.duration.toLong().coerceAtLeast(0L)
                val targetSeek = pendingSeekMs.coerceIn(0L, actualDur.coerceAtLeast(pendingSeekMs))
                if (targetSeek > 0L) {
                    runCatching { player.seekTo(targetSeek.toInt()) }
                }
                pendingSeekMs = 0L
                val finalDur = if (actualDur > 0L) actualDur else track.durationMs
                updateCurrentTrackDurationIfMissing(index, finalDur)
                _state.value = _state.value.copy(
                    isPlaying = true,
                    isPaused = false,
                    positionMs = targetSeek,
                    durationMs = finalDur,
                    hasError = false,
                )
                applyEffectiveVolume()
                player.start()
                startPositionPolling()
                onSessionChanged?.invoke()
                onPlaybackEvent?.invoke("track")
            }
            mp.setOnCompletionListener {
                if (token != prepareToken) return@setOnCompletionListener
                handleTrackCompletion()
            }
            mp.setOnErrorListener { _, _, _ ->
                if (token != prepareToken) return@setOnErrorListener true
                preparing = false
                prepared = false
                releasePlayer()
                _state.value = _state.value.copy(
                    isPlaying = false,
                    isPaused = false,
                    hasError = true,
                )
                onTrackError?.invoke("could not play ${track.title}")
                if (_state.value.tracks.size > 1) {
                    nextTrack(manual = false)
                }
                true
            }
            mp.prepareAsync()
        } catch (_: Exception) {
            preparing = false
            prepared = false
            releasePlayer()
            _state.value = _state.value.copy(
                isPlaying = false,
                isPaused = false,
                hasError = true,
            )
            onTrackError?.invoke("cannot open ${track.title}")
        }
    }

    fun togglePlayPause() {
        val cur = _state.value
        if (cur.tracks.isEmpty()) return
        if (cur.isPlaying) {
            pause()
        } else {
            play()
        }
    }

    fun play() {
        val cur = _state.value
        if (cur.tracks.isEmpty()) return
        val idx = cur.currentIndex.coerceIn(0, cur.tracks.lastIndex)
        val targetTrack = cur.tracks[idx]

        if (prepared && mediaPlayer != null && loadedTrackUri == targetTrack.uri) {
            if (!requestAudioFocus()) return
            registerNoisyReceiver()
            runCatching { mediaPlayer?.start() }
            _state.value = cur.copy(isPlaying = true, isPaused = false, hasError = false)
            startForegroundPlaybackService()
            startPositionPolling()
            onSessionChanged?.invoke()
            onPlaybackEvent?.invoke("play")
        } else if (!preparing) {
            playTrackAt(idx, seekMs = cur.positionMs)
        }
    }

    fun pause(abandonFocus: Boolean = false) {
        val cur = _state.value
        if (!cur.isPlaying && !preparing) return
        stopPositionPolling()
        unregisterNoisyReceiver()
        val pos = currentMediaPositionOr(cur.positionMs)
        if (prepared) {
            runCatching {
                if (mediaPlayer?.isPlaying == true) {
                    mediaPlayer?.pause()
                }
            }
        } else if (preparing) {
            // Cancel in-flight prepare cleanly so it doesn't start playing after user paused
            pendingSeekMs = pos
            releasePlayer()
            loadedTrackUri = null
        }
        if (abandonFocus) {
            abandonAudioFocus()
        }
        _state.value = cur.copy(
            isPlaying = false,
            isPaused = true,
            positionMs = pos,
        )
        onSessionChanged?.invoke()
        onPlaybackEvent?.invoke("pause")
    }

    fun stop() {
        cancelSleepTimer()
        val cur = _state.value
        releasePlayer()
        abandonAudioFocus()
        loadedTrackUri = null
        pendingSeekMs = 0L
        _state.value = cur.copy(
            isPlaying = false,
            isPaused = false,
            positionMs = 0L,
            hasError = false,
        )
        stopServiceIfRunning()
        onSessionChanged?.invoke()
    }

    fun seekTo(positionMs: Long) {
        val cur = _state.value
        if (cur.tracks.isEmpty()) return
        val maxDur = cur.durationMs.coerceAtLeast(0L)
        val target = if (maxDur > 0L) positionMs.coerceIn(0L, maxDur) else positionMs.coerceAtLeast(0L)
        if (prepared && mediaPlayer != null) {
            runCatching { mediaPlayer?.seekTo(target.toInt()) }
        } else {
            pendingSeekMs = target
        }
        _state.value = cur.copy(positionMs = target)
        onPlaybackEvent?.invoke("seek")
    }

    fun seekRelative(deltaMs: Long) {
        val cur = _state.value
        val base = currentMediaPositionOr(cur.positionMs)
        seekTo(base + deltaMs)
    }

    fun nextTrack(manual: Boolean = true) {
        val cur = _state.value
        if (cur.tracks.isEmpty()) return
        val step = QueueNavigator.computeNext(
            trackCount = cur.tracks.size,
            currentIndex = cur.currentIndex,
            shuffle = cur.shuffle,
            shuffleOrder = shuffleOrder,
            shufflePos = shufflePos,
            repeatMode = cur.repeatMode,
            manual = manual,
        )
        shuffleOrder = step.newShuffleOrder
        shufflePos = step.newShufflePos

        val target = step.nextIndex
        if (target == null) {
            // Reached end of queue with RepeatMode.OFF
            releasePlayer()
            abandonAudioFocus()
            loadedTrackUri = null
            pendingSeekMs = 0L
            _state.value = cur.copy(
                isPlaying = false,
                isPaused = false,
                positionMs = 0L,
            )
            onSessionChanged?.invoke()
            return
        }
        if (step.restartCurrent && prepared && mediaPlayer != null) {
            seekTo(0L)
            if (!cur.isPlaying) {
                play()
            } else {
                runCatching { mediaPlayer?.start() }
            }
            return
        }
        playTrackAt(target, seekMs = 0L)
    }

    fun previousTrack() {
        val cur = _state.value
        if (cur.tracks.isEmpty()) return
        val pos = currentMediaPositionOr(cur.positionMs)
        val step = QueueNavigator.computePrevious(
            trackCount = cur.tracks.size,
            currentIndex = cur.currentIndex,
            positionMs = pos,
            shuffle = cur.shuffle,
            shuffleOrder = shuffleOrder,
            shufflePos = shufflePos,
            repeatMode = cur.repeatMode,
        )
        shuffleOrder = step.newShuffleOrder
        shufflePos = step.newShufflePos

        if (step.restartCurrent) {
            if (prepared && mediaPlayer != null) {
                seekTo(0L)
                if (!cur.isPlaying) play()
            } else if (cur.currentIndex in cur.tracks.indices) {
                playTrackAt(cur.currentIndex, seekMs = 0L)
            }
            return
        }
        val target = step.nextIndex ?: return
        playTrackAt(target, seekMs = 0L)
    }

    fun setShuffle(enabled: Boolean) {
        val cur = _state.value
        if (cur.shuffle == enabled) return
        _state.value = cur.copy(shuffle = enabled)
        if (enabled && cur.tracks.isNotEmpty()) {
            rebuildShuffleOrder(anchorIndex = cur.currentIndex.takeIf { it in cur.tracks.indices })
        } else {
            shuffleOrder = emptyList()
            shufflePos = -1
        }
        onPlaybackEvent?.invoke("shuffle")
    }

    fun setRepeatMode(mode: RepeatMode) {
        val cur = _state.value
        if (cur.repeatMode == mode) return
        _state.value = cur.copy(repeatMode = mode)
        onPlaybackEvent?.invoke("repeat")
    }

    fun setSleepTimerMinutes(minutes: Int) {
        val clamped = minutes.coerceIn(1, SleepTimerMath.MAX_CUSTOM_MINUTES)
        val durationMs = clamped * 60_000L
        val target = SystemClock.elapsedRealtime() + durationMs
        val fadeEnabled = _state.value.sleepTimer.fadeOutEnabled
        sleepFadeVolume = 1.0f
        applyEffectiveVolume()
        _state.value = _state.value.copy(
            sleepTimer = SleepTimerState(
                mode = SleepTimerMode.COUNTDOWN,
                remainingMs = durationMs,
                targetElapsedRealtimeMs = target,
                fadeOutEnabled = fadeEnabled,
            )
        )
        startSleepTimerLoop()
    }

    fun extendSleepTimerMinutes(deltaMinutes: Int) {
        if (deltaMinutes <= 0) return
        val curTimer = _state.value.sleepTimer
        val deltaMs = deltaMinutes * 60_000L
        val now = SystemClock.elapsedRealtime()
        val baseTarget = if (curTimer.mode == SleepTimerMode.COUNTDOWN && curTimer.targetElapsedRealtimeMs > now) {
            curTimer.targetElapsedRealtimeMs
        } else {
            now
        }
        val maxMs = SleepTimerMath.MAX_CUSTOM_MINUTES * 60_000L
        val newRemaining = ((baseTarget - now) + deltaMs).coerceAtMost(maxMs)
        val newTarget = now + newRemaining
        sleepFadeVolume = SleepTimerMath.computeFadeVolume(newRemaining, curTimer.fadeOutEnabled)
        applyEffectiveVolume()
        _state.value = _state.value.copy(
            sleepTimer = SleepTimerState(
                mode = SleepTimerMode.COUNTDOWN,
                remainingMs = newRemaining,
                targetElapsedRealtimeMs = newTarget,
                fadeOutEnabled = curTimer.fadeOutEnabled,
            )
        )
        startSleepTimerLoop()
    }

    fun setSleepTimerEndOfTrack() {
        sleepTimerJob?.cancel()
        sleepTimerJob = null
        sleepFadeVolume = 1.0f
        applyEffectiveVolume()
        val fadeEnabled = _state.value.sleepTimer.fadeOutEnabled
        _state.value = _state.value.copy(
            sleepTimer = SleepTimerState(
                mode = SleepTimerMode.END_OF_TRACK,
                remainingMs = 0L,
                targetElapsedRealtimeMs = 0L,
                fadeOutEnabled = fadeEnabled,
            )
        )
    }

    fun setSleepTimerFadeOut(enabled: Boolean) {
        val curTimer = _state.value.sleepTimer
        if (curTimer.fadeOutEnabled == enabled) return
        val updated = curTimer.copy(fadeOutEnabled = enabled)
        _state.value = _state.value.copy(sleepTimer = updated)
        sleepFadeVolume = if (updated.mode == SleepTimerMode.COUNTDOWN) {
            SleepTimerMath.computeFadeVolume(updated.remainingMs, enabled)
        } else {
            1.0f
        }
        applyEffectiveVolume()
    }

    fun cancelSleepTimer() {
        sleepTimerJob?.cancel()
        sleepTimerJob = null
        sleepFadeVolume = 1.0f
        applyEffectiveVolume()
        val curTimer = _state.value.sleepTimer
        if (curTimer.mode != SleepTimerMode.OFF || curTimer.remainingMs != 0L) {
            _state.value = _state.value.copy(
                sleepTimer = SleepTimerState(
                    mode = SleepTimerMode.OFF,
                    remainingMs = 0L,
                    targetElapsedRealtimeMs = 0L,
                    fadeOutEnabled = curTimer.fadeOutEnabled,
                )
            )
        }
    }

    private fun startSleepTimerLoop() {
        sleepTimerJob?.cancel()
        sleepTimerJob = scope.launch {
            while (isActive) {
                val snap = _state.value
                val timer = snap.sleepTimer
                if (timer.mode != SleepTimerMode.COUNTDOWN) break

                val remaining = SleepTimerMath.computeRemainingMs(
                    targetElapsedRealtimeMs = timer.targetElapsedRealtimeMs,
                    nowElapsedRealtimeMs = SystemClock.elapsedRealtime(),
                )

                if (remaining <= 0L) {
                    onSleepTimerCountdownFinished()
                    break
                }

                sleepFadeVolume = SleepTimerMath.computeFadeVolume(
                    remainingMs = remaining,
                    fadeOutEnabled = timer.fadeOutEnabled,
                )
                applyEffectiveVolume()

                if (timer.remainingMs != remaining) {
                    _state.value = _state.value.copy(
                        sleepTimer = timer.copy(remainingMs = remaining)
                    )
                }

                val stepDelay = if (remaining <= SleepTimerMath.FADE_WINDOW_MS) 250L else 500L
                delay(stepDelay)
            }
        }
    }

    private fun onSleepTimerCountdownFinished() {
        sleepTimerJob = null
        val fadeEnabled = _state.value.sleepTimer.fadeOutEnabled
        _state.value = _state.value.copy(
            sleepTimer = SleepTimerState(
                mode = SleepTimerMode.OFF,
                remainingMs = 0L,
                targetElapsedRealtimeMs = 0L,
                fadeOutEnabled = fadeEnabled,
            )
        )
        if (_state.value.isPlaying || preparing) {
            pause(abandonFocus = true)
        } else {
            abandonAudioFocus()
        }
        sleepFadeVolume = 1.0f
        applyEffectiveVolume()
        onSleepTimerExpired?.invoke()
    }

    private fun applyEffectiveVolume() {
        val effective = minOf(focusVolume, sleepFadeVolume).coerceIn(0f, 1f)
        runCatching { mediaPlayer?.setVolume(effective, effective) }
    }

    private fun handleTrackCompletion() {
        stopPositionPolling()
        val cur = _state.value
        if (cur.sleepTimer.mode == SleepTimerMode.END_OF_TRACK) {
            val fadeEnabled = cur.sleepTimer.fadeOutEnabled
            releasePlayer()
            abandonAudioFocus()
            loadedTrackUri = null
            pendingSeekMs = 0L
            sleepFadeVolume = 1.0f
            _state.value = cur.copy(
                isPlaying = false,
                isPaused = true,
                positionMs = 0L,
                sleepTimer = SleepTimerState(
                    mode = SleepTimerMode.OFF,
                    remainingMs = 0L,
                    targetElapsedRealtimeMs = 0L,
                    fadeOutEnabled = fadeEnabled,
                ),
            )
            onSessionChanged?.invoke()
            onPlaybackEvent?.invoke("pause")
            onSleepTimerExpired?.invoke()
            return
        }
        nextTrack(manual = false)
    }

    private fun rebuildShuffleOrder(anchorIndex: Int?) {
        val count = _state.value.tracks.size
        if (count <= 0) {
            shuffleOrder = emptyList()
            shufflePos = -1
            return
        }
        shuffleOrder = PlayerFormatting.buildShuffleOrder(count, anchorIndex = anchorIndex)
        shufflePos = if (anchorIndex != null && shuffleOrder.isNotEmpty()) 0 else -1
    }

    private fun updateCurrentTrackDurationIfMissing(index: Int, durationMs: Long) {
        if (durationMs <= 0L) return
        val cur = _state.value
        val t = cur.tracks.getOrNull(index) ?: return
        if (t.durationMs > 0L) return
        val updated = cur.tracks.toMutableList()
        updated[index] = t.copy(durationMs = durationMs)
        _state.value = cur.copy(tracks = updated)
    }

    private fun currentMediaPositionOr(fallback: Long): Long {
        if (!prepared) return fallback
        return runCatching { mediaPlayer?.currentPosition?.toLong()?.coerceAtLeast(0L) }
            .getOrNull() ?: fallback
    }

    private fun startPositionPolling() {
        stopPositionPolling()
        positionJob = scope.launch {
            while (isActive) {
                delay(250L)
                val mp = mediaPlayer
                if (!prepared || mp == null) break
                val playing = runCatching { mp.isPlaying }.getOrDefault(false)
                val pos = runCatching { mp.currentPosition.toLong().coerceAtLeast(0L) }.getOrNull()
                if (pos != null) {
                    val cur = _state.value
                    if (cur.positionMs != pos || cur.isPlaying != playing) {
                        _state.value = cur.copy(positionMs = pos, isPlaying = playing)
                    }
                }
                if (playing) {
                    onPlaybackEvent?.invoke("tick")
                } else {
                    break
                }
            }
        }
    }

    private fun stopPositionPolling() {
        positionJob?.cancel()
        positionJob = null
    }

    private fun requestAudioFocus(): Boolean {
        if (hasAudioFocus) return true
        val res = audioManager.requestAudioFocus(audioFocusRequest)
        hasAudioFocus = (res == AudioManager.AUDIOFOCUS_REQUEST_GRANTED)
        return hasAudioFocus
    }

    private fun abandonAudioFocus() {
        if (!hasAudioFocus) return
        runCatching { audioManager.abandonAudioFocusRequest(audioFocusRequest) }
        hasAudioFocus = false
        resumeOnFocusGain = false
    }

    private fun registerNoisyReceiver() {
        if (noisyReceiverRegistered) return
        runCatching {
            ContextCompat.registerReceiver(
                appContext,
                becomingNoisyReceiver,
                IntentFilter(AudioManager.ACTION_AUDIO_BECOMING_NOISY),
                ContextCompat.RECEIVER_NOT_EXPORTED,
            )
            noisyReceiverRegistered = true
        }
    }

    private fun unregisterNoisyReceiver() {
        if (!noisyReceiverRegistered) return
        runCatching { appContext.unregisterReceiver(becomingNoisyReceiver) }
        noisyReceiverRegistered = false
    }

    private fun releasePlayer() {
        prepareToken++
        stopPositionPolling()
        unregisterNoisyReceiver()
        preparing = false
        prepared = false
        mediaPlayer?.let { mp ->
            runCatching { mp.reset() }
            runCatching { mp.release() }
        }
        mediaPlayer = null
    }

    private fun startForegroundPlaybackService() {
        runCatching {
            val intent = Intent(appContext, PlaybackService::class.java).apply {
                action = PlaybackService.ACTION_START_OR_UPDATE
            }
            ContextCompat.startForegroundService(appContext, intent)
        }
    }

    private fun stopServiceIfRunning() {
        runCatching {
            val intent = Intent(appContext, PlaybackService::class.java).apply {
                action = PlaybackService.ACTION_STOP_SERVICE
            }
            appContext.startService(intent)
        }
    }

    companion object {
        @Volatile
        private var instance: PlaybackController? = null

        fun getInstance(context: Context): PlaybackController {
            return instance ?: synchronized(this) {
                instance ?: PlaybackController(context.applicationContext).also { instance = it }
            }
        }
    }
}
