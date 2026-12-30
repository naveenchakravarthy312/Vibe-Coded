package com.vibecoding.prodeskrelay

import com.vibecoding.prodeskrelay.model.NotificationDeduplicator
import com.vibecoding.prodeskrelay.model.RelayJson
import com.vibecoding.prodeskrelay.model.formatBytes
import com.vibecoding.prodeskrelay.model.isHttpUrl
import com.vibecoding.prodeskrelay.model.isInQuietHours
import com.vibecoding.prodeskrelay.model.isYoutubeUrl
import com.vibecoding.prodeskrelay.model.itemFromSelf
import com.vibecoding.prodeskrelay.model.itemTargetsDevice
import com.vibecoding.prodeskrelay.model.nextBackoffMillis
import com.vibecoding.prodeskrelay.model.sanitizeFilename
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class RelayUnitTests {

    @Test
    fun parseItemsAndDevicesJson() {
        val itemsJson = """
            {
              "ok": true,
              "items": [
                {
                  "id": "abc123",
                  "kind": "url",
                  "content": "https://music.youtube.com/watch?v=dQw4w9WgXcQ",
                  "sender_device": "hphouse",
                  "target_device": "Redmi Note 13",
                  "pinned": true,
                  "done": false,
                  "created_at": "2026-12-30T12:00:00Z"
                }
              ]
            }
        """.trimIndent()
        val items = RelayJson.parseItems(itemsJson)
        assertEquals(1, items.size)
        val item = items[0]
        assertEquals("abc123", item.id)
        assertTrue(item.isYoutube)
        assertTrue(item.pinned)
        assertFalse(item.done)
        assertTrue(itemTargetsDevice(item, "Redmi Note 13", includeShared = false))
        assertFalse(itemTargetsDevice(item, "MacBook Air", includeShared = true))
        assertTrue(itemFromSelf(item, "hphouse"))
        assertFalse(itemFromSelf(item, "Redmi Note 13"))

        val devicesJson = """
            {
              "ok": true,
              "devices": [
                {"id": "shared", "name": "Any / Shared", "is_shared": true, "online": null, "unread_count": 2},
                {"id": "hphouse", "name": "hphouse", "ip": "192.168.2.226", "mac": "AA:BB:CC:DD:EE:FF", "online": true, "unread_count": 1}
              ]
            }
        """.trimIndent()
        val devices = RelayJson.parseDevices(devicesJson)
        assertEquals(2, devices.size)
        assertNull(devices[0].online)
        assertEquals(true, devices[1].online)
        assertTrue(devices[1].canWake)
    }

    @Test
    fun notificationDeduplicatorEvictsOldAndRoundTrips() {
        val dedup = NotificationDeduplicator(maxIds = 3)
        assertTrue(dedup.markIfNew("a"))
        assertFalse(dedup.markIfNew("a"))
        assertTrue(dedup.markIfNew("b"))
        assertTrue(dedup.markIfNew("c"))
        assertTrue(dedup.markIfNew("d"))
        assertFalse(dedup.has("a"))
        assertTrue(dedup.has("d"))

        val json = dedup.toJson()
        val restored = NotificationDeduplicator(maxIds = 3)
        restored.loadFromJson(json)
        assertFalse(restored.has("a"))
        assertTrue(restored.has("b"))
        assertTrue(restored.has("c"))
        assertTrue(restored.has("d"))
    }

    @Test
    fun quietHoursAndBackoffTiming() {
        assertTrue(isInQuietHours(22))
        assertTrue(isInQuietHours(0))
        assertTrue(isInQuietHours(5))
        assertFalse(isInQuietHours(6))
        assertFalse(isInQuietHours(15))

        val day0 = nextBackoffMillis(attempt = 0, hourOfDay = 15)
        val night0 = nextBackoffMillis(attempt = 0, hourOfDay = 2)
        assertTrue(night0 > day0)
        assertEquals(30_000L, nextBackoffMillis(attempt = 15, hourOfDay = 15))
        assertEquals(120_000L, nextBackoffMillis(attempt = 15, hourOfDay = 2))
    }

    @Test
    fun youtubeAndUrlDetection() {
        assertTrue(isYoutubeUrl("https://youtube.com/watch?v=abc"))
        assertTrue(isYoutubeUrl("https://music.youtube.com/playlist?list=PL123"))
        assertTrue(isYoutubeUrl("https://youtu.be/abc123"))
        assertFalse(isYoutubeUrl("https://example.com/watch?v=abc"))
        assertFalse(isHttpUrl("javascript:alert(1)"))
        assertTrue(isHttpUrl("http://192.168.2.66:8083"))
    }

    @Test
    fun filenameAndBytesHelpers() {
        assertEquals("photo.png", sanitizeFilename("../../evil/photo.png"))
        assertEquals("notes.txt", sanitizeFilename("C:\\tmp\\notes.txt"))
        assertEquals("512 B", formatBytes(512))
        assertEquals("2.0 KB", formatBytes(2048))
    }
}
