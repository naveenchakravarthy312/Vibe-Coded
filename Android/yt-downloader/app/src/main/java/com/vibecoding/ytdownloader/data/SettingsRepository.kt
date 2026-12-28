package com.vibecoding.ytdownloader.data

import android.content.Context
import androidx.datastore.core.DataStore
import androidx.datastore.preferences.core.Preferences
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import com.vibecoding.ytdownloader.ui.theme.AppThemeMode
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map

private val Context.dataStore: DataStore<Preferences> by preferencesDataStore(name = "yt_downloader_prefs")

data class LocalPrefs(
    val serverUrl: String = "",
    val serverToken: String = "",
    val lastUrl: String = "",
    val lastFormat: String = DEFAULT_FORMAT_OPTIONS[4],
    val localFolderUri: String = "",
    val localFolderLabel: String = "",
    val themeMode: AppThemeMode = AppThemeMode.DARK,
)

class SettingsRepository(private val context: Context) {
    private object Keys {
        val SERVER_URL = stringPreferencesKey("server_url")
        val SERVER_TOKEN = stringPreferencesKey("server_token")
        val LAST_URL = stringPreferencesKey("last_url")
        val LAST_FORMAT = stringPreferencesKey("last_format")
        val LOCAL_FOLDER_URI = stringPreferencesKey("local_folder_uri")
        val LOCAL_FOLDER_LABEL = stringPreferencesKey("local_folder_label")
        val THEME_MODE = stringPreferencesKey("theme_mode")
    }

    val prefsFlow: Flow<LocalPrefs> = context.dataStore.data.map { p ->
        val mode = runCatching {
            AppThemeMode.valueOf(p[Keys.THEME_MODE] ?: AppThemeMode.DARK.name)
        }.getOrDefault(AppThemeMode.DARK)

        LocalPrefs(
            serverUrl = p[Keys.SERVER_URL] ?: "",
            serverToken = p[Keys.SERVER_TOKEN] ?: "",
            lastUrl = p[Keys.LAST_URL] ?: "",
            lastFormat = p[Keys.LAST_FORMAT] ?: DEFAULT_FORMAT_OPTIONS[4],
            localFolderUri = p[Keys.LOCAL_FOLDER_URI] ?: "",
            localFolderLabel = p[Keys.LOCAL_FOLDER_LABEL] ?: "",
            themeMode = mode,
        )
    }

    suspend fun saveServerConfig(url: String, token: String) {
        context.dataStore.edit {
            it[Keys.SERVER_URL] = normalizeBaseUrl(url)
            it[Keys.SERVER_TOKEN] = token.trim()
        }
    }

    suspend fun saveLastDownload(url: String, format: String) {
        context.dataStore.edit {
            it[Keys.LAST_URL] = url.trim()
            it[Keys.LAST_FORMAT] = format.trim()
        }
    }

    suspend fun saveLocalFolder(uri: String, label: String) {
        context.dataStore.edit {
            it[Keys.LOCAL_FOLDER_URI] = uri
            it[Keys.LOCAL_FOLDER_LABEL] = label
        }
    }

    suspend fun saveThemeMode(mode: AppThemeMode) {
        context.dataStore.edit {
            it[Keys.THEME_MODE] = mode.name
        }
    }

    companion object {
        fun normalizeBaseUrl(raw: String): String {
            val trimmed = raw.trim().trimEnd('/')
            if (trimmed.isEmpty()) return ""
            return if ("://" in trimmed) trimmed else "http://$trimmed"
        }
    }
}
