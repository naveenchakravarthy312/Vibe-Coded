package com.vibecoding.prodeskrelay.screentime

import android.app.AppOpsManager
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.os.Build
import android.os.Process
import org.json.JSONArray
import org.json.JSONObject
import java.security.MessageDigest
import java.time.Instant
import java.time.LocalDate
import java.time.LocalDateTime
import java.time.LocalTime
import java.time.ZoneId
import kotlin.math.min
import kotlin.math.roundToInt

data class UsageEventSample(
    val packageName: String,
    val timestampMs: Long,
    val eventType: Int,
)

data class AppUsageSnapshot(
    val appId: String,
    val appName: String,
    val category: String,
    val color: String,
    val seconds: Int,
)

data class DayScreenTimeSnapshot(
    val date: String,
    val totalSeconds: Int,
    val afkSeconds: Int,
    val hourly: List<Int>,
    val apps: List<AppUsageSnapshot>,
) {
    fun toJson(): JSONObject = JSONObject().apply {
        put("date", date)
        put("total_seconds", totalSeconds)
        put("afk_seconds", afkSeconds)
        put("hourly", JSONArray().apply { hourly.forEach { put(it) } })
        put(
            "apps",
            JSONArray().apply {
                apps.forEach { a ->
                    put(
                        JSONObject().apply {
                            put("app_id", a.appId)
                            put("app_name", a.appName)
                            put("category", a.category)
                            put("color", a.color)
                            put("seconds", a.seconds)
                        },
                    )
                }
            },
        )
    }

    fun contentHash(): String {
        val bytes = toJson().toString().toByteArray(Charsets.UTF_8)
        return MessageDigest.getInstance("SHA-256").digest(bytes).joinToString("") { "%02x".format(it) }
    }
}

object ScreenTimeAggregator {
    const val TYPE_ACTIVITY_RESUMED = 1
    const val TYPE_ACTIVITY_PAUSED = 2
    const val TYPE_SCREEN_INTERACTIVE = 15
    const val TYPE_SCREEN_NON_INTERACTIVE = 16
    const val TYPE_KEYGUARD_SHOWN = 18
    const val TYPE_ACTIVITY_STOPPED = 23

    fun categoryMeta(category: Int): Pair<String, String> = when (category) {
        ApplicationInfo.CATEGORY_GAME -> "Gaming" to "#D08770"
        ApplicationInfo.CATEGORY_SOCIAL -> "Social" to "#826cb6"
        ApplicationInfo.CATEGORY_AUDIO -> "Audio" to "#EBCB8B"
        ApplicationInfo.CATEGORY_VIDEO -> "Video" to "#E06C75"
        ApplicationInfo.CATEGORY_PRODUCTIVITY -> "Productivity" to "#88C0D0"
        ApplicationInfo.CATEGORY_NEWS -> "News" to "#81A1C1"
        ApplicationInfo.CATEGORY_MAPS -> "Maps" to "#98C379"
        ApplicationInfo.CATEGORY_IMAGE -> "Media" to "#B48EAD"
        else -> "Uncategorized" to "#6C7086"
    }

    /**
     * Pure Kotlin session-pairing aggregator (easy to JVM-unit-test without Robolectric).
     * Pairs ACTIVITY_RESUMED -> PAUSED/STOPPED/SCREEN_NON_INTERACTIVE/KEYGUARD_SHOWN,
     * clips accurately at local midnight boundaries, and bins into 24 hours per day.
     */
    fun aggregate(
        events: List<UsageEventSample>,
        endDate: LocalDate,
        lookbackDays: Int,
        zone: ZoneId = ZoneId.systemDefault(),
        nowMs: Long = Long.MAX_VALUE,
        labelResolver: (String) -> String = { it },
        categoryResolver: (String) -> Pair<String, String> = { "Uncategorized" to "#6C7086" },
    ): List<DayScreenTimeSnapshot> {
        val span = lookbackDays.coerceIn(1, 31)
        val startDate = endDate.minusDays((span - 1).toLong())
        val allDates = (0 until span).map { startDate.plusDays(it.toLong()).toString() }

        val winStartMs = startDate.atStartOfDay(zone).toInstant().toEpochMilli()
        val winEndMs = min(nowMs, endDate.plusDays(1).atStartOfDay(zone).toInstant().toEpochMilli())

        val dayTotals = allDates.associateWith { 0.0 }.toMutableMap()
        val dayHourly = allDates.associateWith { DoubleArray(24) }.toMutableMap()
        val dayApps = allDates.associateWith { HashMap<String, Double>() }.toMutableMap()

        var activePkg: String? = null
        var activeStartMs = 0L

        fun recordSlice(pkg: String, startMs: Long, endMs: Long) {
            val s = maxOf(startMs, winStartMs)
            val e = minOf(endMs, winEndMs)
            if (e <= s || pkg.isBlank()) return
            var cur = s
            while (cur < e) {
                val zdt = Instant.ofEpochMilli(cur).atZone(zone)
                val nextHourMs = LocalDateTime.of(zdt.toLocalDate(), LocalTime.of(zdt.hour, 0))
                    .plusHours(1)
                    .atZone(zone)
                    .toInstant()
                    .toEpochMilli()
                val nxt = if (nextHourMs > cur) minOf(e, nextHourMs) else minOf(e, cur + 3_600_000L)
                val durSec = (nxt - cur) / 1000.0
                val dIso = zdt.toLocalDate().toString()
                val hr = zdt.hour
                if (dIso in dayTotals) {
                    dayTotals[dIso] = (dayTotals[dIso] ?: 0.0) + durSec
                    if (hr in 0..23) {
                        dayHourly[dIso]?.let { it[hr] += durSec }
                    }
                    dayApps[dIso]?.let { map ->
                        map[pkg] = (map[pkg] ?: 0.0) + durSec
                    }
                }
                cur = nxt
            }
        }

        val sorted = events.sortedBy { it.timestampMs }
        for (ev in sorted) {
            when (ev.eventType) {
                TYPE_ACTIVITY_RESUMED -> {
                    val prev = activePkg
                    if (prev != null && ev.timestampMs > activeStartMs) {
                        recordSlice(prev, activeStartMs, ev.timestampMs)
                    }
                    activePkg = ev.packageName
                    activeStartMs = ev.timestampMs
                }
                TYPE_ACTIVITY_PAUSED, TYPE_ACTIVITY_STOPPED -> {
                    val cur = activePkg
                    if (cur != null && cur == ev.packageName) {
                        if (ev.timestampMs > activeStartMs) {
                            recordSlice(cur, activeStartMs, ev.timestampMs)
                        }
                        activePkg = null
                        activeStartMs = 0L
                    }
                }
                TYPE_SCREEN_NON_INTERACTIVE, TYPE_KEYGUARD_SHOWN -> {
                    val cur = activePkg
                    if (cur != null) {
                        if (ev.timestampMs > activeStartMs) {
                            recordSlice(cur, activeStartMs, ev.timestampMs)
                        }
                        activePkg = null
                        activeStartMs = 0L
                    }
                }
            }
        }

        // Flush still-active foreground session up to window end (clamped to nowMs)
        val tail = activePkg
        if (tail != null && winEndMs > activeStartMs) {
            recordSlice(tail, activeStartMs, winEndMs)
        }

        return allDates.map { dIso ->
            val hourly = (dayHourly[dIso] ?: DoubleArray(24)).map { it.roundToInt() }
            val appsMap = dayApps[dIso].orEmpty()
            val apps = appsMap.entries
                .mapNotNull { (pkg, secs) ->
                    val s = secs.roundToInt()
                    if (s <= 0) return@mapNotNull null
                    val (cat, color) = categoryResolver(pkg)
                    AppUsageSnapshot(
                        appId = pkg,
                        appName = labelResolver(pkg),
                        category = cat,
                        color = color,
                        seconds = s,
                    )
                }
                .sortedWith(compareByDescending<AppUsageSnapshot> { it.seconds }.thenBy { it.appName.lowercase() })
                .take(300)

            DayScreenTimeSnapshot(
                date = dIso,
                totalSeconds = (dayTotals[dIso] ?: 0.0).roundToInt(),
                afkSeconds = 0,
                hourly = hourly,
                apps = apps,
            )
        }
    }
}

object ScreenTimeCollector {
    fun hasUsageAccess(context: Context): Boolean {
        val appOps = context.getSystemService(Context.APP_OPS_SERVICE) as AppOpsManager
        val mode = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            appOps.unsafeCheckOpNoThrow(
                AppOpsManager.OPSTR_GET_USAGE_STATS,
                Process.myUid(),
                context.packageName,
            )
        } else {
            @Suppress("DEPRECATION")
            appOps.checkOpNoThrow(
                AppOpsManager.OPSTR_GET_USAGE_STATS,
                Process.myUid(),
                context.packageName,
            )
        }
        return mode == AppOpsManager.MODE_ALLOWED
    }

    fun collectRecentDays(context: Context, lookbackDays: Int = 7): List<DayScreenTimeSnapshot> {
        if (!hasUsageAccess(context)) return emptyList()
        val usm = context.getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
        val zone = ZoneId.systemDefault()
        val endDate = LocalDate.now(zone)
        val span = lookbackDays.coerceIn(1, 31)
        val startDate = endDate.minusDays((span - 1).toLong())
        val queryStart = startDate.atStartOfDay(zone).toInstant().toEpochMilli() - 60_000L
        val nowMs = System.currentTimeMillis()

        val usageEvents = usm.queryEvents(queryStart, nowMs) ?: return emptyList()
        val samples = ArrayList<UsageEventSample>(512)
        val event = UsageEvents.Event()
        while (usageEvents.hasNextEvent()) {
            usageEvents.getNextEvent(event)
            val t = event.eventType
            if (
                t == ScreenTimeAggregator.TYPE_ACTIVITY_RESUMED ||
                t == ScreenTimeAggregator.TYPE_ACTIVITY_PAUSED ||
                t == ScreenTimeAggregator.TYPE_ACTIVITY_STOPPED ||
                t == ScreenTimeAggregator.TYPE_SCREEN_NON_INTERACTIVE ||
                t == ScreenTimeAggregator.TYPE_KEYGUARD_SHOWN
            ) {
                samples.add(UsageEventSample(event.packageName.orEmpty(), event.timeStamp, t))
            }
        }

        val pm = context.packageManager
        val labelCache = HashMap<String, String>()
        val catCache = HashMap<String, Pair<String, String>>()

        fun resolveLabel(pkg: String): String = labelCache.getOrPut(pkg) {
            try {
                val info = pm.getApplicationInfo(pkg, 0)
                pm.getApplicationLabel(info).toString().ifBlank { pkg }
            } catch (_: PackageManager.NameNotFoundException) {
                pkg
            }
        }

        fun resolveCategory(pkg: String): Pair<String, String> = catCache.getOrPut(pkg) {
            try {
                val info = pm.getApplicationInfo(pkg, 0)
                ScreenTimeAggregator.categoryMeta(info.category)
            } catch (_: PackageManager.NameNotFoundException) {
                "Uncategorized" to "#6C7086"
            }
        }

        return ScreenTimeAggregator.aggregate(
            events = samples,
            endDate = endDate,
            lookbackDays = span,
            zone = zone,
            nowMs = nowMs,
            labelResolver = ::resolveLabel,
            categoryResolver = ::resolveCategory,
        )
    }
}
