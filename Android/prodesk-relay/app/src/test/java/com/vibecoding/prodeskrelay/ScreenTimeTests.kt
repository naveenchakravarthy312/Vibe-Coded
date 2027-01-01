package com.vibecoding.prodeskrelay

import com.vibecoding.prodeskrelay.model.RelayJson
import com.vibecoding.prodeskrelay.model.formatDuration
import com.vibecoding.prodeskrelay.screentime.ScreenTimeAggregator
import com.vibecoding.prodeskrelay.screentime.UsageEventSample
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test
import java.time.LocalDate
import java.time.LocalDateTime
import java.time.ZoneOffset

class ScreenTimeTests {

    @Test
    fun sessionPairingMidnightSplitAndHourlyBins() {
        val zone = ZoneOffset.UTC
        fun ts(y: Int, m: Int, d: Int, h: Int, min: Int): Long =
            LocalDateTime.of(y, m, d, h, min).toInstant(zone).toEpochMilli()

        val events = listOf(
            // Game spans midnight 2026-12-29 23:30 -> 2026-12-30 00:30 (closed by screen off)
            UsageEventSample("com.example.game", ts(2026, 12, 29, 23, 30), ScreenTimeAggregator.TYPE_ACTIVITY_RESUMED),
            UsageEventSample("android", ts(2026, 12, 30, 0, 30), ScreenTimeAggregator.TYPE_SCREEN_NON_INTERACTIVE),
            // Browser spans hour boundary 2026-12-30 10:45 -> 11:15 (closed by ACTIVITY_PAUSED)
            UsageEventSample("org.mozilla.firefox", ts(2026, 12, 30, 10, 45), ScreenTimeAggregator.TYPE_ACTIVITY_RESUMED),
            UsageEventSample("org.mozilla.firefox", ts(2026, 12, 30, 11, 15), ScreenTimeAggregator.TYPE_ACTIVITY_PAUSED),
            // Stale pause for non-active app is ignored
            UsageEventSample("com.other.app", ts(2026, 12, 30, 11, 20), ScreenTimeAggregator.TYPE_ACTIVITY_STOPPED),
            // Chat session closed by KEYGUARD_SHOWN
            UsageEventSample("org.signal", ts(2026, 12, 30, 14, 0), ScreenTimeAggregator.TYPE_ACTIVITY_RESUMED),
            UsageEventSample("android", ts(2026, 12, 30, 14, 10), ScreenTimeAggregator.TYPE_KEYGUARD_SHOWN),
        )

        val days = ScreenTimeAggregator.aggregate(
            events = events,
            endDate = LocalDate.of(2026, 12, 30),
            lookbackDays = 2,
            zone = zone,
            nowMs = ts(2026, 12, 30, 18, 0),
            labelResolver = { pkg ->
                when (pkg) {
                    "com.example.game" -> "War Thunder"
                    "org.mozilla.firefox" -> "Firefox"
                    "org.signal" -> "Signal"
                    else -> pkg
                }
            },
            categoryResolver = { pkg ->
                when (pkg) {
                    "com.example.game" -> "Gaming" to "#D08770"
                    "org.mozilla.firefox" -> "Browsing" to "#826cb6"
                    else -> "Social" to "#826cb6"
                }
            },
        )

        assertEquals(listOf("2026-12-29", "2026-12-30"), days.map { it.date })

        val d29 = days[0]
        assertEquals(1800, d29.totalSeconds)
        assertEquals(1800, d29.hourly[23])
        assertEquals("War Thunder", d29.apps[0].appName)
        assertEquals("Gaming", d29.apps[0].category)

        val d30 = days[1]
        assertEquals(4200, d30.totalSeconds) // 30m game + 30m firefox + 10m signal
        assertEquals(1800, d30.hourly[0])
        assertEquals(900, d30.hourly[10])
        assertEquals(900, d30.hourly[11])
        assertEquals(600, d30.hourly[14])

        // JSON serialization & hash stability
        val json = d30.toJson()
        assertEquals("2026-12-30", json.getString("date"))
        assertEquals(4200, json.getInt("total_seconds"))
        assertEquals(24, json.getJSONArray("hourly").length())
        assertEquals(3, json.getJSONArray("apps").length())
        assertEquals(d30.contentHash(), d30.contentHash())
    }

    @Test
    fun parseScreenTimeReportAndFormatDuration() {
        val raw = """
            {
              "ok": true,
              "days": 7,
              "date": "2026-12-30",
              "total_seconds": 5400,
              "afk_seconds": 600,
              "devices": [
                {"device_name": "hphouse", "total_seconds": 3600, "afk_seconds": 600, "source": "vibewatch", "last_synced": "2026-12-30T15:00:00Z"},
                {"device_name": "Redmi Note 13", "total_seconds": 1800, "afk_seconds": 0, "source": "android_usage_stats", "last_synced": "2026-12-30T15:05:00Z"}
              ],
              "apps": [
                {"app_id": "zen-bin", "app_name": "Zen", "category": "Browsing", "color": "#826cb6", "seconds": 4200}
              ]
            }
        """.trimIndent()

        val report = RelayJson.parseScreenTimeReport(raw)
        assertEquals(7, report.days)
        assertEquals(5400, report.totalSeconds)
        assertEquals(2, report.devices.size)
        assertEquals("Zen", report.apps[0].appName)
        assertTrue(formatDuration(3660) == "1h 01m")
        assertTrue(formatDuration(45) == "< 1m")
        assertTrue(formatDuration(0) == "0m")
    }

    @Test
    fun overlappingActivitiesLockUnlockAndLauncherExclusion() {
        val zone = ZoneOffset.UTC
        fun ts(h: Int, m: Int, s: Int = 0): Long =
            LocalDateTime.of(2027, 1, 1, h, m, s).toInstant(zone).toEpochMilli()

        val events = listOf(
            // WhatsApp: ActivityA resumes, user taps a chat (ActivityB resumes BEFORE ActivityA pauses!)
            UsageEventSample("com.whatsapp", ts(10, 0, 0), ScreenTimeAggregator.TYPE_ACTIVITY_RESUMED, "HomeActivity"),
            UsageEventSample("com.whatsapp", ts(10, 5, 0), ScreenTimeAggregator.TYPE_ACTIVITY_RESUMED, "ConversationActivity"),
            UsageEventSample("com.whatsapp", ts(10, 5, 1), ScreenTimeAggregator.TYPE_ACTIVITY_PAUSED, "HomeActivity"),
            // Lock screen at 10:20, unlock straight back into ConversationActivity at 10:30 (no re-RESUMED!)
            UsageEventSample("android", ts(10, 20, 0), ScreenTimeAggregator.TYPE_SCREEN_NON_INTERACTIVE),
            UsageEventSample("android", ts(10, 20, 0), ScreenTimeAggregator.TYPE_KEYGUARD_SHOWN),
            UsageEventSample("android", ts(10, 30, 0), ScreenTimeAggregator.TYPE_SCREEN_INTERACTIVE),
            UsageEventSample("android", ts(10, 30, 0), ScreenTimeAggregator.TYPE_KEYGUARD_HIDDEN),
            // User leaves to home launcher at 10:40 (launcher must be excluded from total)
            UsageEventSample("com.sec.android.app.launcher", ts(10, 40, 0), ScreenTimeAggregator.TYPE_ACTIVITY_RESUMED, "Launcher"),
            UsageEventSample("com.whatsapp", ts(10, 40, 1), ScreenTimeAggregator.TYPE_ACTIVITY_PAUSED, "ConversationActivity"),
            // Missed KEYGUARD_HIDDEN recovery: real app resumes while keyguard flag was still set
            UsageEventSample("android", ts(10, 50, 0), ScreenTimeAggregator.TYPE_KEYGUARD_SHOWN),
            UsageEventSample("eu.kanade.tachiyomi.sy", ts(11, 0, 0), ScreenTimeAggregator.TYPE_ACTIVITY_RESUMED, "ReaderActivity"),
            UsageEventSample("eu.kanade.tachiyomi.sy", ts(11, 21, 0), ScreenTimeAggregator.TYPE_ACTIVITY_PAUSED, "ReaderActivity"),
        )

        val days = ScreenTimeAggregator.aggregate(
            events = events,
            endDate = LocalDate.of(2027, 1, 1),
            lookbackDays = 1,
            zone = zone,
            nowMs = ts(12, 0, 0),
        )
        val today = days[0]
        // WhatsApp: 20m (10:00-10:20) + 10m (10:30-10:40) = 30m (1800s)
        // TachiyomiSY: 21m (11:00-11:21) = 1260s
        // Total: 51m (3060s), launcher excluded!
        assertEquals(3060, today.totalSeconds)
        assertEquals(2, today.apps.size)
        assertEquals("WhatsApp", today.apps[0].appName)
        assertEquals("Social", today.apps[0].category)
        assertEquals(1800, today.apps[0].seconds)
        assertEquals("TachiyomiSY", today.apps[1].appName)
        assertEquals(1260, today.apps[1].seconds)
    }
}
