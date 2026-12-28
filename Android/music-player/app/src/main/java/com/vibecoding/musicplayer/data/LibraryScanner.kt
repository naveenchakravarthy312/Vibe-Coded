package com.vibecoding.musicplayer.data

import android.content.ContentUris
import android.content.Context
import android.media.MediaMetadataRetriever
import android.net.Uri
import android.provider.DocumentsContract
import android.provider.MediaStore
import android.provider.OpenableColumns
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

/**
 * Fast, zero-cover-art offline audio scanner supporting:
 * 1. Recursive SAF folder traversal via DocumentsContract queries (no slow DocumentFile wrapper).
 * 2. Device Music Library via MediaStore.Audio.Media (instant pre-indexed text metadata).
 * 3. Single/multi document URIs and UTF-8 .m3u/.m3u8 playlist import & export.
 *
 * Strictly never extracts, decodes, or queries album art or thumbnails.
 */
class LibraryScanner(
    private val context: Context,
    private val database: MusicDatabase,
) {
    private data class RawDocument(
        val sortKey: String,
        val uri: String,
        val displayName: String,
        val lastModified: Long,
        val sizeBytes: Long,
    )

    suspend fun scanSafFolder(treeUri: Uri): List<Track> = withContext(Dispatchers.IO) {
        val rootDocId = runCatching {
            DocumentsContract.getTreeDocumentId(treeUri)
        }.getOrNull() ?: return@withContext emptyList()

        val found = ArrayList<RawDocument>(64)
        val visited = HashSet<String>()
        val queue = ArrayDeque<Pair<String, String>>()
        queue.add(rootDocId to "")

        val projection = arrayOf(
            DocumentsContract.Document.COLUMN_DOCUMENT_ID,
            DocumentsContract.Document.COLUMN_DISPLAY_NAME,
            DocumentsContract.Document.COLUMN_MIME_TYPE,
            DocumentsContract.Document.COLUMN_LAST_MODIFIED,
            DocumentsContract.Document.COLUMN_SIZE,
        )

        while (queue.isNotEmpty()) {
            val (docId, relPath) = queue.removeFirst()
            if (!visited.add(docId)) continue
            val childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(treeUri, docId)
            runCatching {
                context.contentResolver.query(childrenUri, projection, null, null, null)?.use { c ->
                    val colId = c.getColumnIndex(DocumentsContract.Document.COLUMN_DOCUMENT_ID)
                    val colName = c.getColumnIndex(DocumentsContract.Document.COLUMN_DISPLAY_NAME)
                    val colMime = c.getColumnIndex(DocumentsContract.Document.COLUMN_MIME_TYPE)
                    val colMod = c.getColumnIndex(DocumentsContract.Document.COLUMN_LAST_MODIFIED)
                    val colSize = c.getColumnIndex(DocumentsContract.Document.COLUMN_SIZE)

                    val subdirs = mutableListOf<Pair<String, String>>()
                    while (c.moveToNext()) {
                        val childId = if (colId >= 0) c.getString(colId) else continue
                        val name = (if (colName >= 0) c.getString(colName) else null) ?: continue
                        if (name.startsWith(".")) continue
                        val mime = if (colMime >= 0) c.getString(colMime) ?: "" else ""
                        val childRel = if (relPath.isEmpty()) name else "$relPath/$name"

                        if (mime == DocumentsContract.Document.MIME_TYPE_DIR) {
                            subdirs.add(childId to childRel)
                        } else if (
                            PlayerFormatting.isSupportedAudioName(name) ||
                            (mime.startsWith("audio/") && !PlayerFormatting.isSupportedPlaylistName(name))
                        ) {
                            val fileUri = DocumentsContract.buildDocumentUriUsingTree(treeUri, childId).toString()
                            val mod = if (colMod >= 0 && !c.isNull(colMod)) c.getLong(colMod) else 0L
                            val size = if (colSize >= 0 && !c.isNull(colSize)) c.getLong(colSize) else 0L
                            found.add(RawDocument(childRel, fileUri, name, mod, size))
                        }
                    }
                    subdirs.sortWith { a, b -> PlayerFormatting.compareNatural(a.second, b.second) }
                    for (sub in subdirs) queue.add(sub)
                }
            }
        }

        found.sortWith { a, b -> PlayerFormatting.compareNatural(a.sortKey, b.sortKey) }
        val initial = found.map { raw ->
            Track(
                uri = raw.uri,
                displayName = raw.displayName,
                title = PlayerFormatting.cleanFilenameTitle(raw.displayName),
                artist = Track.UNKNOWN_ARTIST,
                durationMs = 0L,
                lastModified = raw.lastModified,
                sizeBytes = raw.sizeBytes,
                metadataLoaded = false,
            )
        }
        hydrateFromCache(initial)
    }

    suspend fun scanMediaStoreAudio(): List<Track> = withContext(Dispatchers.IO) {
        val out = ArrayList<Pair<String, Track>>(128)
        val projection = arrayOf(
            MediaStore.Audio.Media._ID,
            MediaStore.Audio.Media.DISPLAY_NAME,
            MediaStore.Audio.Media.TITLE,
            MediaStore.Audio.Media.ARTIST,
            MediaStore.Audio.Media.DURATION,
            MediaStore.Audio.Media.DATE_MODIFIED,
            MediaStore.Audio.Media.SIZE,
        )
        val selection = "${MediaStore.Audio.Media.IS_MUSIC} != 0 OR ${MediaStore.Audio.Media.DURATION} > 1000"
        runCatching {
            context.contentResolver.query(
                MediaStore.Audio.Media.EXTERNAL_CONTENT_URI,
                projection,
                selection,
                null,
                null,
            )?.use { c ->
                val colId = c.getColumnIndexOrThrow(MediaStore.Audio.Media._ID)
                val colName = c.getColumnIndexOrThrow(MediaStore.Audio.Media.DISPLAY_NAME)
                val colTitle = c.getColumnIndexOrThrow(MediaStore.Audio.Media.TITLE)
                val colArtist = c.getColumnIndexOrThrow(MediaStore.Audio.Media.ARTIST)
                val colDur = c.getColumnIndexOrThrow(MediaStore.Audio.Media.DURATION)
                val colMod = c.getColumnIndexOrThrow(MediaStore.Audio.Media.DATE_MODIFIED)
                val colSize = c.getColumnIndexOrThrow(MediaStore.Audio.Media.SIZE)

                while (c.moveToNext()) {
                    val id = c.getLong(colId)
                    val displayName = c.getString(colName) ?: continue
                    if (!PlayerFormatting.isSupportedAudioName(displayName)) continue
                    val rawTitle = c.getString(colTitle)?.trim().orEmpty()
                    val rawArtist = c.getString(colArtist)?.trim().orEmpty()
                    val durationMs = c.getLong(colDur).coerceAtLeast(0L)
                    val mod = c.getLong(colMod) * 1000L
                    val size = c.getLong(colSize)
                    val uri = ContentUris.withAppendedId(
                        MediaStore.Audio.Media.EXTERNAL_CONTENT_URI,
                        id,
                    ).toString()

                    val cleanTitle = rawTitle.ifEmpty { PlayerFormatting.cleanFilenameTitle(displayName) }
                    val cleanArtist = if (rawArtist.isEmpty() || rawArtist.equals("<unknown>", ignoreCase = true)) {
                        Track.UNKNOWN_ARTIST
                    } else {
                        rawArtist
                    }

                    out.add(
                        displayName to Track(
                            uri = uri,
                            displayName = displayName,
                            title = cleanTitle,
                            artist = cleanArtist,
                            durationMs = durationMs,
                            lastModified = mod,
                            sizeBytes = size,
                            metadataLoaded = true,
                        )
                    )
                }
            }
        }
        out.sortWith { a, b -> PlayerFormatting.compareNatural(a.first, b.first) }
        out.map { it.second }
    }

    suspend fun buildTracksFromUris(uris: List<Uri>): List<Track> = withContext(Dispatchers.IO) {
        val rawTracks = uris.mapNotNull { uri ->
            val name = queryDisplayName(uri) ?: uri.lastPathSegment?.substringAfterLast('/') ?: return@mapNotNull null
            if (PlayerFormatting.isSupportedPlaylistName(name)) return@mapNotNull null
            val size = querySize(uri)
            Track(
                uri = uri.toString(),
                displayName = name,
                title = PlayerFormatting.cleanFilenameTitle(name),
                artist = Track.UNKNOWN_ARTIST,
                durationMs = 0L,
                lastModified = 0L,
                sizeBytes = size,
                metadataLoaded = false,
            )
        }
        hydrateFromCache(rawTracks)
    }

    suspend fun importM3uPlaylist(uri: Uri, knownTracks: List<Track>): Pair<String, List<Track>> =
        withContext(Dispatchers.IO) {
            val fileName = queryDisplayName(uri) ?: "Imported Playlist"
            val playlistName = fileName.substringBeforeLast('.').ifBlank { fileName }
            val content = runCatching {
                context.contentResolver.openInputStream(uri)?.bufferedReader(Charsets.UTF_8)?.use { it.readText() }
            }.getOrNull() ?: return@withContext (playlistName to emptyList())

            val entries = PlayerFormatting.parseM3uContent(content)
            if (entries.isEmpty()) return@withContext (playlistName to emptyList())

            val knownByUri = knownTracks.associateBy { it.uri }
            val knownByName = knownTracks.associateBy { it.displayName.lowercase() }

            val resolved = mutableListOf<Track>()
            for (entry in entries) {
                val loc = entry.location
                val direct = knownByUri[loc]
                if (direct != null) {
                    resolved.add(direct)
                    continue
                }
                val baseName = loc.substringAfterLast('/').substringAfterLast('\\').lowercase()
                val matchedByName = knownByName[baseName]
                if (matchedByName != null) {
                    resolved.add(matchedByName)
                    continue
                }
                if (loc.startsWith("content://") || loc.startsWith("file://")) {
                    val parsedUri = Uri.parse(loc)
                    val disp = queryDisplayName(parsedUri) ?: baseName.ifBlank { "Track" }
                    resolved.add(
                        Track(
                            uri = loc,
                            displayName = disp,
                            title = entry.extInfTitle ?: PlayerFormatting.cleanFilenameTitle(disp),
                            artist = entry.extInfArtist ?: Track.UNKNOWN_ARTIST,
                            durationMs = entry.extInfDurationMs,
                            metadataLoaded = entry.extInfTitle != null && entry.extInfDurationMs > 0L,
                        )
                    )
                }
            }
            playlistName to hydrateFromCache(resolved)
        }

    suspend fun exportM3uPlaylist(uri: Uri, tracks: List<Track>): Boolean = withContext(Dispatchers.IO) {
        runCatching {
            val content = PlayerFormatting.buildM3uContent(tracks)
            context.contentResolver.openOutputStream(uri, "wt")?.bufferedWriter(Charsets.UTF_8)?.use {
                it.write(content)
            }
            true
        }.getOrDefault(false)
    }

    fun hydrateFromCache(tracks: List<Track>): List<Track> {
        if (tracks.isEmpty()) return tracks
        val cachedMap = database.getCachedMetadataMap(tracks.map { it.uri })
        if (cachedMap.isEmpty()) return tracks
        return tracks.map { track ->
            if (track.metadataLoaded) return@map track
            val cached = cachedMap[track.uri] ?: return@map track
            val matchesStat = (track.lastModified == 0L && track.sizeBytes == 0L) ||
                (cached.lastModified == track.lastModified && cached.sizeBytes == track.sizeBytes)
            if (matchesStat) {
                track.copy(
                    title = cached.title,
                    artist = cached.artist,
                    durationMs = cached.durationMs,
                    metadataLoaded = true,
                )
            } else {
                track
            }
        }
    }

    /**
     * Reads strictly text title, artist, and duration via MediaMetadataRetriever.
     * NEVER calls getEmbeddedPicture() — zero cover art decoding or allocation.
     */
    fun readTrackMetadata(track: Track): Track {
        if (track.metadataLoaded) return track
        var title = track.title
        var artist = track.artist
        var durationMs = track.durationMs

        val retriever = MediaMetadataRetriever()
        try {
            retriever.setDataSource(context, Uri.parse(track.uri))
            val rawTitle = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_TITLE)?.trim()
            if (!rawTitle.isNullOrEmpty()) {
                title = rawTitle
            }
            val rawArtist = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_ARTIST)?.trim()
                ?.takeIf { it.isNotEmpty() }
                ?: retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_ALBUMARTIST)?.trim()
                    ?.takeIf { it.isNotEmpty() }
            if (!rawArtist.isNullOrEmpty()) {
                artist = rawArtist
            }
            val rawDur = retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION)?.toLongOrNull()
            if (rawDur != null && rawDur > 0L) {
                durationMs = rawDur
            }
        } catch (_: Exception) {
            // Fall back cleanly to filename-derived title & Unknown Artist
        } finally {
            runCatching { retriever.release() }
        }

        return track.copy(
            title = title,
            artist = artist,
            durationMs = durationMs,
            metadataLoaded = true,
        )
    }

    fun queryDisplayName(uri: Uri): String? {
        return runCatching {
            context.contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { c ->
                if (c.moveToFirst() && !c.isNull(0)) c.getString(0) else null
            }
        }.getOrNull()
    }

    private fun querySize(uri: Uri): Long {
        return runCatching {
            context.contentResolver.query(uri, arrayOf(OpenableColumns.SIZE), null, null, null)?.use { c ->
                if (c.moveToFirst() && !c.isNull(0)) c.getLong(0) else 0L
            }
        }.getOrNull() ?: 0L
    }
}
