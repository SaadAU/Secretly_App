class AppException implements Exception {
  AppException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => 'AppException(message: $message, cause: $cause)';
}

class ValidationException extends AppException {
  ValidationException(super.message, {super.cause});
}

class AuthenticationException extends AppException {
  AuthenticationException(super.message, {super.cause});
}

class CryptographyException extends AppException {
  CryptographyException(super.message, {super.cause});
}

class BackupException extends AppException {
  BackupException(super.message, {super.cause});
}
