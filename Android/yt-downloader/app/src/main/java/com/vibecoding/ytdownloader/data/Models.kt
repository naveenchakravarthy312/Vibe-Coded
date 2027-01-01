package com.vibecoding.ytdownloader.data

val DEFAULT_FORMAT_OPTIONS = listOf(
    "Best Available (Video + Audio merged)",
    "1080p MP4",
    "720p MP4",
    "Best Audio (Native / No Re-encode)",
    "Audio Only (MP3 320kbps)",
    "Audio Only (FLAC)",
)

data class LogEntry(
    val seq: Int,
    val ts: String,
    val level: String,
    val text: String,
)

data class ServerSettings(
    val autoSyncEnabled: Boolean = false,
    val intervalMinutes: Int = 60,
    val defaultFormat: String = DEFAULT_FORMAT_OPTIONS[4],
    val defaultDir: String = "",
)

data class ManagedPlaylist(
    val id: String,
    val name: String,
    val url: String,
    val outputDir: String,
    val formatChoice: String,
    val pruneRemoved: Boolean = true,
    val enabled: Boolean = true,
    val lastSyncedAt: String = "",
    val lastStatus: String = "",
    val lastOk: Boolean? = null,
)

data class ServerState(
    val running: Boolean = false,
    val percent: Float = 0f,
    val speed: String = "-- MB/s",
    val eta: String = "--:--",
    val status: String = "Idle",
    val statusKind: String = "idle",
    val title: String = "",
    val lastUrl: String = "",
    val lastOutputDir: String = "",
    val lastFormat: String = DEFAULT_FORMAT_OPTIONS[4],
    val ffmpegOk: Boolean = true,
    val ffmpegMsg: String = "",
    val jsRuntimes: List<String> = emptyList(),
    val formatOptions: List<String> = DEFAULT_FORMAT_OPTIONS,
    val activePlaylistId: String = "",
    val queueRemaining: Int = 0,
    val nextAutoSyncAt: String = "",
    val settings: ServerSettings = ServerSettings(),
    val managedPlaylists: List<ManagedPlaylist> = emptyList(),
)

data class ServerSnapshot(
    val state: ServerState,
    val logs: List<LogEntry>,
)

data class ServerMediaFile(
    val name: String,
    val path: String,
    val dir: String,
    val title: String,
    val videoId: String,
    val index: Int?,
    val ext: String,
    val size: Long,
    val mtime: Long,
)

data class ServerPlaylistLibrary(
    val id: String,
    val name: String,
    val url: String,
    val outputDir: String,
    val formatChoice: String,
    val files: List<ServerMediaFile>,
)

data class ServerLibraryIndex(
    val matchedPlaylist: ServerPlaylistLibrary?,
    val playlists: List<ServerPlaylistLibrary>,
    val byId: Map<String, List<ServerMediaFile>>,
)

data class PhoneSyncProgress(
    val active: Boolean = false,
    val percent: Float = 0f,
    val speed: String = "",
    val status: String = "",
    val isError: Boolean = false,
)

data class ServerDirEntry(
    val name: String,
    val path: String,
)

data class ServerDirectoryListing(
    val path: String,
    val parent: String?,
    val dirs: List<ServerDirEntry>,
    val files: List<ServerMediaFile>,
)
