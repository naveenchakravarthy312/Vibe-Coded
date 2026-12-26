package com.example.ui.viewmodel

import android.app.Application
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.example.data.db.AppDatabase
import com.example.data.model.AuthType
import com.example.data.model.CommandHistoryItem
import com.example.data.model.Snippet
import com.example.data.model.SshHost
import com.example.data.preferences.AppPreferences
import com.example.data.security.CredentialCrypto
import com.example.ssh.SshClientManager
import com.example.ssh.SshConnectionState
import com.example.terminal.TerminalBuffer
import com.example.ui.theme.AppThemeMode
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File

class TerminalViewModel(application: Application) : AndroidViewModel(application) {

    private val db = AppDatabase.getInstance(application)
    private val hostDao = db.sshHostDao()
    private val snippetDao = db.snippetDao()
    private val preferences = AppPreferences(application)

    val terminalBuffer = TerminalBuffer()

    private val sshClient = SshClientManager(
        knownHostsFile = File(application.filesDir, "known_hosts")
    ) { chunk ->
        terminalBuffer.append(chunk)
    }

    private val _uiState = MutableStateFlow(TerminalUiState())
    val uiState: StateFlow<TerminalUiState> = _uiState.asStateFlow()

    private var hasAttemptedAutoConnect = false
    private var loggedConnectingAttempt = false
    private var connectJob: Job? = null
    private var testConnectionJob: Job? = null

    init {
        // Observe SSH connection state and metrics
        viewModelScope.launch {
            sshClient.connectionState.collect { state ->
                _uiState.update { it.copy(connectionState = state) }
                when (state) {
                    is SshConnectionState.Connecting -> {
                        if (!loggedConnectingAttempt) {
                            loggedConnectingAttempt = true
                            terminalBuffer.appendStatusLine("\u001B[33mConnecting to ${state.host.username}@${state.host.host}:${state.host.port}...\u001B[0m")
                        }
                    }
                    is SshConnectionState.Connected -> {
                        loggedConnectingAttempt = false
                        _uiState.update { it.copy(activeHost = state.host) }
                        hostDao.updateLastConnected(state.host.id, System.currentTimeMillis())
                    }
                    is SshConnectionState.Error -> {
                        loggedConnectingAttempt = false
                        terminalBuffer.appendStatusLine("\u001B[31m[Connection error] ${state.message}\u001B[0m")
                    }
                    SshConnectionState.Disconnected -> {
                        loggedConnectingAttempt = false
                    }
                }
            }
        }

        viewModelScope.launch {
            sshClient.metrics.collect { metrics ->
                _uiState.update { it.copy(metrics = metrics) }
            }
        }

        // Observe hosts (decrypting secrets in memory & transparently migrating any legacy plaintext rows)
        viewModelScope.launch {
            hostDao.getAllHostsFlow().collect { hostsList ->
                hostsList.forEach { rawHost ->
                    if (CredentialCrypto.hasPlaintextSecrets(rawHost)) {
                        hostDao.updateHost(CredentialCrypto.encryptHost(rawHost))
                    }
                }
                val decryptedHosts = hostsList.map(CredentialCrypto::decryptHost)
                _uiState.update { it.copy(hosts = decryptedHosts) }

                // Check auto-connect on initial load
                if (!hasAttemptedAutoConnect) {
                    hasAttemptedAutoConnect = true
                    checkAndTriggerAutoConnect(decryptedHosts)
                }
            }
        }

        // Observe snippets
        viewModelScope.launch {
            snippetDao.getAllSnippetsFlow().collect { snippetsList ->
                _uiState.update { it.copy(snippets = snippetsList) }
            }
        }

        // Observe history
        viewModelScope.launch {
            snippetDao.getRecentHistoryFlow().collect { historyList ->
                _uiState.update { it.copy(history = historyList) }
            }
        }

        // Observe user preferences
        viewModelScope.launch {
            preferences.settingsFlow.collect { settings ->
                _uiState.update { it.copy(settings = settings) }
                sshClient.updateKeepAlive(settings.keepAliveSeconds)
            }
        }
    }

    private fun checkAndTriggerAutoConnect(hosts: List<SshHost>) {
        viewModelScope.launch {
            val settings = preferences.settingsFlow.first()
            if (hosts.isEmpty()) {
                // If no desktop host configured, automatically open the Host Edit form
                startEditingHost(null)
            } else if (settings.autoConnectEnabled) {
                val autoHost = hosts.firstOrNull { it.isAutoConnect } ?: hosts.firstOrNull()
                if (autoHost != null) {
                    connectToHost(autoHost)
                }
            }
        }
    }

    fun connectToHost(host: SshHost) {
        connectJob?.cancel()
        loggedConnectingAttempt = false
        _uiState.update { it.copy(activeHost = host, activeSheet = ActiveSheet.NONE) }
        connectJob = viewModelScope.launch {
            val keepAlive = preferences.settingsFlow.first().keepAliveSeconds
            sshClient.connect(host, keepAliveSeconds = keepAlive)
        }
    }

    fun disconnect() {
        connectJob?.cancel()
        connectJob = null
        sshClient.disconnect()
        terminalBuffer.appendStatusLine("\u001B[33m[Disconnected]\u001B[0m")
    }

    fun reconnect() {
        val host = _uiState.value.activeHost ?: _uiState.value.hosts.firstOrNull { it.isAutoConnect } ?: _uiState.value.hosts.firstOrNull()
        if (host != null) {
            connectToHost(host)
        }
    }

    fun onTerminalSizeChanged(cols: Int, rows: Int, widthPx: Int, heightPx: Int) {
        terminalBuffer.setViewportRows(rows)
        sshClient.resizePty(cols, rows, widthPx, heightPx)
    }

    fun toggleLineInput() {
        _uiState.update { it.copy(showLineInput = !it.showLineInput) }
    }

    fun sendDirectInput(text: String) {
        if (text.isEmpty()) return

        val state = _uiState.value
        if (state.ctrlActive && text.length == 1) {
            val ctrlByte = toControlByte(text[0])
            if (ctrlByte != null) {
                sendDirectBytes(byteArrayOf(ctrlByte))
                if (ctrlByte == 0x0C.toByte()) {
                    terminalBuffer.clear()
                }
                return
            }
        }

        if (state.connectionState !is SshConnectionState.Connected) {
            if (text == "\r" || text == "\n") {
                terminalBuffer.appendStatusLine("\u001B[33m[Not connected — tap Reconnect or select a host]\u001B[0m")
            }
            if (state.ctrlActive) {
                _uiState.update { it.copy(ctrlActive = false) }
            }
            return
        }

        val ptyText = text.replace("\r\n", "\r").replace("\n", "\r")
        sshClient.sendInput(ptyText)
        if (state.ctrlActive) {
            _uiState.update { it.copy(ctrlActive = false) }
        }
    }

    fun sendDirectBytes(bytes: ByteArray) {
        if (bytes.isEmpty()) return

        val state = _uiState.value
        if (state.connectionState !is SshConnectionState.Connected) {
            if (bytes.size == 1 && bytes[0] == 0x0D.toByte()) {
                terminalBuffer.appendStatusLine("\u001B[33m[Not connected — tap Reconnect or select a host]\u001B[0m")
            }
            if (state.ctrlActive) {
                _uiState.update { it.copy(ctrlActive = false) }
            }
            return
        }

        sshClient.sendRawBytes(bytes)
        if (state.ctrlActive) {
            _uiState.update { it.copy(ctrlActive = false) }
        }
    }

    fun onCommandInputChanged(newInput: String) {
        val state = _uiState.value
        if (state.ctrlActive && newInput.length == state.commandInput.length + 1 && newInput.startsWith(state.commandInput)) {
            val typedChar = newInput.last()
            val ctrlByte = toControlByte(typedChar)
            if (ctrlByte != null) {
                sshClient.sendRawBytes(byteArrayOf(ctrlByte))
                if (ctrlByte == 0x0C.toByte()) {
                    terminalBuffer.clear()
                }
                _uiState.update { it.copy(ctrlActive = false) }
                return
            }
        }
        _uiState.update { it.copy(commandInput = newInput) }
    }

    fun sendCurrentCommand() {
        val state = _uiState.value
        val command = state.commandInput
        if (state.ctrlActive && command.length == 1) {
            val ctrlByte = toControlByte(command[0])
            if (ctrlByte != null) {
                sshClient.sendRawBytes(byteArrayOf(ctrlByte))
                if (ctrlByte == 0x0C.toByte()) {
                    terminalBuffer.clear()
                }
                _uiState.update {
                    it.copy(
                        commandInput = "",
                        historyIndex = -1,
                        ctrlActive = false
                    )
                }
                return
            }
        }

        if (command.isNotBlank()) {
            viewModelScope.launch {
                snippetDao.insertHistoryItem(CommandHistoryItem(command = command))
            }
        }

        if (state.connectionState !is SshConnectionState.Connected) {
            if (command.trim() == "clear") {
                terminalBuffer.clear()
            } else {
                terminalBuffer.appendStatusLine("\u001B[33m[Not connected — tap Reconnect or select a host]\u001B[0m")
            }
        } else {
            sshClient.sendInput(command + "\n")
        }

        _uiState.update {
            it.copy(
                commandInput = "",
                historyIndex = -1,
                ctrlActive = false
            )
        }
    }

    fun sendQuickCommand(command: String) {
        if (_uiState.value.connectionState !is SshConnectionState.Connected) {
            terminalBuffer.appendStatusLine("\u001B[33m[Not connected] Tap Reconnect or select a host.\u001B[0m")
            _uiState.update { it.copy(activeSheet = ActiveSheet.NONE) }
            return
        }
        viewModelScope.launch {
            snippetDao.insertHistoryItem(CommandHistoryItem(command = command))
        }
        terminalBuffer.append("\u001B[36m> $command\u001B[0m\n")
        sshClient.sendInput(command + "\n")
        _uiState.update { it.copy(activeSheet = ActiveSheet.NONE) }
    }

    fun sendControlKey(keyName: String) {
        when (keyName.uppercase()) {
            "CTRL" -> {
                _uiState.update { it.copy(ctrlActive = !it.ctrlActive) }
            }
            "ESC" -> {
                sshClient.sendRawBytes(byteArrayOf(0x1B))
            }
            "TAB" -> {
                sshClient.sendRawBytes(byteArrayOf(0x09))
            }
            "UP" -> {
                // Only cycle local input history when Line Input composer is open and active;
                // otherwise forward ANSI Up directly to the remote PTY (Zsh/Fish/Bash history, fzf, vim, htop).
                val state = _uiState.value
                val history = state.history
                if (state.showLineInput && history.isNotEmpty() && (state.historyIndex >= 0 || state.commandInput.isNotEmpty())) {
                    val nextIndex = (state.historyIndex + 1).coerceAtMost(history.size - 1)
                    _uiState.update {
                        it.copy(
                            historyIndex = nextIndex,
                            commandInput = history[nextIndex].command
                        )
                    }
                } else {
                    sshClient.sendRawBytes(byteArrayOf(0x1B, 0x5B, 0x41)) // ANSI Up
                }
            }
            "DOWN" -> {
                val state = _uiState.value
                val history = state.history
                val currentIndex = state.historyIndex
                if (state.showLineInput && currentIndex > 0) {
                    val nextIndex = currentIndex - 1
                    _uiState.update {
                        it.copy(
                            historyIndex = nextIndex,
                            commandInput = history[nextIndex].command
                        )
                    }
                } else if (state.showLineInput && currentIndex == 0) {
                    _uiState.update {
                        it.copy(
                            historyIndex = -1,
                            commandInput = ""
                        )
                    }
                } else {
                    sshClient.sendRawBytes(byteArrayOf(0x1B, 0x5B, 0x42)) // ANSI Down
                }
            }
            "LEFT" -> {
                sshClient.sendRawBytes(byteArrayOf(0x1B, 0x5B, 0x44))
            }
            "RIGHT" -> {
                sshClient.sendRawBytes(byteArrayOf(0x1B, 0x5B, 0x43))
            }
            "CTRL+C" -> {
                sshClient.sendRawBytes(byteArrayOf(0x03))
                _uiState.update { it.copy(ctrlActive = false) }
            }
            "CTRL+D" -> {
                sshClient.sendRawBytes(byteArrayOf(0x04))
                _uiState.update { it.copy(ctrlActive = false) }
            }
            "CTRL+Z" -> {
                sshClient.sendRawBytes(byteArrayOf(0x1A))
                _uiState.update { it.copy(ctrlActive = false) }
            }
            "CTRL+L" -> {
                sshClient.sendRawBytes(byteArrayOf(0x0C))
                terminalBuffer.clear()
                _uiState.update { it.copy(ctrlActive = false) }
            }
            else -> {
                if (_uiState.value.ctrlActive && keyName.length == 1) {
                    val ctrlByte = toControlByte(keyName[0])
                    if (ctrlByte != null) {
                        sshClient.sendRawBytes(byteArrayOf(ctrlByte))
                        _uiState.update { it.copy(ctrlActive = false) }
                        return
                    }
                }
                // Direct character injection
                sshClient.sendInput(keyName)
            }
        }
    }

    fun clearTerminal() {
        terminalBuffer.clear()
    }

    // Sheet Navigation
    fun openSheet(sheet: ActiveSheet) {
        _uiState.update { it.copy(activeSheet = sheet) }
    }

    fun closeSheet() {
        testConnectionJob?.cancel()
        testConnectionJob = null
        _uiState.update {
            it.copy(
                activeSheet = ActiveSheet.NONE,
                editingHost = null,
                testConnectionResult = null,
                isTestingConnection = false
            )
        }
    }

    // Host Management
    fun startEditingHost(host: SshHost?) {
        testConnectionJob?.cancel()
        testConnectionJob = null
        _uiState.update {
            it.copy(
                editingHost = host ?: SshHost(
                    name = "Desktop",
                    host = "",
                    port = 22,
                    username = "",
                    authType = AuthType.PASSWORD,
                    isAutoConnect = true
                ),
                activeSheet = ActiveSheet.HOST_EDIT,
                testConnectionResult = null,
                isTestingConnection = false
            )
        }
    }

    fun saveHost(host: SshHost) {
        testConnectionJob?.cancel()
        testConnectionJob = null
        viewModelScope.launch {
            val plainHost = CredentialCrypto.decryptHost(host)
            val savedId = hostDao.saveHostWithAutoConnect(CredentialCrypto.encryptHost(plainHost))
            val updatedHost = plainHost.copy(id = savedId)
            _uiState.update {
                it.copy(
                    activeSheet = ActiveSheet.NONE,
                    editingHost = null,
                    testConnectionResult = null,
                    isTestingConnection = false,
                    activeHost = updatedHost
                )
            }
            connectToHost(updatedHost)
        }
    }

    fun deleteHost(host: SshHost) {
        viewModelScope.launch {
            if (_uiState.value.activeHost?.id == host.id) {
                disconnect()
                _uiState.update { it.copy(activeHost = null) }
            }
            hostDao.deleteHost(host)
        }
    }

    fun toggleAutoConnectHost(host: SshHost) {
        viewModelScope.launch {
            val newStatus = !host.isAutoConnect
            val updated = host.copy(isAutoConnect = newStatus)
            hostDao.saveHostWithAutoConnect(CredentialCrypto.encryptHost(updated))
        }
    }

    fun clearKnownHosts(host: String? = null) {
        viewModelScope.launch(Dispatchers.IO) {
            sshClient.clearKnownHosts(host)
        }
    }

    fun resetTrustedHostKeyAndReconnect(host: SshHost) {
        viewModelScope.launch {
            withContext(Dispatchers.IO) {
                sshClient.clearKnownHosts(host.host)
            }
            terminalBuffer.appendStatusLine("\u001B[33m[Reset trusted host key for ${host.host}]\u001B[0m")
            connectToHost(host)
        }
    }

    fun resetTrustedHostKeyForEdit(hostAddress: String) {
        if (hostAddress.isBlank()) return
        viewModelScope.launch {
            withContext(Dispatchers.IO) {
                sshClient.clearKnownHosts(hostAddress)
            }
            _uiState.update {
                it.copy(
                    testConnectionResult = Result.success("Trusted host key cleared for $hostAddress. Tap Test to verify.")
                )
            }
        }
    }

    fun testConnection(host: SshHost) {
        testConnectionJob?.cancel()
        val expectedHostId = host.id
        testConnectionJob = viewModelScope.launch {
            _uiState.update { it.copy(isTestingConnection = true, testConnectionResult = null) }
            val result = sshClient.testConnection(host)
            _uiState.update { state ->
                if (state.activeSheet == ActiveSheet.HOST_EDIT && state.editingHost?.id == expectedHostId) {
                    state.copy(
                        isTestingConnection = false,
                        testConnectionResult = result
                    )
                } else {
                    state.copy(isTestingConnection = false)
                }
            }
        }
    }

    // Snippet Management
    fun saveSnippet(title: String, command: String, category: String) {
        viewModelScope.launch {
            snippetDao.insertSnippet(
                Snippet(title = title, command = command, category = category)
            )
        }
    }

    fun deleteSnippet(snippet: Snippet) {
        viewModelScope.launch {
            snippetDao.deleteSnippet(snippet)
        }
    }

    // Settings
    fun setThemeMode(mode: AppThemeMode) {
        viewModelScope.launch { preferences.setThemeMode(mode) }
    }

    fun setDynamicColor(enabled: Boolean) {
        viewModelScope.launch { preferences.setDynamicColor(enabled) }
    }

    fun setFontSize(sizeSp: Int) {
        viewModelScope.launch { preferences.setFontSize(sizeSp) }
    }

    fun setAutoConnectEnabled(enabled: Boolean) {
        viewModelScope.launch { preferences.setAutoConnectEnabled(enabled) }
    }

    fun setKeepAlive(seconds: Int) {
        viewModelScope.launch { preferences.setKeepAliveSeconds(seconds) }
    }

    fun setHapticEnabled(enabled: Boolean) {
        viewModelScope.launch { preferences.setHapticEnabled(enabled) }
    }

    fun setAutoScroll(enabled: Boolean) {
        viewModelScope.launch { preferences.setAutoScroll(enabled) }
    }

    fun toggleAmoled() {
        val current = _uiState.value.settings.themeMode
        val next = if (current == AppThemeMode.AMOLED) AppThemeMode.DARK else AppThemeMode.AMOLED
        setThemeMode(next)
    }

    fun getExportText(): String = terminalBuffer.getPlainText()

    override fun onCleared() {
        super.onCleared()
        sshClient.shutdown()
    }

    companion object {
        internal fun toControlByte(char: Char): Byte? {
            val upper = char.uppercaseChar()
            return when {
                upper in '@'..'_' -> (upper.code - 64).toByte()
                char == ' ' -> 0x00.toByte()
                char == '?' -> 0x7F.toByte()
                else -> null
            }
        }
    }
}
