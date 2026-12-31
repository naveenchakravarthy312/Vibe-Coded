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
}
