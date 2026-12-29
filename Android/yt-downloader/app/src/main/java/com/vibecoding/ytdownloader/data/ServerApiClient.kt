package com.vibecoding.ytdownloader.data

import com.vibecoding.ytdownloader.player.PlaybackJson
import com.vibecoding.ytdownloader.player.PlaybackResolver
import com.vibecoding.ytdownloader.player.PlaybackState
import com.vibecoding.ytdownloader.player.PlaybackTrack
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.currentCoroutineContext
import kotlinx.coroutines.isActive
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONObject
import java.io.BufferedReader
import java.io.IOException
import java.io.InputStreamReader
import java.io.OutputStream
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder

class ServerApiException(message: String, val code: Int = 0) : IOException(message)

class ServerApiClient {

    suspend fun fetchState(baseUrl: String, token: String): ServerSnapshot = withContext(Dispatchers.IO) {
        val json = requestJson(baseUrl, "/api/state", "GET", token = token)
        ServerSnapshot(
            state = parseServerState(json.getJSONObject("state")),
            logs = parseLogs(json.optJSONArray("logs")),
            playback = json.optJSONObject("playback")?.let { PlaybackJson.fromJson(it) },
        )
    }

    suspend fun fetchPlayback(baseUrl: String, token: String): PlaybackState = withContext(Dispatchers.IO) {
        val json = requestJson(baseUrl, "/api/playback", "GET", token = token)
        json.optJSONObject("playback")?.let { PlaybackJson.fromJson(it) } ?: PlaybackState()
    }

    suspend fun pushPlayback(
        baseUrl: String,
        token: String,
        state: PlaybackState,
        takeover: Boolean = false,
        forcePersist: Boolean = false,
        includeQueue: Boolean = true,
    ): PlaybackState = withContext(Dispatchers.IO) {
        val body = PlaybackJson.toJson(
            state = state,
            takeover = takeover,
            forcePersist = forcePersist,
            includeQueue = includeQueue,
        )
        val res = requestJson(baseUrl, "/api/playback", "POST", token = token, body = body)
        res.optJSONObject("playback")?.let { PlaybackJson.fromJson(it) } ?: state
    }

    suspend fun fetchDirectoryTracks(
        baseUrl: String,
        token: String,
        dirPath: String,
    ): Pair<String, List<PlaybackTrack>> = withContext(Dispatchers.IO) {
        val qs = if (dirPath.isNotBlank()) "?path=${URLEncoder.encode(dirPath.trim(), "UTF-8")}" else ""
        val json = requestJson(baseUrl, "/api/fs$qs", "GET", token = token)
        val resolvedDir = json.optString("path", dirPath)
        val filesArr = json.optJSONArray("files") ?: JSONArray()
        val tracks = buildList {
            for (i in 0 until filesArr.length()) {
                val f = filesArr.optJSONObject(i) ?: continue
                val name = f.optString("name", "")
                val path = f.optString("path", "")
                val title = f.optString("title", "").ifBlank { PlaybackResolver.cleanTrackTitle(name) }
                val tid = f.optString("track_id", "")
                val idx = if (f.has("index") && !f.isNull("index")) f.optInt("index") else PlaybackResolver.extractLeadingIndex(name)
                if (path.isNotBlank()) {
                    add(PlaybackTrack(path = path, name = name, title = title, trackId = tid, index = idx))
                }
            }
        }
        resolvedDir to tracks
    }

    suspend fun fetchLibrary(baseUrl: String, token: String, queryUrl: String = ""): ServerLibraryIndex =
        withContext(Dispatchers.IO) {
            val qs = if (queryUrl.isNotBlank()) {
                "?url=${URLEncoder.encode(queryUrl.trim(), "UTF-8")}"
            } else {
                ""
            }
            val json = requestJson(baseUrl, "/api/library$qs", "GET", token = token)
            val matchedObj = json.optJSONObject("matched_playlist")
            val playlistsArr = json.optJSONArray("playlists") ?: JSONArray()
            val playlists = buildList {
                for (i in 0 until playlistsArr.length()) {
                    playlistsArr.optJSONObject(i)?.let { add(parsePlaylistLibrary(it)) }
                }
            }
            val byIdObj = json.optJSONObject("by_id") ?: JSONObject()
            val byId = buildMap<String, List<ServerMediaFile>> {
                val keys = byIdObj.keys()
                while (keys.hasNext()) {
                    val k = keys.next()
                    val arr = byIdObj.optJSONArray(k) ?: continue
                    val list = buildList {
                        for (i in 0 until arr.length()) {
                            arr.optJSONObject(i)?.let { add(parseMediaFile(it)) }
                        }
                    }
                    put(k, list)
                }
            }
            ServerLibraryIndex(
                matchedPlaylist = matchedObj?.let { parsePlaylistLibrary(it) },
                playlists = playlists,
                byId = byId,
            )
        }

    suspend fun startServerDownload(
        baseUrl: String,
        token: String,
        url: String,
        outputDir: String,
        formatChoice: String,
        downloadPlaylist: Boolean,
        numberPlaylist: Boolean,
        syncMode: Boolean,
    ): String = withContext(Dispatchers.IO) {
        val body = JSONObject().apply {
            put("url", url.trim())
            put("output_dir", outputDir.trim())
            put("format_choice", formatChoice)
            put("download_playlist", downloadPlaylist)
            put("number_playlist", numberPlaylist)
            put("sync_mode", syncMode)
        }
        val res = requestJson(baseUrl, "/api/download", "POST", token = token, body = body)
        res.optString("message", "Download started.")
    }

    suspend fun cancelServerDownload(baseUrl: String, token: String): String = withContext(Dispatchers.IO) {
        val res = requestJson(baseUrl, "/api/cancel", "POST", token = token, body = JSONObject())
        res.optString("message", "Cancelled.")
    }

    suspend fun clearServerLogs(baseUrl: String, token: String) = withContext(Dispatchers.IO) {
        requestJson(baseUrl, "/api/logs/clear", "POST", token = token, body = JSONObject())
        Unit
    }

    suspend fun updateSettings(
        baseUrl: String,
        token: String,
        autoSyncEnabled: Boolean,
        intervalMinutes: Int,
        defaultFormat: String,
        defaultDir: String,
    ): String = withContext(Dispatchers.IO) {
        val body = JSONObject().apply {
            put("auto_sync_enabled", autoSyncEnabled)
            put("interval_minutes", intervalMinutes)
            put("default_format", defaultFormat)
            put("default_dir", defaultDir.trim())
        }
        val res = requestJson(baseUrl, "/api/settings", "POST", token = token, body = body)
        res.optString("message", "Settings saved.")
    }

    suspend fun addManagedPlaylist(
        baseUrl: String,
        token: String,
        name: String,
        url: String,
        outputDir: String,
        formatChoice: String,
        pruneRemoved: Boolean,
        enabled: Boolean,
    ): String = withContext(Dispatchers.IO) {
        val body = JSONObject().apply {
            put("name", name.trim())
            put("url", url.trim())
            put("output_dir", outputDir.trim())
            put("format_choice", formatChoice)
            put("prune_removed", pruneRemoved)
            put("enabled", enabled)
        }
        val res = requestJson(baseUrl, "/api/managed/add", "POST", token = token, body = body)
        res.optString("message", "Playlist added.")
    }

    suspend fun updateManagedPlaylist(
        baseUrl: String,
        token: String,
        id: String,
        name: String? = null,
        url: String? = null,
        outputDir: String? = null,
        formatChoice: String? = null,
        pruneRemoved: Boolean? = null,
        enabled: Boolean? = null,
    ): String = withContext(Dispatchers.IO) {
        val body = JSONObject().apply {
            put("id", id)
            name?.let { put("name", it.trim()) }
            url?.let { put("url", it.trim()) }
            outputDir?.let { put("output_dir", it.trim()) }
            formatChoice?.let { put("format_choice", it) }
            pruneRemoved?.let { put("prune_removed", it) }
            enabled?.let { put("enabled", it) }
        }
        val res = requestJson(baseUrl, "/api/managed/update", "POST", token = token, body = body)
        res.optString("message", "Updated.")
    }

    suspend fun deleteManagedPlaylist(baseUrl: String, token: String, id: String): String =
        withContext(Dispatchers.IO) {
            val body = JSONObject().apply { put("id", id) }
            val res = requestJson(baseUrl, "/api/managed/delete", "POST", token = token, body = body)
            res.optString("message", "Removed.")
        }

    suspend fun syncManaged(
        baseUrl: String,
        token: String,
        playlistId: String? = null,
        allEnabled: Boolean = false,
    ): String = withContext(Dispatchers.IO) {
        val body = JSONObject().apply {
            if (!playlistId.isNullOrBlank()) put("id", playlistId)
            if (allEnabled) put("all", true)
        }
        val res = requestJson(baseUrl, "/api/managed/sync", "POST", token = token, body = body)
        res.optString("message", "Queued.")
    }

    suspend fun streamEvents(
        baseUrl: String,
        token: String,
        onSnapshot: (ServerSnapshot) -> Unit,
        onState: (ServerState) -> Unit,
        onLog: (LogEntry) -> Unit,
        onLogsCleared: () -> Unit,
        onPlayback: (PlaybackState) -> Unit = {},
    ) = withContext(Dispatchers.IO) {
        val cleanBase = SettingsRepository.normalizeBaseUrl(baseUrl)
        val tokQs = if (token.isNotBlank()) "?token=${URLEncoder.encode(token.trim(), "UTF-8")}" else ""
        val conn = (URL("$cleanBase/api/events$tokQs").openConnection() as HttpURLConnection).apply {
            requestMethod = "GET"
            connectTimeout = 6000
            readTimeout = 35000
            setRequestProperty("Accept", "text/event-stream")
            if (token.isNotBlank()) setRequestProperty("X-Auth-Token", token.trim())
        }
        try {
            val code = conn.responseCode
            if (code != 200) {
                throw ServerApiException("SSE HTTP $code", code)
            }
            BufferedReader(InputStreamReader(conn.inputStream, Charsets.UTF_8)).use { reader ->
                var eventName = ""
                val dataBuf = StringBuilder()
                while (currentCoroutineContext().isActive) {
                    val line = reader.readLine() ?: break
                    when {
                        line.startsWith(":") -> continue
                        line.startsWith("event:") -> eventName = line.substring(6).trim()
                        line.startsWith("data:") -> {
                            if (dataBuf.isNotEmpty()) dataBuf.append('\n')
                            dataBuf.append(line.substring(5).trim())
                        }
                        line.isEmpty() -> {
                            if (eventName.isNotEmpty() && dataBuf.isNotEmpty()) {
                                val payload = runCatching { JSONObject(dataBuf.toString()) }.getOrNull()
                                if (payload != null) {
                                    when (eventName) {
                                        "snapshot" -> onSnapshot(
                                            ServerSnapshot(
                                                state = parseServerState(payload.getJSONObject("state")),
                                                logs = parseLogs(payload.optJSONArray("logs")),
                                                playback = payload.optJSONObject("playback")?.let { PlaybackJson.fromJson(it) },
                                            )
                                        )
                                        "state" -> onState(parseServerState(payload))
                                        "playback" -> onPlayback(PlaybackJson.fromJson(payload))
                                        "log" -> onLog(parseLogEntry(payload))
                                        "logs_cleared" -> onLogsCleared()
                                    }
                                }
                            }
                            eventName = ""
                            dataBuf.setLength(0)
                        }
                    }
                }
            }
        } finally {
            conn.disconnect()
        }
    }

    suspend fun downloadFileToStream(
        baseUrl: String,
        token: String,
        remotePath: String,
        outputStream: OutputStream,
        isCancelled: () -> Boolean,
        onProgress: (downloadedBytes: Long, totalBytes: Long, speedMbPerSec: Double) -> Unit,
    ) = withContext(Dispatchers.IO) {
        val cleanBase = SettingsRepository.normalizeBaseUrl(baseUrl)
        val qs = "path=${URLEncoder.encode(remotePath, "UTF-8")}&download=1"
        val conn = (URL("$cleanBase/api/file?$qs").openConnection() as HttpURLConnection).apply {
            requestMethod = "GET"
            connectTimeout = 8000
            readTimeout = 30000
            if (token.isNotBlank()) setRequestProperty("X-Auth-Token", token.trim())
        }
        try {
            val code = conn.responseCode
            if (code != 200) {
                throw ServerApiException("File download failed (HTTP $code)", code)
            }
            val total = conn.contentLengthLong
            val buffer = ByteArray(131072)
            var downloaded = 0L
            val startNs = System.nanoTime()
            var lastReportNs = 0L

            conn.inputStream.use { input ->
                while (true) {
                    if (isCancelled()) throw ServerApiException("Cancelled")
                    val n = input.read(buffer)
                    if (n < 0) break
                    outputStream.write(buffer, 0, n)
                    downloaded += n
                    val nowNs = System.nanoTime()
                    if (nowNs - lastReportNs >= 80_000_000L || (total > 0 && downloaded >= total)) {
                        lastReportNs = nowNs
                        val elapsedSec = ((nowNs - startNs) / 1_000_000_000.0).coerceAtLeast(0.001)
                        val speedMb = (downloaded / (1024.0 * 1024.0)) / elapsedSec
                        onProgress(downloaded, total, speedMb)
                    }
                }
                outputStream.flush()
            }
        } finally {
            conn.disconnect()
        }
    }

    private fun requestJson(
        baseUrl: String,
        path: String,
        method: String,
        token: String,
        body: JSONObject? = null,
    ): JSONObject {
        val cleanBase = SettingsRepository.normalizeBaseUrl(baseUrl)
        if (cleanBase.isEmpty()) throw ServerApiException("Server URL is not configured.")
        val conn = (URL("$cleanBase$path").openConnection() as HttpURLConnection).apply {
            requestMethod = method
            connectTimeout = 6000
            readTimeout = 15000
            if (token.isNotBlank()) setRequestProperty("X-Auth-Token", token.trim())
            if (body != null) {
                doOutput = true
                setRequestProperty("Content-Type", "application/json; charset=utf-8")
            }
        }
        try {
            if (body != null) {
                conn.outputStream.use { it.write(body.toString().toByteArray(Charsets.UTF_8)) }
            }
            val code = conn.responseCode
            val stream = if (code in 200..299) conn.inputStream else conn.errorStream
            val text = stream?.bufferedReader(Charsets.UTF_8)?.use { it.readText() } ?: "{}"
            val parsed = runCatching { JSONObject(text) }.getOrElse { JSONObject() }
            if (code !in 200..299 || !parsed.optBoolean("ok", true)) {
                val msg = parsed.optString("error").ifBlank { parsed.optString("message", "HTTP $code") }
                throw ServerApiException(msg, code)
            }
            return parsed
        } finally {
            conn.disconnect()
        }
    }

    companion object {
        fun parseServerState(obj: JSONObject): ServerState {
            val fmtsArr = obj.optJSONArray("format_options")
            val formats = if (fmtsArr != null && fmtsArr.length() > 0) {
                buildList {
                    for (i in 0 until fmtsArr.length()) {
                        add(fmtsArr.optString(i))
                    }
                }
            } else {
                DEFAULT_FORMAT_OPTIONS
            }

            val jsArr = obj.optJSONArray("js_runtimes")
            val jsRuntimes = buildList {
                if (jsArr != null) {
                    for (i in 0 until jsArr.length()) add(jsArr.optString(i))
                }
            }

            val sObj = obj.optJSONObject("settings")
            val settings = if (sObj != null) {
                ServerSettings(
                    autoSyncEnabled = sObj.optBoolean("auto_sync_enabled", false),
                    intervalMinutes = sObj.optInt("interval_minutes", 60),
                    defaultFormat = sObj.optString("default_format", formats.first()),
                    defaultDir = sObj.optString("default_dir", ""),
                )
            } else {
                ServerSettings()
            }

            val plArr = obj.optJSONArray("managed_playlists")
            val playlists = buildList {
                if (plArr != null) {
                    for (i in 0 until plArr.length()) {
                        plArr.optJSONObject(i)?.let { p ->
                            add(
                                ManagedPlaylist(
                                    id = p.optString("id"),
                                    name = p.optString("name", "Playlist"),
                                    url = p.optString("url"),
                                    outputDir = p.optString("output_dir"),
                                    formatChoice = p.optString("format_choice", formats.first()),
                                    pruneRemoved = p.optBoolean("prune_removed", true),
                                    enabled = p.optBoolean("enabled", true),
                                    lastSyncedAt = p.optString("last_synced_at", ""),
                                    lastStatus = p.optString("last_status", ""),
                                    lastOk = if (p.isNull("last_ok")) null else p.optBoolean("last_ok"),
                                )
                            )
                        }
                    }
                }
            }

            return ServerState(
                running = obj.optBoolean("running", false),
                percent = obj.optDouble("percent", 0.0).toFloat(),
                speed = obj.optString("speed", "-- MB/s"),
                eta = obj.optString("eta", "--:--"),
                status = obj.optString("status", "Idle"),
                statusKind = obj.optString("status_kind", "idle"),
                title = obj.optString("title", ""),
                lastUrl = obj.optString("last_url", ""),
                lastOutputDir = obj.optString("last_output_dir", ""),
                lastFormat = obj.optString("last_format", formats.first()),
                ffmpegOk = obj.optBoolean("ffmpeg_ok", true),
                ffmpegMsg = obj.optString("ffmpeg_msg", ""),
                jsRuntimes = jsRuntimes,
                formatOptions = formats,
                activePlaylistId = obj.optString("active_playlist_id", ""),
                queueRemaining = obj.optInt("queue_remaining", 0),
                nextAutoSyncAt = obj.optString("next_auto_sync_at", ""),
                settings = settings,
                managedPlaylists = playlists,
            )
        }

        fun parseLogs(arr: JSONArray?): List<LogEntry> {
            if (arr == null) return emptyList()
            return buildList {
                for (i in 0 until arr.length()) {
                    arr.optJSONObject(i)?.let { add(parseLogEntry(it)) }
                }
            }
        }

        fun parseLogEntry(obj: JSONObject): LogEntry = LogEntry(
            seq = obj.optInt("seq", 0),
            ts = obj.optString("ts", ""),
            level = obj.optString("level", "info"),
            text = obj.optString("text", ""),
        )

        fun parseMediaFile(obj: JSONObject): ServerMediaFile = ServerMediaFile(
            name = obj.optString("name"),
            path = obj.optString("path"),
            dir = obj.optString("dir"),
            title = obj.optString("title"),
            videoId = obj.optString("video_id"),
            index = if (obj.isNull("index")) null else obj.optInt("index"),
            ext = obj.optString("ext"),
            size = obj.optLong("size", 0L),
            mtime = obj.optLong("mtime", 0L),
        )

        fun parsePlaylistLibrary(obj: JSONObject): ServerPlaylistLibrary {
            val arr = obj.optJSONArray("files") ?: JSONArray()
            val files = buildList {
                for (i in 0 until arr.length()) {
                    arr.optJSONObject(i)?.let { add(parseMediaFile(it)) }
                }
            }
            return ServerPlaylistLibrary(
                id = obj.optString("id"),
                name = obj.optString("name", "Playlist"),
                url = obj.optString("url"),
                outputDir = obj.optString("output_dir"),
                formatChoice = obj.optString("format_choice"),
                files = files,
            )
        }
    }
}
