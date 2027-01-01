package com.vibecoding.prodeskrelay.screentime

import android.app.AppOpsManager
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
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
    val className: String = "",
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

private data class KnownAppMeta(
    val name: String,
    val category: String,
    val color: String,
)

object ScreenTimeAggregator {
    const val TYPE_ACTIVITY_RESUMED = 1
    const val TYPE_ACTIVITY_PAUSED = 2
    const val TYPE_SCREEN_INTERACTIVE = 15
    const val TYPE_SCREEN_NON_INTERACTIVE = 16
    const val TYPE_KEYGUARD_HIDDEN = 17
    const val TYPE_KEYGUARD_SHOWN = 18
    const val TYPE_ACTIVITY_STOPPED = 23
    const val TYPE_DEVICE_SHUTDOWN = 26
    const val TYPE_DEVICE_STARTUP = 27

    // Home launchers & non-user system surfaces excluded from Digital Wellbeing totals
    val EXCLUDED_PACKAGES: Set<String> = setOf(
        "android",
        "com.android.systemui",
        "com.android.intentresolver",
        "com.google.android.permissioncontroller",
        "com.android.permissioncontroller",
        "com.google.android.packageinstaller",
        "com.android.packageinstaller",
        "com.miui.global.packageinstaller",
        "com.sec.android.app.launcher",
        "com.miui.home",
        "com.google.android.apps.nexuslauncher",
        "com.samsung.android.app.aodservice",
        "com.google.android.gms",
        "com.google.android.photopicker",
        "com.android.egg",
    )

    // Canonical display names & categories covering installed phone & Vibe-Coding apps
    private val KNOWN_ANDROID_APPS: Map<String, KnownAppMeta> = mapOf(
        // Social & Messaging
        "com.zhiliaoapp.musically" to KnownAppMeta("TikTok", "Social", "#B48EAD"),
        "com.ss.android.ugc.trill" to KnownAppMeta("TikTok", "Social", "#B48EAD"),
        "com.whatsapp" to KnownAppMeta("WhatsApp", "Social", "#B48EAD"),
        "com.snapchat.android" to KnownAppMeta("Snapchat", "Social", "#B48EAD"),
        "com.instagram.android" to KnownAppMeta("Instagram", "Social", "#B48EAD"),
        "com.discord" to KnownAppMeta("Discord", "Social", "#B48EAD"),
        "com.google.android.gm" to KnownAppMeta("Gmail", "Social", "#B48EAD"),
        "org.telegram.messenger" to KnownAppMeta("Telegram", "Social", "#B48EAD"),
        "org.thoughtcrime.securesms" to KnownAppMeta("Signal", "Social", "#B48EAD"),
        "com.google.android.apps.tachyon" to KnownAppMeta("Google Meet", "Social", "#B48EAD"),
        "com.google.android.apps.messaging" to KnownAppMeta("Messages", "Social", "#B48EAD"),
        "com.samsung.android.messaging" to KnownAppMeta("Messages", "Social", "#B48EAD"),
        // Video, Audio & Reading
        "com.google.android.youtube" to KnownAppMeta("YouTube", "Media", "#EBCB8B"),
        "app.revanced.android.youtube" to KnownAppMeta("YouTube ReVanced", "Media", "#EBCB8B"),
        "com.google.android.apps.youtube.music" to KnownAppMeta("YouTube Music", "Media", "#EBCB8B"),
        "app.revanced.android.apps.youtube.music" to KnownAppMeta("YT Music ReVanced", "Media", "#EBCB8B"),
        "com.spotify.music" to KnownAppMeta("Spotify", "Media", "#EBCB8B"),
        "eu.kanade.tachiyomi.sy" to KnownAppMeta("TachiyomiSY", "Media", "#EBCB8B"),
        "eu.kanade.tachiyomi" to KnownAppMeta("Tachiyomi", "Media", "#EBCB8B"),
        "app.mihon" to KnownAppMeta("Mihon", "Media", "#EBCB8B"),
        "com.sec.android.gallery3d" to KnownAppMeta("Gallery", "Media", "#EBCB8B"),
        "com.miui.gallery" to KnownAppMeta("Gallery", "Media", "#EBCB8B"),
        "com.google.android.apps.photos" to KnownAppMeta("Google Photos", "Media", "#EBCB8B"),
        "com.sec.android.app.camera" to KnownAppMeta("Camera", "Media", "#EBCB8B"),
        "com.android.camera" to KnownAppMeta("Camera", "Media", "#EBCB8B"),
        // Browsing
        "org.mozilla.firefox" to KnownAppMeta("Firefox", "Browsing", "#826cb6"),
        "com.android.chrome" to KnownAppMeta("Chrome", "Browsing", "#826cb6"),
        "com.brave.browser" to KnownAppMeta("Brave", "Browsing", "#826cb6"),
        "com.google.android.googlequicksearchbox" to KnownAppMeta("Google", "Browsing", "#826cb6"),
        "com.sec.android.app.sbrowser" to KnownAppMeta("Samsung Internet", "Browsing", "#826cb6"),
        // Productivity, Education & Finance
        "com.deepl.mobiletranslator" to KnownAppMeta("DeepL", "Productivity", "#81A1C1"),
        "com.fluidtouch.noteshelf3" to KnownAppMeta("Noteshelf 3", "Productivity", "#81A1C1"),
        "com.duolingo" to KnownAppMeta("Duolingo", "Productivity", "#81A1C1"),
        "com.samsung.android.calendar" to KnownAppMeta("Calendar", "Productivity", "#81A1C1"),
        "com.samsung.android.app.reminder" to KnownAppMeta("Reminder", "Productivity", "#81A1C1"),
        "com.sec.android.app.shealth" to KnownAppMeta("Samsung Health", "Productivity", "#81A1C1"),
        "de.commerzbanking.mobil" to KnownAppMeta("Commerzbank", "Productivity", "#81A1C1"),
        "at.paysafecard.android" to KnownAppMeta("paysafecard", "Productivity", "#81A1C1"),
        "com.google.android.apps.maps" to KnownAppMeta("Google Maps", "Productivity", "#81A1C1"),
        // Gaming
        "com.chess" to KnownAppMeta("Chess.com", "Gaming", "#D08770"),
        "com.samsung.android.game.gamehome" to KnownAppMeta("Gaming Hub", "Gaming", "#D08770"),
        // Utilities & System
        "com.android.vending" to KnownAppMeta("Play Store", "System", "#6C7086"),
        "com.android.settings" to KnownAppMeta("Settings", "System", "#6C7086"),
        "com.sec.android.app.myfiles" to KnownAppMeta("My Files", "System", "#6C7086"),
        "com.google.android.apps.nbu.files" to KnownAppMeta("Files by Google", "System", "#6C7086"),
        "com.google.android.documentsui" to KnownAppMeta("Files", "System", "#6C7086"),
        "com.samsung.android.goodlock" to KnownAppMeta("Good Lock", "System", "#6C7086"),
        "com.samsung.android.qstuner" to KnownAppMeta("QuickStar", "System", "#6C7086"),
        "com.samsung.android.lool" to KnownAppMeta("Device Care", "System", "#6C7086"),
        "com.samsung.android.app.sharelive" to KnownAppMeta("Quick Share", "System", "#6C7086"),
        "org.kde.kdeconnect_tp" to KnownAppMeta("KDE Connect", "System", "#6C7086"),
        "com.bshg.homeconnect.android.release" to KnownAppMeta("Home Connect", "System", "#6C7086"),
        "com.grupet.web.app" to KnownAppMeta("Grupet", "System", "#6C7086"),
        "com.wtmp.svdsoftware" to KnownAppMeta("WTMP", "System", "#6C7086"),
        "co.uk.mrwebb.wakeonlan" to KnownAppMeta("Wake On Lan", "System", "#6C7086"),
        "com.miui.securitycenter" to KnownAppMeta("Security", "System", "#6C7086"),
        // User's own Vibe-Coding apps
        "com.vibecoding.musicplayer" to KnownAppMeta("Minimal Music Player", "Media", "#EBCB8B"),
        "com.vibecoding.ytdownloader" to KnownAppMeta("YT-Downloader", "Media", "#EBCB8B"),
        "com.vibecoding.vibestore" to KnownAppMeta("VibeStore", "System", "#6C7086"),
        "com.vibecoding.prodeskrelay" to KnownAppMeta("ProDesk Relay", "System", "#6C7086"),
        "com.aistudio.fx991dex.k7m4qr" to KnownAppMeta("fx-991DE X", "Productivity", "#81A1C1"),
        "com.aistudio.deskterm.qrvm" to KnownAppMeta("DeskTerm", "Terminal", "#98C379"),
        "com.aistudio.vibehabits.zrkpx" to KnownAppMeta("VibeHabits", "Productivity", "#81A1C1"),
        "com.aistudio.omnicalc.vxbqzn" to KnownAppMeta("OmniCalc", "Productivity", "#81A1C1"),
        "com.aistudio.wrc7timer.qvlmzk" to KnownAppMeta("Rally Timer", "Gaming", "#D08770"),
        "com.aistudio.scratchpad.nqzvbt" to KnownAppMeta("Scratchpad", "Productivity", "#81A1C1"),
    )

    fun knownNameFor(pkg: String): String? = KNOWN_ANDROID_APPS[pkg]?.name
    fun knownCategoryFor(pkg: String): Pair<String, String>? =
        KNOWN_ANDROID_APPS[pkg]?.let { it.category to it.color }

    fun categoryMeta(category: Int): Pair<String, String> = when (category) {
        ApplicationInfo.CATEGORY_GAME -> "Gaming" to "#D08770"
        ApplicationInfo.CATEGORY_SOCIAL -> "Social" to "#B48EAD"
        ApplicationInfo.CATEGORY_AUDIO -> "Media" to "#EBCB8B"
        ApplicationInfo.CATEGORY_VIDEO -> "Media" to "#EBCB8B"
        ApplicationInfo.CATEGORY_IMAGE -> "Media" to "#EBCB8B"
        ApplicationInfo.CATEGORY_PRODUCTIVITY -> "Productivity" to "#81A1C1"
        ApplicationInfo.CATEGORY_NEWS -> "Browsing" to "#826cb6"
        ApplicationInfo.CATEGORY_MAPS -> "Productivity" to "#81A1C1"
        else -> "Uncategorized" to "#6C7086"
    }

    /**
     * Accurate session-pairing aggregator matching Digital Wellbeing semantics:
     * - Tracks active activities by (packageName, className) so internal screen switches
     *   inside TikTok / WhatsApp / TachiyomiSY never kill the active session.
     * - Pauses counting on SCREEN_NON_INTERACTIVE / KEYGUARD_SHOWN without dropping the
     *   top activity, and resumes cleanly on SCREEN_INTERACTIVE / KEYGUARD_HIDDEN if the
     *   user unlocks straight back into the same activity.
     * - Resets cleanly on DEVICE_SHUTDOWN / DEVICE_STARTUP.
     * - Excludes home launchers & non-user system surfaces from totals.
     * - Clips cleanly at local midnight boundaries and bins into 24 hours per day.
     */
    fun aggregate(
        events: List<UsageEventSample>,
        endDate: LocalDate,
        lookbackDays: Int,
        zone: ZoneId = ZoneId.systemDefault(),
        nowMs: Long = Long.MAX_VALUE,
        excludedPackages: Set<String> = EXCLUDED_PACKAGES,
        labelResolver: (String) -> String = { knownNameFor(it) ?: it },
        categoryResolver: (String) -> Pair<String, String> = { knownCategoryFor(it) ?: ("Uncategorized" to "#6C7086") },
    ): List<DayScreenTimeSnapshot> {
        val span = lookbackDays.coerceIn(1, 31)
        val startDate = endDate.minusDays((span - 1).toLong())
        val allDates = (0 until span).map { startDate.plusDays(it.toLong()).toString() }

        val winStartMs = startDate.atStartOfDay(zone).toInstant().toEpochMilli()
        val winEndMs = min(nowMs, endDate.plusDays(1).atStartOfDay(zone).toInstant().toEpochMilli())

        val dayTotals = allDates.associateWith { 0.0 }.toMutableMap()
        val dayHourly = allDates.associateWith { DoubleArray(24) }.toMutableMap()
        val dayApps = allDates.associateWith { HashMap<String, Double>() }.toMutableMap()

        fun recordSlice(pkg: String, startMs: Long, endMs: Long) {
            if (pkg.isBlank() || pkg in excludedPackages) return
            val s = maxOf(startMs, winStartMs)
            val e = minOf(endMs, winEndMs)
            if (e <= s) return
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

        // Home launchers clear the active foreground app; transient overlays do not
        val launcherPackages = setOf(
            "com.sec.android.app.launcher",
            "com.miui.home",
            "com.google.android.apps.nexuslauncher",
        )

        // Preserve recency order for overlapping activities within the foreground app
        val resumedStack = LinkedHashMap<String, String>() // "pkg/cls" -> pkg
        var preLockEntry: Pair<String, String>? = null
        var isScreenOn = true
        var isKeyguardShown = false
        var activeCountPkg: String? = null
        var activeCountStartMs = 0L

        fun currentForegroundPkg(): String? = resumedStack.values.lastOrNull()

        fun syncCounting(timestampMs: Long) {
            val desiredPkg = if (isScreenOn && !isKeyguardShown) currentForegroundPkg() else null
            if (desiredPkg != activeCountPkg) {
                val prev = activeCountPkg
                if (prev != null && timestampMs > activeCountStartMs) {
                    recordSlice(prev, activeCountStartMs, timestampMs)
                }
                activeCountPkg = desiredPkg
                activeCountStartMs = if (desiredPkg != null) timestampMs else 0L
            }
        }

        val sorted = events.sortedBy { it.timestampMs }
        for (ev in sorted) {
            val key = "${ev.packageName}/${ev.className}"
            when (ev.eventType) {
                TYPE_ACTIVITY_RESUMED -> {
                    if (ev.packageName in launcherPackages) {
                        // Returning to the home screen ends the previous app session
                        resumedStack.clear()
                        preLockEntry = null
                        syncCounting(ev.timestampMs)
                    } else if (ev.packageName.isNotBlank() && ev.packageName !in excludedPackages) {
                        // Opening a real app implies screen is interactive and unlocked
                        if (!isScreenOn) isScreenOn = true
                        isKeyguardShown = false
                        preLockEntry = null
                        // Drop stale entries from a previously foregrounded package
                        resumedStack.entries.removeAll { it.value != ev.packageName }
                        resumedStack.remove(key)
                        resumedStack[key] = ev.packageName
                        syncCounting(ev.timestampMs)
                    }
                }
                TYPE_ACTIVITY_PAUSED, TYPE_ACTIVITY_STOPPED -> {
                    if (resumedStack.containsKey(key)) {
                        resumedStack.remove(key)
                    } else if (ev.className.isEmpty()) {
                        // Fallback when className wasn't provided: remove entries for this package
                        resumedStack.entries.removeAll { it.value == ev.packageName }
                    }
                    if (preLockEntry?.first == key || (ev.className.isEmpty() && preLockEntry?.second == ev.packageName)) {
                        preLockEntry = null
                    }
                    syncCounting(ev.timestampMs)
                }
                TYPE_SCREEN_NON_INTERACTIVE -> {
                    syncCounting(ev.timestampMs)
                    resumedStack.entries.lastOrNull()?.let { preLockEntry = it.key to it.value }
                    resumedStack.clear()
                    isScreenOn = false
                    syncCounting(ev.timestampMs)
                }
                TYPE_SCREEN_INTERACTIVE -> {
                    isScreenOn = true
                    if (!isKeyguardShown && resumedStack.isEmpty()) {
                        preLockEntry?.let { (pk, pp) ->
                            resumedStack[pk] = pp
                            preLockEntry = null
                        }
                    }
                    syncCounting(ev.timestampMs)
                }
                TYPE_KEYGUARD_SHOWN -> {
                    syncCounting(ev.timestampMs)
                    resumedStack.entries.lastOrNull()?.let { preLockEntry = it.key to it.value }
                    resumedStack.clear()
                    isKeyguardShown = true
                    syncCounting(ev.timestampMs)
                }
                TYPE_KEYGUARD_HIDDEN -> {
                    isKeyguardShown = false
                    if (isScreenOn && resumedStack.isEmpty()) {
                        preLockEntry?.let { (pk, pp) ->
                            resumedStack[pk] = pp
                            preLockEntry = null
                        }
                    }
                    syncCounting(ev.timestampMs)
                }
                TYPE_DEVICE_SHUTDOWN, TYPE_DEVICE_STARTUP -> {
                    syncCounting(ev.timestampMs)
                    resumedStack.clear()
                    preLockEntry = null
                    activeCountPkg = null
                    activeCountStartMs = 0L
                }
            }
        }

        // Flush still-active foreground session up to window end (clamped to nowMs)
        val tail = activeCountPkg
        if (tail != null && isScreenOn && !isKeyguardShown && winEndMs > activeCountStartMs) {
            recordSlice(tail, activeCountStartMs, winEndMs)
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
    @Suppress("DEPRECATION")
    fun hasUsageAccess(context: Context): Boolean {
        val appOps = context.getSystemService(Context.APP_OPS_SERVICE) as AppOpsManager
        val mode = appOps.unsafeCheckOpNoThrow(
            AppOpsManager.OPSTR_GET_USAGE_STATS,
            Process.myUid(),
            context.packageName,
        )
        return mode == AppOpsManager.MODE_ALLOWED
    }

    fun collectRecentDays(context: Context, lookbackDays: Int = 7): List<DayScreenTimeSnapshot> {
        if (!hasUsageAccess(context)) return emptyList()
        val usm = context.getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
        val zone = ZoneId.systemDefault()
        val endDate = LocalDate.now(zone)
        val span = lookbackDays.coerceIn(1, 31)
        val startDate = endDate.minusDays((span - 1).toLong())
        // Look back 12h before start of window so overnight sessions are never clipped off
        val queryStart = startDate.atStartOfDay(zone).toInstant().toEpochMilli() - (12L * 3_600_000L)
        val nowMs = System.currentTimeMillis()

        val usageEvents = usm.queryEvents(queryStart, nowMs) ?: return emptyList()
        val samples = ArrayList<UsageEventSample>(1024)
        val event = UsageEvents.Event()
        while (usageEvents.hasNextEvent()) {
            usageEvents.getNextEvent(event)
            val t = event.eventType
            if (
                t == ScreenTimeAggregator.TYPE_ACTIVITY_RESUMED ||
                t == ScreenTimeAggregator.TYPE_ACTIVITY_PAUSED ||
                t == ScreenTimeAggregator.TYPE_ACTIVITY_STOPPED ||
                t == ScreenTimeAggregator.TYPE_SCREEN_INTERACTIVE ||
                t == ScreenTimeAggregator.TYPE_SCREEN_NON_INTERACTIVE ||
                t == ScreenTimeAggregator.TYPE_KEYGUARD_HIDDEN ||
                t == ScreenTimeAggregator.TYPE_KEYGUARD_SHOWN ||
                t == ScreenTimeAggregator.TYPE_DEVICE_SHUTDOWN ||
                t == ScreenTimeAggregator.TYPE_DEVICE_STARTUP
            ) {
                samples.add(
                    UsageEventSample(
                        packageName = event.packageName.orEmpty(),
                        timestampMs = event.timeStamp,
                        eventType = t,
                        className = event.className.orEmpty(),
                    ),
                )
            }
        }

        val pm = context.packageManager
        val labelCache = HashMap<String, String>()
        val catCache = HashMap<String, Pair<String, String>>()

        fun resolveLabel(pkg: String): String = labelCache.getOrPut(pkg) {
            ScreenTimeAggregator.knownNameFor(pkg) ?: try {
                val info = pm.getApplicationInfo(pkg, 0)
                pm.getApplicationLabel(info).toString().ifBlank { pkg }
            } catch (_: PackageManager.NameNotFoundException) {
                pkg
            }
        }

        fun resolveCategory(pkg: String): Pair<String, String> = catCache.getOrPut(pkg) {
            ScreenTimeAggregator.knownCategoryFor(pkg) ?: try {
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
