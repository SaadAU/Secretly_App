import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:secretly_app/core/errors/app_exception.dart';
import 'package:secretly_app/core/security/crypto_service.dart';
import 'package:secretly_app/core/security/password_policy.dart';
import 'package:secretly_app/data/repositories/vault_repository.dart';

class BackupService {
  BackupService({
    required VaultRepository repository,
    required CryptoService cryptoService,
  }) : _repository = repository,
       _crypto = cryptoService;

  static const int _backupKdfIterations = 260000;

  final VaultRepository _repository;
  final CryptoService _crypto;

  Future<void> exportVault({required String backupPassword}) async {
    PasswordPolicy.validateMasterPassword(backupPassword);

    final exportMap = await _repository.exportDecryptedVault();
    final plainBytes = utf8.encode(jsonEncode(exportMap));

    final salt = await _crypto.randomBytes(16);
    final key = await _crypto.deriveKeyFromPassword(
      password: backupPassword,
      salt: salt,
      iterations: _backupKdfIterations,
    );
    final sealed = await _crypto.encryptBytes(plaintext: plainBytes, key: key);

    final payload = {
      'version': 1,
      'kdf': {
        'algorithm': 'PBKDF2-HMAC-SHA256',
        'iterations': _backupKdfIterations,
        'salt': base64Encode(salt),
      },
      'encryption': {
        'algorithm': 'AES-256-GCM',
        'nonce': base64Encode(sealed.nonce),
        'mac': base64Encode(sealed.mac),
      },
      'ciphertext': base64Encode(sealed.cipherText),
    };

    final bytes = Uint8List.fromList(utf8.encode(jsonEncode(payload)));
    if (bytes.length > 40 * 1024 * 1024) {
      throw BackupException('Backup file is too large to export safely.');
    }

    final result = await FilePicker.platform.saveFile(
      dialogTitle: 'Save Encrypted Vault Backup',
      fileName: 'secretly_backup.vault',
      bytes: bytes,
    );
    if (result == null || result.isEmpty) {
      throw BackupException('Backup export cancelled.');
    }

    await _repository.addBackupHistory(
      status: 'exported',
      sizeBytes: bytes.length,
    );
  }

  Future<void> importVault({
    required String backupPassword,
    required bool overwrite,
  }) async {
    PasswordPolicy.validateMasterPassword(backupPassword);

    final picked = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['vault', 'json'],
      withData: true,
    );
    if (picked == null || picked.files.isEmpty) {
      throw BackupException('Backup import cancelled.');
    }

    final file = picked.files.single;
    final bytes = file.bytes;
    if (bytes == null || bytes.isEmpty) {
      throw BackupException('Selected backup file is empty.');
    }
    if (bytes.length > 40 * 1024 * 1024) {
      throw BackupException('Backup file is too large.');
    }

    Map<String, dynamic> payload;
    try {
      payload = jsonDecode(
        utf8.decode(bytes, allowMalformed: false),
      ) as Map<String, dynamic>;
    } catch (e) {
      throw BackupException('Backup file is not valid JSON.', cause: e);
    }

    final version = payload['version'];
    if (version != 1) {
      throw BackupException('Unsupported backup version.');
    }

    final kdf = payload['kdf'];
    final encryption = payload['encryption'];
    final ciphertextRaw = payload['ciphertext'];
    if (kdf is! Map<String, dynamic> ||
        encryption is! Map<String, dynamic> ||
        ciphertextRaw is! String) {
      throw BackupException('Backup structure is invalid.');
    }

    final iterations = kdf['iterations'];
    final saltRaw = kdf['salt'];
    final nonceRaw = encryption['nonce'];
    final macRaw = encryption['mac'];
    if (iterations is! int ||
        saltRaw is! String ||
        nonceRaw is! String ||
        macRaw is! String) {
      throw BackupException('Backup cryptography metadata is invalid.');
    }

    final salt = base64Decode(saltRaw);
    final key = await _crypto.deriveKeyFromPassword(
      password: backupPassword,
      salt: salt,
      iterations: iterations,
    );

    final sealed = SealedSecret(
      nonce: base64Decode(nonceRaw),
      cipherText: base64Decode(ciphertextRaw),
      mac: base64Decode(macRaw),
    );

    final plainBytes = await _crypto.decryptBytes(sealed: sealed, key: key);

    Map<String, dynamic> decoded;
    try {
      decoded = jsonDecode(
        utf8.decode(plainBytes, allowMalformed: false),
      ) as Map<String, dynamic>;
    } catch (e) {
      throw BackupException('Decrypted backup payload is invalid.', cause: e);
    }

    await _repository.restoreFromDecryptedVault(decoded, overwrite: overwrite);
    await _repository.addBackupHistory(
      status: 'imported',
      sizeBytes: bytes.length,
      note: file.name,
    );
  }
}
