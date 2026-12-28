package com.vibecoding.ytdownloader

import com.vibecoding.ytdownloader.data.ServerMediaFile
import com.vibecoding.ytdownloader.sync.LocalDocFile
import com.vibecoding.ytdownloader.sync.SyncPlanner
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class SyncPlannerTest {

    @Test
    fun normalizeTitleHandlesUnicodeAndIds() {
        assertEquals("よるつむぎ", SyncPlanner.normalizeTitle("01 - よるつむぎ [wRENuDrnXcs]"))
        assertEquals("bohemianrhapsody", SyncPlanner.normalizeTitle("05. Bohemian Rhapsody"))
    }

    @Test
    fun extractVideoIdFromFilenameAndUrls() {
        assertEquals("wRENuDrnXcs", SyncPlanner.extractVideoId("01 - Song [wRENuDrnXcs]"))
        assertEquals("iWuKhcd9Q-E", SyncPlanner.extractVideoId("https://music.youtube.com/watch?v=iWuKhcd9Q-E&list=PL123"))
        assertEquals("dQw4w9WgXcQ", SyncPlanner.extractVideoId("https://youtu.be/dQw4w9WgXcQ"))
    }

    @Test
    fun formatCompatibilityFiltersCorrectExtensions() {
        assertTrue(SyncPlanner.isCompatibleWithFormat(".mp3", "Audio Only (MP3 320kbps)"))
        assertFalse(SyncPlanner.isCompatibleWithFormat(".mp4", "Audio Only (MP3 320kbps)"))
        assertTrue(SyncPlanner.isCompatibleWithFormat(".flac", "Audio Only (FLAC)"))
        assertTrue(SyncPlanner.isCompatibleWithFormat(".opus", "Best Audio (Native / No Re-encode)"))
        assertTrue(SyncPlanner.isCompatibleWithFormat(".mp4", "1080p MP4"))
    }

    @Test
    fun planMatchesByIdAndTitleDetectsOrphansAndMissing() {
        val locals = listOf(
            LocalDocFile("1", "content://doc/1", "05 - Track One [aaaaaaaaaaa].mp3", 100),
            LocalDocFile("2", "content://doc/2", "09 - 本当だよ.mp3", 100),
            LocalDocFile("3", "content://doc/3", "99 - Removed Song.mp3", 100),
        )
        val server = listOf(
            ServerMediaFile("01 - Track One [aaaaaaaaaaa].mp3", "/s/1.mp3", "/s", "Track One", "aaaaaaaaaaa", 1, ".mp3", 100, 0),
            ServerMediaFile("02 - 本当だよ [bbbbbbbbbbb].mp3", "/s/2.mp3", "/s", "本当だよ", "bbbbbbbbbbb", 2, ".mp3", 100, 0),
            ServerMediaFile("03 - Brand New [ccccccccccc].mp3", "/s/3.mp3", "/s", "Brand New", "ccccccccccc", 3, ".mp3", 100, 0),
        )

        val plan = SyncPlanner.plan(locals, server)
        assertEquals(2, plan.matchedCount)
        assertEquals(1, plan.orphans.size)
        assertEquals("99 - Removed Song.mp3", plan.orphans.first().name)
        assertEquals(1, plan.missing.size)
        assertEquals("ccccccccccc", plan.missing.first().videoId)
        assertEquals(2, plan.renames.size)
        assertEquals("01 - Track One [aaaaaaaaaaa].mp3", plan.renames[0].targetName)
        assertEquals("02 - 本当だよ [bbbbbbbbbbb].mp3", plan.renames[1].targetName)
    }
}
