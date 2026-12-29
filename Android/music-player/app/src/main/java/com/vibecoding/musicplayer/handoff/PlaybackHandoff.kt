package com.vibecoding.musicplayer.handoff

import com.vibecoding.musicplayer.data.PlayerFormatting
import com.vibecoding.musicplayer.data.RepeatMode
import com.vibecoding.musicplayer.data.Track
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.currentCoroutineContext
import kotlinx.coroutines.isActive
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONObject
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder
import java.text.Normalizer
import java.util.Locale
import kotlin.math.floor

data class RemoteTrackEntry(
    val path: String = "",
    val name: String = "",
    val title: String = "",
    val trackId: String = "",
    val index: Int? = null,
)

data class RemotePlaybackState(
    val deviceId: String = "",
    val deviceName: String = "",
    val trackId: String = "",
    val trackTitle: String = "",
    val trackName: String = "",
    val trackPath: String = "",
    val playlistDir: String = "",
    val playlistName: String = "",
    val queue: List<RemoteTrackEntry> = emptyList(),
    val queueIndex: Int = 0,
    val positionSec: Double = 0.0,
    val durationSec: Double = 0.0,
    val isPlaying: Boolean = false,
    val shuffle: Boolean = false,
    val repeat: RepeatMode = RepeatMode.OFF,
    val updatedAt: Double = 0.0,
    val command: String = "",
    val commandTargetDeviceId: String = "",
)

object HandoffJson {
    fun repeatToWire(mode: RepeatMode): String = when (mode) {
        RepeatMode.OFF -> "off"
        RepeatMode.ALL -> "all"
        RepeatMode.ONE -> "one"
    }

    fun repeatFromWire(raw: String?): RepeatMode = when (raw?.trim()?.lowercase(Locale.ROOT)) {
        "one" -> RepeatMode.ONE
        "all" -> RepeatMode.ALL
        else -> RepeatMode.OFF
    }

    fun toJson(
        state: RemotePlaybackState,
        takeover: Boolean = false,
        forcePersist: Boolean = false,
        includeQueue: Boolean = true,
    ): JSONObject = JSONObject().apply {
        put("device_id", state.deviceId)
        put("device_name", state.deviceName)
        put("track_id", state.trackId)
        put("track_title", state.trackTitle)
        put("track_name", state.trackName)
        put("track_path", state.trackPath)
        put("playlist_dir", state.playlistDir)
        put("playlist_name", state.playlistName)
        put("queue_index", state.queueIndex)
        put("position_sec", state.positionSec)
        put("duration_sec", state.durationSec)
        put("is_playing", state.isPlaying)
        put("shuffle", state.shuffle)
        put("repeat", repeatToWire(state.repeat))
        put("updated_at", state.updatedAt)
        if (takeover) put("takeover", true)
        if (forcePersist) put("force_persist", true)
        if (includeQueue) {
            val arr = JSONArray()
            for (item in state.queue) {
                arr.put(
                    JSONObject().apply {
                        put("path", item.path)
                        put("name", item.name)
                        put("title", item.title)
                        put("track_id", item.trackId)
                        if (item.index != null) put("index", item.index)
                    }
                )
            }
            put("queue", arr)
        }
    }

    fun fromJson(obj: JSONObject): RemotePlaybackState {
        val qArr = obj.optJSONArray("queue")
        val queue = buildList {
            if (qArr != null) {
                for (i in 0 until qArr.length()) {
                    val item = qArr.optJSONObject(i) ?: continue
                    val path = item.optString("path", "")
                    val name = item.optString("name", "")
                    val title = item.optString("title", "").ifBlank { name }
                    val tid = item.optString("track_id").ifBlank { item.optString("video_id", "") }
                    val idx = if (item.has("index") && !item.isNull("index")) item.optInt("index") else null
                    if (path.isNotBlank() || name.isNotBlank() || tid.isNotBlank()) {
                        add(RemoteTrackEntry(path = path, name = name, title = title, trackId = tid, index = idx))
                    }
                }
            }
        }
        return RemotePlaybackState(
            deviceId = obj.optString("device_id", ""),
            deviceName = obj.optString("device_name", ""),
            trackId = obj.optString("track_id", ""),
            trackTitle = obj.optString("track_title", ""),
            trackName = obj.optString("track_name", ""),
            trackPath = obj.optString("track_path", ""),
            playlistDir = obj.optString("playlist_dir", ""),
            playlistName = obj.optString("playlist_name", ""),
            queue = queue,
            queueIndex = obj.optInt("queue_index", 0).coerceAtLeast(0),
            positionSec = obj.optDouble("position_sec", 0.0).let { if (it.isNaN() || it < 0.0) 0.0 else it },
            durationSec = obj.optDouble("duration_sec", 0.0).let { if (it.isNaN() || it < 0.0) 0.0 else it },
            isPlaying = obj.optBoolean("is_playing", false),
            shuffle = obj.optBoolean("shuffle", false),
            repeat = repeatFromWire(obj.optString("repeat", "off")),
            updatedAt = obj.optDouble("updated_at", 0.0).let { if (it.isNaN()) 0.0 else it },
            command = obj.optString("command", ""),
            commandTargetDeviceId = obj.optString("command_target_device_id", ""),
        )
    }

    fun fromJsonString(raw: String): RemotePlaybackState? {
        if (raw.isBlank()) return null
        return runCatching { fromJson(JSONObject(raw)) }.getOrNull()
    }
}

object HandoffTrackResolver {
    private val VIDEO_ID_RE = Regex("""[\[\(]([A-Za-z0-9_-]{11})[\]\)]""")
    private val LEADING_INDEX_RE = Regex("""^\d{1,4}\s*[-._)\s]+""")
    private val TRAILING_ID_RE = Regex("""\s*[\[\(][A-Za-z0-9_-]{11}[\]\)]\s*$""")
    private val NON_WORD_RE = Regex("""[^\p{L}\p{N}]+""")

    fun normalizeServerUrl(raw: String): String {
        val trimmed = raw.trim().trimEnd('/')
        if (trimmed.isEmpty()) return ""
        return if (trimmed.startsWith("http://", ignoreCase = true) || trimmed.startsWith("https://", ignoreCase = true)) {
            trimmed
        } else {
            "http://$trimmed"
        }
    }

    fun extractVideoId(text: String): String {
        if (text.isBlank()) return ""
        val base = text.substringAfterLast('/').substringAfterLast('\\')
        val dot = base.lastIndexOf('.')
        val stem = if (dot > 0) base.substring(0, dot) else base
        return VIDEO_ID_RE.findAll(stem).lastOrNull()?.groupValues?.getOrNull(1).orEmpty()
    }

    fun normalizeTitle(text: String): String {
        if (text.isBlank()) return ""
        val base = text.substringAfterLast('/').substringAfterLast('\\')
        val dot = base.lastIndexOf('.')
        val stem = if (dot > 0 && PlayerFormatting.isSupportedAudioName(base)) base.substring(0, dot) else base
        var s = Normalizer.normalize(stem, Normalizer.Form.NFKC)
        s = LEADING_INDEX_RE.replace(s, "")
        s = TRAILING_ID_RE.replace(s, "")
        return NON_WORD_RE.replace(s.lowercase(Locale.ROOT), "")
    }

    fun buildStreamUrl(serverUrl: String, token: String, remotePath: String): String {
        val base = normalizeServerUrl(serverUrl)
        val path = remotePath.trim()
        if (base.isEmpty() || path.isEmpty()) return ""
        val encodedPath = URLEncoder.encode(path, "UTF-8")
        val tokenPart = if (token.isNotBlank()) {
            "&token=${URLEncoder.encode(token.trim(), "UTF-8")}"
        } else {
            ""
        }
        return "$base/api/file?path=$encodedPath$tokenPart"
    }

    /**
     * Resolve a remote handoff entry strictly offline-first:
     * 1. Match local phone track by 11-char YouTube track_id
     * 2. Match local phone track by exact filename (case-insensitive)
     * 3. Match local phone track by normalized Unicode title
     * 4. Fallback to LAN HTTP stream (/api/file) when serverUrl & remote path exist
     */
    fun resolveTrack(
        entry: RemoteTrackEntry,
        localTracks: List<Track>,
        serverUrl: String,
        serverToken: String,
    ): Track? {
        val offlineLocals = localTracks.filter { !it.isRemoteStream && !it.displayName.startsWith("__tmp_sync_") }
        val targetId = entry.trackId.ifBlank { extractVideoId(entry.name.ifBlank { entry.path }) }

        // 1. By YouTube track_id
        if (targetId.isNotBlank()) {
            val byId = offlineLocals.firstOrNull { extractVideoId(it.displayName) == targetId }
            if (byId != null) return byId.copy(remotePath = entry.path.ifBlank { byId.remotePath })
        }

        // 2. By exact filename
        val targetName = entry.name.ifBlank { entry.path.substringAfterLast('/') }
        if (targetName.isNotBlank()) {
            val byName = offlineLocals.firstOrNull { it.displayName.equals(targetName, ignoreCase = true) }
            if (byName != null) return byName.copy(remotePath = entry.path.ifBlank { byName.remotePath })
        }

        // 3. By normalized title
        val targetNorm = normalizeTitle(entry.title.ifBlank { targetName })
        if (targetNorm.isNotBlank()) {
            val byTitle = offlineLocals.firstOrNull {
                normalizeTitle(it.displayName) == targetNorm || normalizeTitle(it.title) == targetNorm
            }
            if (byTitle != null) return byTitle.copy(remotePath = entry.path.ifBlank { byTitle.remotePath })
        }

        // 4. Fallback to LAN stream
        val streamUrl = buildStreamUrl(serverUrl, serverToken, entry.path)
        if (streamUrl.isNotBlank()) {
            val disp = targetName.ifBlank { entry.title.ifBlank { "Stream" } }
            return Track(
                uri = streamUrl,
                displayName = disp,
                title = entry.title.ifBlank { PlayerFormatting.cleanFilenameTitle(disp) },
                artist = "LAN Stream",
                metadataLoaded = true,
                remotePath = entry.path,
            )
        }
        return null
    }

    fun resolveQueue(
        entries: List<RemoteTrackEntry>,
        localTracks: List<Track>,
        serverUrl: String,
        serverToken: String,
    ): List<Track> = entries.mapNotNull { resolveTrack(it, localTracks, serverUrl, serverToken) }
}

object HandoffDecider {
    fun shouldPauseLocal(
        incoming: RemotePlaybackState,
        myDeviceId: String,
        localIsPlaying: Boolean,
    ): Boolean {
        if (!localIsPlaying || myDeviceId.isBlank()) return false
        if (incoming.command == "pause" && incoming.commandTargetDeviceId == myDeviceId) {
            return true
        }
        return incoming.deviceId.isNotBlank() && incoming.deviceId != myDeviceId && incoming.isPlaying
    }

    fun shouldShowHandoff(
        remote: RemotePlaybackState?,
        myDeviceId: String,
        localIsPlaying: Boolean,
        lastLocalUpdateSec: Double,
        dismissedRemoteTs: Double,
    ): Boolean {
        if (remote == null || remote.deviceId.isBlank() || remote.deviceId == myDeviceId) return false
        if (remote.trackPath.isBlank() && remote.trackId.isBlank() && remote.trackName.isBlank()) return false
        if (remote.updatedAt > 0.0 && remote.updatedAt <= dismissedRemoteTs) return false
        if (localIsPlaying && remote.updatedAt <= lastLocalUpdateSec) return false
        return true
    }

    fun formatTime(seconds: Double): String {
        if (seconds.isNaN() || seconds < 0.0) return "00:00"
        val total = floor(seconds).toLong()
        val hrs = total / 3600
        val mins = (total % 3600) / 60
        val secs = total % 60
        return if (hrs > 0) {
            String.format(Locale.US, "%d:%02d:%02d", hrs, mins, secs)
        } else {
            String.format(Locale.US, "%02d:%02d", mins, secs)
        }
    }
}

data class ServerLibraryPaths(
    val byId: Map<String, String> = emptyMap(),
    val byNameLower: Map<String, String> = emptyMap(),
) {
    fun lookup(trackId: String, displayName: String): String {
        if (trackId.isNotBlank()) {
            byId[trackId]?.let { return it }
        }
        if (displayName.isNotBlank()) {
            byNameLower[displayName.lowercase(Locale.ROOT)]?.let { return it }
        }
        return ""
    }
}

class HandoffApiClient {
    suspend fun fetchPlayback(baseUrl: String, token: String): RemotePlaybackState =
        withContext(Dispatchers.IO) {
            val json = requestJson(baseUrl, "/api/playback", "GET", token = token)
            HandoffJson.fromJson(json)
        }

    suspend fun pushPlayback(
        baseUrl: String,
        token: String,
        state: RemotePlaybackState,
        takeover: Boolean = false,
        forcePersist: Boolean = false,
        includeQueue: Boolean = false,
    ): RemotePlaybackState = withContext(Dispatchers.IO) {
        val body = HandoffJson.toJson(
            state = state,
            takeover = takeover,
            forcePersist = forcePersist,
            includeQueue = includeQueue,
        )
        val resp = requestJson(baseUrl, "/api/playback", "POST", token = token, body = body)
        resp.optJSONObject("playback")?.let { HandoffJson.fromJson(it) } ?: state
    }

    suspend fun fetchLibraryPaths(baseUrl: String, token: String): ServerLibraryPaths =
        withContext(Dispatchers.IO) {
            val json = requestJson(baseUrl, "/api/library", "GET", token = token)
            val byId = HashMap<String, String>()
            val byName = HashMap<String, String>()

            val byIdObj = json.optJSONObject("by_id")
            if (byIdObj != null) {
                val keys = byIdObj.keys()
                while (keys.hasNext()) {
                    val vid = keys.next()
                    val arr = byIdObj.optJSONArray(vid) ?: continue
                    val first = arr.optJSONObject(0) ?: continue
                    val path = first.optString("path", "")
                    val name = first.optString("name", "")
                    if (path.isNotBlank()) {
                        byId[vid] = path
                        if (name.isNotBlank()) byName[name.lowercase(Locale.ROOT)] = path
                    }
                }
            }
            val playlists = json.optJSONArray("playlists")
            if (playlists != null) {
                for (i in 0 until playlists.length()) {
                    val pl = playlists.optJSONObject(i) ?: continue
                    val files = pl.optJSONArray("files") ?: continue
                    for (j in 0 until files.length()) {
                        val f = files.optJSONObject(j) ?: continue
                        val path = f.optString("path", "")
                        if (path.isBlank()) continue
                        val vid = f.optString("video_id", "")
                        val name = f.optString("name", "")
                        if (vid.isNotBlank() && vid !in byId) byId[vid] = path
                        if (name.isNotBlank() && name.lowercase(Locale.ROOT) !in byName) {
                            byName[name.lowercase(Locale.ROOT)] = path
                        }
                    }
                }
            }
            ServerLibraryPaths(byId = byId, byNameLower = byName)
        }

    suspend fun fetchDirectoryTracks(
        baseUrl: String,
        token: String,
        dirPath: String,
    ): List<RemoteTrackEntry> = withContext(Dispatchers.IO) {
        val qs = "?path=${URLEncoder.encode(dirPath.trim(), "UTF-8")}"
        val json = requestJson(baseUrl, "/api/fs$qs", "GET", token = token)
        val arr = json.optJSONArray("files") ?: JSONArray()
        buildList {
            for (i in 0 until arr.length()) {
                val f = arr.optJSONObject(i) ?: continue
                val path = f.optString("path", "")
                val name = f.optString("name", "")
                if (path.isBlank() && name.isBlank()) continue
                add(
                    RemoteTrackEntry(
                        path = path,
                        name = name,
                        title = f.optString("title", "").ifBlank { PlayerFormatting.cleanFilenameTitle(name) },
                        trackId = f.optString("track_id", "").ifBlank { HandoffTrackResolver.extractVideoId(name) },
                        index = if (f.has("index") && !f.isNull("index")) f.optInt("index") else null,
                    )
                )
            }
        }
    }

    suspend fun streamPlaybackEvents(
        baseUrl: String,
        token: String,
        onConnected: () -> Unit,
        onPlayback: (RemotePlaybackState) -> Unit,
    ) = withContext(Dispatchers.IO) {
        val cleanBase = HandoffTrackResolver.normalizeServerUrl(baseUrl)
        if (cleanBase.isEmpty()) return@withContext
        val conn = (URL("$cleanBase/api/events").openConnection() as HttpURLConnection).apply {
            requestMethod = "GET"
            connectTimeout = 5_000
            readTimeout = 35_000
            setRequestProperty("Accept", "text/event-stream")
            setRequestProperty("Cache-Control", "no-cache")
            if (token.isNotBlank()) {
                setRequestProperty("X-Auth-Token", token.trim())
            }
        }
        try {
            val code = conn.responseCode
            if (code !in 200..299) {
                throw IllegalStateException("HTTP $code")
            }
            onConnected()
            BufferedReader(InputStreamReader(conn.inputStream, Charsets.UTF_8)).use { reader ->
                var eventType = ""
                val dataBuf = StringBuilder()
                while (currentCoroutineContext().isActive) {
                    val line = reader.readLine() ?: break
                    when {
                        line.isEmpty() -> {
                            if (dataBuf.isNotEmpty()) {
                                val raw = dataBuf.toString()
                                dataBuf.setLength(0)
                                val kind = eventType.ifEmpty { "message" }
                                eventType = ""
                                runCatching {
                                    when (kind) {
                                        "playback" -> onPlayback(HandoffJson.fromJson(JSONObject(raw)))
                                        "snapshot" -> {
                                            JSONObject(raw).optJSONObject("playback")?.let {
                                                onPlayback(HandoffJson.fromJson(it))
                                            }
                                        }
                                    }
                                }
                            } else {
                                eventType = ""
                            }
                        }
                        line.startsWith(":") -> Unit
                        line.startsWith("event:") -> eventType = line.substring(6).trim()
                        line.startsWith("data:") -> {
                            if (dataBuf.isNotEmpty()) dataBuf.append('\n')
                            dataBuf.append(line.substring(5).trimStart())
                        }
                    }
                }
            }
        } finally {
            conn.disconnect()
        }
    }

    private fun requestJson(
        baseUrl: String,
        path: String,
        method: String,
        token: String = "",
        body: JSONObject? = null,
    ): JSONObject {
        val cleanBase = HandoffTrackResolver.normalizeServerUrl(baseUrl)
        require(cleanBase.isNotEmpty()) { "Server URL not configured" }
        val conn = (URL("$cleanBase$path").openConnection() as HttpURLConnection).apply {
            requestMethod = method
            connectTimeout = 4_000
            readTimeout = 6_000
            setRequestProperty("Accept", "application/json")
            if (token.isNotBlank()) {
                setRequestProperty("X-Auth-Token", token.trim())
            }
            if (body != null) {
                doOutput = true
                setRequestProperty("Content-Type", "application/json; charset=utf-8")
            }
        }
        return try {
            if (body != null) {
                conn.outputStream.use { os ->
                    os.write(body.toString().toByteArray(Charsets.UTF_8))
                }
            }
            val code = conn.responseCode
            val stream = if (code in 200..299) conn.inputStream else conn.errorStream
            val text = stream?.bufferedReader(Charsets.UTF_8)?.use { it.readText() }.orEmpty()
            if (code !in 200..299) {
                throw IllegalStateException("HTTP $code")
            }
            if (text.isBlank()) JSONObject() else JSONObject(text)
        } finally {
            conn.disconnect()
        }
    }
}
