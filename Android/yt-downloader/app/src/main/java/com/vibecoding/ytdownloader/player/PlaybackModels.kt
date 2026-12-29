package com.vibecoding.ytdownloader.player

import com.vibecoding.ytdownloader.data.ServerMediaFile
import com.vibecoding.ytdownloader.data.SettingsRepository
import com.vibecoding.ytdownloader.sync.LocalDocFile
import com.vibecoding.ytdownloader.sync.SyncPlanner
import org.json.JSONArray
import org.json.JSONObject
import java.net.URLEncoder
import kotlin.math.floor

enum class PlaybackSource {
    LOCAL,
    STREAM,
}

enum class RepeatModeState(val wireValue: String, val label: String) {
    ALL("all", "Rep: All"),
    ONE("one", "Rep: 1"),
    OFF("off", "Rep: Off");

    fun next(): RepeatModeState = when (this) {
        ALL -> ONE
        ONE -> OFF
        OFF -> ALL
    }

    companion object {
        fun fromWire(raw: String?): RepeatModeState = when (raw?.trim()?.lowercase()) {
            "one" -> ONE
            "off" -> OFF
            else -> ALL
        }
    }
}

data class PlaybackTrack(
    val path: String = "",
    val name: String = "",
    val title: String = "",
    val trackId: String = "",
    val index: Int? = null,
)

data class ResolvedTrack(
    val track: PlaybackTrack,
    val uriString: String,
    val source: PlaybackSource,
)

data class PlaybackState(
    val deviceId: String = "",
    val deviceName: String = "",
    val trackId: String = "",
    val trackTitle: String = "",
    val trackName: String = "",
    val trackPath: String = "",
    val playlistDir: String = "",
    val playlistName: String = "",
    val queue: List<PlaybackTrack> = emptyList(),
    val queueIndex: Int = 0,
    val positionSec: Double = 0.0,
    val durationSec: Double = 0.0,
    val isPlaying: Boolean = false,
    val shuffle: Boolean = false,
    val repeat: RepeatModeState = RepeatModeState.ALL,
    val updatedAt: Double = 0.0,
    val command: String = "",
    val commandTargetDeviceId: String = "",
)

object PlaybackJson {
    fun toJson(
        state: PlaybackState,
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
        put("repeat", state.repeat.wireValue)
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

    fun fromJson(obj: JSONObject): PlaybackState {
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
                        add(PlaybackTrack(path = path, name = name, title = title, trackId = tid, index = idx))
                    }
                }
            }
        }
        return PlaybackState(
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
            repeat = RepeatModeState.fromWire(obj.optString("repeat", "all")),
            updatedAt = obj.optDouble("updated_at", 0.0).let { if (it.isNaN()) 0.0 else it },
            command = obj.optString("command", ""),
            commandTargetDeviceId = obj.optString("command_target_device_id", ""),
        )
    }

    fun fromJsonString(raw: String): PlaybackState? {
        if (raw.isBlank()) return null
        return runCatching { fromJson(JSONObject(raw)) }.getOrNull()
    }
}

object PlaybackResolver {
    private val LEADING_INDEX_RE = Regex("^(\\d+)\\s*[-._\\s]+")
    private val TRAILING_ID_RE = Regex("\\s*\\[[a-zA-Z0-9_-]{11}\\]\\s*$")

    fun cleanTrackTitle(filename: String): String {
        val (stem, _) = SyncPlanner.splitStemAndExt(filename)
        val noIdx = LEADING_INDEX_RE.replace(stem, "")
        val noId = TRAILING_ID_RE.replace(noIdx, "").trim()
        return noId.ifBlank { stem }
    }

    fun extractLeadingIndex(filename: String): Int? {
        val (stem, _) = SyncPlanner.splitStemAndExt(filename)
        return LEADING_INDEX_RE.find(stem)?.groupValues?.getOrNull(1)?.toIntOrNull()
    }

    fun localDocToTrack(doc: LocalDocFile): PlaybackTrack {
        val (stem, _) = SyncPlanner.splitStemAndExt(doc.name)
        return PlaybackTrack(
            path = "",
            name = doc.name,
            title = cleanTrackTitle(doc.name),
            trackId = SyncPlanner.extractVideoId(stem),
            index = extractLeadingIndex(doc.name),
        )
    }

    fun serverFileToTrack(sf: ServerMediaFile): PlaybackTrack = PlaybackTrack(
        path = sf.path,
        name = sf.name,
        title = sf.title.ifBlank { cleanTrackTitle(sf.name) },
        trackId = sf.videoId.ifBlank { SyncPlanner.extractVideoId(sf.name) },
        index = sf.index ?: extractLeadingIndex(sf.name),
    )

    fun filterAndSortLocalDocs(docs: List<LocalDocFile>): List<LocalDocFile> {
        return docs.filter { doc ->
            val (_, ext) = SyncPlanner.splitStemAndExt(doc.name)
            ext in SyncPlanner.SUPPORTED_EXTENSIONS && !doc.name.startsWith("__tmp_sync_")
        }.sortedWith(
            compareBy<LocalDocFile>(
                { extractLeadingIndex(it.name) ?: Int.MAX_VALUE },
                { it.name.lowercase() },
            )
        )
    }

    fun buildStreamUrl(serverBaseUrl: String, token: String, remotePath: String): String {
        val cleanBase = SettingsRepository.normalizeBaseUrl(serverBaseUrl)
        if (cleanBase.isEmpty() || remotePath.isBlank()) return ""
        val encodedPath = URLEncoder.encode(remotePath, "UTF-8")
        val tokenPart = if (token.isNotBlank()) {
            "&token=${URLEncoder.encode(token.trim(), "UTF-8")}"
        } else {
            ""
        }
        return "$cleanBase/api/file?path=$encodedPath$tokenPart"
    }

    /**
     * Resolve a single track: prefer local synced SAF file on phone (by track_id,
     * then exact filename, then normalized title) for offline playback, falling back
     * to LAN streaming via /api/file when available.
     */
    fun resolveTrack(
        track: PlaybackTrack,
        localFiles: List<LocalDocFile>,
        serverBaseUrl: String,
        serverToken: String,
    ): ResolvedTrack? {
        val mediaLocals = filterAndSortLocalDocs(localFiles)

        // 1. Match by 11-char YouTube video/track ID
        val targetId = track.trackId.ifBlank { SyncPlanner.extractVideoId(track.name) }
        if (targetId.isNotBlank()) {
            val byId = mediaLocals.firstOrNull { doc ->
                val (stem, _) = SyncPlanner.splitStemAndExt(doc.name)
                SyncPlanner.extractVideoId(stem) == targetId
            }
            if (byId != null) {
                return ResolvedTrack(track = track, uriString = byId.uriString, source = PlaybackSource.LOCAL)
            }
        }

        // 2. Match by exact filename
        if (track.name.isNotBlank()) {
            val byName = mediaLocals.firstOrNull { it.name.equals(track.name, ignoreCase = true) }
            if (byName != null) {
                return ResolvedTrack(track = track, uriString = byName.uriString, source = PlaybackSource.LOCAL)
            }
        }

        // 3. Match by normalized title
        val targetNorm = SyncPlanner.normalizeTitle(track.title.ifBlank { track.name })
        if (targetNorm.isNotBlank()) {
            val byTitle = mediaLocals.firstOrNull { doc ->
                val (stem, _) = SyncPlanner.splitStemAndExt(doc.name)
                SyncPlanner.normalizeTitle(stem) == targetNorm
            }
            if (byTitle != null) {
                return ResolvedTrack(track = track, uriString = byTitle.uriString, source = PlaybackSource.LOCAL)
            }
        }

        // 4. Fallback to LAN server stream
        val streamUrl = buildStreamUrl(serverBaseUrl, serverToken, track.path)
        if (streamUrl.isNotBlank()) {
            return ResolvedTrack(track = track, uriString = streamUrl, source = PlaybackSource.STREAM)
        }
        return null
    }

    fun resolveQueue(
        tracks: List<PlaybackTrack>,
        localFiles: List<LocalDocFile>,
        serverBaseUrl: String,
        serverToken: String,
    ): List<ResolvedTrack> = tracks.mapNotNull { resolveTrack(it, localFiles, serverBaseUrl, serverToken) }
}

object HandoffDecider {
    fun shouldPauseLocal(
        incoming: PlaybackState,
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
        remote: PlaybackState?,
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
        if (seconds.isNaN() || seconds < 0.0) return "0:00"
        val total = floor(seconds).toLong()
        val hrs = total / 3600
        val mins = (total % 3600) / 60
        val secs = total % 60
        return if (hrs > 0) {
            "%d:%02d:%02d".format(hrs, mins, secs)
        } else {
            "%d:%02d".format(mins, secs)
        }
    }
}
