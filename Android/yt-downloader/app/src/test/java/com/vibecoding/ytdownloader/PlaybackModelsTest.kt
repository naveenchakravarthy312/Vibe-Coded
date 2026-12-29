package com.vibecoding.ytdownloader

import com.vibecoding.ytdownloader.player.HandoffDecider
import com.vibecoding.ytdownloader.player.PlaybackJson
import com.vibecoding.ytdownloader.player.PlaybackResolver
import com.vibecoding.ytdownloader.player.PlaybackSource
import com.vibecoding.ytdownloader.player.PlaybackState
import com.vibecoding.ytdownloader.player.PlaybackTrack
import com.vibecoding.ytdownloader.player.RepeatModeState
import com.vibecoding.ytdownloader.sync.LocalDocFile
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class PlaybackModelsTest {

    @Test
    fun playbackJsonRoundTripsStateAndQueue() {
        val original = PlaybackState(
            deviceId = "android-abc123",
            deviceName = "Pixel 8",
            trackId = "wRENuDrnXcs",
            trackTitle = "よるつむぎ",
            trackName = "01 - よるつむぎ [wRENuDrnXcs].mp3",
            trackPath = "/music/Offline/01 - よるつむぎ [wRENuDrnXcs].mp3",
            playlistDir = "/music/Offline",
            playlistName = "Offline",
            queue = listOf(
                PlaybackTrack(
                    path = "/music/Offline/01 - よるつむぎ [wRENuDrnXcs].mp3",
                    name = "01 - よるつむぎ [wRENuDrnXcs].mp3",
                    title = "よるつむぎ",
                    trackId = "wRENuDrnXcs",
                    index = 1,
                ),
                PlaybackTrack(
                    path = "/music/Offline/02 - ラベンダー [xJnla5sRgdk].mp3",
                    name = "02 - ラベンダー [xJnla5sRgdk].mp3",
                    title = "ラベンダー",
                    trackId = "xJnla5sRgdk",
                    index = 2,
                ),
            ),
            queueIndex = 1,
            positionSec = 102.5,
            durationSec = 234.0,
            isPlaying = true,
            shuffle = true,
            repeat = RepeatModeState.ONE,
            updatedAt = 1798476613.25,
        )

        val json = PlaybackJson.toJson(original, takeover = true, forcePersist = true, includeQueue = true)
        assertTrue(json.optBoolean("takeover"))
        assertTrue(json.optBoolean("force_persist"))
        json.put("command", "pause")
        json.put("command_target_device_id", "web-other")

        val decoded = PlaybackJson.fromJsonString(json.toString())
        assertNotNull(decoded)
        decoded!!
        assertEquals(original.deviceId, decoded.deviceId)
        assertEquals(original.deviceName, decoded.deviceName)
        assertEquals(original.trackId, decoded.trackId)
        assertEquals(original.trackTitle, decoded.trackTitle)
        assertEquals(original.trackPath, decoded.trackPath)
        assertEquals(original.playlistDir, decoded.playlistDir)
        assertEquals(original.playlistName, decoded.playlistName)
        assertEquals(2, decoded.queue.size)
        assertEquals("xJnla5sRgdk", decoded.queue[1].trackId)
        assertEquals(1, decoded.queueIndex)
        assertEquals(102.5, decoded.positionSec, 0.001)
        assertEquals(234.0, decoded.durationSec, 0.001)
        assertTrue(decoded.isPlaying)
        assertTrue(decoded.shuffle)
        assertEquals(RepeatModeState.ONE, decoded.repeat)
        assertEquals("pause", decoded.command)
        assertEquals("web-other", decoded.commandTargetDeviceId)
    }

    @Test
    fun resolveTrackPrefersLocalSafFileByTrackIdThenNameThenTitleThenStreamFallback() {
        val localFiles = listOf(
            LocalDocFile("d1", "content://saf/1", "09 - Renamed Locally [wRENuDrnXcs].mp3", 1000),
            LocalDocFile("d2", "content://saf/2", "02 - Exact Name.mp3", 1000),
            LocalDocFile("d3", "content://saf/3", "15 - 本当だよ.mp3", 1000),
            LocalDocFile("tmp", "content://saf/tmp", "__tmp_sync_01 - Ignored [aaaaaaaaaaa].mp3", 1000),
            LocalDocFile("txt", "content://saf/txt", "notes.txt", 100),
        )

        // 1. Match by track_id beats different filename & server path
        val byId = PlaybackResolver.resolveTrack(
            track = PlaybackTrack(
                path = "/music/Offline/01 - よるつむぎ [wRENuDrnXcs].mp3",
                name = "01 - よるつむぎ [wRENuDrnXcs].mp3",
                title = "よるつむぎ",
                trackId = "wRENuDrnXcs",
            ),
            localFiles = localFiles,
            serverBaseUrl = "http://192.168.2.66:8082",
            serverToken = "secret",
        )
        assertNotNull(byId)
        assertEquals(PlaybackSource.LOCAL, byId!!.source)
        assertEquals("content://saf/1", byId.uriString)

        // 2. Match by exact filename when track_id is absent
        val byName = PlaybackResolver.resolveTrack(
            track = PlaybackTrack(
                path = "/music/Offline/02 - Exact Name.mp3",
                name = "02 - Exact Name.mp3",
                title = "Exact Name",
                trackId = "",
            ),
            localFiles = localFiles,
            serverBaseUrl = "http://192.168.2.66:8082",
            serverToken = "",
        )
        assertNotNull(byName)
        assertEquals(PlaybackSource.LOCAL, byName!!.source)
        assertEquals("content://saf/2", byName.uriString)

        // 3. Match by normalized title
        val byTitle = PlaybackResolver.resolveTrack(
            track = PlaybackTrack(
                path = "/music/Offline/03 - 本当だよ [bbbbbbbbbbb].mp3",
                name = "03 - 本当だよ [bbbbbbbbbbb].mp3",
                title = "本当だよ",
                trackId = "bbbbbbbbbbb",
            ),
            localFiles = localFiles,
            serverBaseUrl = "http://192.168.2.66:8082",
            serverToken = "",
        )
        assertNotNull(byTitle)
        assertEquals(PlaybackSource.LOCAL, byTitle!!.source)
        assertEquals("content://saf/3", byTitle.uriString)

        // 4. Fallback to LAN stream URL with token when not on phone
        val streamed = PlaybackResolver.resolveTrack(
            track = PlaybackTrack(
                path = "/music/Offline/04 - Remote Only [ccccccccccc].mp3",
                name = "04 - Remote Only [ccccccccccc].mp3",
                title = "Remote Only",
                trackId = "ccccccccccc",
            ),
            localFiles = localFiles,
            serverBaseUrl = "http://192.168.2.66:8082/",
            serverToken = "tok123",
        )
        assertNotNull(streamed)
        assertEquals(PlaybackSource.STREAM, streamed!!.source)
        assertTrue(streamed.uriString.startsWith("http://192.168.2.66:8082/api/file?path="))
        assertTrue(streamed.uriString.endsWith("&token=tok123"))

        // 5. Offline with no server URL and track missing locally -> null
        val offlineMissing = PlaybackResolver.resolveTrack(
            track = PlaybackTrack(
                path = "/music/Offline/04 - Remote Only [ccccccccccc].mp3",
                name = "04 - Remote Only [ccccccccccc].mp3",
                title = "Remote Only",
                trackId = "ccccccccccc",
            ),
            localFiles = localFiles,
            serverBaseUrl = "",
            serverToken = "",
        )
        assertNull(offlineMissing)
    }

    @Test
    fun filterAndSortLocalDocsOrdersByLeadingIndexAndIgnoresTemps() {
        val docs = listOf(
            LocalDocFile("1", "content://1", "10 - Tenth.mp3", 10),
            LocalDocFile("2", "content://2", "02 - Second.mp3", 10),
            LocalDocFile("3", "content://3", "__tmp_sync_01 - Temp.mp3", 10),
            LocalDocFile("4", "content://4", "cover.jpg", 10),
            LocalDocFile("5", "content://5", "01 - First.opus", 10),
        )
        val sorted = PlaybackResolver.filterAndSortLocalDocs(docs)
        assertEquals(listOf("01 - First.opus", "02 - Second.mp3", "10 - Tenth.mp3"), sorted.map { it.name })
    }

    @Test
    fun handoffDeciderHandlesTakeoverPauseBannerAndTimeFormatting() {
        val remotePlaying = PlaybackState(
            deviceId = "web-laptop",
            deviceName = "hphouse",
            trackId = "wRENuDrnXcs",
            trackTitle = "よるつむぎ",
            positionSec = 102.0,
            isPlaying = true,
            updatedAt = 2000.0,
            command = "pause",
            commandTargetDeviceId = "android-me",
        )

        assertTrue(HandoffDecider.shouldPauseLocal(remotePlaying, "android-me", localIsPlaying = true))
        assertFalse(HandoffDecider.shouldPauseLocal(remotePlaying, "android-me", localIsPlaying = false))
        assertFalse(HandoffDecider.shouldPauseLocal(remotePlaying.copy(deviceId = "android-me", command = ""), "android-me", localIsPlaying = true))

        assertTrue(
            HandoffDecider.shouldShowHandoff(
                remote = remotePlaying,
                myDeviceId = "android-me",
                localIsPlaying = false,
                lastLocalUpdateSec = 1500.0,
                dismissedRemoteTs = 1000.0,
            )
        )
        // Dismissed same timestamp -> hide
        assertFalse(
            HandoffDecider.shouldShowHandoff(
                remote = remotePlaying,
                myDeviceId = "android-me",
                localIsPlaying = false,
                lastLocalUpdateSec = 1500.0,
                dismissedRemoteTs = 2000.0,
            )
        )
        // Same device -> never show banner
        assertFalse(
            HandoffDecider.shouldShowHandoff(
                remote = remotePlaying.copy(deviceId = "android-me"),
                myDeviceId = "android-me",
                localIsPlaying = false,
                lastLocalUpdateSec = 0.0,
                dismissedRemoteTs = 0.0,
            )
        )

        assertEquals("0:00", HandoffDecider.formatTime(0.0))
        assertEquals("1:42", HandoffDecider.formatTime(102.9))
        assertEquals("1:02:05", HandoffDecider.formatTime(3725.0))
    }
}
