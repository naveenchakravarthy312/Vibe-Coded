package com.vibecoding.musicplayer.data

import androidx.compose.runtime.Immutable
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import kotlin.random.Random

enum class AppThemeMode(val label: String) {
    DARK("Matte Dark"),
    AMOLED("AMOLED"),
    LIGHT("Light"),
    SYSTEM("System"),
    ;

    fun next(): AppThemeMode {
        val all = entries
        return all[(ordinal + 1) % all.size]
    }
}

enum class RepeatMode(val label: String) {
    OFF("Off"),
    ALL("All"),
    ONE("One"),
    ;

    fun next(): RepeatMode = when (this) {
        OFF -> ALL
        ALL -> ONE
        ONE -> OFF
    }
}

/**
 * Text-only audio track model. Strictly zero cover art fields or bitmap references.
 */
@Immutable
data class Track(
    val uri: String,
    val displayName: String,
    val title: String,
    val artist: String = UNKNOWN_ARTIST,
    val durationMs: Long = 0L,
    val lastModified: Long = 0L,
    val sizeBytes: Long = 0L,
    val metadataLoaded: Boolean = false,
    val remotePath: String = "",
) {
    val isRemoteStream: Boolean
        get() = uri.startsWith("http://", ignoreCase = true) || uri.startsWith("https://", ignoreCase = true)

    companion object {
        const val UNKNOWN_ARTIST = "Unknown Artist"
    }
}

@Immutable
data class SavedPlaylist(
    val id: Long,
    val name: String,
    val tracks: List<Track>,
    val isPinned: Boolean,
    val createdAt: Long,
    val updatedAt: Long,
) {
    val trackCount: Int get() = tracks.size
}

@Immutable
data class PlayerPreferences(
    val themeMode: AppThemeMode = AppThemeMode.DARK,
    val useMonospacePrimary: Boolean = false,
    val fontSizeSp: Int = DEFAULT_FONT_SIZE_SP,
    val showPlaylist: Boolean = true,
    val shuffle: Boolean = false,
    val repeatMode: RepeatMode = RepeatMode.OFF,
    val lastFolderUri: String = "",
    val lastFolderLabel: String = "",
    val handoffServerUrl: String = "",
    val handoffServerToken: String = "",
    val handoffDeviceId: String = "",
    val handoffDeviceName: String = "",
) {
    companion object {
        const val DEFAULT_FONT_SIZE_SP = 14
        const val MIN_FONT_SIZE_SP = 10
        const val MAX_FONT_SIZE_SP = 24
    }
}

enum class SleepTimerMode {
    OFF,
    COUNTDOWN,
    END_OF_TRACK,
}

@Immutable
data class SleepTimerState(
    val mode: SleepTimerMode = SleepTimerMode.OFF,
    val remainingMs: Long = 0L,
    val targetElapsedRealtimeMs: Long = 0L,
    val fadeOutEnabled: Boolean = true,
) {
    val isActive: Boolean get() = mode != SleepTimerMode.OFF
}

object SleepTimerMath {
    const val FADE_WINDOW_MS: Long = 10_000L
    const val MIN_FADE_VOLUME: Float = 0.05f
    const val MAX_CUSTOM_MINUTES: Int = 480

    fun computeRemainingMs(targetElapsedRealtimeMs: Long, nowElapsedRealtimeMs: Long): Long {
        if (targetElapsedRealtimeMs <= 0L) return 0L
        return (targetElapsedRealtimeMs - nowElapsedRealtimeMs).coerceAtLeast(0L)
    }

    fun computeFadeVolume(
        remainingMs: Long,
        fadeOutEnabled: Boolean,
        fadeWindowMs: Long = FADE_WINDOW_MS,
    ): Float {
        if (!fadeOutEnabled || fadeWindowMs <= 0L || remainingMs >= fadeWindowMs) return 1.0f
        if (remainingMs <= 0L) return MIN_FADE_VOLUME
        val ratio = remainingMs.toFloat() / fadeWindowMs.toFloat()
        return (MIN_FADE_VOLUME + (1.0f - MIN_FADE_VOLUME) * ratio).coerceIn(MIN_FADE_VOLUME, 1.0f)
    }
}

@Immutable
data class PlaybackSnapshot(
    val tracks: List<Track> = emptyList(),
    val currentIndex: Int = -1,
    val isPlaying: Boolean = false,
    val isPaused: Boolean = false,
    val positionMs: Long = 0L,
    val durationMs: Long = 0L,
    val shuffle: Boolean = false,
    val repeatMode: RepeatMode = RepeatMode.OFF,
    val hasError: Boolean = false,
    val sleepTimer: SleepTimerState = SleepTimerState(),
) {
    val currentTrack: Track?
        get() = tracks.getOrNull(currentIndex)
}

object PlayerFormatting {
    const val SEEK_STEP_MS: Long = 5_000L
    const val SEEK_LARGE_STEP_MS: Long = 15_000L
    const val PREV_RESTART_THRESHOLD_MS: Long = 3_000L

    val SUPPORTED_AUDIO_EXTENSIONS: Set<String> = setOf(
        "mp3", "flac", "ogg", "opus", "m4a", "wav"
    )
    val SUPPORTED_PLAYLIST_EXTENSIONS: Set<String> = setOf("m3u", "m3u8")

    private val YT_ID_SUFFIX = Regex("""\s*\[[A-Za-z0-9_-]{11}]\s*$""")
    private val LEADING_TRACK_NUM = Regex("""^\d{1,3}\s*[-._)]\s+""")
    private val MULTI_SPACE = Regex("""\s+""")
    private val NATURAL_CHUNK = Regex("""(\d+|\D+)""")

    fun extensionOf(name: String): String {
        val clean = name.substringBefore('?').substringBefore('#')
        val dot = clean.lastIndexOf('.')
        if (dot <= 0 || dot == clean.lastIndex) return ""
        return clean.substring(dot + 1).lowercase(Locale.ROOT)
    }

    fun isSupportedAudioName(name: String): Boolean =
        extensionOf(name) in SUPPORTED_AUDIO_EXTENSIONS

    fun isSupportedPlaylistName(name: String): Boolean =
        extensionOf(name) in SUPPORTED_PLAYLIST_EXTENSIONS

    fun formatMmSs(ms: Long): String {
        val totalSeconds = (ms.coerceAtLeast(0L) / 1000L)
        val minutes = totalSeconds / 60L
        val seconds = totalSeconds % 60L
        return String.format(Locale.US, "%02d:%02d", minutes, seconds)
    }

    fun formatSleepCountdown(ms: Long): String {
        val totalSeconds = ((ms.coerceAtLeast(0L) + 999L) / 1000L)
        val hours = totalSeconds / 3600L
        val minutes = (totalSeconds % 3600L) / 60L
        val seconds = totalSeconds % 60L
        return if (hours > 0L) {
            String.format(Locale.US, "%d:%02d:%02d", hours, minutes, seconds)
        } else {
            String.format(Locale.US, "%02d:%02d", minutes, seconds)
        }
    }

    fun formatTimestamp(epochMs: Long): String {
        val fmt = SimpleDateFormat("MMM d, HH:mm", Locale.US)
        return fmt.format(Date(epochMs))
    }

    fun cleanFilenameTitle(filename: String): String {
        val base = filename.substringAfterLast('/').substringAfterLast('\\')
        val dot = base.lastIndexOf('.')
        val rawStem = if (dot > 0) base.substring(0, dot) else base
        var stem = rawStem.replace(YT_ID_SUFFIX, "")
        stem = stem.replace(LEADING_TRACK_NUM, "")
        stem = stem.replace('_', ' ')
        stem = stem.replace(MULTI_SPACE, " ").trim()
        return stem.ifEmpty { rawStem.ifEmpty { filename } }
    }

    fun autoGeneratePlaylistName(folderLabel: String = "", nowMs: Long = System.currentTimeMillis()): String {
        val cleaned = folderLabel.trim().substringAfterLast('/').substringAfterLast(':')
        if (cleaned.isNotEmpty()) {
            return cleaned.take(32)
        }
        return "Playlist ${formatTimestamp(nowMs)}"
    }

    fun compareNatural(a: String, b: String): Int {
        val chunksA = NATURAL_CHUNK.findAll(a.lowercase(Locale.ROOT)).map { it.value }.toList()
        val chunksB = NATURAL_CHUNK.findAll(b.lowercase(Locale.ROOT)).map { it.value }.toList()
        val limit = minOf(chunksA.size, chunksB.size)
        for (i in 0 until limit) {
            val ca = chunksA[i]
            val cb = chunksB[i]
            if (ca == cb) continue
            val na = ca.toBigIntegerOrNull()
            val nb = cb.toBigIntegerOrNull()
            val cmp = if (na != null && nb != null) {
                na.compareTo(nb)
            } else {
                ca.compareTo(cb)
            }
            if (cmp != 0) return cmp
        }
        return chunksA.size.compareTo(chunksB.size)
    }

    fun buildM3uContent(tracks: List<Track>): String = buildString {
        appendLine("#EXTM3U")
        for (track in tracks) {
            val secs = if (track.durationMs > 0L) (track.durationMs / 1000L) else -1L
            appendLine("#EXTINF:$secs,${track.artist} - ${track.title}")
            appendLine(track.uri)
        }
    }

    data class M3uEntry(
        val location: String,
        val extInfTitle: String? = null,
        val extInfArtist: String? = null,
        val extInfDurationMs: Long = 0L,
    )

    fun parseM3uContent(text: String): List<M3uEntry> {
        val out = mutableListOf<M3uEntry>()
        val seen = HashSet<String>()
        var pendingTitle: String? = null
        var pendingArtist: String? = null
        var pendingDurMs = 0L

        for (rawLine in text.lineSequence()) {
            val line = rawLine.trim()
            if (line.isEmpty()) continue
            if (line.startsWith("#EXTINF:", ignoreCase = true)) {
                val body = line.substringAfter(':')
                val secStr = body.substringBefore(',').trim()
                val sec = secStr.toLongOrNull() ?: -1L
                pendingDurMs = if (sec > 0L) sec * 1000L else 0L
                val display = body.substringAfter(',', "").trim()
                if (" - " in display) {
                    pendingArtist = display.substringBefore(" - ").trim().ifEmpty { null }
                    pendingTitle = display.substringAfter(" - ").trim().ifEmpty { null }
                } else if (display.isNotEmpty()) {
                    pendingTitle = display
                    pendingArtist = null
                }
                continue
            }
            if (line.startsWith("#")) continue
            if (seen.add(line)) {
                out.add(
                    M3uEntry(
                        location = line,
                        extInfTitle = pendingTitle,
                        extInfArtist = pendingArtist,
                        extInfDurationMs = pendingDurMs,
                    )
                )
            }
            pendingTitle = null
            pendingArtist = null
            pendingDurMs = 0L
        }
        return out
    }

    fun buildShuffleOrder(
        count: Int,
        anchorIndex: Int? = null,
        rng: Random = Random.Default,
    ): List<Int> {
        if (count <= 0) return emptyList()
        val pool = (0 until count).toMutableList()
        if (anchorIndex != null && anchorIndex in 0 until count) {
            pool.remove(anchorIndex)
            pool.shuffle(rng)
            return listOf(anchorIndex) + pool
        }
        pool.shuffle(rng)
        return pool
    }
}
