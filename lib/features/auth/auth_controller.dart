import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secretly_app/core/errors/app_exception.dart';
import 'package:secretly_app/core/security/key_manager.dart';
import 'package:secretly_app/data/repositories/vault_repository.dart';

enum VaultStatus { loading, setupRequired, locked, unlocked }

class AuthState {
  const AuthState({required this.status, this.error, this.autoLockMinutes = 5});

  final VaultStatus status;
  final String? error;
  final int autoLockMinutes;

  AuthState copyWith({
    VaultStatus? status,
    String? error,
    int? autoLockMinutes,
  }) {
    return AuthState(
      status: status ?? this.status,
      error: error,
      autoLockMinutes: autoLockMinutes ?? this.autoLockMinutes,
    );
  }
}

class AuthController extends StateNotifier<AuthState> {
  AuthController({
    required KeyManager keyManager,
    required VaultRepository repository,
  }) : _keyManager = keyManager,
       _repository = repository,
       super(const AuthState(status: VaultStatus.loading));

  final KeyManager _keyManager;
  final VaultRepository _repository;
  Timer? _lockTimer;

  Future<void> load() async {
    try {
      final hasMaster = await _keyManager.hasMasterCredential();
      final lockMinutesRaw = await _repository.getSetting('auto_lock_minutes');
      final lockMinutes = int.tryParse(lockMinutesRaw ?? '') ?? 5;
      if (!hasMaster) {
        state = AuthState(
          status: VaultStatus.setupRequired,
          autoLockMinutes: lockMinutes,
        );
        return;
      }
      state = AuthState(
        status: VaultStatus.locked,
        autoLockMinutes: lockMinutes,
      );
    } catch (e) {
      state = const AuthState(
        status: VaultStatus.locked,
        error: 'Failed to initialize vault.',
      );
    }
  }

  Future<void> setupMaster(String password) async {
    try {
      await _keyManager.initializeMasterCredential(password);
      _markUnlocked();
    } on AppException catch (e) {
      state = state.copyWith(
        error: e.message,
        status: VaultStatus.setupRequired,
      );
    }
  }

  Future<void> unlockWithPassword(String password) async {
    try {
      await _keyManager.unlockWithPassword(password);
      _markUnlocked();
    } on AppException catch (e) {
      state = state.copyWith(error: e.message, status: VaultStatus.locked);
    }
  }

  Future<void> unlockWithBiometric() async {
    try {
      await _keyManager.unlockWithBiometric();
      _markUnlocked();
    } on AppException catch (e) {
      state = state.copyWith(error: e.message, status: VaultStatus.locked);
    }
  }

  Future<void> lock() async {
    await _keyManager.lock();
    _lockTimer?.cancel();
    state = state.copyWith(status: VaultStatus.locked, error: null);
  }

  Future<void> touch() async {
    if (state.status != VaultStatus.unlocked) {
      return;
    }
    _startAutoLockTimer();
  }

  Future<void> setAutoLockMinutes(int minutes) async {
    final safeMinutes = minutes.clamp(1, 120);
    await _repository.setSetting('auto_lock_minutes', safeMinutes.toString());
    state = state.copyWith(autoLockMinutes: safeMinutes);
    _startAutoLockTimer();
  }

  Future<void> enableBiometric() async {
    try {
      await _keyManager.enableBiometric();
      state = state.copyWith(error: null);
    } on AppException catch (e) {
      state = state.copyWith(error: e.message);
    }
  }

  Future<void> disableBiometric() async {
    await _keyManager.disableBiometric();
  }

  Future<bool> hasBiometric() => _keyManager.hasBiometricWrappedDek();

  void _markUnlocked() {
    state = state.copyWith(status: VaultStatus.unlocked, error: null);
    _startAutoLockTimer();
  }

  void _startAutoLockTimer() {
    _lockTimer?.cancel();
    _lockTimer = Timer(Duration(minutes: state.autoLockMinutes), () {
      lock();
    });
  }

  @override
  void dispose() {
    _lockTimer?.cancel();
    super.dispose();
  }
}
