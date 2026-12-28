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
import com.vibecoding.musicplayer.data.Track
import com.vibecoding.musicplayer.playback.PlaybackController
import com.vibecoding.musicplayer.data.SettingsRepository
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

enum class ActiveSheet {
    NONE,
    SWITCHER,
    PLAYLISTS,
    SOURCES,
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
)

class MusicPlayerViewModel(application: Application) : AndroidViewModel(application) {

    private val appContext = application.applicationContext
    private val database = MusicDatabase(appContext)
    private val settings = SettingsRepository(appContext)
    private val scanner = LibraryScanner(appContext, database)
    private val controller = PlaybackController.getInstance(appContext)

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
    private var pendingExportTracks: List<Track>? = null

    init {
        controller.onSessionChanged = { scheduleSessionSave() }
        controller.onTrackError = { msg -> showStatus(msg) }

        viewModelScope.launch {
            val prefs = settings.preferencesFlow.first()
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
        super.onCleared()
    }

    fun persistSessionNow() {
        val pb = controller.state.value
        val local = localState.value
        if (pb.tracks.isEmpty()) return
        val snapshot = MusicDatabase.SessionSnapshot(
            tracks = pb.tracks,
            currentIndex = pb.currentIndex.coerceIn(0, pb.tracks.lastIndex),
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
        val pending = tracks.filter { !it.metadataLoaded }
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
