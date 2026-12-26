package com.example.data.security

import android.annotation.SuppressLint
import android.os.Build
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import com.example.data.model.SshHost
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

/**
 * Encrypts and decrypts sensitive SSH credentials (passwords, private keys, passphrases)
 * using AES-256-GCM backed by Android Keystore, with a graceful JCA in-memory key fallback
 * when running in local JVM unit tests where AndroidKeyStore is unavailable.
 *
 * Ciphertext values are prefixed with [PREFIX] ("enc:v1:"). Legacy plaintext values without
 * [PREFIX] are transparently returned as-is during decryption.
 */
object CredentialCrypto {

    const val PREFIX = "enc:v1:"
    private const val ANDROID_KEYSTORE = "AndroidKeyStore"
    private const val KEY_ALIAS = "deskterm_ssh_credentials_v1"
    private const val TRANSFORMATION = "AES/GCM/NoPadding"
    private const val GCM_TAG_BITS = 128

    @Volatile
    private var fallbackKey: SecretKey? = null

    fun isEncrypted(value: String): Boolean = value.startsWith(PREFIX)

    fun hasPlaintextSecrets(host: SshHost): Boolean {
        return (host.password.isNotEmpty() && !isEncrypted(host.password)) ||
            (host.privateKey.isNotEmpty() && !isEncrypted(host.privateKey)) ||
            (host.passphrase.isNotEmpty() && !isEncrypted(host.passphrase))
    }

    private fun isJvmTestEnvironment(): Boolean {
        return Build.VERSION.SDK_INT == 0 ||
            Build.FINGERPRINT?.equals("robolectric", ignoreCase = true) == true
    }

    fun encrypt(plaintext: String): String {
        if (plaintext.isEmpty() || isEncrypted(plaintext)) return plaintext
        return try {
            val cipher = Cipher.getInstance(TRANSFORMATION)
            cipher.init(Cipher.ENCRYPT_MODE, getOrCreateSecretKey())
            val iv = cipher.iv
            val cipherBytes = cipher.doFinal(plaintext.toByteArray(Charsets.UTF_8))
            val combined = ByteArray(1 + iv.size + cipherBytes.size)
            combined[0] = iv.size.toByte()
            System.arraycopy(iv, 0, combined, 1, iv.size)
            System.arraycopy(cipherBytes, 0, combined, 1 + iv.size, cipherBytes.size)
            PREFIX + base64Encode(combined)
        } catch (e: Exception) {
            if (isJvmTestEnvironment()) {
                // Only reached if no AES/GCM provider exists at all on an exotic test JVM
                plaintext
            } else {
                throw IllegalStateException("Failed to encrypt SSH credential using Android Keystore", e)
            }
        }
    }

    fun decrypt(stored: String): String {
        if (stored.isEmpty() || !isEncrypted(stored)) return stored
        return try {
            val encoded = stored.removePrefix(PREFIX)
            val combined = base64Decode(encoded)
            if (combined.size <= 2) return ""
            val ivLen = combined[0].toInt() and 0xFF
            if (ivLen !in 12..16 || combined.size <= 1 + ivLen) return ""
            val iv = combined.copyOfRange(1, 1 + ivLen)
            val cipherBytes = combined.copyOfRange(1 + ivLen, combined.size)
            val cipher = Cipher.getInstance(TRANSFORMATION)
            cipher.init(Cipher.DECRYPT_MODE, getOrCreateSecretKey(), GCMParameterSpec(GCM_TAG_BITS, iv))
            String(cipher.doFinal(cipherBytes), Charsets.UTF_8)
        } catch (_: Exception) {
            ""
        }
    }

    fun encryptHost(host: SshHost): SshHost = host.copy(
        password = encrypt(host.password),
        privateKey = encrypt(host.privateKey),
        passphrase = encrypt(host.passphrase)
    )

    fun decryptHost(host: SshHost): SshHost = host.copy(
        password = decrypt(host.password),
        privateKey = decrypt(host.privateKey),
        passphrase = decrypt(host.passphrase)
    )

    @Synchronized
    private fun getOrCreateSecretKey(): SecretKey {
        if (isJvmTestEnvironment()) {
            return fallbackKey ?: KeyGenerator.getInstance("AES").apply {
                init(256)
            }.generateKey().also {
                fallbackKey = it
            }
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) {
            throw IllegalStateException("AndroidKeyStore AES-GCM requires Android API 23+")
        }
        val keyStore = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }
        val existing = keyStore.getKey(KEY_ALIAS, null) as? SecretKey
        if (existing != null) return existing

        val keyGenerator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, ANDROID_KEYSTORE)
        val spec = KeyGenParameterSpec.Builder(
            KEY_ALIAS,
            KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT
        )
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
            .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
            .setKeySize(256)
            .build()
        keyGenerator.init(spec)
        return keyGenerator.generateKey()
    }

    @SuppressLint("NewApi")
    private fun base64Encode(bytes: ByteArray): String {
        return if (Build.VERSION.SDK_INT == 0) {
            java.util.Base64.getEncoder().encodeToString(bytes)
        } else {
            android.util.Base64.encodeToString(bytes, android.util.Base64.NO_WRAP)
        }
    }

    @SuppressLint("NewApi")
    private fun base64Decode(encoded: String): ByteArray {
        return if (Build.VERSION.SDK_INT == 0) {
            java.util.Base64.getDecoder().decode(encoded)
        } else {
            android.util.Base64.decode(encoded, android.util.Base64.NO_WRAP)
        }
    }
}
