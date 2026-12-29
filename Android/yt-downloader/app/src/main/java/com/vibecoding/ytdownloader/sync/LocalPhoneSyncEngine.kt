package com.vibecoding.ytdownloader.sync

import android.content.Context
import android.net.Uri
import android.provider.DocumentsContract
import android.webkit.MimeTypeMap
import com.vibecoding.ytdownloader.data.ServerApiClient
import com.vibecoding.ytdownloader.data.ServerMediaFile
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.text.Normalizer
import java.util.UUID

data class LocalDocFile(
    val documentId: String,
    val uriString: String,
    val name: String,
    val size: Long,
)

data class PlannedRename(
    val local: LocalDocFile,
    val targetName: String,
)

data class SyncPlan(
    val matchedCount: Int,
    val orphans: List<LocalDocFile>,
    val renames: List<PlannedRename>,
    val missing: List<ServerMediaFile>,
)

object SyncPlanner {
    val SUPPORTED_EXTENSIONS = setOf(".mp3", ".m4a", ".opus", ".flac", ".webm", ".ogg", ".wav", ".mp4", ".mkv")
    private val LEADING_INDEX_RE = Regex("^\\d+\\s*[-._\\s]*")
    private val TRAILING_ID_RE = Regex("\\s*\\[[a-zA-Z0-9_-]{11}\\]\\s*$")
    private val BRACKET_ID_RE = Regex("[\\[\\(]([a-zA-Z0-9_-]{11})[\\]\\)]")
    private val NON_ALNUM_RE = Regex("[^\\p{L}\\p{N}]")

    fun extractVideoId(stemOrUrl: String): String {
        val m = BRACKET_ID_RE.findAll(stemOrUrl).lastOrNull()
        if (m != null) return m.groupValues[1]
        val vMatch = Regex("[?&]v=([a-zA-Z0-9_-]{11})").find(stemOrUrl)
        if (vMatch != null) return vMatch.groupValues[1]
        val shortMatch = Regex("youtu\\.be/([a-zA-Z0-9_-]{11})").find(stemOrUrl)
        if (shortMatch != null) return shortMatch.groupValues[1]
        return ""
    }

    fun normalizeTitle(raw: String): String {
        var t = raw.replace("ㅣ", " ")
        t = LEADING_INDEX_RE.replace(t, "")
        t = TRAILING_ID_RE.replace(t, "")
        t = Normalizer.normalize(t, Normalizer.Form.NFKC).lowercase()
        return NON_ALNUM_RE.replace(t, "")
    }

    fun splitStemAndExt(filename: String): Pair<String, String> {
        val dot = filename.lastIndexOf('.')
        return if (dot > 0) {
            filename.substring(0, dot) to filename.substring(dot).lowercase()
        } else {
            filename to ""
        }
    }

    fun isCompatibleWithFormat(ext: String, formatChoice: String): Boolean {
        val e = ext.lowercase()
        return when (formatChoice) {
            "Audio Only (MP3 320kbps)" -> e == ".mp3"
            "Audio Only (FLAC)" -> e == ".flac"
            "Best Audio (Native / No Re-encode)" -> e in setOf(".mp3", ".m4a", ".opus", ".flac", ".webm", ".ogg", ".wav")
            else -> e in setOf(".mp4", ".mkv", ".webm")
        }
    }

    fun plan(localFiles: List<LocalDocFile>, serverFiles: List<ServerMediaFile>): SyncPlan {
        val mediaLocals = localFiles.filter { doc ->
            val (_, ext) = splitStemAndExt(doc.name)
            ext in SUPPORTED_EXTENSIONS && !doc.name.startsWith("__tmp_sync_")
        }

        val matchedLocalToServer = LinkedHashMap<LocalDocFile, ServerMediaFile>()
        val matchedServerPaths = HashSet<String>()

        // Pass A: Match by 11-char YouTube Video ID
        val idToServer = HashMap<String, ServerMediaFile>()
        for (sf in serverFiles) {
            if (sf.videoId.isNotEmpty() && sf.videoId !in idToServer) {
                idToServer[sf.videoId] = sf
            }
        }
        for (local in mediaLocals) {
            val (stem, _) = splitStemAndExt(local.name)
            val vid = extractVideoId(stem)
            val candidate = if (vid.isNotEmpty()) idToServer[vid] else null
            if (candidate != null && candidate.path !in matchedServerPaths) {
                matchedLocalToServer[local] = candidate
                matchedServerPaths.add(candidate.path)
            }
        }

        // Pass B: Match remaining by normalized title
        val normToServer = HashMap<String, MutableList<ServerMediaFile>>()
        for (sf in serverFiles) {
            if (sf.path in matchedServerPaths) continue
            val nt = normalizeTitle(sf.title.ifBlank { splitStemAndExt(sf.name).first })
            if (nt.isNotEmpty()) {
                normToServer.getOrPut(nt) { mutableListOf() }.add(sf)
            }
        }
        for (local in mediaLocals) {
            if (local in matchedLocalToServer) continue
            val (stem, _) = splitStemAndExt(local.name)
            val nt = normalizeTitle(stem)
            val list = normToServer[nt] ?: continue
            val candidate = list.firstOrNull { it.path !in matchedServerPaths }
            if (candidate != null) {
                matchedLocalToServer[local] = candidate
                matchedServerPaths.add(candidate.path)
            }
        }

        val orphans = mediaLocals.filter { it !in matchedLocalToServer }
        val missing = serverFiles.filter { it.path !in matchedServerPaths }
        val renames = buildList {
            for ((local, sf) in matchedLocalToServer) {
                val (_, localExt) = splitStemAndExt(local.name)
                val targetName = if (sf.name.isNotBlank() && splitStemAndExt(sf.name).second == localExt) {
                    sf.name
                } else {
                    val idx = sf.index ?: 0
                    val base = sf.title.ifBlank { splitStemAndExt(local.name).first }
                    val idPart = if (sf.videoId.isNotBlank()) " [${sf.videoId}]" else ""
                    if (idx > 0) "%02d - %s%s%s".format(idx, base, idPart, localExt) else "$base$idPart$localExt"
                }
                if (local.name != targetName) {
                    add(PlannedRename(local, targetName))
                }
            }
        }

        return SyncPlan(
            matchedCount = matchedLocalToServer.size,
            orphans = orphans,
            renames = renames,
            missing = missing,
        )
    }
}

class LocalPhoneSyncEngine(
    private val context: Context,
    private val api: ServerApiClient,
) {
    suspend fun syncFilesToFolder(
        baseUrl: String,
        token: String,
        treeUri: Uri,
        serverFiles: List<ServerMediaFile>,
        pruneRemoved: Boolean,
        isCancelled: () -> Boolean,
        onStatus: (percent: Float, speed: String, status: String) -> Unit,
    ): String = withContext(Dispatchers.IO) {
        onStatus(2f, "", "Scanning phone folder…")
        val localFiles = listTreeDocuments(treeUri)
        val plan = SyncPlanner.plan(localFiles, serverFiles)

        var pruned = 0
        if (pruneRemoved && plan.orphans.isNotEmpty()) {
            onStatus(8f, "", "Removing ${plan.orphans.size} unlisted file(s)…")
            for (orphan in plan.orphans) {
                if (isCancelled()) throw IllegalStateException("Cancelled")
                runCatching {
                    if (DocumentsContract.deleteDocument(context.contentResolver, Uri.parse(orphan.uriString))) {
                        pruned++
                    }
                }
            }
        }

        var renamed = 0
        if (plan.renames.isNotEmpty()) {
            onStatus(14f, "", "Re-indexing ${plan.renames.size} track(s)…")
            val tempPairs = ArrayList<Pair<Uri, String>>()
            for (r in plan.renames) {
                if (isCancelled()) throw IllegalStateException("Cancelled")
                val tmpName = "__tmp_sync_${UUID.randomUUID().toString().take(8)}_${r.local.name}"
                val renamedUri = DocumentsContract.renameDocument(context.contentResolver, Uri.parse(r.local.uriString), tmpName)
                if (renamedUri != null) {
                    tempPairs.add(renamedUri to r.targetName)
                }
            }
            for ((tmpUri, finalName) in tempPairs) {
                if (isCancelled()) throw IllegalStateException("Cancelled")
                if (DocumentsContract.renameDocument(context.contentResolver, tmpUri, finalName) != null) {
                    renamed++
                }
            }
        }

        if (plan.missing.isEmpty()) {
            val summary = buildString {
                append("Phone folder up to date (${plan.matchedCount} tracks")
                if (renamed > 0) append(", $renamed re-indexed")
                if (pruned > 0) append(", $pruned pruned")
                append(").")
            }
            onStatus(100f, "", summary)
            return@withContext summary
        }

        val parentDocId = DocumentsContract.getTreeDocumentId(treeUri)
        val parentDocUri = DocumentsContract.buildDocumentUriUsingTree(treeUri, parentDocId)
        val totalMissing = plan.missing.size
        var copied = 0

        for ((idx, sf) in plan.missing.withIndex()) {
            if (isCancelled()) throw IllegalStateException("Cancelled")
            val pos = idx + 1
            val mime = guessMime(sf.name)
            val createdUri = DocumentsContract.createDocument(
                context.contentResolver,
                parentDocUri,
                mime,
                sf.name,
            ) ?: throw IllegalStateException("Could not create ${sf.name} in phone folder")

            try {
                context.contentResolver.openOutputStream(createdUri, "w")?.use { out ->
                    api.downloadFileToStream(
                        baseUrl = baseUrl,
                        token = token,
                        remotePath = sf.path,
                        outputStream = out,
                        isCancelled = isCancelled,
                        onProgress = { done, total, speedMb ->
                            val fileFrac = if (total > 0) done.toFloat() / total.toFloat() else 0.5f
                            val overall = 15f + ((idx + fileFrac) / totalMissing.toFloat()) * 85f
                            onStatus(
                                overall.coerceIn(0f, 100f),
                                "%.2f MB/s".format(speedMb),
                                "Copying $pos/$totalMissing: ${sf.name}",
                            )
                        },
                    )
                } ?: throw IllegalStateException("Could not open output stream for ${sf.name}")
                copied++
            } catch (e: Exception) {
                runCatching { DocumentsContract.deleteDocument(context.contentResolver, createdUri) }
                throw e
            }
        }

        val summary = buildString {
            append("Synced to phone: $copied copied")
            if (renamed > 0) append(", $renamed re-indexed")
            if (pruned > 0) append(", $pruned pruned")
            append(".")
        }
        onStatus(100f, "", summary)
        summary
    }

    suspend fun copySingleFileToFolder(
        baseUrl: String,
        token: String,
        treeUri: Uri,
        serverFile: ServerMediaFile,
        isCancelled: () -> Boolean,
        onStatus: (percent: Float, speed: String, status: String) -> Unit,
    ): String = withContext(Dispatchers.IO) {
        val existing = listTreeDocuments(treeUri).firstOrNull { it.name == serverFile.name }
        if (existing != null) {
            onStatus(100f, "", "Already on phone: ${serverFile.name}")
            return@withContext "Already on phone: ${serverFile.name}"
        }
        val parentDocId = DocumentsContract.getTreeDocumentId(treeUri)
        val parentDocUri = DocumentsContract.buildDocumentUriUsingTree(treeUri, parentDocId)
        val createdUri = DocumentsContract.createDocument(
            context.contentResolver,
            parentDocUri,
            guessMime(serverFile.name),
            serverFile.name,
        ) ?: throw IllegalStateException("Could not create ${serverFile.name}")

        try {
            context.contentResolver.openOutputStream(createdUri, "w")?.use { out ->
                api.downloadFileToStream(
                    baseUrl = baseUrl,
                    token = token,
                    remotePath = serverFile.path,
                    outputStream = out,
                    isCancelled = isCancelled,
                    onProgress = { done, total, speedMb ->
                        val pct = if (total > 0) (done.toFloat() / total.toFloat()) * 100f else 50f
                        onStatus(pct, "%.2f MB/s".format(speedMb), "Copying: ${serverFile.name}")
                    },
                )
            } ?: throw IllegalStateException("Could not open output stream for ${serverFile.name}")
        } catch (e: Exception) {
            runCatching { DocumentsContract.deleteDocument(context.contentResolver, createdUri) }
            throw e
        }

        onStatus(100f, "", "Copied from server: ${serverFile.name}")
        "Copied from server: ${serverFile.name}"
    }

    suspend fun listLocalMediaFiles(treeUri: Uri): List<LocalDocFile> = withContext(Dispatchers.IO) {
        runCatching { listTreeDocuments(treeUri) }.getOrDefault(emptyList())
    }

    private fun listTreeDocuments(treeUri: Uri): List<LocalDocFile> {
        val treeDocId = DocumentsContract.getTreeDocumentId(treeUri)
        val childrenUri = DocumentsContract.buildChildDocumentsUriUsingTree(treeUri, treeDocId)
        val projection = arrayOf(
            DocumentsContract.Document.COLUMN_DOCUMENT_ID,
            DocumentsContract.Document.COLUMN_DISPLAY_NAME,
            DocumentsContract.Document.COLUMN_MIME_TYPE,
            DocumentsContract.Document.COLUMN_SIZE,
        )
        val out = ArrayList<LocalDocFile>()
        context.contentResolver.query(childrenUri, projection, null, null, null)?.use { cursor ->
            val idIdx = cursor.getColumnIndex(DocumentsContract.Document.COLUMN_DOCUMENT_ID)
            val nameIdx = cursor.getColumnIndex(DocumentsContract.Document.COLUMN_DISPLAY_NAME)
            val mimeIdx = cursor.getColumnIndex(DocumentsContract.Document.COLUMN_MIME_TYPE)
            val sizeIdx = cursor.getColumnIndex(DocumentsContract.Document.COLUMN_SIZE)
            while (cursor.moveToNext()) {
                val mime = if (mimeIdx >= 0) cursor.getString(mimeIdx) else ""
                if (mime == DocumentsContract.Document.MIME_TYPE_DIR) continue
                val docId = if (idIdx >= 0) cursor.getString(idIdx) else continue
                val name = if (nameIdx >= 0) cursor.getString(nameIdx) else continue
                val size = if (sizeIdx >= 0) cursor.getLong(sizeIdx) else 0L
                val docUri = DocumentsContract.buildDocumentUriUsingTree(treeUri, docId)
                out.add(LocalDocFile(docId, docUri.toString(), name, size))
            }
        }
        return out
    }

    private fun guessMime(filename: String): String {
        val ext = filename.substringAfterLast('.', "").lowercase()
        return MimeTypeMap.getSingleton().getMimeTypeFromExtension(ext) ?: "application/octet-stream"
    }
}
