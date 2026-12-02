import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:secretly_app/core/errors/app_exception.dart';
import 'package:secretly_app/core/security/crypto_service.dart';
import 'package:secretly_app/core/security/key_manager.dart';
import 'package:secretly_app/core/security/password_policy.dart';
import 'package:secretly_app/data/database/app_database.dart';
import 'package:secretly_app/data/repositories/models.dart';

class VaultRepository {
  VaultRepository({
    required AppDatabase database,
    required CryptoService cryptoService,
    required KeyManager keyManager,
  }) : _db = database,
       _crypto = cryptoService,
       _keyManager = keyManager;

  final AppDatabase _db;
  final CryptoService _crypto;
  final KeyManager _keyManager;

  Future<int> saveCredential(CredentialInput input, {int? existingId}) async {
    PasswordPolicy.validateTitle(input.title, fieldName: 'Title');
    PasswordPolicy.validateSecretText(input.username, fieldName: 'Username');
    PasswordPolicy.validateSecretText(input.password, fieldName: 'Password');
    if (input.websiteUrl != null) {
      PasswordPolicy.validateSecretText(
        input.websiteUrl!,
        fieldName: 'Website URL',
      );
    }
    if (input.notes != null) {
      PasswordPolicy.validateSecretText(input.notes!, fieldName: 'Notes');
    }

    final key = _keyManager.requireUnlockedDek();
    final now = DateTime.now().toUtc();

    int? appId = input.applicationId;
    if (appId == null && (input.applicationName?.trim().isNotEmpty ?? false)) {
      appId = await _db.upsertApplication(
        applicationName: input.applicationName!.trim(),
        packageName: input.packageName?.trim().isEmpty == true
            ? null
            : input.packageName?.trim(),
        websiteUrl: input.websiteUrl,
      );
    }

    final usernameEnc = await _crypto.encryptString(
      plaintext: input.username,
      key: key,
    );
    final passwordEnc = await _crypto.encryptString(
      plaintext: input.password,
      key: key,
    );
    final websiteUrlEnc = input.websiteUrl?.isNotEmpty == true
        ? await _crypto.encryptString(plaintext: input.websiteUrl!, key: key)
        : null;
    final notesEnc = input.notes?.isNotEmpty == true
        ? await _crypto.encryptString(plaintext: input.notes!, key: key)
        : null;

    return _db.transaction(() async {
      final credentialId = existingId == null
          ? await _db
                .into(_db.credentials)
                .insert(
                  CredentialsCompanion.insert(
                    applicationId: Value(appId),
                    title: input.title.trim(),
                    accountLabel: Value(input.accountLabel?.trim()),
                    usernameEnc: usernameEnc,
                    passwordEnc: passwordEnc,
                    websiteUrlEnc: Value(websiteUrlEnc),
                    notesEnc: Value(notesEnc),
                    favorite: Value(input.favorite),
                    createdAt: now,
                    updatedAt: now,
                  ),
                )
          : existingId;

      if (existingId != null) {
        final count =
            await (_db.update(
              _db.credentials,
            )..where((t) => t.id.equals(existingId))).write(
              CredentialsCompanion(
                applicationId: Value(appId),
                title: Value(input.title.trim()),
                accountLabel: Value(input.accountLabel?.trim()),
                usernameEnc: Value(usernameEnc),
                passwordEnc: Value(passwordEnc),
                websiteUrlEnc: Value(websiteUrlEnc),
                notesEnc: Value(notesEnc),
                favorite: Value(input.favorite),
                updatedAt: Value(now),
              ),
            );
        if (count != 1) {
          throw ValidationException('Credential not found.');
        }
      }

      await (_db.delete(
        _db.credentialFields,
      )..where((t) => t.credentialId.equals(credentialId))).go();
      for (final field in input.fields) {
        PasswordPolicy.validateSecretText(
          field.name,
          fieldName: 'Custom field name',
        );
        PasswordPolicy.validateSecretText(
          field.value,
          fieldName: 'Custom field value',
        );

        await _db
            .into(_db.credentialFields)
            .insert(
              CredentialFieldsCompanion.insert(
                credentialId: credentialId,
                fieldNameEnc: await _crypto.encryptString(
                  plaintext: field.name,
                  key: key,
                ),
                fieldValueEnc: await _crypto.encryptString(
                  plaintext: field.value,
                  key: key,
                ),
                fieldType: field.type,
                displayOrder: Value(field.order),
              ),
            );
      }

      await (_db.delete(
        _db.credentialCategories,
      )..where((t) => t.credentialId.equals(credentialId))).go();
      for (final categoryId in input.categoryIds.toSet()) {
        await _db
            .into(_db.credentialCategories)
            .insert(
              CredentialCategoriesCompanion.insert(
                credentialId: credentialId,
                categoryId: categoryId,
              ),
            );
      }

      return credentialId;
    });
  }

  Future<List<CredentialView>> getCredentials({
    String? query,
    bool favoritesOnly = false,
  }) async {
    final key = _keyManager.requireUnlockedDek();
    final rows = await (_db.select(
      _db.credentials,
    )..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).get();

    final applicationIds = rows
        .map((r) => r.applicationId)
        .whereType<int>()
        .toSet();
    final appsById = <int, Application>{};
    if (applicationIds.isNotEmpty) {
      final apps = await (_db.select(
        _db.applications,
      )..where((t) => t.id.isIn(applicationIds))).get();
      for (final app in apps) {
        appsById[app.id] = app;
      }
    }

    final normalizedQuery = query?.trim().toLowerCase();
    final views = <CredentialView>[];
    for (final row in rows) {
      if (favoritesOnly && !row.favorite) {
        continue;
      }

      final username = await _crypto.decryptString(
        encoded: row.usernameEnc,
        key: key,
      );
      final password = await _crypto.decryptString(
        encoded: row.passwordEnc,
        key: key,
      );
      final notes = row.notesEnc == null
          ? null
          : await _crypto.decryptString(encoded: row.notesEnc!, key: key);
      final website = row.websiteUrlEnc == null
          ? null
          : await _crypto.decryptString(encoded: row.websiteUrlEnc!, key: key);
      final app = row.applicationId == null
          ? null
          : appsById[row.applicationId!];

      if (normalizedQuery != null && normalizedQuery.isNotEmpty) {
        final haystack = <String>[
          row.title,
          username,
          row.accountLabel ?? '',
          app?.applicationName ?? '',
          app?.packageName ?? '',
        ].join(' ').toLowerCase();
        if (!haystack.contains(normalizedQuery)) {
          continue;
        }
      }

      final fieldRows =
          await (_db.select(_db.credentialFields)
                ..where((t) => t.credentialId.equals(row.id))
                ..orderBy([(t) => OrderingTerm.asc(t.displayOrder)]))
              .get();
      final fields = <SecretFieldInput>[];
      for (final fieldRow in fieldRows) {
        fields.add(
          SecretFieldInput(
            name: await _crypto.decryptString(
              encoded: fieldRow.fieldNameEnc,
              key: key,
            ),
            value: await _crypto.decryptString(
              encoded: fieldRow.fieldValueEnc,
              key: key,
            ),
            type: fieldRow.fieldType,
            order: fieldRow.displayOrder,
          ),
        );
      }

      final categoryRows = await (_db.select(
        _db.credentialCategories,
      )..where((t) => t.credentialId.equals(row.id))).get();
      final categoryIds = categoryRows
          .map((e) => e.categoryId)
          .toList(growable: false);

      views.add(
        CredentialView(
          id: row.id,
          title: row.title,
          username: username,
          password: password,
          websiteUrl: website,
          notes: notes,
          favorite: row.favorite,
          createdAt: row.createdAt,
          updatedAt: row.updatedAt,
          applicationName: app?.applicationName,
          packageName: app?.packageName,
          applicationId: row.applicationId,
          accountLabel: row.accountLabel,
          fields: fields,
          categoryIds: categoryIds,
        ),
      );
    }

    return views;
  }

  Future<void> deleteCredential(int id) async {
    final count = await (_db.delete(
      _db.credentials,
    )..where((t) => t.id.equals(id))).go();
    if (count != 1) {
      throw ValidationException('Credential not found.');
    }
  }

  Future<int> saveSecureNote(SecureNoteInput input, {int? existingId}) async {
    PasswordPolicy.validateTitle(input.title, fieldName: 'Title');
    PasswordPolicy.validateSecretText(input.content, fieldName: 'Content');
    final key = _keyManager.requireUnlockedDek();
    final now = DateTime.now().toUtc();

    final titleEnc = await _crypto.encryptString(
      plaintext: input.title,
      key: key,
    );
    final contentEnc = await _crypto.encryptString(
      plaintext: input.content,
      key: key,
    );

    if (existingId == null) {
      return _db
          .into(_db.secureNotes)
          .insert(
            SecureNotesCompanion.insert(
              titleEnc: titleEnc,
              contentEnc: contentEnc,
              createdAt: now,
              updatedAt: now,
            ),
          );
    }

    final count =
        await (_db.update(
          _db.secureNotes,
        )..where((t) => t.id.equals(existingId))).write(
          SecureNotesCompanion(
            titleEnc: Value(titleEnc),
            contentEnc: Value(contentEnc),
            updatedAt: Value(now),
          ),
        );

    if (count != 1) {
      throw ValidationException('Secure note not found.');
    }

    return existingId;
  }

  Future<List<SecureNoteView>> getSecureNotes({String? query}) async {
    final key = _keyManager.requireUnlockedDek();
    final rows = await (_db.select(
      _db.secureNotes,
    )..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).get();
    final normalizedQuery = query?.trim().toLowerCase();

    final results = <SecureNoteView>[];
    for (final row in rows) {
      final title = await _crypto.decryptString(
        encoded: row.titleEnc,
        key: key,
      );
      final content = await _crypto.decryptString(
        encoded: row.contentEnc,
        key: key,
      );
      if (normalizedQuery != null && normalizedQuery.isNotEmpty) {
        final haystack = '$title $content'.toLowerCase();
        if (!haystack.contains(normalizedQuery)) {
          continue;
        }
      }

      results.add(
        SecureNoteView(
          id: row.id,
          title: title,
          content: content,
          createdAt: row.createdAt,
          updatedAt: row.updatedAt,
        ),
      );
    }

    return results;
  }

  Future<void> deleteSecureNote(int id) async {
    final count = await (_db.delete(
      _db.secureNotes,
    )..where((t) => t.id.equals(id))).go();
    if (count != 1) {
      throw ValidationException('Secure note not found.');
    }
  }

  Future<int> createCategory(String name) async {
    if (name.trim().isEmpty) {
      throw ValidationException('Category name is required.');
    }
    return _db
        .into(_db.categories)
        .insert(
          CategoriesCompanion.insert(
            name: name.trim(),
            createdAt: DateTime.now().toUtc(),
          ),
        );
  }

  Future<List<Category>> getCategories() {
    return (_db.select(
      _db.categories,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
  }

  Future<void> setSetting(String key, String value) async {
    await _db
        .into(_db.vaultSettings)
        .insertOnConflictUpdate(
          VaultSettingsCompanion.insert(
            key: key,
            value: value,
            updatedAt: DateTime.now().toUtc(),
          ),
        );
  }

  Future<String?> getSetting(String key) async {
    final row = await (_db.select(
      _db.vaultSettings,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<Map<String, dynamic>> exportDecryptedVault() async {
    final credentials = await getCredentials();
    final notes = await getSecureNotes();
    final categories = await getCategories();

    return {
      'version': 1,
      'exported_at': DateTime.now().toUtc().toIso8601String(),
      'credentials': credentials
          .map(
            (c) => {
              'id': c.id,
              'title': c.title,
              'account_label': c.accountLabel,
              'username': c.username,
              'password': c.password,
              'website_url': c.websiteUrl,
              'notes': c.notes,
              'favorite': c.favorite,
              'application_name': c.applicationName,
              'package_name': c.packageName,
              'created_at': c.createdAt.toIso8601String(),
              'updated_at': c.updatedAt.toIso8601String(),
              'fields': c.fields
                  .map(
                    (f) => {
                      'name': f.name,
                      'value': f.value,
                      'type': f.type,
                      'order': f.order,
                    },
                  )
                  .toList(),
              'category_ids': c.categoryIds,
            },
          )
          .toList(),
      'secure_notes': notes
          .map(
            (n) => {
              'id': n.id,
              'title': n.title,
              'content': n.content,
              'created_at': n.createdAt.toIso8601String(),
              'updated_at': n.updatedAt.toIso8601String(),
            },
          )
          .toList(),
      'categories': categories
          .map(
            (cat) => {
              'id': cat.id,
              'name': cat.name,
              'created_at': cat.createdAt.toIso8601String(),
            },
          )
          .toList(),
    };
  }

  Future<void> restoreFromDecryptedVault(
    Map<String, dynamic> decoded, {
    required bool overwrite,
  }) async {
    final credentialsRaw = decoded['credentials'];
    final notesRaw = decoded['secure_notes'];
    final categoriesRaw = decoded['categories'];

    if (credentialsRaw is! List ||
        notesRaw is! List ||
        categoriesRaw is! List) {
      throw BackupException('Backup format is invalid.');
    }

    await _db.transaction(() async {
      if (overwrite) {
        await _db.delete(_db.credentialCategories).go();
        await _db.delete(_db.credentialFields).go();
        await _db.delete(_db.credentials).go();
        await _db.delete(_db.applications).go();
        await _db.delete(_db.secureNotes).go();
        await _db.delete(_db.categories).go();
      }

      final oldCategoryToNew = <int, int>{};
      for (final item in categoriesRaw) {
        if (item is! Map<String, dynamic>) {
          continue;
        }
        final oldId = item['id'];
        final name = item['name'];
        if (oldId is! int || name is! String || name.trim().isEmpty) {
          continue;
        }
        final newId = await createCategory(name);
        oldCategoryToNew[oldId] = newId;
      }

      for (final item in credentialsRaw) {
        if (item is! Map<String, dynamic>) {
          continue;
        }
        final fieldsRaw = item['fields'];
        final categoryIdsRaw = item['category_ids'];

        final fields = <SecretFieldInput>[];
        if (fieldsRaw is List) {
          for (final fieldItem in fieldsRaw) {
            if (fieldItem is! Map<String, dynamic>) {
              continue;
            }
            final n = fieldItem['name'];
            final v = fieldItem['value'];
            if (n is String && v is String) {
              fields.add(
                SecretFieldInput(
                  name: n,
                  value: v,
                  type: fieldItem['type'] is String
                      ? fieldItem['type'] as String
                      : 'text',
                  order: fieldItem['order'] is int
                      ? fieldItem['order'] as int
                      : 0,
                ),
              );
            }
          }
        }

        final mappedCategoryIds = <int>[];
        if (categoryIdsRaw is List) {
          for (final categoryId in categoryIdsRaw) {
            if (categoryId is int && oldCategoryToNew[categoryId] != null) {
              mappedCategoryIds.add(oldCategoryToNew[categoryId]!);
            }
          }
        }

        await saveCredential(
          CredentialInput(
            title: (item['title'] is String)
                ? item['title'] as String
                : 'Untitled',
            username: (item['username'] is String)
                ? item['username'] as String
                : '',
            password: (item['password'] is String)
                ? item['password'] as String
                : '',
            websiteUrl: item['website_url'] as String?,
            notes: item['notes'] as String?,
            favorite: item['favorite'] == true,
            applicationName: item['application_name'] as String?,
            packageName: item['package_name'] as String?,
            accountLabel: item['account_label'] as String?,
            fields: fields,
            categoryIds: mappedCategoryIds,
          ),
        );
      }

      for (final item in notesRaw) {
        if (item is! Map<String, dynamic>) {
          continue;
        }
        final title = item['title'];
        final content = item['content'];
        if (title is String && content is String) {
          await saveSecureNote(SecureNoteInput(title: title, content: content));
        }
      }
    });
  }

  Future<void> addBackupHistory({
    required String status,
    required int sizeBytes,
    String? note,
  }) {
    return _db
        .into(_db.backupHistory)
        .insert(
          BackupHistoryCompanion.insert(
            createdAt: DateTime.now().toUtc(),
            status: status,
            sizeBytes: Value(sizeBytes),
            note: Value(note),
          ),
        );
  }

  String exportJson(Map<String, dynamic> data) {
    return const JsonEncoder.withIndent('  ').convert(data);
  }
}
