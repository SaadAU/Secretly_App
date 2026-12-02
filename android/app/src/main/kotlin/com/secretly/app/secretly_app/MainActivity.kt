package com.secretly.app.secretly_app

import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
	private val channelName = "com.secretly.app/keystore"
	private val vaultKeystore = VaultKeystore()

	override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
		super.configureFlutterEngine(flutterEngine)

		MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
			.setMethodCallHandler { call, result ->
				try {
					when (call.method) {
						"wrapDekForBiometric" -> {
							val dek = call.argument<String>("dek")
							if (dek.isNullOrBlank()) {
								result.error("INVALID_INPUT", "Missing DEK", null)
								return@setMethodCallHandler
							}
							result.success(vaultKeystore.wrapDek(dek))
						}

						"unwrapDekForBiometric" -> {
							val wrapped = call.argument<String>("wrappedDek")
							if (wrapped.isNullOrBlank()) {
								result.error("INVALID_INPUT", "Missing wrapped DEK", null)
								return@setMethodCallHandler
							}
							result.success(vaultKeystore.unwrapDek(wrapped))
						}

						"clearBiometricKey" -> {
							vaultKeystore.clearKey()
							result.success(null)
						}

						else -> result.notImplemented()
					}
				} catch (e: Exception) {
					result.error("KEYSTORE_ERROR", e.message ?: "Keystore operation failed", null)
				}
			}
	}
}
