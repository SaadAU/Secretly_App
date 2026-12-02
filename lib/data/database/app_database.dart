import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Applications extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get applicationName => text().withLength(min: 1, max: 200)();
  TextColumn get packageName => text().nullable()();
  TextColumn get websiteUrl => text().nullable()();
  TextColumn get iconRef => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  List<Set<Column<Object>>>? get uniqueKeys => [
    {applicationName, packageName},
  ];
}

class Credentials extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get applicationId => integer().nullable().references(
    Applications,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  TextColumn get accountLabel =>
      text().withLength(min: 1, max: 120).nullable()();
  TextColumn get usernameEnc => text()();
  TextColumn get passwordEnc => text()();
  TextColumn get websiteUrlEnc => text().nullable()();
  TextColumn get notesEnc => text().nullable()();
  BoolColumn get favorite => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

class CredentialFields extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get credentialId =>
      integer().references(Credentials, #id, onDelete: KeyAction.cascade)();
  TextColumn get fieldNameEnc => text()();
  TextColumn get fieldValueEnc => text()();
  TextColumn get fieldType => text().withLength(min: 1, max: 50)();
  IntColumn get displayOrder => integer().withDefault(const Constant(0))();
}

class SecureNotes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get titleEnc => text()();
  TextColumn get contentEnc => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<Set<Column<Object>>>? get uniqueKeys => [
    {name},
  ];
}

class CredentialCategories extends Table {
  IntColumn get credentialId =>
      integer().references(Credentials, #id, onDelete: KeyAction.cascade)();
  IntColumn get categoryId =>
      integer().references(Categories, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>> get primaryKey => {credentialId, categoryId};
}

class VaultSettings extends Table {
  TextColumn get key => text().withLength(min: 1, max: 100)();
  TextColumn get value => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

class BackupHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get status => text().withLength(min: 1, max: 20)();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();
  TextColumn get note => text().nullable()();
}

@DriftDatabase(
  tables: [
    Applications,
    Credentials,
    CredentialFields,
    SecureNotes,
    Categories,
    CredentialCategories,
    VaultSettings,
    BackupHistory,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await customStatement(
        'CREATE INDEX idx_credentials_application_id ON credentials(application_id);',
      );
      await customStatement(
        'CREATE INDEX idx_credentials_updated_at ON credentials(updated_at DESC);',
      );
      await customStatement(
        'CREATE INDEX idx_credentials_favorite ON credentials(favorite);',
      );
      await customStatement(
        'CREATE INDEX idx_credential_fields_credential_id ON credential_fields(credential_id);',
      );
    },
    onUpgrade: (Migrator m, int from, int to) async {},
  );

  Future<int> upsertApplication({
    required String applicationName,
    String? packageName,
    String? websiteUrl,
  }) async {
    final now = DateTime.now().toUtc();
    final existing = packageName == null
        ? await (select(applications)..where(
                (tbl) =>
                    tbl.applicationName.equals(applicationName) &
                    tbl.packageName.isNull(),
              ))
              .getSingleOrNull()
        : await (select(applications)..where(
                (tbl) =>
                    tbl.applicationName.equals(applicationName) &
                    tbl.packageName.equals(packageName),
              ))
              .getSingleOrNull();

    if (existing != null) {
      await (update(
        applications,
      )..where((t) => t.id.equals(existing.id))).write(
        ApplicationsCompanion(
          websiteUrl: Value(websiteUrl),
          updatedAt: Value(now),
        ),
      );
      return existing.id;
    }

    return into(applications).insert(
      ApplicationsCompanion.insert(
        applicationName: applicationName,
        packageName: Value(packageName),
        websiteUrl: Value(websiteUrl),
        iconRef: const Value(null),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final dbFile = File(p.join(appDocDir.path, 'vault.db'));
    return NativeDatabase.createInBackground(
      dbFile,
      setup: (db) {
        db.execute('PRAGMA foreign_keys = ON');
      },
    );
  });
}
