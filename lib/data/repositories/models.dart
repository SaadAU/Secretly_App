class SecretFieldInput {
  const SecretFieldInput({
    required this.name,
    required this.value,
    this.type = 'text',
    this.order = 0,
  });

  final String name;
  final String value;
  final String type;
  final int order;
}

class CredentialInput {
  const CredentialInput({
    required this.title,
    required this.username,
    required this.password,
    this.websiteUrl,
    this.notes,
    this.favorite = false,
    this.applicationId,
    this.applicationName,
    this.packageName,
    this.accountLabel,
    this.fields = const [],
    this.categoryIds = const [],
  });

  final String title;
  final String username;
  final String password;
  final String? websiteUrl;
  final String? notes;
  final bool favorite;
  final int? applicationId;
  final String? applicationName;
  final String? packageName;
  final String? accountLabel;
  final List<SecretFieldInput> fields;
  final List<int> categoryIds;
}

class CredentialView {
  const CredentialView({
    required this.id,
    required this.title,
    required this.username,
    required this.password,
    required this.favorite,
    required this.createdAt,
    required this.updatedAt,
    required this.accountLabel,
    this.websiteUrl,
    this.notes,
    this.applicationName,
    this.packageName,
    this.applicationId,
    this.fields = const [],
    this.categoryIds = const [],
  });

  final int id;
  final String title;
  final String username;
  final String password;
  final bool favorite;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? websiteUrl;
  final String? notes;
  final String? applicationName;
  final String? packageName;
  final int? applicationId;
  final String? accountLabel;
  final List<SecretFieldInput> fields;
  final List<int> categoryIds;
}

class SecureNoteInput {
  const SecureNoteInput({required this.title, required this.content});

  final String title;
  final String content;
}

class SecureNoteView {
  const SecureNoteView({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
}
