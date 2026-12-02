import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:collection/collection.dart';
import 'package:cryptography/cryptography.dart';
import 'package:secretly_app/core/errors/app_exception.dart';

class SealedSecret {
  SealedSecret({
    required this.nonce,
    required this.cipherText,
    required this.mac,
  });

  final List<int> nonce;
  final List<int> cipherText;
  final List<int> mac;

  String encode() {
    final noncePart = base64Encode(nonce);
    final cipherPart = base64Encode(cipherText);
    final macPart = base64Encode(mac);
    return '$noncePart.$cipherPart.$macPart';
  }

  static SealedSecret decode(String raw) {
    final parts = raw.split('.');
    if (parts.length != 3) {
      throw CryptographyException('Encrypted payload format is invalid.');
    }
    return SealedSecret(
      nonce: base64Decode(parts[0]),
      cipherText: base64Decode(parts[1]),
      mac: base64Decode(parts[2]),
    );
  }
}

class CryptoService {
  CryptoService() : _aes = AesGcm.with256bits(), _hmac = Hmac.sha256();

  final AesGcm _aes;
  final Hmac _hmac;

  Future<List<int>> randomBytes(int length) async {
    final random = Random.secure();
    return List<int>.generate(length, (_) => random.nextInt(256));
  }

  Future<String> encryptString({
    required String plaintext,
    required List<int> key,
  }) async {
    final result = await encryptBytes(
      plaintext: utf8.encode(plaintext),
      key: key,
    );
    return result.encode();
  }

  Future<String> decryptString({
    required String encoded,
    required List<int> key,
  }) async {
    final sealed = SealedSecret.decode(encoded);
    final clearBytes = await decryptBytes(sealed: sealed, key: key);
    return utf8.decode(clearBytes, allowMalformed: false);
  }

  Future<SealedSecret> encryptBytes({
    required List<int> plaintext,
    required List<int> key,
  }) async {
    _requireKeyLength(key);
    final nonce = await randomBytes(12);
    final secretBox = await _aes.encrypt(
      plaintext,
      secretKey: SecretKey(key),
      nonce: nonce,
    );
    return SealedSecret(
      nonce: secretBox.nonce,
      cipherText: secretBox.cipherText,
      mac: secretBox.mac.bytes,
    );
  }

  Future<List<int>> decryptBytes({
    required SealedSecret sealed,
    required List<int> key,
  }) async {
    _requireKeyLength(key);
    try {
      return await _aes.decrypt(
        SecretBox(sealed.cipherText, nonce: sealed.nonce, mac: Mac(sealed.mac)),
        secretKey: SecretKey(key),
      );
    } catch (e) {
      throw CryptographyException(
        'Failed to decrypt data. Data may be tampered or key is wrong.',
        cause: e,
      );
    }
  }

  Future<List<int>> deriveKeyFromPassword({
    required String password,
    required List<int> salt,
    required int iterations,
  }) async {
    final pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: iterations,
      bits: 256,
    );
    final secret = await pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: salt,
    );
    return secret.extractBytes();
  }

  Future<List<int>> verifierForDerivedKey(List<int> derivedKey) async {
    final signature = await _hmac.calculateMac(
      utf8.encode('vault-master-verifier-v1'),
      secretKey: SecretKey(derivedKey),
    );
    return signature.bytes;
  }

  bool constantTimeEquals(List<int> a, List<int> b) {
    return const ListEquality<int>().equals(a, b);
  }

  void _requireKeyLength(List<int> key) {
    if (key.length != 32) {
      throw CryptographyException('Encryption key must be 32 bytes.');
    }
  }

  Uint8List toUint8List(List<int> bytes) => Uint8List.fromList(bytes);
}
