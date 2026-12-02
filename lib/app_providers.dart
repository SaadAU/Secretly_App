import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:secretly_app/core/security/backup_service.dart';
import 'package:secretly_app/core/security/crypto_service.dart';
import 'package:secretly_app/core/security/key_manager.dart';
import 'package:secretly_app/data/database/app_database.dart';
import 'package:secretly_app/data/repositories/vault_repository.dart';
import 'package:secretly_app/features/auth/auth_controller.dart';

final cryptoServiceProvider = Provider<CryptoService>((ref) => CryptoService());

final keyManagerProvider = Provider<KeyManager>((ref) {
  return KeyManager(cryptoService: ref.read(cryptoServiceProvider));
});

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final vaultRepositoryProvider = Provider<VaultRepository>((ref) {
  return VaultRepository(
    database: ref.read(appDatabaseProvider),
    cryptoService: ref.read(cryptoServiceProvider),
    keyManager: ref.read(keyManagerProvider),
  );
});

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(
    repository: ref.read(vaultRepositoryProvider),
    cryptoService: ref.read(cryptoServiceProvider),
  );
});

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(
  (ref) {
    final controller = AuthController(
      keyManager: ref.read(keyManagerProvider),
      repository: ref.read(vaultRepositoryProvider),
    );
    unawaited(controller.load());
    return controller;
  },
);
