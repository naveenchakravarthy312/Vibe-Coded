package com.vibecoding.prodeskrelay.model

import org.json.JSONArray
import org.json.JSONObject
import java.net.URI
import java.time.Duration
import java.time.Instant
import java.util.Locale
import kotlin.math.min
import kotlin.math.pow

const val DEFAULT_SERVER_URL = "http://192.168.2.66:8083"
const val SHARED_DEVICE_NAME = "Any / Shared"

val KNOWN_DEVICES = listOf(
    "Any / Shared",
    "hphouse",
    "MacBook Air",
    "Redmi Note 13",
    "Samsung Galaxy A56",
    "Lenovo Idea Tab",
)

val ANDROID_DEVICE_PRESETS = listOf(
    "Redmi Note 13",
    "Samsung Galaxy A56",
    "Lenovo Idea Tab",
)

enum class AppThemeMode(val label: String) {
    SYSTEM("System"),
    DARK("Matte Dark"),
    AMOLED("AMOLED"),
    LIGHT("Light");

    companion object {
        fun fromName(raw: String?): AppThemeMode =
            entries.firstOrNull { it.name.equals(raw, ignoreCase = true) } ?: DARK
    }
}

data class RelayItem(
    val id: String,
    val kind: String,
    val content: String,
    val senderDevice: String,
    val targetDevice: String,
    val fileName: String = "",
    val fileMime: String = "",
    val fileSize: Long = 0L,
    val hasFile: Boolean = false,
    val isImage: Boolean = false,
    val isYoutube: Boolean = false,
    val fileUrl: String = "",
    val pinned: Boolean = false,
    val done: Boolean = false,
    val createdAt: String = "",
    val expiresAt: String = "",
)

data class RelayDevice(
    val id: String,
    val name: String,
    val ip: String = "",
    val mac: String = "",
    val broadcast: String = "255.255.255.255",
    val isShared: Boolean = false,
    val canWake: Boolean = false,
    val online: Boolean? = null,
    val unreadCount: Int = 0,
)

data class RelaySettings(
    val serverUrl: String = DEFAULT_SERVER_URL,
    val token: String = "",
    val deviceName: String = "Redmi Note 13",
    val defaultTarget: String = SHARED_DEVICE_NAME,
    val includeShared: Boolean = true,
    val autoSendShare: Boolean = false,
    val serviceEnabled: Boolean = true,
    val themeMode: AppThemeMode = AppThemeMode.DARK,
    val dynamicColor: Boolean = true,
    val screentimeEnabled: Boolean = false,
) {
    val normalizedServerUrl: String
        get() {
            val trimmed = serverUrl.trim().trimEnd('/')
            return when {
                trimmed.isEmpty() -> DEFAULT_SERVER_URL
                trimmed.startsWith("http://", ignoreCase = true) ||
                    trimmed.startsWith("https://", ignoreCase = true) -> trimmed
                else -> "http://$trimmed"
            }
        }
}

object RelayJson {
    private fun JSONObject.optCleanString(key: String, fallback: String = ""): String {
        if (!has(key) || isNull(key)) return fallback
        return optString(key, fallback)
    }

    fun parseItem(obj: JSONObject): RelayItem {
        val kind = obj.optCleanString("kind", "text")
        val content = obj.optCleanString("content", "")
        val hasFile = obj.optBoolean("has_file", false) || obj.optCleanString("file_url").isNotEmpty()
        val isYt = obj.optBoolean("is_youtube", false) || (kind == "url" && isYoutubeUrl(content))
        return RelayItem(
            id = obj.optCleanString("id"),
            kind = kind,
            content = content,
            senderDevice = obj.optCleanString("sender_device", "Unknown"),
            targetDevice = obj.optCleanString("target_device", SHARED_DEVICE_NAME),
            fileName = obj.optCleanString("file_name"),
            fileMime = obj.optCleanString("file_mime"),
            fileSize = obj.optLong("file_size", 0L),
            hasFile = hasFile,
            isImage = obj.optBoolean("is_image", false),
            isYoutube = isYt,
            fileUrl = obj.optCleanString("file_url"),
            pinned = obj.optBoolean("pinned", false),
            done = obj.optBoolean("done", false),
            createdAt = obj.optCleanString("created_at"),
            expiresAt = obj.optCleanString("expires_at"),
        )
    }

    fun parseItems(json: String): List<RelayItem> {
        val root = JSONObject(json)
        val arr = root.optJSONArray("items") ?: return emptyList()
        return parseItemsArray(arr)
    }

    fun parseItemsArray(arr: JSONArray): List<RelayItem> {
        val out = ArrayList<RelayItem>(arr.length())
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            val item = parseItem(obj)
            if (item.id.isNotEmpty()) out.add(item)
        }
        return out
    }

    fun parseDevice(obj: JSONObject): RelayDevice {
        val onlineVal: Boolean? = if (!obj.has("online") || obj.isNull("online")) null else obj.optBoolean("online")
        val mac = obj.optCleanString("mac")
        return RelayDevice(
            id = obj.optCleanString("id"),
            name = obj.optCleanString("name"),
            ip = obj.optCleanString("ip"),
            mac = mac,
            broadcast = obj.optCleanString("broadcast", "255.255.255.255"),
            isShared = obj.optBoolean("is_shared", false),
            canWake = obj.optBoolean("can_wake", mac.isNotBlank()),
            online = onlineVal,
            unreadCount = obj.optInt("unread_count", 0),
        )
    }

    fun parseDevices(json: String): List<RelayDevice> {
        val root = JSONObject(json)
        val arr = root.optJSONArray("devices") ?: return emptyList()
        val out = ArrayList<RelayDevice>(arr.length())
        for (i in 0 until arr.length()) {
            val obj = arr.optJSONObject(i) ?: continue
            val dev = parseDevice(obj)
            if (dev.id.isNotEmpty() && dev.name.isNotEmpty()) out.add(dev)
        }
        return out
    }

    fun parseScreenTimeReport(json: String): ScreenTimeReport {
        val root = JSONObject(json)
        val devicesArr = root.optJSONArray("devices") ?: JSONArray()
        val devices = ArrayList<ScreenTimeDeviceSummary>(devicesArr.length())
        for (i in 0 until devicesArr.length()) {
            val o = devicesArr.optJSONObject(i) ?: continue
            devices.add(
                ScreenTimeDeviceSummary(
                    deviceName = o.optCleanString("device_name"),
                    totalSeconds = o.optInt("total_seconds", 0),
                    afkSeconds = o.optInt("afk_seconds", 0),
                    source = o.optCleanString("source"),
                    lastSynced = o.optCleanString("last_synced"),
                ),
            )
        }
        val appsArr = root.optJSONArray("apps") ?: JSONArray()
        val apps = ArrayList<ScreenTimeAppRow>(appsArr.length())
        for (i in 0 until appsArr.length()) {
            val o = appsArr.optJSONObject(i) ?: continue
            apps.add(
                ScreenTimeAppRow(
                    appId = o.optCleanString("app_id"),
                    appName = o.optCleanString("app_name"),
                    category = o.optCleanString("category", "Uncategorized"),
                    color = o.optCleanString("color", "#6C7086"),
                    seconds = o.optInt("seconds", 0),
                ),
            )
        }
        return ScreenTimeReport(
            days = root.optInt("days", 1),
            date = root.optCleanString("date"),
            totalSeconds = root.optInt("total_seconds", 0),
            afkSeconds = root.optInt("afk_seconds", 0),
            devices = devices,
            apps = apps,
        )
    }
}

data class ScreenTimeDeviceSummary(
    val deviceName: String,
    val totalSeconds: Int,
    val afkSeconds: Int,
    val source: String,
    val lastSynced: String,
)

data class ScreenTimeAppRow(
    val appId: String,
    val appName: String,
    val category: String,
    val color: String,
    val seconds: Int,
)

data class ScreenTimeReport(
    val days: Int = 1,
    val date: String = "",
    val totalSeconds: Int = 0,
    val afkSeconds: Int = 0,
    val devices: List<ScreenTimeDeviceSummary> = emptyList(),
    val apps: List<ScreenTimeAppRow> = emptyList(),
)

fun formatDuration(seconds: Int): String {
    val total = seconds.coerceAtLeast(0)
    if (total == 0) return "0m"
    if (total < 60) return "< 1m"
    val h = total / 3600
    val m = (total % 3600) / 60
    return if (h > 0) String.format(Locale.US, "%dh %02dm", h, m) else "${m}m"
}

private val YOUTUBE_HOSTS = setOf(
    "youtube.com",
    "www.youtube.com",
    "m.youtube.com",
    "music.youtube.com",
    "youtu.be",
)

fun isHttpUrl(raw: String): Boolean {
    val text = raw.trim()
    if (text.isEmpty() || text.any { it.isWhitespace() }) return false
    return try {
        val uri = URI(text)
        val scheme = uri.scheme?.lowercase(Locale.ROOT)
        (scheme == "http" || scheme == "https") && !uri.host.isNullOrBlank()
    } catch (_: Exception) {
        false
    }
}

fun isYoutubeUrl(raw: String): Boolean {
    if (!isHttpUrl(raw)) return false
    return try {
        val host = URI(raw.trim()).host?.lowercase(Locale.ROOT) ?: return false
        host in YOUTUBE_HOSTS
    } catch (_: Exception) {
        false
    }
}

fun itemTargetsDevice(item: RelayItem, deviceName: String, includeShared: Boolean): Boolean {
    val target = item.targetDevice.trim().lowercase(Locale.ROOT)
    val me = deviceName.trim().lowercase(Locale.ROOT)
    if (me.isNotEmpty() && target == me) return true
    if (includeShared && (target == SHARED_DEVICE_NAME.lowercase(Locale.ROOT) || target.isEmpty())) return true
    return false
}

fun itemFromSelf(item: RelayItem, deviceName: String): Boolean {
    val sender = item.senderDevice.trim().lowercase(Locale.ROOT)
    val me = deviceName.trim().lowercase(Locale.ROOT)
    return me.isNotEmpty() && sender == me && me != SHARED_DEVICE_NAME.lowercase(Locale.ROOT)
}

fun isInQuietHours(hourOfDay: Int, startHour: Int = 22, endHour: Int = 6): Boolean {
    val h = ((hourOfDay % 24) + 24) % 24
    val s = ((startHour % 24) + 24) % 24
    val e = ((endHour % 24) + 24) % 24
    if (s == e) return false
    return if (s < e) h in s until e else h >= s || h < e
}

fun nextBackoffMillis(
    attempt: Int,
    hourOfDay: Int,
    quietStart: Int = 22,
    quietEnd: Int = 6,
    normalMaxMs: Long = 30_000L,
    quietMaxMs: Long = 120_000L,
): Long {
    val quiet = isInQuietHours(hourOfDay, quietStart, quietEnd)
    val base = if (quiet) 5_000.0 else 1_500.0
    val cap = if (quiet) quietMaxMs.toDouble() else normalMaxMs.toDouble()
    val exp = attempt.coerceIn(0, 10)
    return min(cap, base * 1.8.pow(exp)).toLong()
}

fun sanitizeFilename(raw: String): String {
    val base = raw.replace('\\', '/').substringAfterLast('/')
    val cleaned = base.filter { it.code >= 0x20 && it.code != 0x7F }.trim().trim('.')
    return if (cleaned.isEmpty() || cleaned == "." || cleaned == "..") "relay-file" else cleaned.take(180)
}

fun formatBytes(bytes: Long): String {
    if (bytes < 1024L) return "$bytes B"
    val kb = bytes / 1024.0
    if (kb < 1024.0) return String.format(Locale.US, "%.1f KB", kb)
    val mb = kb / 1024.0
    if (mb < 1024.0) return String.format(Locale.US, "%.1f MB", mb)
    return String.format(Locale.US, "%.2f GB", mb / 1024.0)
}

fun relativeTimeLabel(iso: String, now: Instant = Instant.now()): String {
    if (iso.isBlank()) return ""
    return try {
        val then = Instant.parse(iso)
        val sec = Duration.between(then, now).seconds
        when {
            sec < 10 -> "now"
            sec < 60 -> "${sec}s"
            sec < 3600 -> "${sec / 60}m"
            sec < 86_400 -> "${sec / 3600}h"
            else -> "${sec / 86_400}d"
        }
    } catch (_: Exception) {
        ""
    }
}

class NotificationDeduplicator(private val maxIds: Int = 500) {
    private val order = ArrayDeque<String>()
    private val seen = HashSet<String>()

    @Synchronized
    fun loadFromJson(json: String?) {
        order.clear()
        seen.clear()
        if (json.isNullOrBlank()) return
        try {
            val arr = JSONArray(json)
            val start = (arr.length() - maxIds).coerceAtLeast(0)
            for (i in start until arr.length()) {
                val id = arr.optString(i).trim()
                if (id.isNotEmpty() && seen.add(id)) {
                    order.addLast(id)
                }
            }
        } catch (_: Exception) {
            // Ignore corrupt persisted state
        }
    }

    @Synchronized
    fun markIfNew(id: String): Boolean {
        val clean = id.trim()
        if (clean.isEmpty() || !seen.add(clean)) return false
        order.addLast(clean)
        while (order.size > maxIds) {
            seen.remove(order.removeFirst())
        }
        return true
    }

    @Synchronized
    fun has(id: String): Boolean = seen.contains(id.trim())

    @Synchronized
    fun toJson(): String {
        val arr = JSONArray()
        for (id in order) arr.put(id)
        return arr.toString()
    }
}
