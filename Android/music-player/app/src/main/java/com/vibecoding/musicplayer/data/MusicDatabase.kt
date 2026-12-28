package com.vibecoding.musicplayer.data

import android.content.ContentValues
import android.content.Context
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper
import org.json.JSONArray
import org.json.JSONObject

/**
 * Lean SQLite persistence (WAL mode) for Saved Playlists Library, text-only
 * track metadata cache (zero cover art), and automatic session restore.
 */
class MusicDatabase(context: Context) : SQLiteOpenHelper(context, DB_NAME, null, DB_VERSION) {

    data class CachedMetadata(
        val lastModified: Long,
        val sizeBytes: Long,
        val title: String,
        val artist: String,
        val durationMs: Long,
    )

    data class SessionSnapshot(
        val tracks: List<Track>,
        val currentIndex: Int,
        val positionMs: Long,
        val activePlaylistId: Long?,
        val activePlaylistName: String,
        val playlistModified: Boolean,
    )

    override fun onConfigure(db: SQLiteDatabase) {
        super.onConfigure(db)
        db.enableWriteAheadLogging()
    }

    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL(
            """
            CREATE TABLE IF NOT EXISTS playlists (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL,
                tracks_json TEXT NOT NULL,
                track_count INTEGER NOT NULL DEFAULT 0,
                is_pinned INTEGER NOT NULL DEFAULT 0,
                created_at INTEGER NOT NULL,
                updated_at INTEGER NOT NULL
            )
            """.trimIndent()
        )
        db.execSQL(
            """
            CREATE TABLE IF NOT EXISTS track_metadata_cache (
                uri TEXT PRIMARY KEY,
                last_modified INTEGER NOT NULL,
                size_bytes INTEGER NOT NULL,
                title TEXT NOT NULL,
                artist TEXT NOT NULL,
                duration_ms INTEGER NOT NULL
            )
            """.trimIndent()
        )
        db.execSQL(
            """
            CREATE TABLE IF NOT EXISTS session_kv (
                k TEXT PRIMARY KEY,
                v TEXT NOT NULL
            )
            """.trimIndent()
        )
    }

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) {
        onCreate(db)
    }

    // -----------------------------------------------------------------------
    // Text-Only Track Metadata Cache (Zero Cover Art)
    // -----------------------------------------------------------------------
    fun getCachedMetadataMap(uris: List<String>): Map<String, CachedMetadata> {
        if (uris.isEmpty()) return emptyMap()
        val db = readableDatabase
        val out = HashMap<String, CachedMetadata>(uris.size)
        val chunkSize = 400
        var offset = 0
        while (offset < uris.size) {
            val end = minOf(offset + chunkSize, uris.size)
            val chunk = uris.subList(offset, end)
            val placeholders = chunk.joinToString(",") { "?" }
            db.rawQuery(
                "SELECT uri, last_modified, size_bytes, title, artist, duration_ms " +
                    "FROM track_metadata_cache WHERE uri IN ($placeholders)",
                chunk.toTypedArray(),
            ).use { cursor ->
                while (cursor.moveToNext()) {
                    out[cursor.getString(0)] = CachedMetadata(
                        lastModified = cursor.getLong(1),
                        sizeBytes = cursor.getLong(2),
                        title = cursor.getString(3),
                        artist = cursor.getString(4),
                        durationMs = cursor.getLong(5),
                    )
                }
            }
            offset = end
        }
        return out
    }

    fun upsertMetadataBatch(tracks: List<Track>) {
        if (tracks.isEmpty()) return
        val db = writableDatabase
        db.beginTransaction()
        try {
            val stmt = db.compileStatement(
                "INSERT OR REPLACE INTO track_metadata_cache " +
                    "(uri, last_modified, size_bytes, title, artist, duration_ms) " +
                    "VALUES (?, ?, ?, ?, ?, ?)"
            )
            for (t in tracks) {
                stmt.clearBindings()
                stmt.bindString(1, t.uri)
                stmt.bindLong(2, t.lastModified)
                stmt.bindLong(3, t.sizeBytes)
                stmt.bindString(4, t.title)
                stmt.bindString(5, t.artist)
                stmt.bindLong(6, t.durationMs)
                stmt.executeInsert()
            }
            stmt.close()
            db.setTransactionSuccessful()
        } finally {
            db.endTransaction()
        }
    }

    // -----------------------------------------------------------------------
    // Saved Playlists Library
    // -----------------------------------------------------------------------
    fun listPlaylists(query: String = ""): List<SavedPlaylist> {
        val db = readableDatabase
        val trimmed = query.trim()
        val cursor = if (trimmed.isNotEmpty()) {
            val like = "%$trimmed%"
            db.rawQuery(
                "SELECT id, name, tracks_json, is_pinned, created_at, updated_at " +
                    "FROM playlists WHERE name LIKE ? OR tracks_json LIKE ? " +
                    "ORDER BY is_pinned DESC, updated_at DESC",
                arrayOf(like, like),
            )
        } else {
            db.rawQuery(
                "SELECT id, name, tracks_json, is_pinned, created_at, updated_at " +
                    "FROM playlists ORDER BY is_pinned DESC, updated_at DESC",
                null,
            )
        }
        val list = mutableListOf<SavedPlaylist>()
        cursor.use { c ->
            while (c.moveToNext()) {
                val tracks = decodeTracksJson(c.getString(2))
                list.add(
                    SavedPlaylist(
                        id = c.getLong(0),
                        name = c.getString(1),
                        tracks = tracks,
                        isPinned = c.getInt(3) != 0,
                        createdAt = c.getLong(4),
                        updatedAt = c.getLong(5),
                    )
                )
            }
        }
        return list
    }

    fun upsertPlaylist(
        name: String,
        tracks: List<Track>,
        playlistId: Long? = null,
        isPinned: Boolean = false,
    ): Long {
        val now = System.currentTimeMillis()
        val encoded = encodeTracksJson(tracks)
        val db = writableDatabase
        if (playlistId != null) {
            val cv = ContentValues().apply {
                put("name", name)
                put("tracks_json", encoded)
                put("track_count", tracks.size)
                put("updated_at", now)
            }
            val rows = db.update("playlists", cv, "id = ?", arrayOf(playlistId.toString()))
            if (rows > 0) return playlistId
        }
        val cv = ContentValues().apply {
            put("name", name)
            put("tracks_json", encoded)
            put("track_count", tracks.size)
            put("is_pinned", if (isPinned) 1 else 0)
            put("created_at", now)
            put("updated_at", now)
        }
        return db.insert("playlists", null, cv)
    }

    fun restorePlaylist(playlist: SavedPlaylist) {
        val db = writableDatabase
        val cv = ContentValues().apply {
            put("id", playlist.id)
            put("name", playlist.name)
            put("tracks_json", encodeTracksJson(playlist.tracks))
            put("track_count", playlist.tracks.size)
            put("is_pinned", if (playlist.isPinned) 1 else 0)
            put("created_at", playlist.createdAt)
            put("updated_at", playlist.updatedAt)
        }
        db.insertWithOnConflict("playlists", null, cv, SQLiteDatabase.CONFLICT_REPLACE)
    }

    fun togglePin(playlistId: Long, currentPinned: Boolean) {
        val cv = ContentValues().apply { put("is_pinned", if (currentPinned) 0 else 1) }
        writableDatabase.update("playlists", cv, "id = ?", arrayOf(playlistId.toString()))
    }

    fun deletePlaylist(playlistId: Long) {
        writableDatabase.delete("playlists", "id = ?", arrayOf(playlistId.toString()))
    }

    // -----------------------------------------------------------------------
    // Session Auto-Save & Restore
    // -----------------------------------------------------------------------
    fun saveSession(snapshot: SessionSnapshot) {
        val db = writableDatabase
        db.beginTransaction()
        try {
            putKv(db, "tracks_json", encodeTracksJson(snapshot.tracks))
            putKv(db, "current_index", snapshot.currentIndex.toString())
            putKv(db, "position_ms", snapshot.positionMs.toString())
            putKv(db, "active_playlist_id", snapshot.activePlaylistId?.toString() ?: "")
            putKv(db, "active_playlist_name", snapshot.activePlaylistName)
            putKv(db, "playlist_modified", if (snapshot.playlistModified) "1" else "0")
            db.setTransactionSuccessful()
        } finally {
            db.endTransaction()
        }
    }

    fun loadSession(): SessionSnapshot? {
        val map = HashMap<String, String>()
        readableDatabase.rawQuery("SELECT k, v FROM session_kv", null).use { c ->
            while (c.moveToNext()) {
                map[c.getString(0)] = c.getString(1)
            }
        }
        val rawTracks = map["tracks_json"] ?: return null
        val tracks = decodeTracksJson(rawTracks)
        if (tracks.isEmpty()) return null
        val idx = (map["current_index"]?.toIntOrNull() ?: 0).coerceIn(0, tracks.lastIndex)
        val posMs = (map["position_ms"]?.toLongOrNull() ?: 0L).coerceAtLeast(0L)
        val plId = map["active_playlist_id"]?.toLongOrNull()
        val plName = map["active_playlist_name"] ?: ""
        val modified = map["playlist_modified"] == "1"
        return SessionSnapshot(
            tracks = tracks,
            currentIndex = idx,
            positionMs = posMs,
            activePlaylistId = plId,
            activePlaylistName = plName,
            playlistModified = modified,
        )
    }

    private fun putKv(db: SQLiteDatabase, key: String, value: String) {
        val cv = ContentValues().apply {
            put("k", key)
            put("v", value)
        }
        db.insertWithOnConflict("session_kv", null, cv, SQLiteDatabase.CONFLICT_REPLACE)
    }

    companion object {
        private const val DB_NAME = "minimal_music_player.db"
        private const val DB_VERSION = 1

        fun encodeTracksJson(tracks: List<Track>): String {
            val arr = JSONArray()
            for (t in tracks) {
                arr.put(
                    JSONObject().apply {
                        put("u", t.uri)
                        put("n", t.displayName)
                        put("t", t.title)
                        put("a", t.artist)
                        put("d", t.durationMs)
                        put("m", t.lastModified)
                        put("s", t.sizeBytes)
                        put("l", t.metadataLoaded)
                    }
                )
            }
            return arr.toString()
        }

        fun decodeTracksJson(raw: String): List<Track> {
            return runCatching {
                val arr = JSONArray(raw)
                val out = ArrayList<Track>(arr.length())
                for (i in 0 until arr.length()) {
                    val obj = arr.optJSONObject(i) ?: continue
                    val uri = obj.optString("u").ifBlank { continue }
                    val displayName = obj.optString("n").ifBlank { uri.substringAfterLast('/') }
                    val title = obj.optString("t").ifBlank {
                        PlayerFormatting.cleanFilenameTitle(displayName)
                    }
                    val artist = obj.optString("a").ifBlank { Track.UNKNOWN_ARTIST }
                    out.add(
                        Track(
                            uri = uri,
                            displayName = displayName,
                            title = title,
                            artist = artist,
                            durationMs = obj.optLong("d", 0L).coerceAtLeast(0L),
                            lastModified = obj.optLong("m", 0L),
                            sizeBytes = obj.optLong("s", 0L),
                            metadataLoaded = obj.optBoolean("l", false),
                        )
                    )
                }
                out
            }.getOrDefault(emptyList())
        }
    }
}
