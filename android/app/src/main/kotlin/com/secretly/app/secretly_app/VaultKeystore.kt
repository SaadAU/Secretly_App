package com.secretly.app.secretly_app

import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import java.nio.charset.StandardCharsets
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

class VaultKeystore {
    private val keyAlias = "secretly_vault_key"
    private val androidKeyStore = "AndroidKeyStore"

    fun wrapDek(base64Dek: String): String {
        val dekBytes = Base64.decode(base64Dek, Base64.NO_WRAP)
        val key = getOrCreateSecretKey()
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.ENCRYPT_MODE, key)
        val cipherText = cipher.doFinal(dekBytes)

        val noncePart = Base64.encodeToString(cipher.iv, Base64.NO_WRAP)
        val cipherPart = Base64.encodeToString(cipherText, Base64.NO_WRAP)
        return "$noncePart.$cipherPart"
    }

    fun unwrapDek(payload: String): String {
        val parts = payload.split('.')
        if (parts.size != 2) {
            throw IllegalArgumentException("Invalid wrapped key payload")
        }

        val iv = Base64.decode(parts[0], Base64.NO_WRAP)
        val cipherBytes = Base64.decode(parts[1], Base64.NO_WRAP)
        val key = getOrCreateSecretKey()

        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.DECRYPT_MODE, key, GCMParameterSpec(128, iv))
        val plain = cipher.doFinal(cipherBytes)
        return Base64.encodeToString(plain, Base64.NO_WRAP)
    }

    fun clearKey() {
        val ks = KeyStore.getInstance(androidKeyStore)
        ks.load(null)
        if (ks.containsAlias(keyAlias)) {
            ks.deleteEntry(keyAlias)
        }
    }

    private fun getOrCreateSecretKey(): SecretKey {
        val ks = KeyStore.getInstance(androidKeyStore)
        ks.load(null)
        val existing = ks.getKey(keyAlias, null) as? SecretKey
        if (existing != null) {
            return existing
        }

        val keyGenerator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, androidKeyStore)
        val spec = KeyGenParameterSpec.Builder(
            keyAlias,
            KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT
        )
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
            .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
            .setKeySize(256)
            .setUserAuthenticationRequired(false)
            .build()
        keyGenerator.init(spec)
        return keyGenerator.generateKey()
    }
}
