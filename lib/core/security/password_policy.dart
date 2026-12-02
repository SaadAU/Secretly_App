import 'package:secretly_app/core/errors/app_exception.dart';

class PasswordPolicy {
  static const int minMasterLength = 10;
  static const int maxSecretLength = 10000;

  static void validateMasterPassword(String value) {
    if (value.trim().isEmpty) {
      throw ValidationException('Master password is required.');
    }
    if (value.length < minMasterLength) {
      throw ValidationException(
        'Master password must be at least $minMasterLength characters.',
      );
    }
  }

  static void validateTitle(String value, {required String fieldName}) {
    if (value.trim().isEmpty) {
      throw ValidationException('$fieldName is required.');
    }
    if (value.length > 200) {
      throw ValidationException('$fieldName is too long.');
    }
  }

  static void validateSecretText(String value, {required String fieldName}) {
    if (value.length > maxSecretLength) {
      throw ValidationException(
        '$fieldName exceeds limit of $maxSecretLength characters.',
      );
    }
  }
}
