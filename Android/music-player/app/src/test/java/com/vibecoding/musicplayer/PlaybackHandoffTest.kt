package com.vibecoding.musicplayer

import com.vibecoding.musicplayer.data.RepeatMode
import com.vibecoding.musicplayer.data.Track
import com.vibecoding.musicplayer.handoff.HandoffDecider
import com.vibecoding.musicplayer.handoff.HandoffJson
import com.vibecoding.musicplayer.handoff.HandoffTrackResolver
import com.vibecoding.musicplayer.handoff.RemotePlaybackState
import com.vibecoding.musicplayer.handoff.RemoteTrackEntry
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class PlaybackHandoffTest {

    @Test
    fun handoffJsonRoundTripsStateAndQueue() {
        val original = RemotePlaybackState(
            deviceId = "android-abc123",
            deviceName = "Pixel 8",
            trackId = "wRENuDrnXcs",
            trackTitle = "よるつむぎ",
            trackName = "01 - よるつむぎ [wRENuDrnXcs].mp3",
            trackPath = "/srv/media/Offline/01 - よるつむぎ [wRENuDrnXcs].mp3",
            playlistDir = "/srv/media/Offline",
            playlistName = "Offline",
            queue = listOf(
                RemoteTrackEntry(
                    path = "/srv/media/Offline/01 - よるつむぎ [wRENuDrnXcs].mp3",
                    name = "01 - よるつむぎ [wRENuDrnXcs].mp3",
                    title = "よるつむぎ",
                    trackId = "wRENuDrnXcs",
                    index = 1,
                )
            ),
            queueIndex = 0,
            positionSec = 102.5,
            durationSec = 230.0,
            isPlaying = true,
            shuffle = true,
            repeat = RepeatMode.ONE,
            updatedAt = 1798476613.25,
        )

        val json = HandoffJson.toJson(original, takeover = true, forcePersist = true, includeQueue = true)
        assertTrue(json.optBoolean("takeover"))
        assertTrue(json.optBoolean("force_persist"))
        json.put("command", "pause")
        json.put("command_target_device_id", "linux-hphouse")

        val decoded = HandoffJson.fromJsonString(json.toString())
        assertNotNull(decoded)
        decoded!!
        assertEquals(original.deviceId, decoded.deviceId)
        assertEquals(original.trackId, decoded.trackId)
        assertEquals(original.trackTitle, decoded.trackTitle)
        assertEquals(1, decoded.queue.size)
        assertEquals(RepeatMode.ONE, decoded.repeat)
        assertEquals(102.5, decoded.positionSec, 0.001)
        assertEquals("pause", decoded.command)
        assertEquals("linux-hphouse", decoded.commandTargetDeviceId)
    }

    @Test
    fun resolverPrefersLocalTracksOfflineFirstBeforeLanStreamFallback() {
        val localTracks = listOf(
            Track(uri = "content://saf/1", displayName = "09 - Renamed [wRENuDrnXcs].mp3", title = "Renamed"),
            Track(uri = "content://saf/2", displayName = "02 - Exact Name.mp3", title = "Exact Name"),
            Track(uri = "content://saf/3", displayName = "15 - 本当だよ.mp3", title = "本当だよ"),
        )

        // 1. Track ID match wins over remote server path
        val byId = HandoffTrackResolver.resolveTrack(
            entry = RemoteTrackEntry(
                path = "/srv/media/Offline/01 - よるつむぎ [wRENuDrnXcs].mp3",
                name = "01 - よるつむぎ [wRENuDrnXcs].mp3",
                title = "よるつむぎ",
                trackId = "wRENuDrnXcs",
            ),
            localTracks = localTracks,
            serverUrl = "http://192.168.2.66:8082",
            serverToken = "tok",
        )
        assertNotNull(byId)
        assertFalse(byId!!.isRemoteStream)
        assertEquals("content://saf/1", byId.uri)
        assertEquals("/srv/media/Offline/01 - よるつむぎ [wRENuDrnXcs].mp3", byId.remotePath)

        // 2. Exact filename match
        val byName = HandoffTrackResolver.resolveTrack(
            entry = RemoteTrackEntry(path = "/srv/media/02 - Exact Name.mp3", name = "02 - Exact Name.mp3"),
            localTracks = localTracks,
            serverUrl = "http://192.168.2.66:8082",
            serverToken = "",
        )
        assertNotNull(byName)
        assertEquals("content://saf/2", byName!!.uri)

        // 3. Normalized Unicode title match
        val byTitle = HandoffTrackResolver.resolveTrack(
            entry = RemoteTrackEntry(
                path = "/srv/media/03 - 本当だよ [bbbbbbbbbbb].mp3",
                name = "03 - 本当だよ [bbbbbbbbbbb].mp3",
                title = "本当だよ",
                trackId = "bbbbbbbbbbb",
            ),
            localTracks = localTracks,
            serverUrl = "http://192.168.2.66:8082",
            serverToken = "",
        )
        assertNotNull(byTitle)
        assertEquals("content://saf/3", byTitle!!.uri)

        // 4. Fallback to LAN stream URL with token
        val stream = HandoffTrackResolver.resolveTrack(
            entry = RemoteTrackEntry(
                path = "/srv/media/04 - Remote Only [ccccccccccc].mp3",
                name = "04 - Remote Only [ccccccccccc].mp3",
                title = "Remote Only",
                trackId = "ccccccccccc",
            ),
            localTracks = localTracks,
            serverUrl = "192.168.2.66:8082/",
            serverToken = "secret",
        )
        assertNotNull(stream)
        assertTrue(stream!!.isRemoteStream)
        assertTrue(stream.uri.startsWith("http://192.168.2.66:8082/api/file?path="))
        assertTrue(stream.uri.endsWith("&token=secret"))

        // 5. Offline + missing locally -> null
        val offlineMissing = HandoffTrackResolver.resolveTrack(
            entry = RemoteTrackEntry(
                path = "/srv/media/04 - Remote Only [ccccccccccc].mp3",
                name = "04 - Remote Only [ccccccccccc].mp3",
                title = "Remote Only",
                trackId = "ccccccccccc",
            ),
            localTracks = localTracks,
            serverUrl = "",
            serverToken = "",
        )
        assertNull(offlineMissing)
    }

    @Test
    fun deciderHandlesTakeoverPauseBannerAndFormatting() {
        val remote = RemotePlaybackState(
            deviceId = "linux-hphouse",
            deviceName = "hphouse",
            trackId = "wRENuDrnXcs",
            trackTitle = "よるつむぎ",
            positionSec = 102.0,
            isPlaying = true,
            updatedAt = 2000.0,
            command = "pause",
            commandTargetDeviceId = "android-me",
        )
        assertTrue(HandoffDecider.shouldPauseLocal(remote, "android-me", localIsPlaying = true))
        assertFalse(HandoffDecider.shouldPauseLocal(remote, "android-me", localIsPlaying = false))
        assertTrue(HandoffDecider.shouldShowHandoff(remote, "android-me", false, 1000.0, 1000.0))
        assertFalse(HandoffDecider.shouldShowHandoff(remote, "android-me", false, 1000.0, 2000.0))
        assertFalse(HandoffDecider.shouldShowHandoff(remote.copy(deviceId = "android-me"), "android-me", false, 0.0, 0.0))
        assertEquals("01:42", HandoffDecider.formatTime(102.8))
        assertEquals("1:02:05", HandoffDecider.formatTime(3725.0))
    }
}
