package com.example.data.sync

import android.os.Build
import com.example.data.model.Rally
import com.example.data.model.RallyPresets
import com.example.data.model.StagePreset
import com.example.data.model.TimeFormatter
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import org.json.JSONObject
import java.io.BufferedInputStream
import java.io.ByteArrayOutputStream
import java.net.DatagramPacket
import java.net.DatagramSocket
import java.net.Inet4Address
import java.net.InetAddress
import java.net.InetSocketAddress
import java.net.NetworkInterface
import java.net.ServerSocket
import java.net.Socket
import java.net.SocketException
import java.net.SocketTimeoutException
import java.text.Normalizer
import java.util.Locale
import java.util.concurrent.atomic.AtomicBoolean

data class StageTimePayload(
    val rallyId: String?,
    val rallyName: String?,
    val stageName: String?,
    val stageDistanceKm: Double?,
    val timeMillis: Long,
    val weather: String?,
    val camera: String?,
    val carName: String?,
    val carClass: String?,
    val transmission: String?,
    val notes: String?,
    val dedupeKey: String?,
    val source: String = "pc-auto-sync"
) {
    companion object {
        fun fromJson(jsonStr: String): StageTimePayload {
            val obj = JSONObject(jsonStr)
            val timeMs = parseTimeMillis(obj)
            require(timeMs > 0L) { "Missing or invalid timeMillis (must be > 0)" }

            fun optNonBlank(key: String): String? =
                obj.optString(key, "").trim().takeIf { it.isNotEmpty() }

            val dist = if (obj.has("stageDistanceKm") && !obj.isNull("stageDistanceKm")) {
                obj.optDouble("stageDistanceKm", 0.0).takeIf { it > 0.0 }
            } else {
                null
            }

            return StageTimePayload(
                rallyId = optNonBlank("rallyId"),
                rallyName = optNonBlank("rallyName"),
                stageName = optNonBlank("stageName"),
                stageDistanceKm = dist,
                timeMillis = timeMs,
                weather = optNonBlank("weather"),
                camera = optNonBlank("camera"),
                carName = optNonBlank("carName"),
                carClass = optNonBlank("carClass"),
                transmission = optNonBlank("transmission"),
                notes = optNonBlank("notes"),
                dedupeKey = optNonBlank("dedupeKey"),
                source = optNonBlank("source") ?: "pc-auto-sync"
            )
        }

        private fun parseTimeMillis(obj: JSONObject): Long {
            val rawMs = obj.optLong("timeMillis", -1L)
            if (rawMs > 0L) return rawMs
            val formatted = obj.optString("formattedTime", "").trim()
            if (formatted.isNotEmpty()) {
                val match = Regex("""^(\d{1,2}):(\d{2})[.:,](\d{1,3})$""").find(formatted)
                if (match != null) {
                    val m = match.groupValues[1].toIntOrNull() ?: 0
                    val s = match.groupValues[2].toIntOrNull() ?: 0
                    val msRaw = match.groupValues[3].padEnd(3, '0').take(3).toIntOrNull() ?: 0
                    return TimeFormatter.parseToMillis(m, s, msRaw)
                }
            }
            return -1L
        }
    }
}

data class SyncHandleResult(
    val status: String, // "saved" | "duplicate" | "error"
    val recordId: Long = 0L,
    val rallyName: String = "",
    val stageName: String = "",
    val formattedTime: String = "",
    val isPersonalBest: Boolean = false,
    val message: String = ""
)

object StagePresetMatcher {
    private val combiningMarks = Regex("\\p{InCombiningDiacriticalMarks}+")
    private val nonAlnum = Regex("[^a-z0-9]+")

    fun normalize(value: String): String {
        val decomposed = Normalizer.normalize(value, Normalizer.Form.NFD)
        val stripped = combiningMarks.replace(decomposed, "")
        return nonAlnum.replace(stripped.lowercase(Locale.US), " ").trim()
    }

    private fun containsWholePhrase(haystack: String, needle: String): Boolean {
        if (needle.isEmpty()) return false
        return " $haystack ".contains(" $needle ")
    }

    fun matchStage(
        rallyId: String?,
        rallyName: String?,
        stageName: String?
    ): Pair<Rally, StagePreset>? {
        val rallies = RallyPresets.RALLIES
        val targetRally = findRally(rallyId, rallyName)

        if (!stageName.isNullOrBlank()) {
            val normStage = normalize(stageName)
            if (normStage.isNotEmpty()) {
                val searchPool = if (targetRally != null) listOf(targetRally) else rallies

                // 1. Exact normalized match (handles legitimate short stage names like "Bot" or "Knon")
                for (rally in searchPool) {
                    for (stage in rally.stages) {
                        if (normalize(stage.name) == normStage) {
                            return rally to stage
                        }
                    }
                }
                // 2. Guarded containment match: reject short OCR fragments (< 4 chars) that cause false hits
                for (pool in listOf(searchPool, rallies)) {
                    for (rally in pool) {
                        for (stage in rally.stages) {
                            val candidate = normalize(stage.name)
                            val stageInCandidate = normStage.length >= 4 && (
                                containsWholePhrase(candidate, normStage) ||
                                    candidate.startsWith(normStage) ||
                                    normStage.length >= 5 && candidate.contains(normStage)
                            )
                            val candidateInStage = if (candidate.length >= 4) {
                                containsWholePhrase(normStage, candidate) || normStage.contains(candidate)
                            } else {
                                candidate.length >= 3 && containsWholePhrase(normStage, candidate)
                            }
                            if (stageInCandidate || candidateInStage) {
                                return rally to stage
                            }
                        }
                    }
                }
            }
        }

        if (targetRally != null) {
            return targetRally to targetRally.stages.first()
        }
        return null
    }

    fun findRally(rallyId: String?, rallyName: String?): Rally? {
        if (!rallyId.isNullOrBlank()) {
            RallyPresets.RALLIES.firstOrNull { it.id.equals(rallyId, ignoreCase = true) }
                ?.let { return it }
        }
        if (!rallyName.isNullOrBlank()) {
            val norm = normalize(rallyName)
            if (norm.isNotEmpty()) {
                RallyPresets.RALLIES.firstOrNull {
                    val rNorm = normalize(it.name)
                    val cNorm = normalize(it.country)
                    rNorm == norm || cNorm == norm ||
                        (norm.length >= 3 && (rNorm.contains(norm) || norm.contains(rNorm) || norm.contains(cNorm)))
                }?.let { return it }
            }
        }
        return null
    }

    fun resolveCarClass(carName: String?, explicitClass: String?): String? {
        if (!explicitClass.isNullOrBlank()) return explicitClass
        if (carName.isNullOrBlank()) return null
        val normCar = normalize(carName)
        for ((cls, cars) in RallyPresets.CAR_CLASSES) {
            if (cars.any { normalize(it) == normCar || normalize(it).contains(normCar) || normCar.contains(normalize(it)) }) {
                return cls
            }
        }
        return null
    }
}

object NetworkAddressHelper {
    fun getLocalIpv4Addresses(): List<String> {
        val addresses = mutableListOf<String>()
        try {
            val interfaces = NetworkInterface.getNetworkInterfaces() ?: return emptyList()
            while (interfaces.hasMoreElements()) {
                val iface = interfaces.nextElement()
                if (!iface.isUp || iface.isLoopback || iface.isVirtual) continue
                val addrs = iface.inetAddresses
                while (addrs.hasMoreElements()) {
                    val addr = addrs.nextElement()
                    if (addr is Inet4Address && !addr.isLoopbackAddress && !addr.isLinkLocalAddress) {
                        val host = addr.hostAddress ?: continue
                        if (host !in addresses) {
                            addresses.add(host)
                        }
                    }
                }
            }
        } catch (_: Exception) {
            return emptyList()
        }
        return addresses.sortedBy { ip ->
            when {
                ip.startsWith("192.168.") -> 0
                ip.startsWith("10.") -> 1
                ip.startsWith("172.") -> 2
                else -> 3
            }
        }
    }
}

/**
 * Lightweight zero-dependency local LAN HTTP + UDP discovery server so the PC Rally Sync
 * companion can auto-discover the phone on Wi-Fi and push WRC 7 stage results directly.
 */
class LanSyncServer(
    private val requestedHttpPort: Int = DEFAULT_HTTP_PORT,
    private val discoveryPort: Int = DEFAULT_DISCOVERY_PORT,
    private val appVersion: String = "1.2.0",
    private val deviceNameProvider: () -> String = { "${Build.MANUFACTURER} ${Build.MODEL}".trim() },
    private val healthInfoProvider: () -> JSONObject,
    private val recordsJsonProvider: () -> String,
    private val onStageTimeReceived: suspend (StageTimePayload) -> SyncHandleResult,
    private val onServerStateChanged: (running: Boolean, boundPort: Int, error: String?) -> Unit = { _, _, _ -> },
    private val onPeerActivity: (peerIp: String) -> Unit = {}
) {
    companion object {
        const val DEFAULT_HTTP_PORT = 18765
        const val DEFAULT_DISCOVERY_PORT = 18766
        const val DISCOVERY_MAGIC = "RALLY_TIMER_DISCOVER_V1"
        private const val MAX_BODY_BYTES = 64 * 1024
        private const val SOCKET_TIMEOUT_MS = 4000
    }

    private val running = AtomicBoolean(false)
    @Volatile
    private var serverSocket: ServerSocket? = null
    @Volatile
    private var discoverySocket: DatagramSocket? = null
    private var httpJob: Job? = null
    private var clientSupervisorJob: Job? = null
    private var udpJob: Job? = null

    val isRunning: Boolean
        get() = running.get()

    val boundPort: Int
        get() = serverSocket?.localPort ?: requestedHttpPort

    fun start(scope: CoroutineScope) {
        if (!running.compareAndSet(false, true)) return

        try {
            val srv = ServerSocket().apply {
                reuseAddress = true
                bind(InetSocketAddress(InetAddress.getByName("0.0.0.0"), requestedHttpPort))
                soTimeout = 1500
            }
            serverSocket = srv
            val actualPort = srv.localPort
            onServerStateChanged(true, actualPort, null)

            val clientSupervisor = SupervisorJob(scope.coroutineContext[Job])
            clientSupervisorJob = clientSupervisor

            httpJob = scope.launch(Dispatchers.IO) {
                try {
                    while (isActive && running.get()) {
                        try {
                            val client = srv.accept()
                            launch(clientSupervisor + Dispatchers.IO) {
                                try {
                                    handleClient(client)
                                } catch (e: CancellationException) {
                                    throw e
                                } catch (_: Exception) {
                                    // Isolate client I/O errors so the server keeps serving other requests
                                }
                            }
                        } catch (_: SocketTimeoutException) {
                            // Normal accept timeout to allow clean shutdown polling
                        } catch (_: SocketException) {
                            break
                        } catch (_: Exception) {
                            if (!running.get()) break
                        }
                    }
                } finally {
                    clientSupervisor.cancel()
                }
            }

            if (discoveryPort > 0) {
                startUdpDiscovery(scope, actualPort)
            }
        } catch (e: Exception) {
            running.set(false)
            closeSockets()
            onServerStateChanged(false, requestedHttpPort, e.message ?: "Failed to start LAN sync server")
        }
    }

    private fun startUdpDiscovery(scope: CoroutineScope, actualHttpPort: Int) {
        udpJob = scope.launch(Dispatchers.IO) {
            try {
                val udp = DatagramSocket(null).apply {
                    reuseAddress = true
                    broadcast = true
                    bind(InetSocketAddress(InetAddress.getByName("0.0.0.0"), discoveryPort))
                    soTimeout = 1500
                }
                discoverySocket = udp
                val buf = ByteArray(512)
                while (isActive && running.get()) {
                    try {
                        val packet = DatagramPacket(buf, buf.size)
                        udp.receive(packet)
                        val msg = String(packet.data, packet.offset, packet.length, Charsets.UTF_8).trim()
                        if (msg.startsWith(DISCOVERY_MAGIC)) {
                            onPeerActivity(packet.address?.hostAddress ?: "PC")
                            val info = healthInfoProvider()
                            val reply = JSONObject().apply {
                                put("service", "rally-timer")
                                put("version", appVersion)
                                put("port", actualHttpPort)
                                put("device", deviceNameProvider().ifBlank { "Android" })
                                put("recordCount", info.optInt("recordCount", 0))
                            }.toString().toByteArray(Charsets.UTF_8)
                            val replyPacket = DatagramPacket(
                                reply,
                                reply.size,
                                packet.address,
                                packet.port
                            )
                            udp.send(replyPacket)
                        }
                    } catch (_: SocketTimeoutException) {
                        // Keep looping until stopped
                    } catch (_: SocketException) {
                        break
                    } catch (_: Exception) {
                        if (!running.get()) break
                    }
                }
            } catch (_: Exception) {
                // UDP discovery is best-effort; HTTP endpoint still works via direct IP
            }
        }
    }

    fun stop() {
        if (!running.compareAndSet(true, false)) {
            closeSockets()
            return
        }
        httpJob?.cancel()
        clientSupervisorJob?.cancel()
        udpJob?.cancel()
        httpJob = null
        clientSupervisorJob = null
        udpJob = null
        closeSockets()
        onServerStateChanged(false, requestedHttpPort, null)
    }

    private fun closeSockets() {
        try {
            serverSocket?.close()
        } catch (_: Exception) {
        } finally {
            serverSocket = null
        }
        try {
            discoverySocket?.close()
        } catch (_: Exception) {
        } finally {
            discoverySocket = null
        }
    }

    private suspend fun handleClient(socket: Socket) {
        socket.use { client ->
            client.soTimeout = SOCKET_TIMEOUT_MS
            val peerIp = client.inetAddress?.hostAddress ?: "PC"
            val input = BufferedInputStream(client.getInputStream())
            val output = client.getOutputStream()

            val headerBytes = readUntilHeaderEnd(input) ?: return
            val headerText = headerBytes.toString(Charsets.ISO_8859_1)
            val lines = headerText.split("\r\n")
            val requestLine = lines.firstOrNull()?.trim() ?: return
            val parts = requestLine.split(" ")
            if (parts.size < 2) {
                writeJsonResponse(output, 400, "Bad Request", JSONObject().put("error", "Malformed request"))
                return
            }
            val method = parts[0].uppercase(Locale.US)
            val rawPath = parts[1].substringBefore("?")

            val headers = mutableMapOf<String, String>()
            for (line in lines.drop(1)) {
                val colon = line.indexOf(':')
                if (colon > 0) {
                    headers[line.substring(0, colon).trim().lowercase(Locale.US)] =
                        line.substring(colon + 1).trim()
                }
            }

            if (method == "OPTIONS") {
                writeRawResponse(output, 204, "No Content", "application/json", ByteArray(0))
                return
            }

            when {
                method == "GET" && (rawPath == "/health" || rawPath == "/api/v1/health") -> {
                    onPeerActivity(peerIp)
                    val info = healthInfoProvider().apply {
                        put("status", "ok")
                        put("service", "rally-timer")
                        put("version", appVersion)
                        put("port", boundPort)
                        put("device", deviceNameProvider().ifBlank { "Android" })
                    }
                    writeJsonResponse(output, 200, "OK", info)
                }

                method == "GET" && rawPath == "/api/v1/records" -> {
                    onPeerActivity(peerIp)
                    val body = recordsJsonProvider().toByteArray(Charsets.UTF_8)
                    writeRawResponse(output, 200, "OK", "application/json; charset=utf-8", body)
                }

                method == "POST" && rawPath == "/api/v1/stage-time" -> {
                    onPeerActivity(peerIp)
                    val contentLength = headers["content-length"]?.toIntOrNull() ?: 0
                    if (contentLength <= 0 || contentLength > MAX_BODY_BYTES) {
                        writeJsonResponse(
                            output,
                            400,
                            "Bad Request",
                            JSONObject().put("status", "error").put("error", "Invalid Content-Length")
                        )
                        return
                    }
                    val bodyBytes = readExactBytes(input, contentLength)
                    if (bodyBytes == null) {
                        writeJsonResponse(
                            output,
                            400,
                            "Bad Request",
                            JSONObject().put("status", "error").put("error", "Incomplete request body")
                        )
                        return
                    }
                    val bodyStr = bodyBytes.toString(Charsets.UTF_8)
                    val payload = try {
                        StageTimePayload.fromJson(bodyStr)
                    } catch (e: Exception) {
                        writeJsonResponse(
                            output,
                            400,
                            "Bad Request",
                            JSONObject().put("status", "error").put("error", e.message ?: "Invalid JSON")
                        )
                        return
                    }

                    val result = onStageTimeReceived(payload)
                    val statusCode = when (result.status) {
                        "saved" -> 201
                        "duplicate" -> 200
                        else -> 400
                    }
                    val statusText = when (statusCode) {
                        201 -> "Created"
                        200 -> "OK"
                        else -> "Bad Request"
                    }
                    val respJson = JSONObject().apply {
                        put("status", result.status)
                        put("recordId", result.recordId)
                        put("rallyName", result.rallyName)
                        put("stageName", result.stageName)
                        put("formattedTime", result.formattedTime)
                        put("isPersonalBest", result.isPersonalBest)
                        put("message", result.message)
                    }
                    writeJsonResponse(output, statusCode, statusText, respJson)
                }

                else -> {
                    writeJsonResponse(
                        output,
                        404,
                        "Not Found",
                        JSONObject().put("status", "error").put("error", "Route not found: $rawPath")
                    )
                }
            }
        }
    }

    private fun readUntilHeaderEnd(input: BufferedInputStream): ByteArray? {
        val out = ByteArrayOutputStream()
        var matched = 0
        val sentinel = byteArrayOf('\r'.code.toByte(), '\n'.code.toByte(), '\r'.code.toByte(), '\n'.code.toByte())
        while (out.size() < 16384) {
            val b = input.read()
            if (b == -1) return null
            out.write(b)
            matched = if (b.toByte() == sentinel[matched]) {
                matched + 1
            } else if (b.toByte() == sentinel[0]) {
                1
            } else {
                0
            }
            if (matched == sentinel.size) {
                return out.toByteArray()
            }
        }
        return null
    }

    private fun readExactBytes(input: BufferedInputStream, length: Int): ByteArray? {
        val buf = ByteArray(length)
        var offset = 0
        while (offset < length) {
            val read = input.read(buf, offset, length - offset)
            if (read == -1) return null
            offset += read
        }
        return buf
    }

    private fun writeJsonResponse(
        output: java.io.OutputStream,
        code: Int,
        reason: String,
        body: JSONObject
    ) {
        writeRawResponse(
            output,
            code,
            reason,
            "application/json; charset=utf-8",
            body.toString().toByteArray(Charsets.UTF_8)
        )
    }

    private fun writeRawResponse(
        output: java.io.OutputStream,
        code: Int,
        reason: String,
        contentType: String,
        body: ByteArray
    ) {
        val header = buildString {
            append("HTTP/1.1 ").append(code).append(' ').append(reason).append("\r\n")
            append("Content-Type: ").append(contentType).append("\r\n")
            append("Content-Length: ").append(body.size).append("\r\n")
            append("Access-Control-Allow-Origin: *\r\n")
            append("Access-Control-Allow-Methods: GET, POST, OPTIONS\r\n")
            append("Access-Control-Allow-Headers: Content-Type\r\n")
            append("Connection: close\r\n\r\n")
        }
        output.write(header.toByteArray(Charsets.ISO_8859_1))
        if (body.isNotEmpty()) {
            output.write(body)
        }
        output.flush()
    }
}
