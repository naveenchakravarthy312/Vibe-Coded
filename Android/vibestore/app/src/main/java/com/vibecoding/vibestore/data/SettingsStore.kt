package com.vibecoding.vibestore.data

import android.content.Context
import android.os.Build
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import com.vibecoding.vibestore.ui.theme.AppThemeMode
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

private val Context.dataStore by preferencesDataStore(name = "vibestore_prefs")

data class StoreSettings(
    val catalogUrl: String = DEFAULT_CATALOG_URL,
    val githubToken: String = "",
    val themeMode: AppThemeMode = AppThemeMode.SYSTEM,
    val dynamicColor: Boolean = true,
    val preferShizuku: Boolean = true
)

class SettingsStore(private val context: Context) {
    private object Keys {
        val CATALOG_URL = stringPreferencesKey("catalog_url")
        val ENCRYPTED_PAT = stringPreferencesKey("encrypted_pat")
        val THEME_MODE = stringPreferencesKey("theme_mode")
        val DYNAMIC_COLOR = booleanPreferencesKey("dynamic_color")
        val PREFER_SHIZUKU = booleanPreferencesKey("prefer_shizuku")
    }

    val settingsFlow: Flow<StoreSettings> = context.dataStore.data.map { prefs ->
        val rawPat = prefs[Keys.ENCRYPTED_PAT].orEmpty()
        val themeStr = prefs[Keys.THEME_MODE] ?: AppThemeMode.SYSTEM.name
        val themeMode = runCatching { AppThemeMode.valueOf(themeStr) }.getOrDefault(AppThemeMode.SYSTEM)
        StoreSettings(
            catalogUrl = prefs[Keys.CATALOG_URL]?.takeIf { it.isNotBlank() } ?: DEFAULT_CATALOG_URL,
            githubToken = decryptSecret(rawPat),
            themeMode = themeMode,
            dynamicColor = prefs[Keys.DYNAMIC_COLOR] ?: true,
            preferShizuku = prefs[Keys.PREFER_SHIZUKU] ?: true
        )
    }

    suspend fun saveSettings(
        catalogUrl: String,
        githubToken: String,
        themeMode: AppThemeMode,
        dynamicColor: Boolean,
        preferShizuku: Boolean
    ) {
        val cleanUrl = catalogUrl.trim().ifEmpty { DEFAULT_CATALOG_URL }
        val encPat = encryptSecret(githubToken.trim())
        context.dataStore.edit { prefs ->
            prefs[Keys.CATALOG_URL] = cleanUrl
            if (encPat.isEmpty()) {
                prefs.remove(Keys.ENCRYPTED_PAT)
            } else {
                prefs[Keys.ENCRYPTED_PAT] = encPat
            }
            prefs[Keys.THEME_MODE] = themeMode.name
            prefs[Keys.DYNAMIC_COLOR] = dynamicColor
            prefs[Keys.PREFER_SHIZUKU] = preferShizuku
        }
    }

    suspend fun updateTheme(themeMode: AppThemeMode, dynamicColor: Boolean) {
        context.dataStore.edit { prefs ->
            prefs[Keys.THEME_MODE] = themeMode.name
            prefs[Keys.DYNAMIC_COLOR] = dynamicColor
        }
    }

    private fun getOrCreateKey(): SecretKey {
        val ks = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
        val alias = "vibestore_pat_key"
        val existing = ks.getKey(alias, null) as? SecretKey
        if (existing != null) return existing
        val gen = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore")
        gen.init(
            KeyGenParameterSpec.Builder(
                alias,
                KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT
            )
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .setKeySize(256)
                .build()
        )
        return gen.generateKey()
    }

    private fun encryptSecret(plain: String): String {
        if (plain.isEmpty()) return ""
        return try {
            val key = getOrCreateKey()
            val cipher = Cipher.getInstance("AES/GCM/NoPadding")
            cipher.init(Cipher.ENCRYPT_MODE, key)
            val iv = Base64.encodeToString(cipher.iv, Base64.NO_WRAP)
            val body = Base64.encodeToString(
                cipher.doFinal(plain.toByteArray(Charsets.UTF_8)),
                Base64.NO_WRAP
            )
            "gcm:$iv:$body"
        } catch (e: Exception) {
            if (Build.VERSION.SDK_INT == 0) {
                "plain:$plain"
            } else {
                throw IllegalStateException("Failed to encrypt GitHub token with Android Keystore", e)
            }
        }
    }

    private fun decryptSecret(encoded: String): String {
        if (encoded.isEmpty()) return ""
        if (encoded.startsWith("plain:")) return encoded.removePrefix("plain:")
        if (!encoded.startsWith("gcm:")) return ""
        val parts = encoded.split(":", limit = 3)
        if (parts.size != 3) return ""
        return runCatching {
            val key = getOrCreateKey()
            val iv = Base64.decode(parts[1], Base64.NO_WRAP)
            val body = Base64.decode(parts[2], Base64.NO_WRAP)
            val cipher = Cipher.getInstance("AES/GCM/NoPadding")
            cipher.init(Cipher.DECRYPT_MODE, key, GCMParameterSpec(128, iv))
            String(cipher.doFinal(body), Charsets.UTF_8)
        }.getOrDefault("")
    }
}
