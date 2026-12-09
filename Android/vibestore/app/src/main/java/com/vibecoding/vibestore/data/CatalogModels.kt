package com.vibecoding.vibestore.data

import org.json.JSONArray
import org.json.JSONObject

const val DEFAULT_CATALOG_URL =
    "https://raw.githubusercontent.com/naveenchakravarthy312/Vibe-Coded/main/catalog.json"

data class CatalogEntry(
    val id: String,
    val name: String,
    val platform: String,
    val version: String,
    val versionCode: Long?,
    val packageId: String,
    val summary: String,
    val assetName: String,
    val downloadUrl: String,
    val sha256: String,
    val updatedAt: String
)

data class CatalogData(
    val repo: String,
    val updatedAt: String,
    val entries: List<CatalogEntry>
)

sealed interface InstallBadgeState {
    data object NotInstalled : InstallBadgeState
    data class Installed(val version: String) : InstallBadgeState
    data class UpdateAvailable(val installedVersion: String, val remoteVersion: String) :
        InstallBadgeState
}

sealed interface AppTaskState {
    data object Idle : AppTaskState
    data class Downloading(val bytesRead: Long, val totalBytes: Long) : AppTaskState
    data object Verifying : AppTaskState
    data object Installing : AppTaskState
    data class Failed(val message: String) : AppTaskState
    data class Succeeded(val message: String) : AppTaskState
}

data class StoreAppItem(
    val entry: CatalogEntry,
    val badge: InstallBadgeState,
    val taskState: AppTaskState = AppTaskState.Idle,
    val canLaunch: Boolean = false
) {
    val badgeLabel: String
        get() = when (badge) {
            is InstallBadgeState.UpdateAvailable ->
                "Update Available (v${badge.installedVersion} \u2192 v${badge.remoteVersion})"
            is InstallBadgeState.Installed -> "Installed"
            InstallBadgeState.NotInstalled -> "Install"
        }
}

enum class ShizukuStatus {
    NOT_RUNNING,
    PERMISSION_REQUIRED,
    READY
}

object VersionComparator {
    private val splitRegex = Regex("[._+-]")
    private val leadingDigits = Regex("^(\\d+)")

    fun parse(version: String): Pair<List<Int>, String> {
        var raw = version.trim()
        if (raw.startsWith("v", ignoreCase = true)) {
            raw = raw.substring(1)
        }
        val dashIdx = raw.indexOf('-')
        val base: String
        val suffix: String
        if (dashIdx >= 0) {
            val left = raw.substring(0, dashIdx)
            val right = raw.substring(dashIdx + 1)
            base = left
            suffix = if (right.all { it.isDigit() }) "" else right
        } else {
            base = raw
            suffix = ""
        }

        val nums = mutableListOf<Int>()
        for (part in splitRegex.split(base)) {
            if (part.isEmpty()) continue
            val m = leadingDigits.find(part) ?: break
            nums.add(m.groupValues[1].toIntOrNull() ?: 0)
        }
        while (nums.size < 3) {
            nums.add(0)
        }
        return nums to suffix
    }

    /** Returns -1 if installed < remote, 0 if equal, 1 if installed > remote. */
    fun compare(installed: String, remote: String): Int {
        val (aNums, aPre) = parse(installed)
        val (bNums, bPre) = parse(remote)
        val maxLen = maxOf(aNums.size, bNums.size)
        for (i in 0 until maxLen) {
            val a = aNums.getOrElse(i) { 0 }
            val b = bNums.getOrElse(i) { 0 }
            if (a < b) return -1
            if (a > b) return 1
        }
        if (aPre.isNotEmpty() && bPre.isEmpty()) return -1
        if (aPre.isEmpty() && bPre.isNotEmpty()) return 1
        return aPre.compareTo(bPre).coerceIn(-1, 1)
    }

    fun resolveBadge(
        installedVersion: String?,
        installedVersionCode: Long?,
        remoteVersion: String,
        remoteVersionCode: Long?
    ): InstallBadgeState {
        if (installedVersion == null) return InstallBadgeState.NotInstalled
        val verCmp = compare(installedVersion, remoteVersion)
        val codeOutdated = installedVersionCode != null &&
            remoteVersionCode != null &&
            installedVersionCode < remoteVersionCode
        return if (verCmp < 0 || (verCmp == 0 && codeOutdated)) {
            InstallBadgeState.UpdateAvailable(
                installedVersion = installedVersion,
                remoteVersion = remoteVersion
            )
        } else {
            InstallBadgeState.Installed(installedVersion)
        }
    }
}

object CatalogParser {
    private val sha256Regex = Regex("^[0-9a-fA-F]{64}$")

    fun isValidSha256(hex: String): Boolean = sha256Regex.matches(hex.trim())

    fun parse(jsonText: String): CatalogData {
        val trimmed = jsonText.trim()
        val array: JSONArray
        val repo: String
        val updatedAt: String

        if (trimmed.startsWith("[")) {
            array = JSONArray(trimmed)
            repo = "naveenchakravarthy312/Vibe-Coded"
            updatedAt = ""
        } else {
            val root = JSONObject(trimmed)
            array = root.getJSONArray("apps")
            repo = root.optString("repo", "naveenchakravarthy312/Vibe-Coded")
            updatedAt = root.optString("updated_at", "")
        }

        val entries = buildList {
            for (i in 0 until array.length()) {
                val obj = array.getJSONObject(i)
                val vc = if (obj.has("version_code") && !obj.isNull("version_code")) {
                    obj.optLong("version_code")
                } else {
                    null
                }
                add(
                    CatalogEntry(
                        id = obj.getString("id").trim(),
                        name = obj.getString("name").trim(),
                        platform = obj.getString("platform").trim().lowercase(),
                        version = obj.getString("version").trim(),
                        versionCode = vc,
                        packageId = obj.getString("package_id").trim(),
                        summary = obj.getString("summary").trim(),
                        assetName = obj.getString("asset_name").trim(),
                        downloadUrl = obj.getString("download_url").trim(),
                        sha256 = obj.optString("sha256", "").trim().lowercase(),
                        updatedAt = obj.optString("updated_at", "").trim()
                    )
                )
            }
        }
        return CatalogData(repo = repo, updatedAt = updatedAt, entries = entries)
    }
}
