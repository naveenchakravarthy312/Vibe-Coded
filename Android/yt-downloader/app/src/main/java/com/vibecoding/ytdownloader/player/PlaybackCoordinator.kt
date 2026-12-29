package com.vibecoding.ytdownloader.player

import android.content.ComponentName
import android.content.Context
import android.net.Uri
import androidx.core.content.ContextCompat
import androidx.media3.common.MediaItem
import androidx.media3.common.MediaMetadata
import androidx.media3.common.Player
import androidx.media3.session.MediaController
import androidx.media3.session.SessionToken
import com.google.common.util.concurrent.ListenableFuture
import com.vibecoding.ytdownloader.data.LocalPrefs
import com.vibecoding.ytdownloader.data.ServerApiClient
import com.vibecoding.ytdownloader.data.SettingsRepository
import com.vibecoding.ytdownloader.sync.LocalDocFile
import com.vibecoding.ytdownloader.sync.LocalPhoneSyncEngine
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

data class PlayerUiState(
    val queue: List<ResolvedTrack> = emptyList(),
    val currentIndex: Int = -1,
    val playlistDir: String = "",
    val playlistName: String = "",
    val isPlaying: Boolean = false,
    val positionMs: Long = 0L,
    val durationMs: Long = 0L,
    val shuffle: Boolean = false,
    val repeat: RepeatModeState = RepeatModeState.ALL,
    val localDocs: List<LocalDocFile> = emptyList(),
    val remotePlayback: PlaybackState? = null,
    val showHandoffBanner: Boolean = false,
) {
    val currentTrack: ResolvedTrack?
        get() = queue.getOrNull(currentIndex)
}

class PlaybackCoordinator(
    private val context: Context,
    private val scope: CoroutineScope,
    private val api: ServerApiClient,
    private val settingsRepo: SettingsRepository,
    private val phoneSyncEngine: LocalPhoneSyncEngine,
    private val getPrefs: () -> LocalPrefs,
    private val onNotice: (String) -> Unit,
) {
    private val _state = MutableStateFlow(PlayerUiState())
    val state: StateFlow<PlayerUiState> = _state.asStateFlow()

    private var controllerFuture: ListenableFuture<MediaController>? = null
    private var controller: MediaController? = null
    private var pollJob: Job? = null

    private var lastPushMs: Long = 0L
    private var lastLocalUpdateSec: Double = 0.0
    private var dismissedRemoteTs: Double = 0.0
    private var suppressPausePush: Boolean = false
    private var pendingAction: ((MediaController) -> Unit)? = null

    private val playerListener = object : Player.Listener {
        override fun onIsPlayingChanged(isPlaying: Boolean) {
            val ctrl = controller ?: return
            syncFromController(ctrl)
            if (isPlaying) {
                suppressPausePush = false
                startPositionPolling()
                pushCurrentState(force = true, takeover = true, includeQueue = false)
            } else {
                stopPositionPolling()
                if (suppressPausePush) {
                    suppressPausePush = false
                } else {
                    pushCurrentState(force = true, takeover = false, includeQueue = false)
                }
            }
        }

        override fun onMediaItemTransition(mediaItem: MediaItem?, reason: Int) {
            val ctrl = controller ?: return
            syncFromController(ctrl)
            pushCurrentState(force = true, takeover = false, includeQueue = false)
        }

        override fun onPlaybackStateChanged(playbackState: Int) {
            val ctrl = controller ?: return
            syncFromController(ctrl)
        }

        override fun onShuffleModeEnabledChanged(shuffleModeEnabled: Boolean) {
            val ctrl = controller ?: return
            syncFromController(ctrl)
            pushCurrentState(force = true, takeover = false, includeQueue = false)
        }

        override fun onRepeatModeChanged(repeatMode: Int) {
            val ctrl = controller ?: return
            syncFromController(ctrl)
            pushCurrentState(force = true, takeover = false, includeQueue = false)
        }
    }

    fun ensureConnected() {
        if (controller != null || controllerFuture != null) return
        val token = SessionToken(context, ComponentName(context, PlaybackService::class.java))
        val future = MediaController.Builder(context, token).buildAsync()
        controllerFuture = future
        future.addListener(
            {
                runCatching { future.get() }.onSuccess { ctrl ->
                    controller = ctrl
                    ctrl.addListener(playerListener)
                    syncFromController(ctrl)
                    if (ctrl.isPlaying) startPositionPolling()
                    pendingAction?.let { action ->
                        pendingAction = null
                        action(ctrl)
                    }
                }.onFailure {
                    controllerFuture = null
                }
            },
            ContextCompat.getMainExecutor(context),
        )
    }

    private fun withController(action: (MediaController) -> Unit) {
        val ctrl = controller
        if (ctrl != null) {
            action(ctrl)
        } else {
            pendingAction = action
            ensureConnected()
        }
    }

    fun release() {
        stopPositionPolling()
        controller?.removeListener(playerListener)
        controllerFuture?.let { MediaController.releaseFuture(it) }
        controllerFuture = null
        controller = null
    }

    suspend fun refreshLocalFolder(folderUriString: String): List<LocalDocFile> {
        if (folderUriString.isBlank()) {
            _state.update { it.copy(localDocs = emptyList()) }
            return emptyList()
        }
        val raw = phoneSyncEngine.listLocalMediaFiles(Uri.parse(folderUriString))
        val sorted = PlaybackResolver.filterAndSortLocalDocs(raw)
        _state.update { it.copy(localDocs = sorted) }
        return sorted
    }

    fun playLocalDocs(startIndex: Int) {
        val prefs = getPrefs()
        scope.launch {
            val docs = if (_state.value.localDocs.isNotEmpty()) {
                _state.value.localDocs
            } else {
                refreshLocalFolder(prefs.localFolderUri)
            }
            if (docs.isEmpty()) {
                onNotice("No local audio files found in phone folder.")
                return@launch
            }
            val resolved = docs.map { doc ->
                ResolvedTrack(
                    track = PlaybackResolver.localDocToTrack(doc),
                    uriString = doc.uriString,
                    source = PlaybackSource.LOCAL,
                )
            }
            val label = prefs.localFolderLabel.ifBlank { "Phone Library" }
            loadResolvedQueue(
                resolved = resolved,
                startIndex = startIndex,
                startPositionMs = 0L,
                playlistDir = "",
                playlistName = label,
                autoplay = true,
                takeover = true,
            )
        }
    }

    fun playServerFolder(dirPath: String, playlistName: String, startIndex: Int = 0) {
        val prefs = getPrefs()
        scope.launch {
            val localDocs = if (prefs.localFolderUri.isNotBlank()) {
                refreshLocalFolder(prefs.localFolderUri)
            } else {
                emptyList()
            }
            var tracks: List<PlaybackTrack> = emptyList()
            var resolvedDir = dirPath
            if (prefs.serverUrl.isNotBlank() && dirPath.isNotBlank()) {
                runCatching { api.fetchDirectoryTracks(prefs.serverUrl, prefs.serverToken, dirPath) }
                    .onSuccess { (dir, list) ->
                        resolvedDir = dir
                        tracks = list
                    }
            }
            val resolved = if (tracks.isNotEmpty()) {
                PlaybackResolver.resolveQueue(tracks, localDocs, prefs.serverUrl, prefs.serverToken)
            } else {
                // Offline fallback: play synced phone folder directly
                localDocs.map { doc ->
                    ResolvedTrack(
                        track = PlaybackResolver.localDocToTrack(doc),
                        uriString = doc.uriString,
                        source = PlaybackSource.LOCAL,
                    )
                }
            }
            if (resolved.isEmpty()) {
                onNotice("No playable tracks found locally or on server.")
                return@launch
            }
            loadResolvedQueue(
                resolved = resolved,
                startIndex = startIndex,
                startPositionMs = 0L,
                playlistDir = resolvedDir,
                playlistName = playlistName.ifBlank { resolvedDir.trimEnd('/').substringAfterLast('/').ifBlank { "Playlist" } },
                autoplay = true,
                takeover = true,
            )
        }
    }

    fun continueFromHandoff() {
        val remote = _state.value.remotePlayback ?: return
        dismissedRemoteTs = remote.updatedAt.coerceAtLeast(System.currentTimeMillis() / 1000.0)
        _state.update { it.copy(showHandoffBanner = false) }
        val prefs = getPrefs()

        scope.launch {
            val localDocs = if (prefs.localFolderUri.isNotBlank()) {
                refreshLocalFolder(prefs.localFolderUri)
            } else {
                emptyList()
            }
            var tracks = remote.queue
            if (tracks.isEmpty() && remote.playlistDir.isNotBlank() && prefs.serverUrl.isNotBlank()) {
                runCatching { api.fetchDirectoryTracks(prefs.serverUrl, prefs.serverToken, remote.playlistDir) }
                    .onSuccess { (_, list) -> tracks = list }
            }
            if (tracks.isEmpty() && (remote.trackPath.isNotBlank() || remote.trackId.isNotBlank() || remote.trackName.isNotBlank())) {
                tracks = listOf(
                    PlaybackTrack(
                        path = remote.trackPath,
                        name = remote.trackName.ifBlank { remote.trackPath.substringAfterLast('/') },
                        title = remote.trackTitle.ifBlank { remote.trackName },
                        trackId = remote.trackId,
                    )
                )
            }
            val resolved = PlaybackResolver.resolveQueue(tracks, localDocs, prefs.serverUrl, prefs.serverToken)
            if (resolved.isEmpty()) {
                onNotice("Could not resolve tracks from handoff (offline & not on phone).")
                return@launch
            }
            var idx = remote.queueIndex
            if (remote.trackId.isNotBlank()) {
                val byId = resolved.indexOfFirst { it.track.trackId == remote.trackId }
                if (byId >= 0) idx = byId
            } else if (remote.trackPath.isNotBlank()) {
                val byPath = resolved.indexOfFirst { it.track.path == remote.trackPath }
                if (byPath >= 0) idx = byPath
            }
            idx = idx.coerceIn(0, resolved.lastIndex)

            loadResolvedQueue(
                resolved = resolved,
                startIndex = idx,
                startPositionMs = (remote.positionSec * 1000.0).toLong().coerceAtLeast(0L),
                playlistDir = remote.playlistDir,
                playlistName = remote.playlistName,
                shuffle = remote.shuffle,
                repeat = remote.repeat,
                autoplay = true,
                takeover = true,
            )
        }
    }

    fun dismissHandoffBanner() {
        val remote = _state.value.remotePlayback
        if (remote != null && remote.updatedAt > 0.0) {
            dismissedRemoteTs = remote.updatedAt
        }
        _state.update { it.copy(showHandoffBanner = false) }
    }

    fun restoreOfflinePlaybackIfIdle() {
        val prefs = getPrefs()
        if (_state.value.queue.isNotEmpty() || prefs.savedPlaybackJson.isBlank()) return
        val saved = PlaybackJson.fromJsonString(prefs.savedPlaybackJson) ?: return
        if (saved.queue.isEmpty() && saved.trackId.isBlank() && saved.trackName.isBlank()) return
        scope.launch {
            val localDocs = if (prefs.localFolderUri.isNotBlank()) {
                refreshLocalFolder(prefs.localFolderUri)
            } else {
                emptyList()
            }
            val tracks = saved.queue.ifEmpty {
                listOf(
                    PlaybackTrack(
                        path = saved.trackPath,
                        name = saved.trackName,
                        title = saved.trackTitle,
                        trackId = saved.trackId,
                    )
                )
            }
            val resolved = PlaybackResolver.resolveQueue(tracks, localDocs, prefs.serverUrl, prefs.serverToken)
            if (resolved.isNotEmpty()) {
                loadResolvedQueue(
                    resolved = resolved,
                    startIndex = saved.queueIndex.coerceIn(0, resolved.lastIndex),
                    startPositionMs = (saved.positionSec * 1000.0).toLong().coerceAtLeast(0L),
                    playlistDir = saved.playlistDir,
                    playlistName = saved.playlistName,
                    shuffle = saved.shuffle,
                    repeat = saved.repeat,
                    autoplay = false,
                    takeover = false,
                )
            }
        }
    }

    private fun loadResolvedQueue(
        resolved: List<ResolvedTrack>,
        startIndex: Int,
        startPositionMs: Long,
        playlistDir: String,
        playlistName: String,
        shuffle: Boolean? = null,
        repeat: RepeatModeState? = null,
        autoplay: Boolean,
        takeover: Boolean,
    ) {
        val safeIndex = startIndex.coerceIn(0, resolved.lastIndex)
        val effShuffle = shuffle ?: _state.value.shuffle
        val effRepeat = repeat ?: _state.value.repeat

        _state.update {
            it.copy(
                queue = resolved,
                currentIndex = safeIndex,
                playlistDir = playlistDir,
                playlistName = playlistName,
                positionMs = startPositionMs,
                shuffle = effShuffle,
                repeat = effRepeat,
                showHandoffBanner = if (autoplay) false else it.showHandoffBanner,
            )
        }

        val mediaItems = resolved.map { item ->
            val metadata = MediaMetadata.Builder()
                .setTitle(item.track.title.ifBlank { item.track.name })
                .setArtist(playlistName.ifBlank { "YT-Downloader" })
                .setAlbumTitle(playlistName)
                .build()
            MediaItem.Builder()
                .setMediaId(item.track.trackId.ifBlank { item.track.name })
                .setUri(Uri.parse(item.uriString))
                .setMediaMetadata(metadata)
                .build()
        }

        withController { ctrl ->
            ctrl.shuffleModeEnabled = effShuffle
            ctrl.repeatMode = toMedia3Repeat(effRepeat)
            ctrl.setMediaItems(mediaItems, safeIndex, startPositionMs)
            ctrl.prepare()
            if (autoplay) {
                ctrl.play()
                pushCurrentState(force = true, takeover = takeover, includeQueue = true, overridePlaying = true)
            }
        }
    }

    fun togglePlayPause() {
        withController { ctrl ->
            if (ctrl.isPlaying) {
                ctrl.pause()
            } else {
                _state.update { it.copy(showHandoffBanner = false) }
                ctrl.play()
            }
        }
    }

    fun seekTo(positionMs: Long) {
        val clamped = positionMs.coerceAtLeast(0L)
        _state.update { it.copy(positionMs = clamped) }
        withController { ctrl ->
            ctrl.seekTo(clamped)
            pushCurrentState(force = true, takeover = false, includeQueue = false)
        }
    }

    fun skipNext() {
        withController { ctrl ->
            if (ctrl.hasNextMediaItem()) {
                ctrl.seekToNextMediaItem()
            } else if (ctrl.mediaItemCount > 0) {
                ctrl.seekTo(0, 0L)
            }
        }
    }

    fun skipPrevious() {
        withController { ctrl ->
            if (ctrl.currentPosition > 3500L) {
                ctrl.seekTo(0L)
                pushCurrentState(force = true, takeover = false, includeQueue = false)
            } else if (ctrl.hasPreviousMediaItem()) {
                ctrl.seekToPreviousMediaItem()
            } else if (ctrl.mediaItemCount > 0) {
                ctrl.seekTo(ctrl.mediaItemCount - 1, 0L)
            }
        }
    }

    fun playQueueIndex(index: Int) {
        val curQueue = _state.value.queue
        if (index !in curQueue.indices) return
        withController { ctrl ->
            if (index in 0 until ctrl.mediaItemCount) {
                ctrl.seekTo(index, 0L)
                ctrl.play()
            }
        }
    }

    fun toggleShuffle() {
        withController { ctrl ->
            ctrl.shuffleModeEnabled = !ctrl.shuffleModeEnabled
        }
    }

    fun cycleRepeat() {
        val next = _state.value.repeat.next()
        withController { ctrl ->
            ctrl.repeatMode = toMedia3Repeat(next)
        }
    }

    fun handleRemotePlayback(incoming: PlaybackState) {
        val prefs = getPrefs()
        val myId = prefs.deviceId
        val cur = _state.value

        if (HandoffDecider.shouldPauseLocal(incoming, myId, cur.isPlaying)) {
            suppressPausePush = true
            controller?.pause()
            _state.update { it.copy(isPlaying = false) }
        }

        if (incoming.deviceId.isNotBlank() && incoming.deviceId != myId) {
            val show = HandoffDecider.shouldShowHandoff(
                remote = incoming,
                myDeviceId = myId,
                localIsPlaying = _state.value.isPlaying,
                lastLocalUpdateSec = lastLocalUpdateSec,
                dismissedRemoteTs = dismissedRemoteTs,
            )
            _state.update {
                it.copy(
                    remotePlayback = incoming,
                    showHandoffBanner = show,
                )
            }
        } else if (incoming.deviceId == myId) {
            _state.update { it.copy(showHandoffBanner = false) }
        }
    }

    fun refreshRemotePlayback() {
        val prefs = getPrefs()
        if (prefs.serverUrl.isBlank()) return
        scope.launch {
            runCatching { api.fetchPlayback(prefs.serverUrl, prefs.serverToken) }
                .onSuccess { pb -> handleRemotePlayback(pb) }
        }
    }

    fun flushPlaybackOnBackground() {
        if (_state.value.currentTrack == null) return
        controller?.let { syncFromController(it) }
        pushCurrentState(force = true, takeover = false, includeQueue = false, forcePersist = true)
    }

    private fun syncFromController(ctrl: MediaController) {
        val idx = ctrl.currentMediaItemIndex
        val dur = ctrl.duration.takeIf { it > 0 } ?: 0L
        val pos = ctrl.currentPosition.coerceAtLeast(0L)
        val rep = fromMedia3Repeat(ctrl.repeatMode)
        _state.update { cur ->
            cur.copy(
                currentIndex = if (idx in cur.queue.indices) idx else cur.currentIndex,
                isPlaying = ctrl.isPlaying,
                positionMs = pos,
                durationMs = dur,
                shuffle = ctrl.shuffleModeEnabled,
                repeat = rep,
            )
        }
    }

    private fun startPositionPolling() {
        if (pollJob?.isActive == true) return
        pollJob = scope.launch {
            while (isActive) {
                val ctrl = controller
                if (ctrl != null) {
                    syncFromController(ctrl)
                    if (ctrl.isPlaying) {
                        val now = System.currentTimeMillis()
                        if (now - lastPushMs >= 6000L) {
                            pushCurrentState(force = false, takeover = false, includeQueue = false)
                        }
                    }
                }
                delay(500L)
            }
        }
    }

    private fun stopPositionPolling() {
        pollJob?.cancel()
        pollJob = null
    }

    private fun buildCurrentPlaybackState(overridePlaying: Boolean? = null): PlaybackState? {
        val st = _state.value
        val cur = st.currentTrack ?: return null
        val prefs = getPrefs()
        val devId = prefs.deviceId.ifBlank { return null }
        val nowSec = System.currentTimeMillis() / 1000.0
        return PlaybackState(
            deviceId = devId,
            deviceName = prefs.deviceName.ifBlank { "Android" },
            trackId = cur.track.trackId,
            trackTitle = cur.track.title.ifBlank { cur.track.name },
            trackName = cur.track.name,
            trackPath = cur.track.path,
            playlistDir = st.playlistDir,
            playlistName = st.playlistName,
            queue = st.queue.map { it.track },
            queueIndex = st.currentIndex.coerceAtLeast(0),
            positionSec = st.positionMs / 1000.0,
            durationSec = st.durationMs / 1000.0,
            isPlaying = overridePlaying ?: st.isPlaying,
            shuffle = st.shuffle,
            repeat = st.repeat,
            updatedAt = nowSec,
        )
    }

    private fun pushCurrentState(
        force: Boolean,
        takeover: Boolean,
        includeQueue: Boolean,
        forcePersist: Boolean = false,
        overridePlaying: Boolean? = null,
    ) {
        val pb = buildCurrentPlaybackState(overridePlaying) ?: return
        val now = System.currentTimeMillis()
        if (!force && !takeover && now - lastPushMs < 5500L) return
        lastPushMs = now
        lastLocalUpdateSec = pb.updatedAt

        val prefs = getPrefs()
        scope.launch(Dispatchers.IO) {
            // Always persist locally for graceful offline resume
            runCatching {
                settingsRepo.saveLastPlaybackJson(PlaybackJson.toJson(pb, includeQueue = true).toString())
            }
            // Push to LAN server when configured & reachable (silently skip if offline)
            if (prefs.serverUrl.isNotBlank()) {
                runCatching {
                    api.pushPlayback(
                        baseUrl = prefs.serverUrl,
                        token = prefs.serverToken,
                        state = pb,
                        takeover = takeover,
                        forcePersist = forcePersist,
                        includeQueue = includeQueue,
                    )
                }
            }
        }
    }

    private fun toMedia3Repeat(mode: RepeatModeState): Int = when (mode) {
        RepeatModeState.OFF -> Player.REPEAT_MODE_OFF
        RepeatModeState.ONE -> Player.REPEAT_MODE_ONE
        RepeatModeState.ALL -> Player.REPEAT_MODE_ALL
    }

    private fun fromMedia3Repeat(mode: Int): RepeatModeState = when (mode) {
        Player.REPEAT_MODE_ONE -> RepeatModeState.ONE
        Player.REPEAT_MODE_OFF -> RepeatModeState.OFF
        else -> RepeatModeState.ALL
    }
}
