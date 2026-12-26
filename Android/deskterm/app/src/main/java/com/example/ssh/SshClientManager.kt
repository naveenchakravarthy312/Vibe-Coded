package com.example.ssh

import com.example.data.model.AuthType
import com.example.data.model.SshHost
import com.example.data.security.CredentialCrypto
import com.jcraft.jsch.ChannelShell
import com.jcraft.jsch.HostKeyRepository
import com.jcraft.jsch.JSch
import com.jcraft.jsch.Session
import com.jcraft.jsch.UserInfo
import kotlinx.coroutines.*
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import java.io.File
import java.io.InputStream
import java.io.OutputStream
import java.util.Properties
import java.util.concurrent.atomic.AtomicLong

class SshClientManager(
    private val knownHostsFile: File = File(System.getProperty("java.io.tmpdir"), "deskterm_known_hosts"),
    private val onOutputReceived: (String) -> Unit
) {
    private val _connectionState = MutableStateFlow<SshConnectionState>(SshConnectionState.Disconnected)
    val connectionState: StateFlow<SshConnectionState> = _connectionState.asStateFlow()

    private val _metrics = MutableStateFlow(ConnectionMetrics())
    val metrics: StateFlow<ConnectionMetrics> = _metrics.asStateFlow()

    private val connectionMutex = Mutex()
    private val writeMutex = Mutex()
    private val knownHostsLock = Any()
    private val connectionGeneration = AtomicLong(0L)

    @Volatile private var activeSession: Session? = null
    @Volatile private var activeChannel: ChannelShell? = null
    @Volatile private var outputStream: OutputStream? = null
    private var readJob: Job? = null
    private val managerScope = CoroutineScope(Dispatchers.IO + SupervisorJob())

    @Volatile private var ptyCols: Int = 80
    @Volatile private var ptyRows: Int = 24
    @Volatile private var ptyWidthPx: Int = 640
    @Volatile private var ptyHeightPx: Int = 480

    private class TofuUserInfo(
        private val host: SshHost,
        private val hadExistingHostKey: Boolean
    ) : UserInfo {
        @Volatile
        var hostKeyMismatchDetected: Boolean = false
            private set

        override fun getPassphrase(): String? = host.passphrase.takeIf { it.isNotEmpty() }

        override fun getPassword(): String? = host.password.takeIf { it.isNotEmpty() }

        override fun promptPassword(message: String?): Boolean =
            host.authType == AuthType.PASSWORD && host.password.isNotEmpty()

        override fun promptPassphrase(message: String?): Boolean =
            host.passphrase.isNotEmpty()

        override fun promptYesNo(message: String?): Boolean {
            val msg = message.orEmpty()
            if (hadExistingHostKey ||
                msg.contains("IDENTIFICATION HAS CHANGED", ignoreCase = true) ||
                msg.contains("delete the old key", ignoreCase = true)
            ) {
                hostKeyMismatchDetected = true
                return false
            }
            return true
        }

        override fun showMessage(message: String?) {
            if (message?.contains("IDENTIFICATION HAS CHANGED", ignoreCase = true) == true) {
                hostKeyMismatchDetected = true
            }
        }
    }

    private class CountingInputStream(private val delegate: InputStream) : InputStream() {
        private val pendingBytes = AtomicLong(0L)

        fun drainBytesRead(): Long = pendingBytes.getAndSet(0L)

        override fun read(): Int {
            val b = delegate.read()
            if (b != -1) pendingBytes.incrementAndGet()
            return b
        }

        override fun read(b: ByteArray, off: Int, len: Int): Int {
            val n = delegate.read(b, off, len)
            if (n > 0) pendingBytes.addAndGet(n.toLong())
            return n
        }

        override fun available(): Int = delegate.available()

        override fun close() = delegate.close()
    }

    private fun prepareTofuSession(jsch: JSch, host: SshHost): Pair<Session, TofuUserInfo> {
        val hadExistingKey = synchronized(knownHostsLock) {
            knownHostsFile.parentFile?.mkdirs()
            if (!knownHostsFile.exists()) {
                knownHostsFile.createNewFile()
            }
            jsch.setKnownHosts(knownHostsFile.absolutePath)
            hasRecordedHostKey(jsch.hostKeyRepository, host.host, host.port)
        }

        val session = jsch.getSession(host.username, host.host, host.port)
        if (host.authType == AuthType.PASSWORD && host.password.isNotBlank()) {
            session.setPassword(host.password)
        }

        val tofuUserInfo = TofuUserInfo(host = host, hadExistingHostKey = hadExistingKey)
        session.userInfo = tofuUserInfo

        val config = Properties().apply {
            put("StrictHostKeyChecking", "ask")
            put("HashKnownHosts", "no")
            put(
                "PreferredAuthentications",
                if (host.authType == AuthType.PASSWORD) "password,keyboard-interactive" else "publickey,password"
            )
        }
        session.setConfig(config)
        return session to tofuUserInfo
    }

    private fun hasRecordedHostKey(repo: HostKeyRepository?, host: String, port: Int): Boolean {
        if (repo == null) return false
        val trimmed = host.trim()
        val formatted = if (port != 22 && !trimmed.startsWith("[")) "[$trimmed]:$port" else trimmed
        return !repo.getHostKey(formatted, null).isNullOrEmpty()
    }

    fun clearKnownHosts(host: String? = null) {
        synchronized(knownHostsLock) {
            try {
                if (!knownHostsFile.exists()) return
                if (host.isNullOrBlank()) {
                    knownHostsFile.writeText("")
                    return
                }
                val jsch = JSch()
                jsch.setKnownHosts(knownHostsFile.absolutePath)
                val repo = jsch.hostKeyRepository ?: return
                val trimmed = host.trim()
                repo.remove(trimmed, null)
                repo.hostKey?.toList()?.forEach { hk ->
                    val recorded = hk.host ?: return@forEach
                    if (recorded.equals(trimmed, ignoreCase = true) ||
                        recorded.startsWith("[$trimmed]:", ignoreCase = true)
                    ) {
                        repo.remove(recorded, hk.type)
                    }
                }
            } catch (_: Exception) {}
        }
    }

    suspend fun connect(host: SshHost, keepAliveSeconds: Int = 30) = withContext(Dispatchers.IO) {
        connectionMutex.withLock {
            val generation = connectionGeneration.incrementAndGet()
            disconnectInternal()

            val resolvedHost = CredentialCrypto.decryptHost(host)

            if (resolvedHost.port !in 1..65535) {
                _connectionState.value = SshConnectionState.Error(
                    message = "Invalid port ${resolvedHost.port}. Port must be between 1 and 65535.",
                    canRetry = false,
                    host = resolvedHost
                )
                return@withLock
            }

            _connectionState.value = SshConnectionState.Connecting(
                resolvedHost,
                "Resolving host ${resolvedHost.host}:${resolvedHost.port}..."
            )
            _metrics.value = ConnectionMetrics()

            var tofuUserInfo: TofuUserInfo? = null
            try {
                val jsch = JSch()

                if (resolvedHost.authType == AuthType.PRIVATE_KEY && resolvedHost.privateKey.isNotBlank()) {
                    _connectionState.value = SshConnectionState.Connecting(resolvedHost, "Loading SSH private key...")
                    val keyBytes = resolvedHost.privateKey.trim().toByteArray(Charsets.UTF_8)
                    val passBytes = if (resolvedHost.passphrase.isNotBlank()) {
                        resolvedHost.passphrase.toByteArray(Charsets.UTF_8)
                    } else null
                    jsch.addIdentity("key_${resolvedHost.id}", keyBytes, null, passBytes)
                }

                _connectionState.value = SshConnectionState.Connecting(
                    resolvedHost,
                    "Connecting to ${resolvedHost.username}@${resolvedHost.host}..."
                )
                val (session, userInfo) = prepareTofuSession(jsch, resolvedHost)
                tofuUserInfo = userInfo
                activeSession = session

                session.timeout = 15000
                if (keepAliveSeconds > 0) {
                    session.serverAliveInterval = keepAliveSeconds * 1000
                    session.serverAliveCountMax = 3
                }

                val startTime = System.currentTimeMillis()
                session.connect(15000)
                val handshakePing = System.currentTimeMillis() - startTime

                _connectionState.value = SshConnectionState.Connecting(
                    resolvedHost,
                    "Opening terminal shell (xterm-256color)..."
                )
                val channel = session.openChannel("shell") as ChannelShell
                activeChannel = channel
                channel.setPtyType("xterm-256color")
                channel.setPtySize(ptyCols, ptyRows, ptyWidthPx, ptyHeightPx)

                val inStream = channel.inputStream
                val outStream = channel.outputStream
                outputStream = outStream

                channel.connect(8000)

                _metrics.update { it.copy(pingMs = handshakePing) }
                _connectionState.value = SshConnectionState.Connected(resolvedHost, System.currentTimeMillis())

                startReader(inStream, channel, generation)
            } catch (e: CancellationException) {
                disconnectInternal()
                throw e
            } catch (e: Exception) {
                val rawMsg = e.message ?: "Failed to connect to ${resolvedHost.host}"
                val isMitmMismatch = tofuUserInfo?.hostKeyMismatchDetected == true || isHostKeyMismatchError(rawMsg)
                _connectionState.value = SshConnectionState.Error(
                    message = if (isMitmMismatch) {
                        buildHostKeyMismatchMessage(resolvedHost)
                    } else {
                        formatErrorMessage(rawMsg)
                    },
                    canRetry = !isMitmMismatch,
                    host = resolvedHost,
                    isHostKeyMismatch = isMitmMismatch
                )
                disconnectInternal()
            }
        }
    }

    fun updateKeepAlive(keepAliveSeconds: Int) {
        managerScope.launch {
            try {
                activeSession?.let { session ->
                    if (session.isConnected) {
                        session.serverAliveInterval = if (keepAliveSeconds > 0) keepAliveSeconds * 1000 else 0
                        session.serverAliveCountMax = 3
                    }
                }
            } catch (_: Exception) {}
        }
    }

    fun resizePty(cols: Int, rows: Int, widthPx: Int, heightPx: Int) {
        val safeCols = cols.coerceIn(20, 300)
        val safeRows = rows.coerceIn(8, 200)
        val safeW = widthPx.coerceAtLeast(1)
        val safeH = heightPx.coerceAtLeast(1)
        if (safeCols == ptyCols && safeRows == ptyRows) return

        ptyCols = safeCols
        ptyRows = safeRows
        ptyWidthPx = safeW
        ptyHeightPx = safeH

        managerScope.launch {
            try {
                activeChannel?.let { channel ->
                    if (channel.isConnected) {
                        channel.setPtySize(safeCols, safeRows, safeW, safeH)
                    }
                }
            } catch (_: Exception) {}
        }
    }

    private fun startReader(inputStream: InputStream, channel: ChannelShell, generation: Long) {
        readJob?.cancel()
        readJob = managerScope.launch {
            val countingStream = CountingInputStream(inputStream)
            val reader = countingStream.reader(Charsets.UTF_8)
            val buffer = CharArray(4096)
            try {
                while (isActive && channel.isConnected && connectionGeneration.get() == generation) {
                    val count = reader.read(buffer)
                    if (count > 0) {
                        val rawBytes = countingStream.drainBytesRead()
                        val text = String(buffer, 0, count)
                        onOutputReceived(text)
                        if (rawBytes > 0L) {
                            _metrics.update { it.copy(bytesReceived = it.bytesReceived + rawBytes) }
                        }
                    } else if (count == -1) {
                        break
                    }
                }
            } catch (e: Exception) {
                if (isActive && connectionGeneration.get() == generation) {
                    onOutputReceived("\n[Connection closed: ${e.message ?: "Stream end"}]\n")
                }
            } finally {
                val remainingBytes = countingStream.drainBytesRead()
                if (remainingBytes > 0L) {
                    _metrics.update { it.copy(bytesReceived = it.bytesReceived + remainingBytes) }
                }
                withContext(NonCancellable) {
                    if (connectionGeneration.get() == generation && _connectionState.value is SshConnectionState.Connected) {
                        _connectionState.value = SshConnectionState.Disconnected
                    }
                }
            }
        }
    }

    fun sendInput(input: String) {
        sendRawBytes(input.toByteArray(Charsets.UTF_8))
    }

    fun sendRawBytes(bytes: ByteArray) {
        managerScope.launch {
            writeMutex.withLock {
                try {
                    outputStream?.let { stream ->
                        stream.write(bytes)
                        stream.flush()
                        _metrics.update { it.copy(bytesSent = it.bytesSent + bytes.size) }
                    }
                } catch (e: Exception) {
                    onOutputReceived("\n[Error writing to terminal: ${e.message}]\n")
                }
            }
        }
    }

    suspend fun testConnection(host: SshHost): Result<String> = withContext(Dispatchers.IO) {
        val resolvedHost = CredentialCrypto.decryptHost(host)
        if (resolvedHost.port !in 1..65535) {
            return@withContext Result.failure(
                IllegalArgumentException("Invalid port ${resolvedHost.port}. Port must be between 1 and 65535.")
            )
        }
        var testSession: Session? = null
        var tofuUserInfo: TofuUserInfo? = null
        try {
            val jsch = JSch()
            if (resolvedHost.authType == AuthType.PRIVATE_KEY && resolvedHost.privateKey.isNotBlank()) {
                val keyBytes = resolvedHost.privateKey.trim().toByteArray(Charsets.UTF_8)
                val passBytes = if (resolvedHost.passphrase.isNotBlank()) {
                    resolvedHost.passphrase.toByteArray(Charsets.UTF_8)
                } else null
                jsch.addIdentity("test_key_${System.currentTimeMillis()}", keyBytes, null, passBytes)
            }

            val (session, userInfo) = prepareTofuSession(jsch, resolvedHost)
            testSession = session
            tofuUserInfo = userInfo
            session.timeout = 8000

            val startTime = System.currentTimeMillis()
            session.connect(8000)
            val duration = System.currentTimeMillis() - startTime
            val serverVersion = session.serverVersion ?: "SSH-2.0"

            Result.success("Success! Handshake in ${duration}ms. Server banner: $serverVersion")
        } catch (e: CancellationException) {
            throw e
        } catch (e: Exception) {
            val rawMsg = e.message ?: "Authentication or network failure"
            val formatted = if (tofuUserInfo?.hostKeyMismatchDetected == true || isHostKeyMismatchError(rawMsg)) {
                buildHostKeyMismatchMessage(resolvedHost)
            } else {
                formatErrorMessage(rawMsg)
            }
            Result.failure(Exception(formatted))
        } finally {
            runCatching {
                testSession?.disconnect()
            }
        }
    }

    fun disconnect() {
        managerScope.launch {
            connectionMutex.withLock {
                connectionGeneration.incrementAndGet()
                disconnectInternal()
                _connectionState.value = SshConnectionState.Disconnected
            }
        }
    }

    fun shutdown() {
        connectionGeneration.incrementAndGet()
        managerScope.cancel()
        CoroutineScope(Dispatchers.IO).launch {
            disconnectInternal()
        }
    }

    private fun disconnectInternal() {
        val job = readJob
        val out = outputStream
        val channel = activeChannel
        val session = activeSession
        try {
            runCatching { job?.cancel() }
            runCatching { out?.close() }
            runCatching { channel?.disconnect() }
            runCatching { session?.disconnect() }
        } finally {
            readJob = null
            outputStream = null
            activeChannel = null
            activeSession = null
        }
    }

    private fun isHostKeyMismatchError(raw: String): Boolean {
        return raw.contains("HostKey has been changed", ignoreCase = true) ||
            raw.contains("reject HostKey", ignoreCase = true) ||
            raw.contains("IDENTIFICATION HAS CHANGED", ignoreCase = true)
    }

    private fun buildHostKeyMismatchMessage(host: SshHost): String {
        return "HOST KEY VERIFICATION FAILED for ${host.host}:${host.port} — " +
            "remote SSH host key changed (possible MITM attack or server reinstall). " +
            "Connection rejected to protect your credentials."
    }

    private fun formatErrorMessage(raw: String): String {
        return when {
            isHostKeyMismatchError(raw) ->
                "HOST KEY VERIFICATION FAILED: Remote SSH host key changed (possible MITM attack)."
            raw.contains("Auth fail", ignoreCase = true) ->
                "Authentication failed: Invalid username, password, or SSH key."
            raw.contains("timeout", ignoreCase = true) || raw.contains("timed out", ignoreCase = true) ->
                "Connection timed out: Check that the host IP/domain and port are accessible and not blocked by a firewall."
            raw.contains("UnknownHostException", ignoreCase = true) ->
                "Unknown host: Cannot resolve hostname. Check the host address or DNS."
            raw.contains("No route to host", ignoreCase = true) ||
                raw.contains("Network is unreachable", ignoreCase = true) ||
                raw.contains("EHOSTUNREACH", ignoreCase = true) ||
                raw.contains("ENETUNREACH", ignoreCase = true) ->
                "Host unreachable ($raw): Ensure device is on the same local network or VPN."
            raw.contains("Connection refused", ignoreCase = true) ->
                "Connection refused: Ensure SSH service (sshd) is running on the target desktop."
            else -> raw
        }
    }
}
