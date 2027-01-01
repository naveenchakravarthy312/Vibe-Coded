package com.vibecoding.ytdownloader.viewmodel

import android.app.Application
import android.net.Uri
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.vibecoding.ytdownloader.data.DEFAULT_FORMAT_OPTIONS
import com.vibecoding.ytdownloader.data.LocalPrefs
import com.vibecoding.ytdownloader.data.LogEntry
import com.vibecoding.ytdownloader.data.ManagedPlaylist
import com.vibecoding.ytdownloader.data.PhoneSyncProgress
import com.vibecoding.ytdownloader.data.ServerApiClient
import com.vibecoding.ytdownloader.data.ServerDirectoryListing
import com.vibecoding.ytdownloader.data.ServerMediaFile
import com.vibecoding.ytdownloader.data.ServerPlaylistLibrary
import com.vibecoding.ytdownloader.data.ServerState
import com.vibecoding.ytdownloader.data.SettingsRepository
import com.vibecoding.ytdownloader.sync.LocalPhoneSyncEngine
import com.vibecoding.ytdownloader.sync.SyncPlanner
import com.vibecoding.ytdownloader.ui.theme.AppThemeMode
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import java.util.concurrent.atomic.AtomicBoolean

data class YtUiState(
    val prefs: LocalPrefs = LocalPrefs(),
    val connected: Boolean = false,
    val connectionLabel: String = "not configured",
    val serverState: ServerState = ServerState(),
    val serverPlaylists: List<ServerPlaylistLibrary> = emptyList(),
    val libraryLoading: Boolean = false,
    val serverBrowser: ServerDirectoryListing? = null,
    val serverBrowserLoading: Boolean = false,
    val pruneOnCopy: Boolean = true,
    val urlSectionExpanded: Boolean = false,
    val logs: List<LogEntry> = emptyList(),
    val phoneSync: PhoneSyncProgress = PhoneSyncProgress(),
    val urlInput: String = "",
    val serverDestInput: String = "",
    val formatChoice: String = DEFAULT_FORMAT_OPTIONS[4],
    val downloadPlaylist: Boolean = true,
    val numberPlaylist: Boolean = true,
    val syncMode: Boolean = true,
    val snackbarMessage: String? = null,
)

class YtDownloaderViewModel(application: Application) : AndroidViewModel(application) {
    private val settingsRepo = SettingsRepository(application)
    private val api = ServerApiClient()
    private val phoneSyncEngine = LocalPhoneSyncEngine(application, api)

    private val _uiState = MutableStateFlow(YtUiState())
    val uiState: StateFlow<YtUiState> = _uiState.asStateFlow()

    private var sseJob: Job? = null
    private var phoneSyncJob: Job? = null
    private val phoneSyncCancelled = AtomicBoolean(false)
    private var activeServerKey: Pair<String, String> = "" to ""
    private var inputsHydrated = false
    private var wasServerRunning = false

    init {
        viewModelScope.launch {
            settingsRepo.prefsFlow.collect { prefs ->
                _uiState.update { cur ->
                    val nextUrl = if (!inputsHydrated && cur.urlInput.isBlank() && prefs.lastUrl.isNotBlank()) {
                        prefs.lastUrl
                    } else {
                        cur.urlInput
                    }
                    val nextFmt = if (!inputsHydrated) prefs.lastFormat else cur.formatChoice
                    cur.copy(
                        prefs = prefs,
                        urlInput = nextUrl,
                        formatChoice = nextFmt,
                    )
                }
                val key = prefs.serverUrl to prefs.serverToken
                if (key != activeServerKey) {
                    activeServerKey = key
                    restartServerConnection(prefs.serverUrl, prefs.serverToken)
                }
            }
        }
    }

    private fun restartServerConnection(serverUrl: String, token: String) {
        sseJob?.cancel()
        if (serverUrl.isBlank()) {
            _uiState.update {
                it.copy(
                    connected = false,
                    connectionLabel = "set server",
                    serverPlaylists = emptyList(),
                )
            }
            return
        }
        sseJob = viewModelScope.launch {
            while (isActive) {
                _uiState.update { it.copy(connectionLabel = "connecting") }
                try {
                    api.streamEvents(
                        baseUrl = serverUrl,
                        token = token,
                        onSnapshot = { snap ->
                            applyServerState(snap.state)
                            _uiState.update {
                                it.copy(
                                    connected = true,
                                    connectionLabel = "online",
                                    logs = snap.logs.takeLast(500),
                                )
                            }
                            refreshServerLibrary(silent = true)
                        },
                        onState = { st ->
                            val justFinished = wasServerRunning && !st.running
                            wasServerRunning = st.running
                            applyServerState(st)
                            _uiState.update { it.copy(connected = true, connectionLabel = "online") }
                            if (justFinished) {
                                refreshServerLibrary(silent = true)
                            }
                        },
                        onLog = { entry ->
                            _uiState.update { cur ->
                                val lastSeq = cur.logs.lastOrNull()?.seq ?: 0
                                if (entry.seq <= lastSeq) cur
                                else cur.copy(logs = (cur.logs + entry).takeLast(500))
                            }
                        },
                        onLogsCleared = {
                            _uiState.update { it.copy(logs = emptyList()) }
                        },
                    )
                } catch (ce: CancellationException) {
                    throw ce
                } catch (e: Exception) {
                    val label = if (e.message?.contains("401") == true) "auth required" else "offline"
                    _uiState.update { it.copy(connected = false, connectionLabel = label) }
                }
                delay(3500)
            }
        }
    }

    private fun applyServerState(st: ServerState) {
        _uiState.update { cur ->
            val nextUrl = if (!inputsHydrated && cur.urlInput.isBlank() && st.lastUrl.isNotBlank()) {
                st.lastUrl
            } else {
                cur.urlInput
            }
            val nextDir = if (cur.serverDestInput.isBlank() && st.lastOutputDir.isNotBlank()) {
                st.lastOutputDir
            } else {
                cur.serverDestInput
            }
            val nextFmt = if (!inputsHydrated && st.lastFormat in st.formatOptions) {
                st.lastFormat
            } else {
                cur.formatChoice
            }
            inputsHydrated = true
            cur.copy(
                serverState = st,
                urlInput = nextUrl,
                serverDestInput = nextDir,
                formatChoice = nextFmt,
            )
        }
    }

    // -----------------------------------------------------------------------
    // Input & Preferences Mutators
    // -----------------------------------------------------------------------
    fun onPruneOnCopyToggle(enabled: Boolean) {
        _uiState.update { it.copy(pruneOnCopy = enabled) }
    }

    fun toggleUrlSection(expanded: Boolean? = null) {
        _uiState.update { cur ->
            cur.copy(urlSectionExpanded = expanded ?: !cur.urlSectionExpanded)
        }
    }

    fun onUrlChange(value: String) {
        _uiState.update { cur ->
            val autoPl = value.contains("list=") || value.contains("/playlist")
            cur.copy(
                urlInput = value,
                downloadPlaylist = if (autoPl) true else cur.downloadPlaylist,
            )
        }
    }

    fun onSharedTextReceived(shared: String) {
        val urlMatch = Regex("https?://\\S+").find(shared)?.value?.trim() ?: shared.trim()
        if (urlMatch.startsWith("http://") || urlMatch.startsWith("https://")) {
            onUrlChange(urlMatch)
            _uiState.update { it.copy(urlSectionExpanded = true) }
            notify("Loaded shared URL")
        }
    }

    fun onServerDestChange(value: String) {
        _uiState.update { it.copy(serverDestInput = value) }
    }

    fun onFormatChange(value: String) {
        _uiState.update { it.copy(formatChoice = value) }
    }

    fun onPlaylistToggle(enabled: Boolean) {
        _uiState.update { cur ->
            cur.copy(
                downloadPlaylist = enabled,
                syncMode = if (!enabled) false else cur.syncMode,
            )
        }
    }

    fun onNumberingToggle(enabled: Boolean) {
        _uiState.update { it.copy(numberPlaylist = enabled) }
    }

    fun onSyncToggle(enabled: Boolean) {
        _uiState.update { cur ->
            cur.copy(
                syncMode = enabled,
                downloadPlaylist = if (enabled) true else cur.downloadPlaylist,
                numberPlaylist = if (enabled) true else cur.numberPlaylist,
            )
        }
    }

    fun clearSnackbar() {
        _uiState.update { it.copy(snackbarMessage = null) }
    }

    private fun notify(msg: String) {
        _uiState.update { it.copy(snackbarMessage = msg) }
    }

    fun saveServerConfig(url: String, token: String) {
        viewModelScope.launch {
            settingsRepo.saveServerConfig(url, token)
            notify("Server settings saved")
        }
    }

    fun saveLocalFolder(uri: Uri, label: String) {
        viewModelScope.launch {
            settingsRepo.saveLocalFolder(uri.toString(), label)
            notify("Phone folder: $label")
        }
    }

    fun saveThemeMode(mode: AppThemeMode) {
        viewModelScope.launch {
            settingsRepo.saveThemeMode(mode)
        }
    }

    // -----------------------------------------------------------------------
    // Server Download Control
    // -----------------------------------------------------------------------
    fun startDownloadOnServer() {
        val st = _uiState.value
        val base = st.prefs.serverUrl
        if (base.isBlank()) {
            notify("Configure your server URL in Settings first")
            return
        }
        val url = st.urlInput.trim()
        if (url.isBlank()) {
            notify("Enter a media or playlist URL")
            return
        }
        val dest = st.serverDestInput.trim().ifBlank { st.serverState.settings.defaultDir }
        if (dest.isBlank()) {
            notify("Enter a server destination path")
            return
        }

        viewModelScope.launch {
            runCatching {
                settingsRepo.saveLastDownload(url, st.formatChoice)
                api.startServerDownload(
                    baseUrl = base,
                    token = st.prefs.serverToken,
                    url = url,
                    outputDir = dest,
                    formatChoice = st.formatChoice,
                    downloadPlaylist = st.downloadPlaylist,
                    numberPlaylist = st.numberPlaylist,
                    syncMode = st.syncMode,
                )
            }.onSuccess { msg ->
                notify(msg)
            }.onFailure { err ->
                notify(err.message ?: "Server download failed")
            }
        }
    }

    fun cancelServerDownload() {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) return
        viewModelScope.launch {
            runCatching { api.cancelServerDownload(st.prefs.serverUrl, st.prefs.serverToken) }
                .onFailure { notify(it.message ?: "Cancel failed") }
        }
    }

    fun clearServerLogs() {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) return
        viewModelScope.launch {
            runCatching { api.clearServerLogs(st.prefs.serverUrl, st.prefs.serverToken) }
        }
    }

    // -----------------------------------------------------------------------
    // Server Library & Folder Browsing (Primary Copy-from-Server Workflow)
    // -----------------------------------------------------------------------
    fun refreshServerLibrary(silent: Boolean = false) {
        val st = _uiState.value
        val base = st.prefs.serverUrl
        if (base.isBlank()) {
            if (!silent) notify("Configure your server URL in Settings first")
            return
        }
        viewModelScope.launch {
            _uiState.update { it.copy(libraryLoading = true) }
            runCatching {
                api.fetchLibrary(base, st.prefs.serverToken)
            }.onSuccess { lib ->
                _uiState.update {
                    it.copy(
                        serverPlaylists = lib.playlists,
                        libraryLoading = false,
                    )
                }
            }.onFailure { err ->
                _uiState.update { it.copy(libraryLoading = false) }
                if (!silent) notify(err.message ?: "Failed to load server library")
            }
        }
    }

    fun browseServerDirectory(dirPath: String = "") {
        val st = _uiState.value
        val base = st.prefs.serverUrl
        if (base.isBlank()) {
            notify("Configure your server URL in Settings first")
            return
        }
        viewModelScope.launch {
            _uiState.update { it.copy(serverBrowserLoading = true) }
            runCatching {
                api.fetchDirectory(base, st.prefs.serverToken, dirPath)
            }.onSuccess { listing ->
                _uiState.update {
                    it.copy(
                        serverBrowser = listing,
                        serverBrowserLoading = false,
                    )
                }
            }.onFailure { err ->
                _uiState.update { it.copy(serverBrowserLoading = false) }
                notify(err.message ?: "Failed to open server folder")
            }
        }
    }

    fun closeServerBrowser() {
        _uiState.update { it.copy(serverBrowser = null, serverBrowserLoading = false) }
    }

    fun copyServerPlaylistToPhone(playlist: ServerPlaylistLibrary) {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) {
            notify("Configure your server URL in Settings first")
            return
        }
        if (st.prefs.localFolderUri.isBlank()) {
            notify("Pick a phone folder first")
            return
        }
        if (playlist.files.isEmpty()) {
            if (playlist.url.isNotBlank()) {
                runServerFirstPhoneSync(
                    url = playlist.url,
                    formatChoice = playlist.formatChoice,
                    serverDest = playlist.outputDir,
                    pruneRemoved = st.pruneOnCopy,
                    playlistId = playlist.id.ifBlank { null },
                )
            } else {
                notify("No files found in '${playlist.name}' on server")
            }
            return
        }
        launchDirectServerCopy(
            filesProvider = { playlist.files },
            pruneRemoved = st.pruneOnCopy,
            initialStatus = "Scanning '${playlist.name}' (${playlist.files.size} tracks)…",
        )
    }

    fun copyServerFolderToPhone(dirPath: String, preloadedFiles: List<ServerMediaFile>? = null) {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) {
            notify("Configure your server URL in Settings first")
            return
        }
        if (st.prefs.localFolderUri.isBlank()) {
            notify("Pick a phone folder first")
            return
        }
        val base = st.prefs.serverUrl
        val token = st.prefs.serverToken
        val label = dirPath.trimEnd('/').substringAfterLast('/').ifBlank { "server folder" }
        launchDirectServerCopy(
            filesProvider = {
                preloadedFiles ?: api.fetchDirectory(base, token, dirPath).files
            },
            pruneRemoved = st.pruneOnCopy,
            initialStatus = "Scanning '$label' on server…",
        )
    }

    fun copySingleServerFileToPhone(serverFile: ServerMediaFile) {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) {
            notify("Configure your server URL in Settings first")
            return
        }
        if (st.prefs.localFolderUri.isBlank()) {
            notify("Pick a phone folder first")
            return
        }
        if (phoneSyncJob?.isActive == true) {
            notify("Phone sync already in progress")
            return
        }
        val base = st.prefs.serverUrl
        val token = st.prefs.serverToken
        val treeUri = Uri.parse(st.prefs.localFolderUri)

        phoneSyncCancelled.set(false)
        phoneSyncJob = viewModelScope.launch {
            _uiState.update {
                it.copy(phoneSync = PhoneSyncProgress(active = true, percent = 0f, status = "Copying ${serverFile.name}…"))
            }
            try {
                val summary = phoneSyncEngine.copySingleFileToFolder(
                    baseUrl = base,
                    token = token,
                    treeUri = treeUri,
                    serverFile = serverFile,
                    isCancelled = { phoneSyncCancelled.get() },
                    onStatus = { pct, spd, msg ->
                        _uiState.update {
                            it.copy(phoneSync = PhoneSyncProgress(active = true, percent = pct, speed = spd, status = msg))
                        }
                    },
                )
                _uiState.update {
                    it.copy(phoneSync = PhoneSyncProgress(active = false, percent = 100f, status = summary))
                }
                notify(summary)
            } catch (ce: CancellationException) {
                throw ce
            } catch (e: Exception) {
                val msg = e.message ?: "Copy failed"
                _uiState.update {
                    it.copy(phoneSync = PhoneSyncProgress(active = false, percent = 0f, status = msg, isError = true))
                }
                notify(msg)
            }
        }
    }

    private fun launchDirectServerCopy(
        filesProvider: suspend () -> List<ServerMediaFile>,
        pruneRemoved: Boolean,
        initialStatus: String,
    ) {
        if (phoneSyncJob?.isActive == true) {
            notify("Phone sync already in progress")
            return
        }
        val st = _uiState.value
        val base = st.prefs.serverUrl
        val token = st.prefs.serverToken
        val treeUri = Uri.parse(st.prefs.localFolderUri)

        phoneSyncCancelled.set(false)
        phoneSyncJob = viewModelScope.launch {
            _uiState.update {
                it.copy(phoneSync = PhoneSyncProgress(active = true, percent = 0f, status = initialStatus))
            }
            try {
                val files = filesProvider()
                if (files.isEmpty()) {
                    val msg = "No media files found in this server source"
                    _uiState.update {
                        it.copy(phoneSync = PhoneSyncProgress(active = false, percent = 0f, status = msg, isError = true))
                    }
                    notify(msg)
                    return@launch
                }
                val summary = phoneSyncEngine.syncFilesToFolder(
                    baseUrl = base,
                    token = token,
                    treeUri = treeUri,
                    serverFiles = files,
                    pruneRemoved = pruneRemoved,
                    isCancelled = { phoneSyncCancelled.get() },
                    onStatus = { pct, spd, msg ->
                        _uiState.update {
                            it.copy(phoneSync = PhoneSyncProgress(active = true, percent = pct, speed = spd, status = msg))
                        }
                    },
                )
                _uiState.update {
                    it.copy(phoneSync = PhoneSyncProgress(active = false, percent = 100f, status = summary))
                }
                notify(summary)
            } catch (ce: CancellationException) {
                throw ce
            } catch (e: Exception) {
                val msg = e.message ?: "Copy from server failed"
                _uiState.update {
                    it.copy(phoneSync = PhoneSyncProgress(active = false, percent = 0f, status = msg, isError = true))
                }
                notify(msg)
            }
        }
    }

    // -----------------------------------------------------------------------
    // Server-First Sync to Phone (Checks Server Before Fetching from YT)
    // -----------------------------------------------------------------------
    fun cancelPhoneSync() {
        phoneSyncCancelled.set(true)
        phoneSyncJob?.cancel()
        _uiState.update {
            it.copy(phoneSync = PhoneSyncProgress(active = false, status = "Phone sync cancelled", isError = true))
        }
    }

    fun syncCurrentUrlToPhone() {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) {
            notify("Configure your server URL in Settings first")
            return
        }
        if (st.prefs.localFolderUri.isBlank()) {
            notify("Pick a phone folder first")
            return
        }
        val url = st.urlInput.trim()
        if (url.isBlank()) {
            notify("Pick a server playlist/folder or enter a URL")
            return
        }
        runServerFirstPhoneSync(
            url = url,
            formatChoice = st.formatChoice,
            serverDest = st.serverDestInput.trim().ifBlank { st.serverState.settings.defaultDir },
            pruneRemoved = st.syncMode,
            playlistId = null,
        )
    }

    fun syncManagedPlaylistToPhone(playlist: ManagedPlaylist) {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) {
            notify("Configure your server URL in Settings first")
            return
        }
        if (st.prefs.localFolderUri.isBlank()) {
            notify("Pick a phone folder first")
            return
        }
        val matchedLib = st.serverPlaylists.firstOrNull { it.id == playlist.id && it.files.isNotEmpty() }
        if (matchedLib != null) {
            launchDirectServerCopy(
                filesProvider = { matchedLib.files },
                pruneRemoved = playlist.pruneRemoved,
                initialStatus = "Syncing '${playlist.name}' from server…",
            )
            return
        }
        runServerFirstPhoneSync(
            url = playlist.url,
            formatChoice = playlist.formatChoice,
            serverDest = playlist.outputDir,
            pruneRemoved = playlist.pruneRemoved,
            playlistId = playlist.id,
        )
    }

    private fun runServerFirstPhoneSync(
        url: String,
        formatChoice: String,
        serverDest: String,
        pruneRemoved: Boolean,
        playlistId: String?,
    ) {
        if (phoneSyncJob?.isActive == true) {
            notify("Phone sync already in progress")
            return
        }
        val st = _uiState.value
        val base = st.prefs.serverUrl
        val token = st.prefs.serverToken
        val treeUri = Uri.parse(st.prefs.localFolderUri)

        phoneSyncCancelled.set(false)
        phoneSyncJob = viewModelScope.launch {
            _uiState.update {
                it.copy(phoneSync = PhoneSyncProgress(active = true, percent = 0f, status = "Checking server library…"))
            }
            try {
                settingsRepo.saveLastDownload(url, formatChoice)
                var lib = api.fetchLibrary(base, token, url)

                // 1. Check if server already has a matched playlist
                val matched = lib.matchedPlaylist
                val compatiblePlaylistFiles = matched?.files?.filter {
                    SyncPlanner.isCompatibleWithFormat(it.ext, formatChoice)
                }.orEmpty()

                if (compatiblePlaylistFiles.isNotEmpty()) {
                    val summary = phoneSyncEngine.syncFilesToFolder(
                        baseUrl = base,
                        token = token,
                        treeUri = treeUri,
                        serverFiles = compatiblePlaylistFiles,
                        pruneRemoved = pruneRemoved,
                        isCancelled = { phoneSyncCancelled.get() },
                        onStatus = { pct, spd, msg ->
                            _uiState.update {
                                it.copy(phoneSync = PhoneSyncProgress(active = true, percent = pct, speed = spd, status = msg))
                            }
                        },
                    )
                    _uiState.update {
                        it.copy(phoneSync = PhoneSyncProgress(active = false, percent = 100f, status = summary))
                    }
                    notify(summary)
                    return@launch
                }

                // 2. Check single video ID on server before triggering YouTube
                val vid = SyncPlanner.extractVideoId(url)
                if (vid.isNotEmpty() && !url.contains("list=")) {
                    val serverMatch = lib.byId[vid]?.firstOrNull {
                        SyncPlanner.isCompatibleWithFormat(it.ext, formatChoice)
                    }
                    if (serverMatch != null) {
                        val summary = phoneSyncEngine.copySingleFileToFolder(
                            baseUrl = base,
                            token = token,
                            treeUri = treeUri,
                            serverFile = serverMatch,
                            isCancelled = { phoneSyncCancelled.get() },
                            onStatus = { pct, spd, msg ->
                                _uiState.update {
                                    it.copy(phoneSync = PhoneSyncProgress(active = true, percent = pct, speed = spd, status = msg))
                                }
                            },
                        )
                        _uiState.update {
                            it.copy(phoneSync = PhoneSyncProgress(active = false, percent = 100f, status = summary))
                        }
                        notify(summary)
                        return@launch
                    }
                }

                // 3. Not on server yet — ask server to fetch from YouTube first, then pull over LAN
                _uiState.update {
                    it.copy(
                        phoneSync = PhoneSyncProgress(
                            active = true,
                            percent = 5f,
                            status = "Not on server yet — fetching on server from YouTube…",
                        )
                    )
                }
                if (playlistId != null) {
                    api.syncManaged(base, token, playlistId = playlistId)
                } else {
                    val dest = serverDest.ifBlank { _uiState.value.serverState.settings.defaultDir }
                    api.startServerDownload(
                        baseUrl = base,
                        token = token,
                        url = url,
                        outputDir = dest,
                        formatChoice = formatChoice,
                        downloadPlaylist = url.contains("list=") || url.contains("/playlist"),
                        numberPlaylist = true,
                        syncMode = url.contains("list=") || url.contains("/playlist"),
                    )
                }

                // Poll until server finishes downloading
                delay(800)
                while (isActive && !phoneSyncCancelled.get()) {
                    val snap = api.fetchState(base, token)
                    applyServerState(snap.state)
                    if (!snap.state.running) {
                        if (snap.state.statusKind == "error") {
                            throw IllegalStateException("Server failed: ${snap.state.status}")
                        }
                        break
                    }
                    _uiState.update {
                        it.copy(
                            phoneSync = PhoneSyncProgress(
                                active = true,
                                percent = snap.state.percent * 0.6f,
                                speed = snap.state.speed,
                                status = "Server: ${snap.state.status}",
                            )
                        )
                    }
                    delay(1200)
                }
                if (phoneSyncCancelled.get()) throw CancellationException("Cancelled")

                // Re-query server library and pull files to phone over LAN
                lib = api.fetchLibrary(base, token, url)
                val freshPlaylistFiles = lib.matchedPlaylist?.files?.filter {
                    SyncPlanner.isCompatibleWithFormat(it.ext, formatChoice)
                }.orEmpty()
                val summary = if (freshPlaylistFiles.isNotEmpty()) {
                    phoneSyncEngine.syncFilesToFolder(
                        baseUrl = base,
                        token = token,
                        treeUri = treeUri,
                        serverFiles = freshPlaylistFiles,
                        pruneRemoved = pruneRemoved,
                        isCancelled = { phoneSyncCancelled.get() },
                        onStatus = { pct, spd, msg ->
                            _uiState.update {
                                it.copy(phoneSync = PhoneSyncProgress(active = true, percent = pct, speed = spd, status = msg))
                            }
                        },
                    )
                } else if (vid.isNotEmpty()) {
                    val match = lib.byId[vid]?.firstOrNull {
                        SyncPlanner.isCompatibleWithFormat(it.ext, formatChoice)
                    } ?: throw IllegalStateException("File downloaded on server but no compatible file found.")
                    phoneSyncEngine.copySingleFileToFolder(
                        baseUrl = base,
                        token = token,
                        treeUri = treeUri,
                        serverFile = match,
                        isCancelled = { phoneSyncCancelled.get() },
                        onStatus = { pct, spd, msg ->
                            _uiState.update {
                                it.copy(phoneSync = PhoneSyncProgress(active = true, percent = pct, speed = spd, status = msg))
                            }
                        },
                    )
                } else {
                    "Downloaded on server."
                }
                _uiState.update {
                    it.copy(phoneSync = PhoneSyncProgress(active = false, percent = 100f, status = summary))
                }
                notify(summary)
            } catch (ce: CancellationException) {
                throw ce
            } catch (e: Exception) {
                val msg = e.message ?: "Phone sync failed"
                _uiState.update {
                    it.copy(phoneSync = PhoneSyncProgress(active = false, percent = 0f, status = msg, isError = true))
                }
                notify(msg)
            }
        }
    }

    // -----------------------------------------------------------------------
    // Manage Tab (Server Auto-Sync & Watched Playlists)
    // -----------------------------------------------------------------------
    fun updateServerSchedule(
        autoSyncEnabled: Boolean,
        intervalMinutes: Int,
        defaultFormat: String,
        defaultDir: String,
    ) {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) {
            notify("Configure server URL first")
            return
        }
        viewModelScope.launch {
            runCatching {
                api.updateSettings(
                    baseUrl = st.prefs.serverUrl,
                    token = st.prefs.serverToken,
                    autoSyncEnabled = autoSyncEnabled,
                    intervalMinutes = intervalMinutes,
                    defaultFormat = defaultFormat,
                    defaultDir = defaultDir,
                )
            }.onSuccess { notify(it) }.onFailure { notify(it.message ?: "Failed to save settings") }
        }
    }

    fun saveManagedPlaylist(
        editId: String?,
        name: String,
        url: String,
        outputDir: String,
        formatChoice: String,
        pruneRemoved: Boolean,
        enabled: Boolean,
    ) {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) {
            notify("Configure server URL first")
            return
        }
        viewModelScope.launch {
            runCatching {
                if (editId.isNullOrBlank()) {
                    api.addManagedPlaylist(
                        st.prefs.serverUrl,
                        st.prefs.serverToken,
                        name,
                        url,
                        outputDir,
                        formatChoice,
                        pruneRemoved,
                        enabled,
                    )
                } else {
                    api.updateManagedPlaylist(
                        baseUrl = st.prefs.serverUrl,
                        token = st.prefs.serverToken,
                        id = editId,
                        name = name,
                        url = url,
                        outputDir = outputDir,
                        formatChoice = formatChoice,
                        pruneRemoved = pruneRemoved,
                        enabled = enabled,
                    )
                }
            }.onSuccess {
                notify(it)
                refreshServerLibrary(silent = true)
            }.onFailure { notify(it.message ?: "Failed to save playlist") }
        }
    }

    fun toggleManagedPlaylistEnabled(playlist: ManagedPlaylist) {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) return
        viewModelScope.launch {
            runCatching {
                api.updateManagedPlaylist(
                    baseUrl = st.prefs.serverUrl,
                    token = st.prefs.serverToken,
                    id = playlist.id,
                    enabled = !playlist.enabled,
                )
            }.onFailure { notify(it.message ?: "Update failed") }
        }
    }

    fun deleteManagedPlaylist(playlist: ManagedPlaylist) {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) return
        viewModelScope.launch {
            runCatching { api.deleteManagedPlaylist(st.prefs.serverUrl, st.prefs.serverToken, playlist.id) }
                .onSuccess {
                    notify(it)
                    refreshServerLibrary(silent = true)
                }
                .onFailure { notify(it.message ?: "Delete failed") }
        }
    }

    fun syncManagedOnServer(playlistId: String? = null, allEnabled: Boolean = false) {
        val st = _uiState.value
        if (st.prefs.serverUrl.isBlank()) return
        viewModelScope.launch {
            runCatching { api.syncManaged(st.prefs.serverUrl, st.prefs.serverToken, playlistId, allEnabled) }
                .onSuccess { notify(it) }
                .onFailure { notify(it.message ?: "Sync failed") }
        }
    }
}
