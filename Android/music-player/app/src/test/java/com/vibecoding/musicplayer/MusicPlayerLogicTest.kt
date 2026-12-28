package com.vibecoding.musicplayer

import com.vibecoding.musicplayer.data.AppThemeMode
import com.vibecoding.musicplayer.data.PlayerFormatting
import com.vibecoding.musicplayer.data.RepeatMode
import com.vibecoding.musicplayer.data.Track
import com.vibecoding.musicplayer.playback.QueueNavigator
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import kotlin.random.Random

class MusicPlayerLogicTest {

    @Test
    fun formatMmSsHandlesZeroNegativeAndMinutes() {
        assertEquals("00:00", PlayerFormatting.formatMmSs(0L))
        assertEquals("00:00", PlayerFormatting.formatMmSs(-5000L))
        assertEquals("00:09", PlayerFormatting.formatMmSs(9_500L))
        assertEquals("03:45", PlayerFormatting.formatMmSs(225_000L))
        assertEquals("65:02", PlayerFormatting.formatMmSs(3_902_000L))
    }

    @Test
    fun cleanFilenameTitleStripsTrackNumbersUnderscoresAndYoutubeIds() {
        assertEquals(
            "Midnight City",
            PlayerFormatting.cleanFilenameTitle("01 - Midnight_City [dQw4w9WgXcQ].mp3"),
        )
        assertEquals(
            "Intro Theme",
            PlayerFormatting.cleanFilenameTitle("03. Intro__Theme.flac"),
        )
        assertEquals(
            "Ambient Rain",
            PlayerFormatting.cleanFilenameTitle("/music/Ambient_Rain.opus"),
        )
    }

    @Test
    fun compareNaturalSortsTrackNumbersNaturally() {
        val input = listOf("10 - Ten.mp3", "2 - Two.mp3", "1 - One.mp3", "20 - Twenty.mp3")
        val sorted = input.sortedWith { a, b -> PlayerFormatting.compareNatural(a, b) }
        assertEquals(
            listOf("1 - One.mp3", "2 - Two.mp3", "10 - Ten.mp3", "20 - Twenty.mp3"),
            sorted,
        )
    }

    @Test
    fun m3uRoundTripPreservesMetadataAndDeduplicates() {
        val tracks = listOf(
            Track(
                uri = "content://media/external/audio/media/1",
                displayName = "track1.mp3",
                title = "Night Drive",
                artist = "Synthwave",
                durationMs = 195_000L,
            ),
            Track(
                uri = "content://media/external/audio/media/2",
                displayName = "track2.flac",
                title = "Dawn",
                artist = "Ambient",
                durationMs = 240_000L,
            ),
        )
        val m3u = PlayerFormatting.buildM3uContent(tracks)
        val parsed = PlayerFormatting.parseM3uContent(m3u + "\ncontent://media/external/audio/media/1\n")

        assertEquals(2, parsed.size)
        assertEquals("content://media/external/audio/media/1", parsed[0].location)
        assertEquals("Night Drive", parsed[0].extInfTitle)
        assertEquals("Synthwave", parsed[0].extInfArtist)
        assertEquals(195_000L, parsed[0].extInfDurationMs)
        assertEquals("Dawn", parsed[1].extInfTitle)
        assertEquals("Ambient", parsed[1].extInfArtist)
        assertEquals(240_000L, parsed[1].extInfDurationMs)
    }

    @Test
    fun buildShuffleOrderAnchorsCurrentTrackFirst() {
        val order = PlayerFormatting.buildShuffleOrder(count = 8, anchorIndex = 5, rng = Random(42))
        assertEquals(8, order.size)
        assertEquals(5, order.first())
        assertEquals((0 until 8).toSet(), order.toSet())
    }

    @Test
    fun queueNavigatorRespectsRepeatModesAndPrevRestartThreshold() {
        // End of queue with RepeatMode.OFF stops
        val endOff = QueueNavigator.computeNext(
            trackCount = 3,
            currentIndex = 2,
            shuffle = false,
            shuffleOrder = emptyList(),
            shufflePos = -1,
            repeatMode = RepeatMode.OFF,
            manual = false,
        )
        assertNull(endOff.nextIndex)

        // End of queue with RepeatMode.ALL wraps to 0
        val endAll = QueueNavigator.computeNext(
            trackCount = 3,
            currentIndex = 2,
            shuffle = false,
            shuffleOrder = emptyList(),
            shufflePos = -1,
            repeatMode = RepeatMode.ALL,
            manual = false,
        )
        assertEquals(0, endAll.nextIndex)

        // Auto-completion with RepeatMode.ONE repeats same track; manual skip advances
        val autoOne = QueueNavigator.computeNext(
            trackCount = 3,
            currentIndex = 1,
            shuffle = false,
            shuffleOrder = emptyList(),
            shufflePos = -1,
            repeatMode = RepeatMode.ONE,
            manual = false,
        )
        assertEquals(1, autoOne.nextIndex)
        assertTrue(autoOne.restartCurrent)

        val manualOne = QueueNavigator.computeNext(
            trackCount = 3,
            currentIndex = 1,
            shuffle = false,
            shuffleOrder = emptyList(),
            shufflePos = -1,
            repeatMode = RepeatMode.ONE,
            manual = true,
        )
        assertEquals(2, manualOne.nextIndex)

        // Previous track > 3s restarts current track
        val prevRestart = QueueNavigator.computePrevious(
            trackCount = 3,
            currentIndex = 2,
            positionMs = 4_500L,
            shuffle = false,
            shuffleOrder = emptyList(),
            shufflePos = -1,
            repeatMode = RepeatMode.OFF,
        )
        assertEquals(2, prevRestart.nextIndex)
        assertTrue(prevRestart.restartCurrent)

        // Previous track <= 3s goes back
        val prevBack = QueueNavigator.computePrevious(
            trackCount = 3,
            currentIndex = 2,
            positionMs = 1_500L,
            shuffle = false,
            shuffleOrder = emptyList(),
            shufflePos = -1,
            repeatMode = RepeatMode.OFF,
        )
        assertEquals(1, prevBack.nextIndex)
    }

    @Test
    fun enumCyclesWorkDeterministically() {
        assertEquals(RepeatMode.ALL, RepeatMode.OFF.next())
        assertEquals(RepeatMode.ONE, RepeatMode.ALL.next())
        assertEquals(RepeatMode.OFF, RepeatMode.ONE.next())

        assertEquals(AppThemeMode.AMOLED, AppThemeMode.DARK.next())
        assertEquals(AppThemeMode.LIGHT, AppThemeMode.AMOLED.next())
        assertEquals(AppThemeMode.SYSTEM, AppThemeMode.LIGHT.next())
        assertEquals(AppThemeMode.DARK, AppThemeMode.SYSTEM.next())
    }
}
