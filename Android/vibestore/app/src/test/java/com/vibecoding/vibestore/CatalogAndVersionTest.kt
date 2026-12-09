package com.vibecoding.vibestore

import com.vibecoding.vibestore.data.CatalogParser
import com.vibecoding.vibestore.data.InstallBadgeState
import com.vibecoding.vibestore.data.VersionComparator
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner

@RunWith(RobolectricTestRunner::class)
class CatalogAndVersionTest {
    @Test
    fun versionComparatorHandlesSemverAndShortVersions() {
        assertEquals(0, VersionComparator.compare("1.0", "1.0.0"))
        assertEquals(-1, VersionComparator.compare("1.1", "1.2"))
        assertEquals(1, VersionComparator.compare("2.0.1", "2.0.0"))
        assertEquals(-1, VersionComparator.compare("1.0.0-rc1", "1.0.0"))
    }

    @Test
    fun badgeResolutionFormatsUpdateInstalledAndInstall() {
        val updateBadge = VersionComparator.resolveBadge(
            installedVersion = "1.1",
            installedVersionCode = 1L,
            remoteVersion = "1.2",
            remoteVersionCode = 2L
        )
        assertTrue(updateBadge is InstallBadgeState.UpdateAvailable)
        val u = updateBadge as InstallBadgeState.UpdateAvailable
        assertEquals("1.1", u.installedVersion)
        assertEquals("1.2", u.remoteVersion)

        val installedBadge = VersionComparator.resolveBadge(
            installedVersion = "1.2",
            installedVersionCode = 2L,
            remoteVersion = "1.2",
            remoteVersionCode = 2L
        )
        assertTrue(installedBadge is InstallBadgeState.Installed)

        val notInstalled = VersionComparator.resolveBadge(
            installedVersion = null,
            installedVersionCode = null,
            remoteVersion = "1.0",
            remoteVersionCode = 1L
        )
        assertEquals(InstallBadgeState.NotInstalled, notInstalled)
    }

    @Test
    fun catalogParserExtractsEntriesAndValidatesSha256() {
        val sampleJson = """
            {
              "schema_version": 1,
              "repo": "naveenchakravarthy312/Vibe-Coded",
              "updated_at": "2026-12-08T19:30:00Z",
              "apps": [
                {
                  "id": "fx-991de-x",
                  "name": "fx-991DE X",
                  "platform": "android",
                  "version": "1.2.0",
                  "version_code": 3,
                  "package_id": "com.aistudio.fx991dex.k7m4qr",
                  "summary": "ClassWiz calculator",
                  "asset_name": "fx-991de-x-android.apk",
                  "download_url": "https://github.com/naveenchakravarthy312/Vibe-Coded/releases/latest/download/fx-991de-x-android.apk",
                  "sha256": "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
                  "updated_at": "2026-12-08T19:30:00Z"
                }
              ]
            }
        """.trimIndent()

        val data = CatalogParser.parse(sampleJson)
        assertEquals(1, data.entries.size)
        val first = data.entries.first()
        assertEquals("fx-991de-x", first.id)
        assertEquals(3L, first.versionCode)
        assertTrue(CatalogParser.isValidSha256(first.sha256))
        assertFalse(CatalogParser.isValidSha256("invalid"))
    }
}
