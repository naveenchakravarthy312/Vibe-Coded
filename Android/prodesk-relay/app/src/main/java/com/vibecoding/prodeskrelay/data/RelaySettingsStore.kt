package com.vibecoding.prodeskrelay.data

import android.content.Context
import android.os.Build
import androidx.datastore.core.DataStore
import androidx.datastore.preferences.core.Preferences
import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import com.vibecoding.prodeskrelay.model.AppThemeMode
import com.vibecoding.prodeskrelay.model.DEFAULT_SERVER_URL
import com.vibecoding.prodeskrelay.model.RelaySettings
import com.vibecoding.prodeskrelay.model.SHARED_DEVICE_NAME
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.flow.map

private val Context.relayDataStore: DataStore<Preferences> by preferencesDataStore(name = "prodesk_relay")

class RelaySettingsStore(private val context: Context) {
    private object Keys {
        val SERVER_URL = stringPreferencesKey("server_url")
        val TOKEN = stringPreferencesKey("token")
        val DEVICE_NAME = stringPreferencesKey("device_name")
        val DEFAULT_TARGET = stringPreferencesKey("default_target")
        val INCLUDE_SHARED = booleanPreferencesKey("include_shared")
        val AUTO_SEND_SHARE = booleanPreferencesKey("auto_send_share")
        val SERVICE_ENABLED = booleanPreferencesKey("service_enabled")
        val THEME_MODE = stringPreferencesKey("theme_mode")
        val DYNAMIC_COLOR = booleanPreferencesKey("dynamic_color")
        val NOTIFIED_IDS_JSON = stringPreferencesKey("notified_ids_json")
        val SCREENTIME_ENABLED = booleanPreferencesKey("screentime_enabled")
        val SCREENTIME_HASHES_JSON = stringPreferencesKey("screentime_hashes_json")
        val SCREENTIME_LAST_SYNC = stringPreferencesKey("screentime_last_sync")
    }

    private fun detectDefaultDeviceName(): String {
        val model = (Build.MODEL ?: "").lowercase()
        return when {
            "a56" in model -> "Samsung Galaxy A56"
            "redmi" in model || "2312" in model -> "Redmi Note 13"
            "tab" in model || "tb" in model || "lenovo" in model -> "Lenovo Idea Tab"
            else -> Build.MODEL?.takeIf { it.isNotBlank() } ?: "Android"
        }
    }

    val settingsFlow: Flow<RelaySettings> = context.relayDataStore.data.map { prefs ->
        RelaySettings(
            serverUrl = prefs[Keys.SERVER_URL] ?: DEFAULT_SERVER_URL,
            token = prefs[Keys.TOKEN] ?: "",
            deviceName = prefs[Keys.DEVICE_NAME] ?: detectDefaultDeviceName(),
            defaultTarget = prefs[Keys.DEFAULT_TARGET] ?: SHARED_DEVICE_NAME,
            includeShared = prefs[Keys.INCLUDE_SHARED] ?: true,
            autoSendShare = prefs[Keys.AUTO_SEND_SHARE] ?: false,
            serviceEnabled = prefs[Keys.SERVICE_ENABLED] ?: true,
            themeMode = AppThemeMode.fromName(prefs[Keys.THEME_MODE]),
            dynamicColor = prefs[Keys.DYNAMIC_COLOR] ?: true,
            screentimeEnabled = prefs[Keys.SCREENTIME_ENABLED] ?: false,
        )
    }

    suspend fun getSettings(): RelaySettings = settingsFlow.first()

    suspend fun updateSettings(settings: RelaySettings) {
        context.relayDataStore.edit { prefs ->
            prefs[Keys.SERVER_URL] = settings.normalizedServerUrl
            prefs[Keys.TOKEN] = settings.token.trim()
            prefs[Keys.DEVICE_NAME] = settings.deviceName.trim().ifEmpty { detectDefaultDeviceName() }
            prefs[Keys.DEFAULT_TARGET] = settings.defaultTarget.trim().ifEmpty { SHARED_DEVICE_NAME }
            prefs[Keys.INCLUDE_SHARED] = settings.includeShared
            prefs[Keys.AUTO_SEND_SHARE] = settings.autoSendShare
            prefs[Keys.SERVICE_ENABLED] = settings.serviceEnabled
            prefs[Keys.THEME_MODE] = settings.themeMode.name
            prefs[Keys.DYNAMIC_COLOR] = settings.dynamicColor
            prefs[Keys.SCREENTIME_ENABLED] = settings.screentimeEnabled
        }
    }

    suspend fun setDefaultTarget(target: String) {
        context.relayDataStore.edit { prefs ->
            prefs[Keys.DEFAULT_TARGET] = target.trim().ifEmpty { SHARED_DEVICE_NAME }
        }
    }

    suspend fun setAutoSendShare(enabled: Boolean) {
        context.relayDataStore.edit { prefs ->
            prefs[Keys.AUTO_SEND_SHARE] = enabled
        }
    }

    suspend fun setServiceEnabled(enabled: Boolean) {
        context.relayDataStore.edit { prefs ->
            prefs[Keys.SERVICE_ENABLED] = enabled
        }
    }

    suspend fun getNotifiedIdsJson(): String =
        context.relayDataStore.data.first()[Keys.NOTIFIED_IDS_JSON] ?: "[]"

    suspend fun setNotifiedIdsJson(json: String) {
        context.relayDataStore.edit { prefs ->
            prefs[Keys.NOTIFIED_IDS_JSON] = json
        }
    }

    suspend fun getScreenTimeHashesJson(): String =
        context.relayDataStore.data.first()[Keys.SCREENTIME_HASHES_JSON] ?: "{}"

    suspend fun setScreenTimeHashesJson(json: String) {
        context.relayDataStore.edit { prefs ->
            prefs[Keys.SCREENTIME_HASHES_JSON] = json
        }
    }

    suspend fun getScreenTimeLastSync(): String =
        context.relayDataStore.data.first()[Keys.SCREENTIME_LAST_SYNC] ?: ""

    suspend fun setScreenTimeLastSync(iso: String) {
        context.relayDataStore.edit { prefs ->
            prefs[Keys.SCREENTIME_LAST_SYNC] = iso
        }
    }
}
