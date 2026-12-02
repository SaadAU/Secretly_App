import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:secretly_app/core/errors/app_exception.dart';
import 'package:secretly_app/core/security/crypto_service.dart';
import 'package:secretly_app/core/security/password_policy.dart';

class VaultLockState {
  const VaultLockState({
    required this.failedAttempts,
    required this.lockedUntilEpochSeconds,
  });

  final int failedAttempts;
  final int lockedUntilEpochSeconds;

  bool get isLockedNow =>
      DateTime.now().millisecondsSinceEpoch ~/ 1000 < lockedUntilEpochSeconds;
}

class KeyManager {
  KeyManager({required CryptoService cryptoService})
    : _cryptoService = cryptoService;

  static const _masterSaltKey = 'vault.master.salt';
  static const _masterVerifierKey = 'vault.master.verifier';
  static const _masterIterationsKey = 'vault.master.iterations';
  static const _masterWrappedDekKey = 'vault.master.wrapped_dek';
  static const _biometricWrappedDekKey = 'vault.biometric.wrapped_dek';
  static const _failedAttemptsKey = 'vault.failed_attempts';
  static const _lockedUntilKey = 'vault.locked_until';

  static const _kdfIterations = 210000;

  final CryptoService _cryptoService;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final MethodChannel _channel = const MethodChannel(
    'com.secretly.app/keystore',
  );

  List<int>? _sessionDek;

  bool get isUnlocked => _sessionDek != null;

  Future<bool> hasMasterCredential() async {
    final salt = await _storage.read(key: _masterSaltKey);
    final wrapped = await _storage.read(key: _masterWrappedDekKey);
    return salt != null && wrapped != null;
  }

  List<int> requireUnlockedDek() {
    final dek = _sessionDek;
    if (dek == null) {
      throw AuthenticationException('Vault is locked.');
    }
    return dek;
  }

  Future<void> initializeMasterCredential(String password) async {
    PasswordPolicy.validateMasterPassword(password);

    final salt = await _cryptoService.randomBytes(16);
    final derived = await _cryptoService.deriveKeyFromPassword(
      password: password,
      salt: salt,
      iterations: _kdfIterations,
    );

    final verifier = await _cryptoService.verifierForDerivedKey(derived);
    final dek = await _cryptoService.randomBytes(32);
    final wrappedDek = await _cryptoService.encryptBytes(
      plaintext: dek,
      key: derived,
    );

    await _storage.write(key: _masterSaltKey, value: base64Encode(salt));
    await _storage.write(
      key: _masterVerifierKey,
      value: base64Encode(verifier),
    );
    await _storage.write(
      key: _masterIterationsKey,
      value: _kdfIterations.toString(),
    );
    await _storage.write(key: _masterWrappedDekKey, value: wrappedDek.encode());
    await _clearLockState();
    _sessionDek = dek;
  }

  Future<void> unlockWithPassword(String password) async {
    final lockState = await getLockState();
    if (lockState.isLockedNow) {
      final seconds =
          lockState.lockedUntilEpochSeconds -
          DateTime.now().millisecondsSinceEpoch ~/ 1000;
      throw AuthenticationException(
        'Too many failed attempts. Try again in $seconds seconds.',
      );
    }

    final saltRaw = await _storage.read(key: _masterSaltKey);
    final verifierRaw = await _storage.read(key: _masterVerifierKey);
    final iterationsRaw = await _storage.read(key: _masterIterationsKey);
    final wrappedDekRaw = await _storage.read(key: _masterWrappedDekKey);

    if (saltRaw == null ||
        verifierRaw == null ||
        iterationsRaw == null ||
        wrappedDekRaw == null) {
      throw AuthenticationException('Vault is not initialized.');
    }

    final salt = base64Decode(saltRaw);
    final iterations = int.tryParse(iterationsRaw);
    if (iterations == null || iterations < 100000) {
      throw AuthenticationException('Stored KDF settings are invalid.');
    }

    final derived = await _cryptoService.deriveKeyFromPassword(
      password: password,
      salt: salt,
      iterations: iterations,
    );
    final expectedVerifier = base64Decode(verifierRaw);
    final actualVerifier = await _cryptoService.verifierForDerivedKey(derived);
    final isValid = _cryptoService.constantTimeEquals(
      expectedVerifier,
      actualVerifier,
    );

    if (!isValid) {
      await _registerFailedAttempt();
      throw AuthenticationException('Incorrect master password.');
    }

    final sealed = SealedSecret.decode(wrappedDekRaw);
    final dek = await _cryptoService.decryptBytes(sealed: sealed, key: derived);
    _sessionDek = dek;
    await _clearLockState();
    await _persistBiometricWrappedDek(dek);
  }

  Future<void> lock() async {
    _sessionDek = null;
  }

  Future<void> enableBiometric() async {
    final dek = requireUnlockedDek();
    await _persistBiometricWrappedDek(dek);
  }

  Future<void> disableBiometric() async {
    await _storage.delete(key: _biometricWrappedDekKey);
    await _channel.invokeMethod<void>('clearBiometricKey');
  }

  Future<bool> hasBiometricWrappedDek() async {
    return (await _storage.read(key: _biometricWrappedDekKey)) != null;
  }

  Future<void> unlockWithBiometric() async {
    final wrapped = await _storage.read(key: _biometricWrappedDekKey);
    if (wrapped == null) {
      throw AuthenticationException('Biometric unlock is not configured.');
    }

    try {
      final result = await _channel.invokeMethod<String>(
        'unwrapDekForBiometric',
        {'wrappedDek': wrapped},
      );
      if (result == null || result.isEmpty) {
        throw AuthenticationException('Biometric unlock failed.');
      }
      _sessionDek = base64Decode(result);
      await _clearLockState();
    } on PlatformException catch (e) {
      throw AuthenticationException(
        e.message ?? 'Biometric unlock failed.',
        cause: e,
      );
    }
  }

  Future<VaultLockState> getLockState() async {
    final attempts =
        int.tryParse(await _storage.read(key: _failedAttemptsKey) ?? '0') ?? 0;
    final lockedUntil =
        int.tryParse(await _storage.read(key: _lockedUntilKey) ?? '0') ?? 0;
    return VaultLockState(
      failedAttempts: attempts,
      lockedUntilEpochSeconds: lockedUntil,
    );
  }

  Future<void> _persistBiometricWrappedDek(List<int> dek) async {
    try {
      final wrapped = await _channel.invokeMethod<String>(
        'wrapDekForBiometric',
        {'dek': base64Encode(dek)},
      );
      if (wrapped == null || wrapped.isEmpty) {
        throw AuthenticationException('Unable to secure biometric key.');
      }
      await _storage.write(key: _biometricWrappedDekKey, value: wrapped);
    } on PlatformException catch (e) {
      throw AuthenticationException(
        e.message ?? 'Failed to configure biometric key.',
        cause: e,
      );
    }
  }

  Future<void> _registerFailedAttempt() async {
    final state = await getLockState();
    final attempts = state.failedAttempts + 1;
    await _storage.write(key: _failedAttemptsKey, value: attempts.toString());

    final delaySeconds = attempts <= 2
        ? 0
        : (1 << (attempts - 2)).clamp(2, 300);
    final lockUntil =
        DateTime.now().millisecondsSinceEpoch ~/ 1000 + delaySeconds;
    await _storage.write(key: _lockedUntilKey, value: lockUntil.toString());
  }

  Future<void> _clearLockState() async {
    await _storage.write(key: _failedAttemptsKey, value: '0');
    await _storage.write(key: _lockedUntilKey, value: '0');
  }
}
