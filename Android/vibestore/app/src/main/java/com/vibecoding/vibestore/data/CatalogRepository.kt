package com.vibecoding.vibestore.data

import android.content.Context
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.os.Build
import androidx.core.content.pm.PackageInfoCompat
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.io.File
import java.io.FileOutputStream
import java.net.HttpURLConnection
import java.net.URI
import java.net.URL
import java.security.MessageDigest

data class SyncOutcome(
    val catalog: CatalogData,
    val fromCache: Boolean,
    val statusMessage: String
)

class CatalogRepository(private val context: Context) {
    private val cacheFile: File
        get() = File(context.cacheDir, "catalog_cache.json")

    private val apkCacheDir: File
        get() = File(context.cacheDir, "apks").apply { mkdirs() }

    suspend fun syncCatalog(
        catalogUrl: String,
        token: String
    ): SyncOutcome = withContext(Dispatchers.IO) {
        val cleanUrl = catalogUrl.trim().ifEmpty { DEFAULT_CATALOG_URL }
        try {
            val conn = (URL(cleanUrl).openConnection() as HttpURLConnection).apply {
                connectTimeout = 15_000
                readTimeout = 20_000
                setRequestProperty("User-Agent", "VibeStore-Android/1.0")
                setRequestProperty("Accept", "application/json")
                if (token.isNotBlank()) {
                    setRequestProperty("Authorization", "Bearer ${token.trim()}")
                }
            }
            val code = conn.responseCode
            if (code !in 200..299) {
                throw IllegalStateException("HTTP $code ${conn.responseMessage}")
            }
            val jsonText = conn.inputStream.bufferedReader(Charsets.UTF_8).use { it.readText() }
            val parsed = CatalogParser.parse(jsonText)
            val tmp = File(context.cacheDir, "catalog_cache.json.tmp")
            tmp.writeText(jsonText, Charsets.UTF_8)
            tmp.renameTo(cacheFile)
            SyncOutcome(
                catalog = parsed,
                fromCache = false,
                statusMessage = "Synced ${parsed.entries.count { it.platform == "android" }} Android apps"
            )
        } catch (networkErr: Exception) {
            if (cacheFile.isFile) {
                val cached = CatalogParser.parse(cacheFile.readText(Charsets.UTF_8))
                SyncOutcome(
                    catalog = cached,
                    fromCache = true,
                    statusMessage = "Offline cache (${networkErr.message ?: "network unavailable"})"
                )
            } else {
                throw networkErr
            }
        }
    }

    fun inspectAndroidApps(entries: List<CatalogEntry>): List<StoreAppItem> {
        val pm = context.packageManager
        return entries
            .filter { it.platform == "android" }
            .map { entry ->
                val info = queryPackageInfo(pm, entry.packageId)
                val installedVer = info?.versionName
                val installedCode = info?.let { PackageInfoCompat.getLongVersionCode(it) }
                val badge = VersionComparator.resolveBadge(
                    installedVersion = installedVer,
                    installedVersionCode = installedCode,
                    remoteVersion = entry.version,
                    remoteVersionCode = entry.versionCode
                )
                val canLaunch = installedVer != null &&
                    entry.packageId != context.packageName &&
                    pm.getLaunchIntentForPackage(entry.packageId) != null
                StoreAppItem(
                    entry = entry,
                    badge = badge,
                    canLaunch = canLaunch
                )
            }
    }

    private fun queryPackageInfo(pm: PackageManager, packageId: String): PackageInfo? =
        runCatching {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                pm.getPackageInfo(packageId, PackageManager.PackageInfoFlags.of(0))
            } else {
                @Suppress("DEPRECATION")
                pm.getPackageInfo(packageId, 0)
            }
        }.getOrNull()

    suspend fun downloadAndVerifyApk(
        entry: CatalogEntry,
        token: String,
        onProgress: (bytesRead: Long, totalBytes: Long) -> Unit,
        onVerifying: () -> Unit
    ): File = withContext(Dispatchers.IO) {
        if (!CatalogParser.isValidSha256(entry.sha256)) {
            throw IllegalStateException(
                "Missing valid sha256 for ${entry.name} in catalog.json. Publish a release first."
            )
        }

        val safeAssetName = File(entry.assetName).name.trim()
        if (safeAssetName.isBlank() || safeAssetName == "." || safeAssetName == "..") {
            throw SecurityException("Invalid APK asset name: ${entry.assetName}")
        }
        val cacheRoot = apkCacheDir.canonicalFile
        val targetFile = File(cacheRoot, safeAssetName)
        val partFile = File(cacheRoot, "$safeAssetName.part")
        if (targetFile.canonicalFile.parentFile != cacheRoot ||
            partFile.canonicalFile.parentFile != cacheRoot
        ) {
            throw SecurityException("Unsafe APK asset path: ${entry.assetName}")
        }
        if (partFile.exists()) partFile.delete()

        val resolvedUrl = if (token.isNotBlank()) {
            resolvePrivateAssetUrl(entry.downloadUrl, token.trim()) ?: entry.downloadUrl
        } else {
            entry.downloadUrl
        }

        val digest = MessageDigest.getInstance("SHA-256")
        var conn = openFollowingRedirects(resolvedUrl, token.trim())
        try {
            if (conn.responseCode == 404 && resolvedUrl.contains("/releases/latest/download/")) {
                conn.disconnect()
                val taggedLatestUrl = resolvedUrl.replace(
                    "/releases/latest/download/",
                    "/releases/download/latest/"
                )
                conn = openFollowingRedirects(taggedLatestUrl, token.trim())
            }
            val code = conn.responseCode
            if (code !in 200..299) {
                throw IllegalStateException("Download failed: HTTP $code ${conn.responseMessage}")
            }
            val total = conn.contentLengthLong
            var readTotal = 0L
            val buf = ByteArray(32 * 1024)
            conn.inputStream.use { input ->
                FileOutputStream(partFile).use { output ->
                    while (true) {
                        val n = input.read(buf)
                        if (n <= 0) break
                        output.write(buf, 0, n)
                        digest.update(buf, 0, n)
                        readTotal += n
                        onProgress(readTotal, total)
                    }
                }
            }
        } finally {
            conn.disconnect()
        }

        onVerifying()
        val actualSha = digest.digest().joinToString("") { "%02x".format(it) }
        if (!actualSha.equals(entry.sha256, ignoreCase = true)) {
            partFile.delete()
            throw SecurityException(
                "SHA-256 mismatch for ${entry.assetName}: expected ${entry.sha256}, got $actualSha"
            )
        }
        if (targetFile.exists()) targetFile.delete()
        if (!partFile.renameTo(targetFile)) {
            partFile.copyTo(targetFile, overwrite = true)
            partFile.delete()
        }
        targetFile
    }

    private fun resolvePrivateAssetUrl(downloadUrl: String, token: String): String? =
        runCatching {
            val uri = URI(downloadUrl)
            if (!uri.host.equals("github.com", ignoreCase = true)) return@runCatching null
            val parts = uri.path.split("/").filter { it.isNotEmpty() }
            if (parts.size < 6 || parts[2] != "releases") return@runCatching null
            val ownerRepo = "${parts[0]}/${parts[1]}"
            val assetName = parts.last()
            val apiUrl = if (parts[3] == "latest" && parts[4] == "download") {
                "https://api.github.com/repos/$ownerRepo/releases/latest"
            } else if (parts[3] == "download") {
                "https://api.github.com/repos/$ownerRepo/releases/tags/${parts[4]}"
            } else {
                return@runCatching null
            }
            val conn = (URL(apiUrl).openConnection() as HttpURLConnection).apply {
                connectTimeout = 15_000
                readTimeout = 15_000
                setRequestProperty("User-Agent", "VibeStore-Android/1.0")
                setRequestProperty("Accept", "application/vnd.github+json")
                setRequestProperty("Authorization", "Bearer $token")
            }
            if (conn.responseCode !in 200..299) return@runCatching null
            val body = conn.inputStream.bufferedReader().use { it.readText() }
            val assets = JSONObject(body).optJSONArray("assets") ?: return@runCatching null
            for (i in 0 until assets.length()) {
                val item = assets.getJSONObject(i)
                if (item.optString("name") == assetName) {
                    return@runCatching item.optString("url").takeIf { it.isNotBlank() }
                }
            }
            null
        }.getOrNull()

    private fun shouldSendGitHubAuth(url: String, token: String): Boolean {
        if (token.isBlank()) return false
        val host = runCatching { URL(url).host }.getOrNull().orEmpty()
        return host.equals("github.com", ignoreCase = true) ||
            host.equals("api.github.com", ignoreCase = true)
    }

    private fun openFollowingRedirects(initialUrl: String, token: String): HttpURLConnection {
        var current = initialUrl
        var sendAuth = shouldSendGitHubAuth(current, token)
        repeat(6) {
            val conn = (URL(current).openConnection() as HttpURLConnection).apply {
                instanceFollowRedirects = false
                connectTimeout = 20_000
                readTimeout = 60_000
                setRequestProperty("User-Agent", "VibeStore-Android/1.0")
                setRequestProperty("Accept", "application/octet-stream")
                if (sendAuth && token.isNotBlank()) {
                    setRequestProperty("Authorization", "Bearer $token")
                }
            }
            val code = conn.responseCode
            if (code in listOf(301, 302, 303, 307, 308)) {
                val loc = conn.getHeaderField("Location") ?: return conn
                conn.disconnect()
                val nextUrl = URL(URL(current), loc).toString()
                // Only send GitHub PAT to github.com / api.github.com; never leak to *.githubusercontent.com or external CDNs
                sendAuth = shouldSendGitHubAuth(nextUrl, token)
                current = nextUrl
            } else {
                return conn
            }
        }
        throw IllegalStateException("Too many redirects while downloading APK")
    }
}
