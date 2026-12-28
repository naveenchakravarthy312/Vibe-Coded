package com.vibecoding.musicplayer.data

import android.content.Context
import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.intPreferencesKey
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map

private val Context.musicPlayerDataStore by preferencesDataStore(name = "minimal_music_player_prefs")

class SettingsRepository(private val context: Context) {
    private object Keys {
        val THEME_MODE = stringPreferencesKey("theme_mode")
        val USE_MONO = booleanPreferencesKey("use_monospace_primary")
        val FONT_SIZE_SP = intPreferencesKey("font_size_sp")
        val SHOW_PLAYLIST = booleanPreferencesKey("show_playlist")
        val SHUFFLE = booleanPreferencesKey("shuffle")
        val REPEAT_MODE = stringPreferencesKey("repeat_mode")
        val LAST_FOLDER_URI = stringPreferencesKey("last_folder_uri")
        val LAST_FOLDER_LABEL = stringPreferencesKey("last_folder_label")
    }

    val preferencesFlow: Flow<PlayerPreferences> = context.musicPlayerDataStore.data.map { prefs ->
        val theme = prefs[Keys.THEME_MODE]?.let { raw ->
            AppThemeMode.entries.firstOrNull { it.name == raw }
        } ?: AppThemeMode.DARK
        val repeat = prefs[Keys.REPEAT_MODE]?.let { raw ->
            RepeatMode.entries.firstOrNull { it.name == raw }
        } ?: RepeatMode.OFF
        val fontSize = (prefs[Keys.FONT_SIZE_SP] ?: PlayerPreferences.DEFAULT_FONT_SIZE_SP)
            .coerceIn(PlayerPreferences.MIN_FONT_SIZE_SP, PlayerPreferences.MAX_FONT_SIZE_SP)

        PlayerPreferences(
            themeMode = theme,
            useMonospacePrimary = prefs[Keys.USE_MONO] ?: false,
            fontSizeSp = fontSize,
            showPlaylist = prefs[Keys.SHOW_PLAYLIST] ?: true,
            shuffle = prefs[Keys.SHUFFLE] ?: false,
            repeatMode = repeat,
            lastFolderUri = prefs[Keys.LAST_FOLDER_URI] ?: "",
            lastFolderLabel = prefs[Keys.LAST_FOLDER_LABEL] ?: "",
        )
    }

    suspend fun setThemeMode(mode: AppThemeMode) {
        context.musicPlayerDataStore.edit { it[Keys.THEME_MODE] = mode.name }
    }

    suspend fun setUseMonospace(useMono: Boolean) {
        context.musicPlayerDataStore.edit { it[Keys.USE_MONO] = useMono }
    }

    suspend fun setFontSizeSp(sizeSp: Int) {
        val clamped = sizeSp.coerceIn(PlayerPreferences.MIN_FONT_SIZE_SP, PlayerPreferences.MAX_FONT_SIZE_SP)
        context.musicPlayerDataStore.edit { it[Keys.FONT_SIZE_SP] = clamped }
    }

    suspend fun setShowPlaylist(visible: Boolean) {
        context.musicPlayerDataStore.edit { it[Keys.SHOW_PLAYLIST] = visible }
    }

    suspend fun setShuffle(enabled: Boolean) {
        context.musicPlayerDataStore.edit { it[Keys.SHUFFLE] = enabled }
    }

    suspend fun setRepeatMode(mode: RepeatMode) {
        context.musicPlayerDataStore.edit { it[Keys.REPEAT_MODE] = mode.name }
    }

    suspend fun setLastFolder(uri: String, label: String) {
        context.musicPlayerDataStore.edit {
            it[Keys.LAST_FOLDER_URI] = uri
            it[Keys.LAST_FOLDER_LABEL] = label
        }
    }
}
