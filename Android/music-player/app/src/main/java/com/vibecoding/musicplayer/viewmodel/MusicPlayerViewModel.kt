package com.vibecoding.musicplayer.viewmodel

import android.app.Application
import android.content.Intent
import android.net.Uri
import android.provider.DocumentsContract
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.vibecoding.musicplayer.data.AppThemeMode
import com.vibecoding.musicplayer.data.LibraryScanner
import com.vibecoding.musicplayer.data.MusicDatabase
import com.vibecoding.musicplayer.data.PlaybackSnapshot
import com.vibecoding.musicplayer.data.PlayerFormatting
import com.vibecoding.musicplayer.data.PlayerPreferences
import com.vibecoding.musicplayer.data.RepeatMode
import com.vibecoding.musicplayer.data.SavedPlaylist
import com.vibecoding.musicplayer.data.SettingsRepository
import com.vibecoding.musicplayer.data.Track
import com.vibecoding.musicplayer.handoff.HandoffApiClient
import com.vibecoding.musicplayer.handoff.HandoffDecider
import com.vibecoding.musicplayer.handoff.HandoffTrackResolver
import com.vibecoding.musicplayer.handoff.RemotePlaybackState
import com.vibecoding.musicplayer.handoff.RemoteTrackEntry
import com.vibecoding.musicplayer.handoff.ServerLibraryPaths
import com.vibecoding.musicplayer.playback.PlaybackController
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

enum class ActiveSheet {
    NONE,
    SWITCHER,
    PLAYLISTS,
    SOURCES,
    SLEEP_TIMER,
    SETTINGS,
}

sealed interface UndoAction {
    val label: String

    data class RestoreTrack(val index: Int, val track: Track) : UndoAction {
        override val label: String get() = "removed ${track.title}"
    }

    data class RestoreQueue(val tracks: List<Track>, val currentIndex: Int) : UndoAction {
        override val label: String get() = "cleared ${tracks.size} tracks"
    }

    data class RestorePlaylist(val playlist: SavedPlaylist) : UndoAction {
        override val label: String get() = "deleted ${playlist.name}"
    }
}

data class MusicPlayerUiState(
    val playback: PlaybackSnapshot = PlaybackSnapshot(),
    val prefs: PlayerPreferences = PlayerPreferences(),
    val savedPlaylists: List<SavedPlaylist> = emptyList(),
    val activePlaylistId: Long? = null,
    val activePlaylistName: String = "",
    val playlistModified: Boolean = false,
    val isScanning: Boolean = false,
    val activeSheet: ActiveSheet = ActiveSheet.NONE,
    val showSaveDialog: Boolean = false,
    val transientStatus: String? = null,
    val undoAction: UndoAction? = null,
    val remotePlayback: RemotePlaybackState? = null,
    val showHandoffBanner: Boolean = false,
    val handoffConnected: Boolean = false,
)

class MusicPlayerViewModel(application: Application) : AndroidViewModel(application) {

    private val appContext = application.applicationContext
    private val database = MusicDatabase(appContext)
    private val settings = SettingsRepository(appContext)
    private val scanner = LibraryScanner(appContext, database)
    private val controller = PlaybackController.getInstance(appContext)
    private val handoffApi = HandoffApiClient()

    private data class LocalUiState(
        val savedPlaylists: List<SavedPlaylist> = emptyList(),
        val activePlaylistId: Long? = null,
        val activePlaylistName: String = "",
        val playlistModified: Boolean = false,
        val isScanning: Boolean = false,
        val activeSheet: ActiveSheet = ActiveSheet.NONE,
        val showSaveDialog: Boolean = false,
        val transientStatus: String? = null,
        val undoAction: UndoAction? = null,
        val remotePlayback: RemotePlaybackState? = null,
        val showHandoffBanner: Boolean = false,
        val handoffConnected: Boolean = false,
    )

    private val localState = MutableStateFlow(LocalUiState())

    val uiState: StateFlow<MusicPlayerUiState> = combine(
        controller.state,
        settings.preferencesFlow,
        localState,
    ) { playback, prefs, local ->
        MusicPlayerUiState(
            playback = playback,
            prefs = prefs,
            savedPlaylists = local.savedPlaylists,
            activePlaylistId = local.activePlaylistId,
            activePlaylistName = local.activePlaylistName,
            playlistModified = local.playlistModified,
            isScanning = local.isScanning,
            activeSheet = local.activeSheet,
            showSaveDialog = local.showSaveDialog,
            transientStatus = local.transientStatus,
            undoAction = local.undoAction,
            remotePlayback = local.remotePlayback,
            showHandoffBanner = local.showHandoffBanner,
            handoffConnected = local.handoffConnected,
        )
    }.stateIn(
        scope = viewModelScope,
        started = SharingStarted.WhileSubscribed(5_000L),
        initialValue = MusicPlayerUiState(playback = controller.state.value),
    )

    private var metadataJob: Job? = null
    private var statusJob: Job? = null
    private var undoJob: Job? = null
    private var saveSessionJob: Job? = null
    private var sseJob: Job? = null
    private var pendingExportTracks: List<Track>? = null

    private var latestPrefs: PlayerPreferences = PlayerPreferences()
    private var activeServerKey: Pair<String, String> = "" to ""
    @Volatile
    private var serverLibraryPaths: ServerLibraryPaths = ServerLibraryPaths()
    private var lastPushMs: Long = 0L
    private var lastLocalUpdateSec: Double = 0.0
    private var dismissedRemoteTs: Double = 0.0
    private var suppressPausePush: Boolean = false

    init {
        controller.onSessionChanged = { scheduleSessionSave() }
        controller.onTrackError = { msg -> showStatus(msg) }
        controller.onPlaybackEvent = { event -> handleControllerPlaybackEvent(event) }
        controller.onSleepTimerExpired = { showStatus("sleep timer paused") }

        viewModelScope.launch {
            settings.ensureDeviceId()
        }

        viewModelScope.launch {
            settings.preferencesFlow.collect { prefs ->
                latestPrefs = prefs
                val key = prefs.handoffServerUrl to prefs.handoffServerToken
                if (key != activeServerKey) {
                    activeServerKey = key
                    restartHandoffStream(prefs.handoffServerUrl, prefs.handoffServerToken)
                }
            }
        }

        viewModelScope.launch {
            val prefs = settings.preferencesFlow.first()
            latestPrefs = prefs
            controller.applyInitialPreferences(prefs.shuffle, prefs.repeatMode)
            refreshSavedPlaylists()

            // Restore last session paused only on fresh process launch (not on config change)
            if (controller.state.value.tracks.isEmpty()) {
                val restored = withContext(Dispatchers.IO) { database.loadSession() }
                if (restored != null && restored.tracks.isNotEmpty()) {
                    val hydrated = withContext(Dispatchers.IO) {
                        scanner.hydrateFromCache(restored.tracks)
                    }
                    localState.value = localState.value.copy(
                        activePlaylistId = restored.activePlaylistId,
                        activePlaylistName = restored.activePlaylistName,
                        playlistModified = restored.playlistModified,
                    )
                    controller.setQueue(
                        tracks = hydrated,
                        startIndex = restored.currentIndex,
                        autoPlay = false,
                        initialPositionMs = restored.positionMs,
                    )
                    enqueueMetadataHydration(hydrated)
                }
            }
        }
    }

    override fun onCleared() {
        persistSessionNow()
        flushPlaybackOnBackground()
        sseJob?.cancel()
        super.onCleared()
    }

    fun persistSessionNow() {
        val pb = controller.state.value
        val local = localState.value
        val offlineTracks = pb.tracks.filter { !it.isRemoteStream }
        if (offlineTracks.isEmpty()) return
        val curTrack = pb.currentTrack
        val mappedIdx = if (curTrack != null && !curTrack.isRemoteStream) {
            offlineTracks.indexOfFirst { it.uri == curTrack.uri }.coerceAtLeast(0)
        } else {
            0
        }
        val snapshot = MusicDatabase.SessionSnapshot(
            tracks = offlineTracks,
            currentIndex = mappedIdx.coerceIn(0, offlineTracks.lastIndex),
            positionMs = pb.positionMs,
            activePlaylistId = local.activePlaylistId,
            activePlaylistName = local.activePlaylistName,
            playlistModified = local.playlistModified,
        )
        viewModelScope.launch(Dispatchers.IO) {
            runCatching { database.saveSession(snapshot) }
        }
    }

    private fun scheduleSessionSave() {
        saveSessionJob?.cancel()
        saveSessionJob = viewModelScope.launch {
            delay(400L)
            persistSessionNow()
        }
    }

    // -----------------------------------------------------------------------
    // Cross-Device Playback Handoff (Offline-First)
    // -----------------------------------------------------------------------
    fun saveHandoffConfig(serverUrl: String, token: String, deviceName: String) {
        viewModelScope.launch {
            settings.saveHandoffConfig(serverUrl, token, deviceName)
            val norm = HandoffTrackResolver.normalizeServerUrl(serverUrl)
            showStatus(if (norm.isNotEmpty()) "handoff server saved" else "handoff disabled")
        }
    }

    fun onAppResumed() {
        val prefs = latestPrefs
        if (prefs.handoffServerUrl.isBlank()) return
        viewModelScope.launch {
            runCatching { handoffApi.fetchPlayback(prefs.handoffServerUrl, prefs.handoffServerToken) }
                .onSuccess { pb -> handleRemotePlayback(pb) }
        }
    }

    fun onAppBackgrounded() {
        persistSessionNow()
        flushPlaybackOnBackground()
    }

    fun dismissHandoffBanner() {
        val remote = localState.value.remotePlayback
        if (remote != null && remote.updatedAt > 0.0) {
            dismissedRemoteTs = maxOf(dismissedRemoteTs, remote.updatedAt)
        }
        localState.value = localState.value.copy(showHandoffBanner = false)
    }

    fun continueFromHandoff() {
        val remote = localState.value.remotePlayback ?: return
        dismissedRemoteTs = maxOf(dismissedRemoteTs, remote.updatedAt, System.currentTimeMillis() / 1000.0)
        localState.value = localState.value.copy(showHandoffBanner = false)
        val prefs = latestPrefs

        viewModelScope.launch {
            val localTracks = collectLocalLibraryTracks()
            var entries = remote.queue
            if (entries.isEmpty() && remote.playlistDir.isNotBlank() && prefs.handoffServerUrl.isNotBlank()) {
                runCatching {
                    handoffApi.fetchDirectoryTracks(prefs.handoffServerUrl, prefs.handoffServerToken, remote.playlistDir)
                }.onSuccess { entries = it }
            }
            if (entries.isEmpty() && (remote.trackPath.isNotBlank() || remote.trackId.isNotBlank() || remote.trackName.isNotBlank())) {
                entries = listOf(
                    RemoteTrackEntry(
                        path = remote.trackPath,
                        name = remote.trackName.ifBlank { remote.trackPath.substringAfterLast('/') },
                        title = remote.trackTitle.ifBlank { remote.trackName },
                        trackId = remote.trackId,
                    )
                )
            }

            val resolved = HandoffTrackResolver.resolveQueue(
                entries = entries,
                localTracks = localTracks,
                serverUrl = prefs.handoffServerUrl,
                serverToken = prefs.handoffServerToken,
            )
            if (resolved.isEmpty()) {
                showStatus("track not found locally or on server")
                return@launch
            }

            var targetIdx = remote.queueIndex
            if (remote.trackId.isNotBlank()) {
                val byId = resolved.indexOfFirst { HandoffTrackResolver.extractVideoId(it.displayName) == remote.trackId }
                if (byId >= 0) targetIdx = byId
            } else if (remote.trackPath.isNotBlank()) {
                val byPath = resolved.indexOfFirst { it.remotePath == remote.trackPath }
                if (byPath >= 0) targetIdx = byPath
            }
            targetIdx = targetIdx.coerceIn(0, resolved.lastIndex)

            controller.setShuffle(remote.shuffle)
            controller.setRepeatMode(remote.repeat)
            settings.setShuffle(remote.shuffle)
            settings.setRepeatMode(remote.repeat)

            localState.value = localState.value.copy(
                activePlaylistId = null,
                activePlaylistName = remote.playlistName,
                playlistModified = false,
            )

            val posMs = (remote.positionSec * 1000.0).toLong().coerceAtLeast(0L)
            suppressPausePush = false
            controller.setQueue(
                tracks = resolved,
                startIndex = targetIdx,
                autoPlay = true,
                initialPositionMs = posMs,
            )
            enqueueMetadataHydration(resolved)

            val activeTrack = resolved[targetIdx]
            val srcTag = if (activeTrack.isRemoteStream) "lan" else "local"
            val dev = remote.deviceName.ifBlank { "other device" }
            showStatus("continued from $dev ($srcTag)")
            pushPlaybackState(force = true, takeover = true, includeQueue = true, overridePlaying = true)
        }
    }

    private suspend fun collectLocalLibraryTracks(): List<Track> = withContext(Dispatchers.IO) {
        val out = ArrayList<Track>()
        val seenUris = HashSet<String>()
        fun addUnique(list: List<Track>) {
            for (t in list) {
                if (!t.isRemoteStream && seenUris.add(t.uri)) out.add(t)
            }
        }
        // 1. Current queue
        addUnique(controller.state.value.tracks)
        // 2. Last opened SAF folder (e.g., folder synced by YT-Downloader)
        val folderUri = latestPrefs.lastFolderUri
        if (folderUri.isNotBlank()) {
            runCatching { scanner.scanSafFolder(Uri.parse(folderUri)) }.onSuccess { addUnique(it) }
        }
        // 3. Saved playlists
        runCatching { database.listPlaylists() }.onSuccess { playlists ->
            for (pl in playlists) addUnique(pl.tracks)
        }
        // 4. Device MediaStore audio (if audio permission already granted)
        runCatching { scanner.scanMediaStoreAudio() }.onSuccess { addUnique(it) }
        out
    }

    private fun restartHandoffStream(serverUrl: String, token: String) {
        sseJob?.cancel()
        serverLibraryPaths = ServerLibraryPaths()
        if (serverUrl.isBlank()) {
            localState.value = localState.value.copy(
                handoffConnected = false,
                remotePlayback = null,
                showHandoffBanner = false,
            )
            return
        }
        sseJob = viewModelScope.launch {
            var backoffMs = 5_000L
            while (isActive) {
                try {
                    handoffApi.streamPlaybackEvents(
                        baseUrl = serverUrl,
                        token = token,
                        onConnected = {
                            backoffMs = 5_000L
                            localState.value = localState.value.copy(handoffConnected = true)
                            viewModelScope.launch(Dispatchers.IO) {
                                runCatching { handoffApi.fetchLibraryPaths(serverUrl, token) }
                                    .onSuccess { serverLibraryPaths = it }
                            }
                        },
                        onPlayback = { pb ->
                            viewModelScope.launch { handleRemotePlayback(pb) }
                        },
                    )
                } catch (ce: CancellationException) {
                    throw ce
                } catch (_: Exception) {
                    // Offline or server powered off — stay silent & back off gracefully
                }
                localState.value = localState.value.copy(handoffConnected = false)
                delay(backoffMs)
                backoffMs = (backoffMs * 2L).coerceAtMost(30_000L)
            }
        }
    }

    private fun handleRemotePlayback(incoming: RemotePlaybackState) {
        val myId = latestPrefs.handoffDeviceId
        val pb = controller.state.value

        if (HandoffDecider.shouldPauseLocal(incoming, myId, pb.isPlaying)) {
            suppressPausePush = true
            controller.pause()
            val dev = incoming.deviceName.ifBlank { "another device" }
            showStatus("paused by $dev")
        }

        if (incoming.deviceId.isNotBlank() && incoming.deviceId != myId) {
            val show = HandoffDecider.shouldShowHandoff(
                remote = incoming,
                myDeviceId = myId,
                localIsPlaying = controller.state.value.isPlaying,
                lastLocalUpdateSec = lastLocalUpdateSec,
                dismissedRemoteTs = dismissedRemoteTs,
            )
            localState.value = localState.value.copy(
                remotePlayback = incoming,
                showHandoffBanner = show,
            )
        } else if (incoming.deviceId == myId) {
            localState.value = localState.value.copy(showHandoffBanner = false)
        }
    }

    private fun handleControllerPlaybackEvent(event: String) {
        when (event) {
            "track", "play" -> {
                suppressPausePush = false
                pushPlaybackState(force = true, takeover = true, includeQueue = true, overridePlaying = true)
            }
            "pause" -> {
                if (suppressPausePush) {
                    suppressPausePush = false
                } else {
                    pushPlaybackState(force = true, takeover = false, forcePersist = true, overridePlaying = false)
                }
            }
            "seek", "shuffle", "repeat" -> {
                pushPlaybackState(force = true, takeover = false, includeQueue = false)
            }
            "tick" -> {
                pushPlaybackState(force = false, takeover = false, includeQueue = false)
            }
        }
    }

    private fun flushPlaybackOnBackground() {
        if (controller.state.value.currentTrack == null) return
        if (!localState.value.handoffConnected) return
        pushPlaybackState(force = true, takeover = false, forcePersist = true)
    }

    private fun buildCurrentPlaybackState(overridePlaying: Boolean? = null): RemotePlaybackState? {
        val pb = controller.state.value
        val cur = pb.currentTrack ?: return null
        val prefs = latestPrefs
        val devId = prefs.handoffDeviceId.ifBlank { return null }
        val lib = serverLibraryPaths
        val curId = HandoffTrackResolver.extractVideoId(cur.displayName)
        val curRemotePath = cur.remotePath.ifBlank { lib.lookup(curId, cur.displayName) }
        val plDir = if (curRemotePath.contains('/')) curRemotePath.substringBeforeLast('/') else ""
        val plName = localState.value.activePlaylistName.ifBlank {
            prefs.lastFolderLabel.ifBlank { plDir.substringAfterLast('/') }
        }
        val queueEntries = pb.tracks.take(1000).mapIndexed { i, t ->
            val tid = HandoffTrackResolver.extractVideoId(t.displayName)
            val rpath = t.remotePath.ifBlank { lib.lookup(tid, t.displayName) }
            RemoteTrackEntry(
                path = rpath,
                name = t.displayName,
                title = t.title,
                trackId = tid,
                index = i + 1,
            )
        }
        return RemotePlaybackState(
            deviceId = devId,
            deviceName = prefs.handoffDeviceName.ifBlank { "Android" },
            trackId = curId,
            trackTitle = cur.title,
            trackName = cur.displayName,
            trackPath = curRemotePath,
            playlistDir = plDir,
            playlistName = plName,
            queue = queueEntries,
            queueIndex = pb.currentIndex.coerceAtLeast(0),
            positionSec = pb.positionMs / 1000.0,
            durationSec = pb.durationMs / 1000.0,
            isPlaying = overridePlaying ?: pb.isPlaying,
            shuffle = pb.shuffle,
            repeat = pb.repeatMode,
            updatedAt = System.currentTimeMillis() / 1000.0,
        )
    }

    private fun pushPlaybackState(
        force: Boolean,
        takeover: Boolean,
        includeQueue: Boolean = false,
        forcePersist: Boolean = false,
        overridePlaying: Boolean? = null,
    ) {
        val prefs = latestPrefs
        if (prefs.handoffServerUrl.isBlank()) return
        val now = System.currentTimeMillis()
        if (!force && !takeover && (now - lastPushMs) < 6_000L) return
        val state = buildCurrentPlaybackState(overridePlaying) ?: return
        lastPushMs = now
        lastLocalUpdateSec = state.updatedAt
        if (takeover || state.isPlaying) {
            localState.value = localState.value.copy(showHandoffBanner = false)
        }
        viewModelScope.launch(Dispatchers.IO) {
            runCatching {
                handoffApi.pushPlayback(
                    baseUrl = prefs.handoffServerUrl,
                    token = prefs.handoffServerToken,
                    state = state,
                    takeover = takeover,
                    forcePersist = forcePersist,
                    includeQueue = includeQueue,
                )
            }
        }
    }

    // -----------------------------------------------------------------------
    // Sheet & Dialog Navigation
    // -----------------------------------------------------------------------
    fun openSheet(sheet: ActiveSheet) {
        if (sheet == ActiveSheet.PLAYLISTS) {
            viewModelScope.launch { refreshSavedPlaylists() }
        }
        localState.value = localState.value.copy(activeSheet = sheet)
    }

    fun closeSheet() {
        localState.value = localState.value.copy(activeSheet = ActiveSheet.NONE)
    }

    fun openSavePlaylistDialog() {
        if (controller.state.value.tracks.isEmpty()) {
            showStatus("queue is empty")
            return
        }
        localState.value = localState.value.copy(showSaveDialog = true)
    }

    fun dismissSavePlaylistDialog() {
        localState.value = localState.value.copy(showSaveDialog = false)
    }

    // -----------------------------------------------------------------------
    // Playback Controls
    // -----------------------------------------------------------------------
    fun playTrackAt(index: Int) = controller.playTrackAt(index)
    fun togglePlayPause() = controller.togglePlayPause()
    fun play() = controller.play()
    fun pause() = controller.pause()
    fun stop() = controller.stop()
    fun seekTo(ms: Long) = controller.seekTo(ms)
    fun seekRelative(deltaMs: Long) = controller.seekRelative(deltaMs)
    fun nextTrack() = controller.nextTrack(manual = true)
    fun previousTrack() = controller.previousTrack()

    fun toggleShuffle() {
        val next = !controller.state.value.shuffle
        controller.setShuffle(next)
        viewModelScope.launch { settings.setShuffle(next) }
        showStatus(if (next) "shuffle on" else "shuffle off")
    }

    fun cycleRepeatMode() {
        val next = controller.state.value.repeatMode.next()
        controller.setRepeatMode(next)
        viewModelScope.launch { settings.setRepeatMode(next) }
        showStatus("repeat ${next.label.lowercase()}")
    }

    // -----------------------------------------------------------------------
    // Sleep Timer Controls
    // -----------------------------------------------------------------------
    fun startSleepTimer(minutes: Int) {
        val clamped = minutes.coerceIn(1, com.vibecoding.musicplayer.data.SleepTimerMath.MAX_CUSTOM_MINUTES)
        controller.setSleepTimerMinutes(clamped)
        closeSheet()
        showStatus("sleep timer ${clamped}m")
    }

    fun extendSleepTimer(deltaMinutes: Int) {
        if (deltaMinutes <= 0) return
        controller.extendSleepTimerMinutes(deltaMinutes)
        showStatus("sleep timer +${deltaMinutes}m")
    }

    fun startSleepTimerEndOfTrack() {
        controller.setSleepTimerEndOfTrack()
        closeSheet()
        showStatus("sleep after track")
    }

    fun setSleepTimerFadeOut(enabled: Boolean) {
        controller.setSleepTimerFadeOut(enabled)
        showStatus(if (enabled) "sleep fade on" else "sleep fade off")
    }

    fun cancelSleepTimer() {
        controller.cancelSleepTimer()
        showStatus("sleep timer off")
    }

    // -----------------------------------------------------------------------
    // Appearance & Display Controls
    // -----------------------------------------------------------------------
    fun setThemeMode(mode: AppThemeMode) {
        viewModelScope.launch { settings.setThemeMode(mode) }
        showStatus("theme ${mode.label.lowercase()}")
    }

    fun cycleThemeMode() {
        val next = uiState.value.prefs.themeMode.next()
        setThemeMode(next)
    }

    fun toggleMonospace() {
        val next = !uiState.value.prefs.useMonospacePrimary
        viewModelScope.launch { settings.setUseMonospace(next) }
        showStatus(if (next) "monospace font" else "sans font")
    }

    fun adjustFontSize(deltaSp: Int) {
        val cur = uiState.value.prefs.fontSizeSp
        val target = (cur + deltaSp).coerceIn(
            PlayerPreferences.MIN_FONT_SIZE_SP,
            PlayerPreferences.MAX_FONT_SIZE_SP,
        )
        viewModelScope.launch { settings.setFontSizeSp(target) }
        showStatus("font ${target}sp")
    }

    fun resetFontSize() {
        viewModelScope.launch { settings.setFontSizeSp(PlayerPreferences.DEFAULT_FONT_SIZE_SP) }
        showStatus("font reset")
    }

    fun togglePlaylistVisible() {
        val next = !uiState.value.prefs.showPlaylist
        viewModelScope.launch { settings.setShowPlaylist(next) }
        showStatus(if (next) "playlist shown" else "playlist hidden")
    }

    // -----------------------------------------------------------------------
    // Queue Editing + Undo
    // -----------------------------------------------------------------------
    fun removeTrackAt(index: Int) {
        val removed = controller.removeTrackAt(index) ?: return
        markPlaylistModified()
        offerUndo(UndoAction.RestoreTrack(index, removed))
    }

    fun reorderTrack(fromIndex: Int, toIndex: Int) {
        if (controller.reorderTrack(fromIndex, toIndex)) {
            markPlaylistModified()
        }
    }

    fun clearQueue() {
        val (prevTracks, prevIdx) = controller.clearQueue()
        if (prevTracks.isEmpty()) return
        localState.value = localState.value.copy(
            activePlaylistId = null,
            activePlaylistName = "",
            playlistModified = false,
            activeSheet = ActiveSheet.NONE,
        )
        offerUndo(UndoAction.RestoreQueue(prevTracks, prevIdx))
    }

    fun performUndo() {
        val action = localState.value.undoAction ?: return
        undoJob?.cancel()
        localState.value = localState.value.copy(undoAction = null)
        when (action) {
            is UndoAction.RestoreTrack -> {
                controller.insertTrackAt(action.index, action.track)
                showStatus("restored ${action.track.title}")
            }
            is UndoAction.RestoreQueue -> {
                controller.setQueue(action.tracks, startIndex = action.currentIndex.coerceAtLeast(0), autoPlay = false)
                showStatus("restored ${action.tracks.size} tracks")
            }
            is UndoAction.RestorePlaylist -> {
                viewModelScope.launch {
                    withContext(Dispatchers.IO) { database.restorePlaylist(action.playlist) }
                    refreshSavedPlaylists()
                    showStatus("restored ${action.playlist.name}")
                }
            }
        }
    }

    // -----------------------------------------------------------------------
    // Library Loading (SAF Folder, MediaStore, Files, M3U/M3U8)
    // -----------------------------------------------------------------------
    fun loadSafFolder(treeUri: Uri) {
        runCatching {
            appContext.contentResolver.takePersistableUriPermission(
                treeUri,
                Intent.FLAG_GRANT_READ_URI_PERMISSION,
            )
        }
        val label = extractFolderLabel(treeUri)
        viewModelScope.launch {
            localState.value = localState.value.copy(isScanning = true, activeSheet = ActiveSheet.NONE)
            settings.setLastFolder(treeUri.toString(), label)
            val tracks = scanner.scanSafFolder(treeUri)
            localState.value = localState.value.copy(isScanning = false)
            if (tracks.isEmpty()) {
                showStatus("no audio found in $label")
                return@launch
            }
            localState.value = localState.value.copy(
                activePlaylistId = null,
                activePlaylistName = label,
                playlistModified = false,
            )
            controller.setQueue(tracks, startIndex = 0, autoPlay = true)
            showStatus("loaded ${tracks.size} tracks")
            enqueueMetadataHydration(tracks)
        }
    }

    fun scanDeviceMusic() {
        viewModelScope.launch {
            localState.value = localState.value.copy(isScanning = true, activeSheet = ActiveSheet.NONE)
            val tracks = scanner.scanMediaStoreAudio()
            localState.value = localState.value.copy(isScanning = false)
            if (tracks.isEmpty()) {
                showStatus("no device audio found")
                return@launch
            }
            localState.value = localState.value.copy(
                activePlaylistId = null,
                activePlaylistName = "Device Music",
                playlistModified = false,
            )
            controller.setQueue(tracks, startIndex = 0, autoPlay = true)
            showStatus("loaded ${tracks.size} device tracks")
        }
    }

    fun appendFiles(uris: List<Uri>) {
        if (uris.isEmpty()) return
        for (uri in uris) {
            runCatching {
                appContext.contentResolver.takePersistableUriPermission(
                    uri,
                    Intent.FLAG_GRANT_READ_URI_PERMISSION,
                )
            }
        }
        viewModelScope.launch {
            localState.value = localState.value.copy(isScanning = true, activeSheet = ActiveSheet.NONE)
            val tracks = scanner.buildTracksFromUris(uris)
            localState.value = localState.value.copy(isScanning = false)
            if (tracks.isEmpty()) {
                showStatus("no supported audio selected")
                return@launch
            }
            val added = controller.appendTracks(tracks, autoPlayIfIdle = true)
            if (added > 0) {
                markPlaylistModified()
                showStatus("added $added track${if (added == 1) "" else "s"}")
                enqueueMetadataHydration(tracks)
            } else {
                showStatus("already in queue")
            }
        }
    }

    fun openExternalUri(uri: Uri) {
        viewModelScope.launch {
            val name = withContext(Dispatchers.IO) { scanner.queryDisplayName(uri) }
                ?: uri.lastPathSegment.orEmpty()
            if (PlayerFormatting.isSupportedPlaylistName(name)) {
                importM3u(uri)
            } else {
                val tracks = scanner.buildTracksFromUris(listOf(uri))
                if (tracks.isNotEmpty()) {
                    val cur = controller.state.value
                    val existingIdx = cur.tracks.indexOfFirst { it.uri == tracks.first().uri }
                    if (existingIdx >= 0) {
                        controller.playTrackAt(existingIdx)
                    } else {
                        val added = controller.appendTracks(tracks, autoPlayIfIdle = false)
                        if (added > 0) {
                            controller.playTrackAt(controller.state.value.tracks.lastIndex)
                            markPlaylistModified()
                            enqueueMetadataHydration(tracks)
                        }
                    }
                    showStatus("playing ${tracks.first().title}")
                }
            }
        }
    }

    fun importM3u(uri: Uri) {
        viewModelScope.launch {
            localState.value = localState.value.copy(isScanning = true, activeSheet = ActiveSheet.NONE)
            val known = controller.state.value.tracks
            val (plName, tracks) = scanner.importM3uPlaylist(uri, known)
            localState.value = localState.value.copy(isScanning = false)
            if (tracks.isEmpty()) {
                showStatus("playlist empty or unreadable")
                return@launch
            }
            localState.value = localState.value.copy(
                activePlaylistId = null,
                activePlaylistName = plName,
                playlistModified = false,
            )
            controller.setQueue(tracks, startIndex = 0, autoPlay = true)
            showStatus("imported ${tracks.size} tracks")
            enqueueMetadataHydration(tracks)
        }
    }

    fun prepareExportTracks(tracks: List<Track>? = null) {
        pendingExportTracks = tracks ?: controller.state.value.tracks
    }

    fun suggestedExportFileName(playlistName: String? = null): String {
        val raw = (playlistName ?: localState.value.activePlaylistName)
            .ifBlank { "playlist" }
            .replace(Regex("""[^\w\-. ]"""), "_")
            .trim()
            .ifEmpty { "playlist" }
        return if (raw.endsWith(".m3u8", ignoreCase = true)) raw else "$raw.m3u8"
    }

    fun exportM3uToUri(uri: Uri) {
        val tracks = pendingExportTracks ?: controller.state.value.tracks
        pendingExportTracks = null
        if (tracks.isEmpty()) {
            showStatus("nothing to export")
            return
        }
        viewModelScope.launch {
            val ok = scanner.exportM3uPlaylist(uri, tracks)
            showStatus(if (ok) "exported ${tracks.size} tracks" else "export failed")
        }
    }

    // -----------------------------------------------------------------------
    // Saved Playlists Library
    // -----------------------------------------------------------------------
    fun saveCurrentPlaylist(name: String, saveAsNew: Boolean = false) {
        val tracks = controller.state.value.tracks
        if (tracks.isEmpty()) {
            showStatus("queue is empty")
            return
        }
        val cleanName = name.trim().ifEmpty {
            PlayerFormatting.autoGeneratePlaylistName(uiState.value.prefs.lastFolderLabel)
        }
        val targetId = if (saveAsNew) null else localState.value.activePlaylistId
        viewModelScope.launch {
            val id = withContext(Dispatchers.IO) {
                database.upsertPlaylist(
                    name = cleanName,
                    tracks = tracks,
                    playlistId = targetId,
                )
            }
            localState.value = localState.value.copy(
                activePlaylistId = id,
                activePlaylistName = cleanName,
                playlistModified = false,
                showSaveDialog = false,
            )
            refreshSavedPlaylists()
            persistSessionNow()
            showStatus("saved \"$cleanName\"")
        }
    }

    fun loadSavedPlaylist(playlist: SavedPlaylist) {
        viewModelScope.launch {
            val hydrated = withContext(Dispatchers.IO) { scanner.hydrateFromCache(playlist.tracks) }
            localState.value = localState.value.copy(
                activePlaylistId = playlist.id,
                activePlaylistName = playlist.name,
                playlistModified = false,
                activeSheet = ActiveSheet.NONE,
            )
            controller.setQueue(hydrated, startIndex = 0, autoPlay = true)
            showStatus("loaded ${playlist.name}")
            enqueueMetadataHydration(hydrated)
        }
    }

    fun togglePinPlaylist(playlist: SavedPlaylist) {
        viewModelScope.launch {
            withContext(Dispatchers.IO) { database.togglePin(playlist.id, playlist.isPinned) }
            refreshSavedPlaylists()
            showStatus(if (playlist.isPinned) "unpinned" else "pinned")
        }
    }

    fun deleteSavedPlaylist(playlist: SavedPlaylist) {
        viewModelScope.launch {
            withContext(Dispatchers.IO) { database.deletePlaylist(playlist.id) }
            if (localState.value.activePlaylistId == playlist.id) {
                localState.value = localState.value.copy(
                    activePlaylistId = null,
                    playlistModified = true,
                )
            }
            refreshSavedPlaylists()
            offerUndo(UndoAction.RestorePlaylist(playlist))
        }
    }

    private suspend fun refreshSavedPlaylists() {
        val all = withContext(Dispatchers.IO) { database.listPlaylists() }
        localState.value = localState.value.copy(savedPlaylists = all)
    }

    // -----------------------------------------------------------------------
    // Background Metadata Hydration (Batched, Text-Only, Zero Cover Art)
    // -----------------------------------------------------------------------
    private fun enqueueMetadataHydration(tracks: List<Track>) {
        val pending = tracks.filter { !it.metadataLoaded && !it.isRemoteStream }
        if (pending.isEmpty()) return
        metadataJob?.cancel()
        metadataJob = viewModelScope.launch(Dispatchers.IO) {
            val batch = ArrayList<Track>(24)
            for (track in pending) {
                val enriched = scanner.readTrackMetadata(track)
                batch.add(enriched)
                if (batch.size >= 24) {
                    flushMetadataBatch(batch)
                    batch.clear()
                }
            }
            if (batch.isNotEmpty()) {
                flushMetadataBatch(batch)
            }
        }
    }

    private suspend fun flushMetadataBatch(batch: List<Track>) {
        runCatching { database.upsertMetadataBatch(batch) }
        val byUri = batch.associateBy { it.uri }
        withContext(Dispatchers.Main.immediate) {
            controller.updateTracksMetadata(byUri)
        }
    }

    private fun markPlaylistModified() {
        if (localState.value.activePlaylistId != null && !localState.value.playlistModified) {
            localState.value = localState.value.copy(playlistModified = true)
        }
    }

    private fun showStatus(message: String) {
        statusJob?.cancel()
        localState.value = localState.value.copy(transientStatus = message)
        statusJob = viewModelScope.launch {
            delay(2_600L)
            if (localState.value.transientStatus == message) {
                localState.value = localState.value.copy(transientStatus = null)
            }
        }
    }

    private fun offerUndo(action: UndoAction) {
        undoJob?.cancel()
        localState.value = localState.value.copy(undoAction = action)
        undoJob = viewModelScope.launch {
            delay(8_000L)
            if (localState.value.undoAction == action) {
                localState.value = localState.value.copy(undoAction = null)
            }
        }
    }

    private fun extractFolderLabel(treeUri: Uri): String {
        val docId = runCatching { DocumentsContract.getTreeDocumentId(treeUri) }.getOrNull()
        val tail = (docId ?: treeUri.lastPathSegment ?: "Folder")
            .substringAfterLast(':')
            .substringAfterLast('/')
            .trim()
        return tail.ifEmpty { "Music Folder" }
    }
}
