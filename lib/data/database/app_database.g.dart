// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ApplicationsTable extends Applications
    with TableInfo<$ApplicationsTable, Application> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApplicationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _applicationNameMeta = const VerificationMeta(
    'applicationName',
  );
  @override
  late final GeneratedColumn<String> applicationName = GeneratedColumn<String>(
    'application_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _websiteUrlMeta = const VerificationMeta(
    'websiteUrl',
  );
  @override
  late final GeneratedColumn<String> websiteUrl = GeneratedColumn<String>(
    'website_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconRefMeta = const VerificationMeta(
    'iconRef',
  );
  @override
  late final GeneratedColumn<String> iconRef = GeneratedColumn<String>(
    'icon_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    applicationName,
    packageName,
    websiteUrl,
    iconRef,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'applications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Application> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('application_name')) {
      context.handle(
        _applicationNameMeta,
        applicationName.isAcceptableOrUnknown(
          data['application_name']!,
          _applicationNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_applicationNameMeta);
    }
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    }
    if (data.containsKey('website_url')) {
      context.handle(
        _websiteUrlMeta,
        websiteUrl.isAcceptableOrUnknown(data['website_url']!, _websiteUrlMeta),
      );
    }
    if (data.containsKey('icon_ref')) {
      context.handle(
        _iconRefMeta,
        iconRef.isAcceptableOrUnknown(data['icon_ref']!, _iconRefMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {applicationName, packageName},
  ];
  @override
  Application map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Application(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      applicationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}application_name'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      ),
      websiteUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website_url'],
      ),
      iconRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_ref'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ApplicationsTable createAlias(String alias) {
    return $ApplicationsTable(attachedDatabase, alias);
  }
}

class Application extends DataClass implements Insertable<Application> {
  final int id;
  final String applicationName;
  final String? packageName;
  final String? websiteUrl;
  final String? iconRef;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Application({
    required this.id,
    required this.applicationName,
    this.packageName,
    this.websiteUrl,
    this.iconRef,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['application_name'] = Variable<String>(applicationName);
    if (!nullToAbsent || packageName != null) {
      map['package_name'] = Variable<String>(packageName);
    }
    if (!nullToAbsent || websiteUrl != null) {
      map['website_url'] = Variable<String>(websiteUrl);
    }
    if (!nullToAbsent || iconRef != null) {
      map['icon_ref'] = Variable<String>(iconRef);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ApplicationsCompanion toCompanion(bool nullToAbsent) {
    return ApplicationsCompanion(
      id: Value(id),
      applicationName: Value(applicationName),
      packageName: packageName == null && nullToAbsent
          ? const Value.absent()
          : Value(packageName),
      websiteUrl: websiteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(websiteUrl),
      iconRef: iconRef == null && nullToAbsent
          ? const Value.absent()
          : Value(iconRef),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Application.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Application(
      id: serializer.fromJson<int>(json['id']),
      applicationName: serializer.fromJson<String>(json['applicationName']),
      packageName: serializer.fromJson<String?>(json['packageName']),
      websiteUrl: serializer.fromJson<String?>(json['websiteUrl']),
      iconRef: serializer.fromJson<String?>(json['iconRef']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'applicationName': serializer.toJson<String>(applicationName),
      'packageName': serializer.toJson<String?>(packageName),
      'websiteUrl': serializer.toJson<String?>(websiteUrl),
      'iconRef': serializer.toJson<String?>(iconRef),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Application copyWith({
    int? id,
    String? applicationName,
    Value<String?> packageName = const Value.absent(),
    Value<String?> websiteUrl = const Value.absent(),
    Value<String?> iconRef = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Application(
    id: id ?? this.id,
    applicationName: applicationName ?? this.applicationName,
    packageName: packageName.present ? packageName.value : this.packageName,
    websiteUrl: websiteUrl.present ? websiteUrl.value : this.websiteUrl,
    iconRef: iconRef.present ? iconRef.value : this.iconRef,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Application copyWithCompanion(ApplicationsCompanion data) {
    return Application(
      id: data.id.present ? data.id.value : this.id,
      applicationName: data.applicationName.present
          ? data.applicationName.value
          : this.applicationName,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      websiteUrl: data.websiteUrl.present
          ? data.websiteUrl.value
          : this.websiteUrl,
      iconRef: data.iconRef.present ? data.iconRef.value : this.iconRef,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Application(')
          ..write('id: $id, ')
          ..write('applicationName: $applicationName, ')
          ..write('packageName: $packageName, ')
          ..write('websiteUrl: $websiteUrl, ')
          ..write('iconRef: $iconRef, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    applicationName,
    packageName,
    websiteUrl,
    iconRef,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Application &&
          other.id == this.id &&
          other.applicationName == this.applicationName &&
          other.packageName == this.packageName &&
          other.websiteUrl == this.websiteUrl &&
          other.iconRef == this.iconRef &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ApplicationsCompanion extends UpdateCompanion<Application> {
  final Value<int> id;
  final Value<String> applicationName;
  final Value<String?> packageName;
  final Value<String?> websiteUrl;
  final Value<String?> iconRef;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ApplicationsCompanion({
    this.id = const Value.absent(),
    this.applicationName = const Value.absent(),
    this.packageName = const Value.absent(),
    this.websiteUrl = const Value.absent(),
    this.iconRef = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ApplicationsCompanion.insert({
    this.id = const Value.absent(),
    required String applicationName,
    this.packageName = const Value.absent(),
    this.websiteUrl = const Value.absent(),
    this.iconRef = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : applicationName = Value(applicationName),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Application> custom({
    Expression<int>? id,
    Expression<String>? applicationName,
    Expression<String>? packageName,
    Expression<String>? websiteUrl,
    Expression<String>? iconRef,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (applicationName != null) 'application_name': applicationName,
      if (packageName != null) 'package_name': packageName,
      if (websiteUrl != null) 'website_url': websiteUrl,
      if (iconRef != null) 'icon_ref': iconRef,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ApplicationsCompanion copyWith({
    Value<int>? id,
    Value<String>? applicationName,
    Value<String?>? packageName,
    Value<String?>? websiteUrl,
    Value<String?>? iconRef,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ApplicationsCompanion(
      id: id ?? this.id,
      applicationName: applicationName ?? this.applicationName,
      packageName: packageName ?? this.packageName,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      iconRef: iconRef ?? this.iconRef,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (applicationName.present) {
      map['application_name'] = Variable<String>(applicationName.value);
    }
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (websiteUrl.present) {
      map['website_url'] = Variable<String>(websiteUrl.value);
    }
    if (iconRef.present) {
      map['icon_ref'] = Variable<String>(iconRef.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApplicationsCompanion(')
          ..write('id: $id, ')
          ..write('applicationName: $applicationName, ')
          ..write('packageName: $packageName, ')
          ..write('websiteUrl: $websiteUrl, ')
          ..write('iconRef: $iconRef, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CredentialsTable extends Credentials
    with TableInfo<$CredentialsTable, Credential> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CredentialsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _applicationIdMeta = const VerificationMeta(
    'applicationId',
  );
  @override
  late final GeneratedColumn<int> applicationId = GeneratedColumn<int>(
    'application_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES applications (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountLabelMeta = const VerificationMeta(
    'accountLabel',
  );
  @override
  late final GeneratedColumn<String> accountLabel = GeneratedColumn<String>(
    'account_label',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usernameEncMeta = const VerificationMeta(
    'usernameEnc',
  );
  @override
  late final GeneratedColumn<String> usernameEnc = GeneratedColumn<String>(
    'username_enc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordEncMeta = const VerificationMeta(
    'passwordEnc',
  );
  @override
  late final GeneratedColumn<String> passwordEnc = GeneratedColumn<String>(
    'password_enc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _websiteUrlEncMeta = const VerificationMeta(
    'websiteUrlEnc',
  );
  @override
  late final GeneratedColumn<String> websiteUrlEnc = GeneratedColumn<String>(
    'website_url_enc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesEncMeta = const VerificationMeta(
    'notesEnc',
  );
  @override
  late final GeneratedColumn<String> notesEnc = GeneratedColumn<String>(
    'notes_enc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _favoriteMeta = const VerificationMeta(
    'favorite',
  );
  @override
  late final GeneratedColumn<bool> favorite = GeneratedColumn<bool>(
    'favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    applicationId,
    title,
    accountLabel,
    usernameEnc,
    passwordEnc,
    websiteUrlEnc,
    notesEnc,
    favorite,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'credentials';
  @override
  VerificationContext validateIntegrity(
    Insertable<Credential> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('application_id')) {
      context.handle(
        _applicationIdMeta,
        applicationId.isAcceptableOrUnknown(
          data['application_id']!,
          _applicationIdMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('account_label')) {
      context.handle(
        _accountLabelMeta,
        accountLabel.isAcceptableOrUnknown(
          data['account_label']!,
          _accountLabelMeta,
        ),
      );
    }
    if (data.containsKey('username_enc')) {
      context.handle(
        _usernameEncMeta,
        usernameEnc.isAcceptableOrUnknown(
          data['username_enc']!,
          _usernameEncMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_usernameEncMeta);
    }
    if (data.containsKey('password_enc')) {
      context.handle(
        _passwordEncMeta,
        passwordEnc.isAcceptableOrUnknown(
          data['password_enc']!,
          _passwordEncMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordEncMeta);
    }
    if (data.containsKey('website_url_enc')) {
      context.handle(
        _websiteUrlEncMeta,
        websiteUrlEnc.isAcceptableOrUnknown(
          data['website_url_enc']!,
          _websiteUrlEncMeta,
        ),
      );
    }
    if (data.containsKey('notes_enc')) {
      context.handle(
        _notesEncMeta,
        notesEnc.isAcceptableOrUnknown(data['notes_enc']!, _notesEncMeta),
      );
    }
    if (data.containsKey('favorite')) {
      context.handle(
        _favoriteMeta,
        favorite.isAcceptableOrUnknown(data['favorite']!, _favoriteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Credential map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Credential(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      applicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}application_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      accountLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_label'],
      ),
      usernameEnc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username_enc'],
      )!,
      passwordEnc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_enc'],
      )!,
      websiteUrlEnc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website_url_enc'],
      ),
      notesEnc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes_enc'],
      ),
      favorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}favorite'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CredentialsTable createAlias(String alias) {
    return $CredentialsTable(attachedDatabase, alias);
  }
}

class Credential extends DataClass implements Insertable<Credential> {
  final int id;
  final int? applicationId;
  final String title;
  final String? accountLabel;
  final String usernameEnc;
  final String passwordEnc;
  final String? websiteUrlEnc;
  final String? notesEnc;
  final bool favorite;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Credential({
    required this.id,
    this.applicationId,
    required this.title,
    this.accountLabel,
    required this.usernameEnc,
    required this.passwordEnc,
    this.websiteUrlEnc,
    this.notesEnc,
    required this.favorite,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || applicationId != null) {
      map['application_id'] = Variable<int>(applicationId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || accountLabel != null) {
      map['account_label'] = Variable<String>(accountLabel);
    }
    map['username_enc'] = Variable<String>(usernameEnc);
    map['password_enc'] = Variable<String>(passwordEnc);
    if (!nullToAbsent || websiteUrlEnc != null) {
      map['website_url_enc'] = Variable<String>(websiteUrlEnc);
    }
    if (!nullToAbsent || notesEnc != null) {
      map['notes_enc'] = Variable<String>(notesEnc);
    }
    map['favorite'] = Variable<bool>(favorite);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CredentialsCompanion toCompanion(bool nullToAbsent) {
    return CredentialsCompanion(
      id: Value(id),
      applicationId: applicationId == null && nullToAbsent
          ? const Value.absent()
          : Value(applicationId),
      title: Value(title),
      accountLabel: accountLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(accountLabel),
      usernameEnc: Value(usernameEnc),
      passwordEnc: Value(passwordEnc),
      websiteUrlEnc: websiteUrlEnc == null && nullToAbsent
          ? const Value.absent()
          : Value(websiteUrlEnc),
      notesEnc: notesEnc == null && nullToAbsent
          ? const Value.absent()
          : Value(notesEnc),
      favorite: Value(favorite),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Credential.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Credential(
      id: serializer.fromJson<int>(json['id']),
      applicationId: serializer.fromJson<int?>(json['applicationId']),
      title: serializer.fromJson<String>(json['title']),
      accountLabel: serializer.fromJson<String?>(json['accountLabel']),
      usernameEnc: serializer.fromJson<String>(json['usernameEnc']),
      passwordEnc: serializer.fromJson<String>(json['passwordEnc']),
      websiteUrlEnc: serializer.fromJson<String?>(json['websiteUrlEnc']),
      notesEnc: serializer.fromJson<String?>(json['notesEnc']),
      favorite: serializer.fromJson<bool>(json['favorite']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'applicationId': serializer.toJson<int?>(applicationId),
      'title': serializer.toJson<String>(title),
      'accountLabel': serializer.toJson<String?>(accountLabel),
      'usernameEnc': serializer.toJson<String>(usernameEnc),
      'passwordEnc': serializer.toJson<String>(passwordEnc),
      'websiteUrlEnc': serializer.toJson<String?>(websiteUrlEnc),
      'notesEnc': serializer.toJson<String?>(notesEnc),
      'favorite': serializer.toJson<bool>(favorite),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Credential copyWith({
    int? id,
    Value<int?> applicationId = const Value.absent(),
    String? title,
    Value<String?> accountLabel = const Value.absent(),
    String? usernameEnc,
    String? passwordEnc,
    Value<String?> websiteUrlEnc = const Value.absent(),
    Value<String?> notesEnc = const Value.absent(),
    bool? favorite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Credential(
    id: id ?? this.id,
    applicationId: applicationId.present
        ? applicationId.value
        : this.applicationId,
    title: title ?? this.title,
    accountLabel: accountLabel.present ? accountLabel.value : this.accountLabel,
    usernameEnc: usernameEnc ?? this.usernameEnc,
    passwordEnc: passwordEnc ?? this.passwordEnc,
    websiteUrlEnc: websiteUrlEnc.present
        ? websiteUrlEnc.value
        : this.websiteUrlEnc,
    notesEnc: notesEnc.present ? notesEnc.value : this.notesEnc,
    favorite: favorite ?? this.favorite,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Credential copyWithCompanion(CredentialsCompanion data) {
    return Credential(
      id: data.id.present ? data.id.value : this.id,
      applicationId: data.applicationId.present
          ? data.applicationId.value
          : this.applicationId,
      title: data.title.present ? data.title.value : this.title,
      accountLabel: data.accountLabel.present
          ? data.accountLabel.value
          : this.accountLabel,
      usernameEnc: data.usernameEnc.present
          ? data.usernameEnc.value
          : this.usernameEnc,
      passwordEnc: data.passwordEnc.present
          ? data.passwordEnc.value
          : this.passwordEnc,
      websiteUrlEnc: data.websiteUrlEnc.present
          ? data.websiteUrlEnc.value
          : this.websiteUrlEnc,
      notesEnc: data.notesEnc.present ? data.notesEnc.value : this.notesEnc,
      favorite: data.favorite.present ? data.favorite.value : this.favorite,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Credential(')
          ..write('id: $id, ')
          ..write('applicationId: $applicationId, ')
          ..write('title: $title, ')
          ..write('accountLabel: $accountLabel, ')
          ..write('usernameEnc: $usernameEnc, ')
          ..write('passwordEnc: $passwordEnc, ')
          ..write('websiteUrlEnc: $websiteUrlEnc, ')
          ..write('notesEnc: $notesEnc, ')
          ..write('favorite: $favorite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    applicationId,
    title,
    accountLabel,
    usernameEnc,
    passwordEnc,
    websiteUrlEnc,
    notesEnc,
    favorite,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Credential &&
          other.id == this.id &&
          other.applicationId == this.applicationId &&
          other.title == this.title &&
          other.accountLabel == this.accountLabel &&
          other.usernameEnc == this.usernameEnc &&
          other.passwordEnc == this.passwordEnc &&
          other.websiteUrlEnc == this.websiteUrlEnc &&
          other.notesEnc == this.notesEnc &&
          other.favorite == this.favorite &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CredentialsCompanion extends UpdateCompanion<Credential> {
  final Value<int> id;
  final Value<int?> applicationId;
  final Value<String> title;
  final Value<String?> accountLabel;
  final Value<String> usernameEnc;
  final Value<String> passwordEnc;
  final Value<String?> websiteUrlEnc;
  final Value<String?> notesEnc;
  final Value<bool> favorite;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CredentialsCompanion({
    this.id = const Value.absent(),
    this.applicationId = const Value.absent(),
    this.title = const Value.absent(),
    this.accountLabel = const Value.absent(),
    this.usernameEnc = const Value.absent(),
    this.passwordEnc = const Value.absent(),
    this.websiteUrlEnc = const Value.absent(),
    this.notesEnc = const Value.absent(),
    this.favorite = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CredentialsCompanion.insert({
    this.id = const Value.absent(),
    this.applicationId = const Value.absent(),
    required String title,
    this.accountLabel = const Value.absent(),
    required String usernameEnc,
    required String passwordEnc,
    this.websiteUrlEnc = const Value.absent(),
    this.notesEnc = const Value.absent(),
    this.favorite = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : title = Value(title),
       usernameEnc = Value(usernameEnc),
       passwordEnc = Value(passwordEnc),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Credential> custom({
    Expression<int>? id,
    Expression<int>? applicationId,
    Expression<String>? title,
    Expression<String>? accountLabel,
    Expression<String>? usernameEnc,
    Expression<String>? passwordEnc,
    Expression<String>? websiteUrlEnc,
    Expression<String>? notesEnc,
    Expression<bool>? favorite,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (applicationId != null) 'application_id': applicationId,
      if (title != null) 'title': title,
      if (accountLabel != null) 'account_label': accountLabel,
      if (usernameEnc != null) 'username_enc': usernameEnc,
      if (passwordEnc != null) 'password_enc': passwordEnc,
      if (websiteUrlEnc != null) 'website_url_enc': websiteUrlEnc,
      if (notesEnc != null) 'notes_enc': notesEnc,
      if (favorite != null) 'favorite': favorite,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CredentialsCompanion copyWith({
    Value<int>? id,
    Value<int?>? applicationId,
    Value<String>? title,
    Value<String?>? accountLabel,
    Value<String>? usernameEnc,
    Value<String>? passwordEnc,
    Value<String?>? websiteUrlEnc,
    Value<String?>? notesEnc,
    Value<bool>? favorite,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CredentialsCompanion(
      id: id ?? this.id,
      applicationId: applicationId ?? this.applicationId,
      title: title ?? this.title,
      accountLabel: accountLabel ?? this.accountLabel,
      usernameEnc: usernameEnc ?? this.usernameEnc,
      passwordEnc: passwordEnc ?? this.passwordEnc,
      websiteUrlEnc: websiteUrlEnc ?? this.websiteUrlEnc,
      notesEnc: notesEnc ?? this.notesEnc,
      favorite: favorite ?? this.favorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (applicationId.present) {
      map['application_id'] = Variable<int>(applicationId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (accountLabel.present) {
      map['account_label'] = Variable<String>(accountLabel.value);
    }
    if (usernameEnc.present) {
      map['username_enc'] = Variable<String>(usernameEnc.value);
    }
    if (passwordEnc.present) {
      map['password_enc'] = Variable<String>(passwordEnc.value);
    }
    if (websiteUrlEnc.present) {
      map['website_url_enc'] = Variable<String>(websiteUrlEnc.value);
    }
    if (notesEnc.present) {
      map['notes_enc'] = Variable<String>(notesEnc.value);
    }
    if (favorite.present) {
      map['favorite'] = Variable<bool>(favorite.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CredentialsCompanion(')
          ..write('id: $id, ')
          ..write('applicationId: $applicationId, ')
          ..write('title: $title, ')
          ..write('accountLabel: $accountLabel, ')
          ..write('usernameEnc: $usernameEnc, ')
          ..write('passwordEnc: $passwordEnc, ')
          ..write('websiteUrlEnc: $websiteUrlEnc, ')
          ..write('notesEnc: $notesEnc, ')
          ..write('favorite: $favorite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CredentialFieldsTable extends CredentialFields
    with TableInfo<$CredentialFieldsTable, CredentialField> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CredentialFieldsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _credentialIdMeta = const VerificationMeta(
    'credentialId',
  );
  @override
  late final GeneratedColumn<int> credentialId = GeneratedColumn<int>(
    'credential_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES credentials (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fieldNameEncMeta = const VerificationMeta(
    'fieldNameEnc',
  );
  @override
  late final GeneratedColumn<String> fieldNameEnc = GeneratedColumn<String>(
    'field_name_enc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fieldValueEncMeta = const VerificationMeta(
    'fieldValueEnc',
  );
  @override
  late final GeneratedColumn<String> fieldValueEnc = GeneratedColumn<String>(
    'field_value_enc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fieldTypeMeta = const VerificationMeta(
    'fieldType',
  );
  @override
  late final GeneratedColumn<String> fieldType = GeneratedColumn<String>(
    'field_type',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayOrderMeta = const VerificationMeta(
    'displayOrder',
  );
  @override
  late final GeneratedColumn<int> displayOrder = GeneratedColumn<int>(
    'display_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    credentialId,
    fieldNameEnc,
    fieldValueEnc,
    fieldType,
    displayOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'credential_fields';
  @override
  VerificationContext validateIntegrity(
    Insertable<CredentialField> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('credential_id')) {
      context.handle(
        _credentialIdMeta,
        credentialId.isAcceptableOrUnknown(
          data['credential_id']!,
          _credentialIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_credentialIdMeta);
    }
    if (data.containsKey('field_name_enc')) {
      context.handle(
        _fieldNameEncMeta,
        fieldNameEnc.isAcceptableOrUnknown(
          data['field_name_enc']!,
          _fieldNameEncMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fieldNameEncMeta);
    }
    if (data.containsKey('field_value_enc')) {
      context.handle(
        _fieldValueEncMeta,
        fieldValueEnc.isAcceptableOrUnknown(
          data['field_value_enc']!,
          _fieldValueEncMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fieldValueEncMeta);
    }
    if (data.containsKey('field_type')) {
      context.handle(
        _fieldTypeMeta,
        fieldType.isAcceptableOrUnknown(data['field_type']!, _fieldTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_fieldTypeMeta);
    }
    if (data.containsKey('display_order')) {
      context.handle(
        _displayOrderMeta,
        displayOrder.isAcceptableOrUnknown(
          data['display_order']!,
          _displayOrderMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CredentialField map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CredentialField(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      credentialId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credential_id'],
      )!,
      fieldNameEnc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_name_enc'],
      )!,
      fieldValueEnc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_value_enc'],
      )!,
      fieldType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_type'],
      )!,
      displayOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_order'],
      )!,
    );
  }

  @override
  $CredentialFieldsTable createAlias(String alias) {
    return $CredentialFieldsTable(attachedDatabase, alias);
  }
}

class CredentialField extends DataClass implements Insertable<CredentialField> {
  final int id;
  final int credentialId;
  final String fieldNameEnc;
  final String fieldValueEnc;
  final String fieldType;
  final int displayOrder;
  const CredentialField({
    required this.id,
    required this.credentialId,
    required this.fieldNameEnc,
    required this.fieldValueEnc,
    required this.fieldType,
    required this.displayOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['credential_id'] = Variable<int>(credentialId);
    map['field_name_enc'] = Variable<String>(fieldNameEnc);
    map['field_value_enc'] = Variable<String>(fieldValueEnc);
    map['field_type'] = Variable<String>(fieldType);
    map['display_order'] = Variable<int>(displayOrder);
    return map;
  }

  CredentialFieldsCompanion toCompanion(bool nullToAbsent) {
    return CredentialFieldsCompanion(
      id: Value(id),
      credentialId: Value(credentialId),
      fieldNameEnc: Value(fieldNameEnc),
      fieldValueEnc: Value(fieldValueEnc),
      fieldType: Value(fieldType),
      displayOrder: Value(displayOrder),
    );
  }

  factory CredentialField.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CredentialField(
      id: serializer.fromJson<int>(json['id']),
      credentialId: serializer.fromJson<int>(json['credentialId']),
      fieldNameEnc: serializer.fromJson<String>(json['fieldNameEnc']),
      fieldValueEnc: serializer.fromJson<String>(json['fieldValueEnc']),
      fieldType: serializer.fromJson<String>(json['fieldType']),
      displayOrder: serializer.fromJson<int>(json['displayOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'credentialId': serializer.toJson<int>(credentialId),
      'fieldNameEnc': serializer.toJson<String>(fieldNameEnc),
      'fieldValueEnc': serializer.toJson<String>(fieldValueEnc),
      'fieldType': serializer.toJson<String>(fieldType),
      'displayOrder': serializer.toJson<int>(displayOrder),
    };
  }

  CredentialField copyWith({
    int? id,
    int? credentialId,
    String? fieldNameEnc,
    String? fieldValueEnc,
    String? fieldType,
    int? displayOrder,
  }) => CredentialField(
    id: id ?? this.id,
    credentialId: credentialId ?? this.credentialId,
    fieldNameEnc: fieldNameEnc ?? this.fieldNameEnc,
    fieldValueEnc: fieldValueEnc ?? this.fieldValueEnc,
    fieldType: fieldType ?? this.fieldType,
    displayOrder: displayOrder ?? this.displayOrder,
  );
  CredentialField copyWithCompanion(CredentialFieldsCompanion data) {
    return CredentialField(
      id: data.id.present ? data.id.value : this.id,
      credentialId: data.credentialId.present
          ? data.credentialId.value
          : this.credentialId,
      fieldNameEnc: data.fieldNameEnc.present
          ? data.fieldNameEnc.value
          : this.fieldNameEnc,
      fieldValueEnc: data.fieldValueEnc.present
          ? data.fieldValueEnc.value
          : this.fieldValueEnc,
      fieldType: data.fieldType.present ? data.fieldType.value : this.fieldType,
      displayOrder: data.displayOrder.present
          ? data.displayOrder.value
          : this.displayOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CredentialField(')
          ..write('id: $id, ')
          ..write('credentialId: $credentialId, ')
          ..write('fieldNameEnc: $fieldNameEnc, ')
          ..write('fieldValueEnc: $fieldValueEnc, ')
          ..write('fieldType: $fieldType, ')
          ..write('displayOrder: $displayOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    credentialId,
    fieldNameEnc,
    fieldValueEnc,
    fieldType,
    displayOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CredentialField &&
          other.id == this.id &&
          other.credentialId == this.credentialId &&
          other.fieldNameEnc == this.fieldNameEnc &&
          other.fieldValueEnc == this.fieldValueEnc &&
          other.fieldType == this.fieldType &&
          other.displayOrder == this.displayOrder);
}

class CredentialFieldsCompanion extends UpdateCompanion<CredentialField> {
  final Value<int> id;
  final Value<int> credentialId;
  final Value<String> fieldNameEnc;
  final Value<String> fieldValueEnc;
  final Value<String> fieldType;
  final Value<int> displayOrder;
  const CredentialFieldsCompanion({
    this.id = const Value.absent(),
    this.credentialId = const Value.absent(),
    this.fieldNameEnc = const Value.absent(),
    this.fieldValueEnc = const Value.absent(),
    this.fieldType = const Value.absent(),
    this.displayOrder = const Value.absent(),
  });
  CredentialFieldsCompanion.insert({
    this.id = const Value.absent(),
    required int credentialId,
    required String fieldNameEnc,
    required String fieldValueEnc,
    required String fieldType,
    this.displayOrder = const Value.absent(),
  }) : credentialId = Value(credentialId),
       fieldNameEnc = Value(fieldNameEnc),
       fieldValueEnc = Value(fieldValueEnc),
       fieldType = Value(fieldType);
  static Insertable<CredentialField> custom({
    Expression<int>? id,
    Expression<int>? credentialId,
    Expression<String>? fieldNameEnc,
    Expression<String>? fieldValueEnc,
    Expression<String>? fieldType,
    Expression<int>? displayOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (credentialId != null) 'credential_id': credentialId,
      if (fieldNameEnc != null) 'field_name_enc': fieldNameEnc,
      if (fieldValueEnc != null) 'field_value_enc': fieldValueEnc,
      if (fieldType != null) 'field_type': fieldType,
      if (displayOrder != null) 'display_order': displayOrder,
    });
  }

  CredentialFieldsCompanion copyWith({
    Value<int>? id,
    Value<int>? credentialId,
    Value<String>? fieldNameEnc,
    Value<String>? fieldValueEnc,
    Value<String>? fieldType,
    Value<int>? displayOrder,
  }) {
    return CredentialFieldsCompanion(
      id: id ?? this.id,
      credentialId: credentialId ?? this.credentialId,
      fieldNameEnc: fieldNameEnc ?? this.fieldNameEnc,
      fieldValueEnc: fieldValueEnc ?? this.fieldValueEnc,
      fieldType: fieldType ?? this.fieldType,
      displayOrder: displayOrder ?? this.displayOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (credentialId.present) {
      map['credential_id'] = Variable<int>(credentialId.value);
    }
    if (fieldNameEnc.present) {
      map['field_name_enc'] = Variable<String>(fieldNameEnc.value);
    }
    if (fieldValueEnc.present) {
      map['field_value_enc'] = Variable<String>(fieldValueEnc.value);
    }
    if (fieldType.present) {
      map['field_type'] = Variable<String>(fieldType.value);
    }
    if (displayOrder.present) {
      map['display_order'] = Variable<int>(displayOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CredentialFieldsCompanion(')
          ..write('id: $id, ')
          ..write('credentialId: $credentialId, ')
          ..write('fieldNameEnc: $fieldNameEnc, ')
          ..write('fieldValueEnc: $fieldValueEnc, ')
          ..write('fieldType: $fieldType, ')
          ..write('displayOrder: $displayOrder')
          ..write(')'))
        .toString();
  }
}

class $SecureNotesTable extends SecureNotes
    with TableInfo<$SecureNotesTable, SecureNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SecureNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleEncMeta = const VerificationMeta(
    'titleEnc',
  );
  @override
  late final GeneratedColumn<String> titleEnc = GeneratedColumn<String>(
    'title_enc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentEncMeta = const VerificationMeta(
    'contentEnc',
  );
  @override
  late final GeneratedColumn<String> contentEnc = GeneratedColumn<String>(
    'content_enc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    titleEnc,
    contentEnc,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'secure_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<SecureNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title_enc')) {
      context.handle(
        _titleEncMeta,
        titleEnc.isAcceptableOrUnknown(data['title_enc']!, _titleEncMeta),
      );
    } else if (isInserting) {
      context.missing(_titleEncMeta);
    }
    if (data.containsKey('content_enc')) {
      context.handle(
        _contentEncMeta,
        contentEnc.isAcceptableOrUnknown(data['content_enc']!, _contentEncMeta),
      );
    } else if (isInserting) {
      context.missing(_contentEncMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SecureNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SecureNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      titleEnc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_enc'],
      )!,
      contentEnc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_enc'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SecureNotesTable createAlias(String alias) {
    return $SecureNotesTable(attachedDatabase, alias);
  }
}

class SecureNote extends DataClass implements Insertable<SecureNote> {
  final int id;
  final String titleEnc;
  final String contentEnc;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SecureNote({
    required this.id,
    required this.titleEnc,
    required this.contentEnc,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title_enc'] = Variable<String>(titleEnc);
    map['content_enc'] = Variable<String>(contentEnc);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SecureNotesCompanion toCompanion(bool nullToAbsent) {
    return SecureNotesCompanion(
      id: Value(id),
      titleEnc: Value(titleEnc),
      contentEnc: Value(contentEnc),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SecureNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SecureNote(
      id: serializer.fromJson<int>(json['id']),
      titleEnc: serializer.fromJson<String>(json['titleEnc']),
      contentEnc: serializer.fromJson<String>(json['contentEnc']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'titleEnc': serializer.toJson<String>(titleEnc),
      'contentEnc': serializer.toJson<String>(contentEnc),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SecureNote copyWith({
    int? id,
    String? titleEnc,
    String? contentEnc,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SecureNote(
    id: id ?? this.id,
    titleEnc: titleEnc ?? this.titleEnc,
    contentEnc: contentEnc ?? this.contentEnc,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SecureNote copyWithCompanion(SecureNotesCompanion data) {
    return SecureNote(
      id: data.id.present ? data.id.value : this.id,
      titleEnc: data.titleEnc.present ? data.titleEnc.value : this.titleEnc,
      contentEnc: data.contentEnc.present
          ? data.contentEnc.value
          : this.contentEnc,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SecureNote(')
          ..write('id: $id, ')
          ..write('titleEnc: $titleEnc, ')
          ..write('contentEnc: $contentEnc, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, titleEnc, contentEnc, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SecureNote &&
          other.id == this.id &&
          other.titleEnc == this.titleEnc &&
          other.contentEnc == this.contentEnc &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SecureNotesCompanion extends UpdateCompanion<SecureNote> {
  final Value<int> id;
  final Value<String> titleEnc;
  final Value<String> contentEnc;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SecureNotesCompanion({
    this.id = const Value.absent(),
    this.titleEnc = const Value.absent(),
    this.contentEnc = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SecureNotesCompanion.insert({
    this.id = const Value.absent(),
    required String titleEnc,
    required String contentEnc,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : titleEnc = Value(titleEnc),
       contentEnc = Value(contentEnc),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SecureNote> custom({
    Expression<int>? id,
    Expression<String>? titleEnc,
    Expression<String>? contentEnc,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (titleEnc != null) 'title_enc': titleEnc,
      if (contentEnc != null) 'content_enc': contentEnc,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SecureNotesCompanion copyWith({
    Value<int>? id,
    Value<String>? titleEnc,
    Value<String>? contentEnc,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SecureNotesCompanion(
      id: id ?? this.id,
      titleEnc: titleEnc ?? this.titleEnc,
      contentEnc: contentEnc ?? this.contentEnc,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (titleEnc.present) {
      map['title_enc'] = Variable<String>(titleEnc.value);
    }
    if (contentEnc.present) {
      map['content_enc'] = Variable<String>(contentEnc.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SecureNotesCompanion(')
          ..write('id: $id, ')
          ..write('titleEnc: $titleEnc, ')
          ..write('contentEnc: $contentEnc, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {name},
  ];
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final int id;
  final String name;
  final DateTime createdAt;
  const Category({
    required this.id,
    required this.name,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Category copyWith({int? id, String? name, DateTime? createdAt}) => Category(
    id: id ?? this.id,
    name: name ?? this.name,
    createdAt: createdAt ?? this.createdAt,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime createdAt,
  }) : name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<Category> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $CredentialCategoriesTable extends CredentialCategories
    with TableInfo<$CredentialCategoriesTable, CredentialCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CredentialCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _credentialIdMeta = const VerificationMeta(
    'credentialId',
  );
  @override
  late final GeneratedColumn<int> credentialId = GeneratedColumn<int>(
    'credential_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES credentials (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [credentialId, categoryId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'credential_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CredentialCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('credential_id')) {
      context.handle(
        _credentialIdMeta,
        credentialId.isAcceptableOrUnknown(
          data['credential_id']!,
          _credentialIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_credentialIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {credentialId, categoryId};
  @override
  CredentialCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CredentialCategory(
      credentialId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credential_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
    );
  }

  @override
  $CredentialCategoriesTable createAlias(String alias) {
    return $CredentialCategoriesTable(attachedDatabase, alias);
  }
}

class CredentialCategory extends DataClass
    implements Insertable<CredentialCategory> {
  final int credentialId;
  final int categoryId;
  const CredentialCategory({
    required this.credentialId,
    required this.categoryId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['credential_id'] = Variable<int>(credentialId);
    map['category_id'] = Variable<int>(categoryId);
    return map;
  }

  CredentialCategoriesCompanion toCompanion(bool nullToAbsent) {
    return CredentialCategoriesCompanion(
      credentialId: Value(credentialId),
      categoryId: Value(categoryId),
    );
  }

  factory CredentialCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CredentialCategory(
      credentialId: serializer.fromJson<int>(json['credentialId']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'credentialId': serializer.toJson<int>(credentialId),
      'categoryId': serializer.toJson<int>(categoryId),
    };
  }

  CredentialCategory copyWith({int? credentialId, int? categoryId}) =>
      CredentialCategory(
        credentialId: credentialId ?? this.credentialId,
        categoryId: categoryId ?? this.categoryId,
      );
  CredentialCategory copyWithCompanion(CredentialCategoriesCompanion data) {
    return CredentialCategory(
      credentialId: data.credentialId.present
          ? data.credentialId.value
          : this.credentialId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CredentialCategory(')
          ..write('credentialId: $credentialId, ')
          ..write('categoryId: $categoryId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(credentialId, categoryId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CredentialCategory &&
          other.credentialId == this.credentialId &&
          other.categoryId == this.categoryId);
}

class CredentialCategoriesCompanion
    extends UpdateCompanion<CredentialCategory> {
  final Value<int> credentialId;
  final Value<int> categoryId;
  final Value<int> rowid;
  const CredentialCategoriesCompanion({
    this.credentialId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CredentialCategoriesCompanion.insert({
    required int credentialId,
    required int categoryId,
    this.rowid = const Value.absent(),
  }) : credentialId = Value(credentialId),
       categoryId = Value(categoryId);
  static Insertable<CredentialCategory> custom({
    Expression<int>? credentialId,
    Expression<int>? categoryId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (credentialId != null) 'credential_id': credentialId,
      if (categoryId != null) 'category_id': categoryId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CredentialCategoriesCompanion copyWith({
    Value<int>? credentialId,
    Value<int>? categoryId,
    Value<int>? rowid,
  }) {
    return CredentialCategoriesCompanion(
      credentialId: credentialId ?? this.credentialId,
      categoryId: categoryId ?? this.categoryId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (credentialId.present) {
      map['credential_id'] = Variable<int>(credentialId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CredentialCategoriesCompanion(')
          ..write('credentialId: $credentialId, ')
          ..write('categoryId: $categoryId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VaultSettingsTable extends VaultSettings
    with TableInfo<$VaultSettingsTable, VaultSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VaultSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vault_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<VaultSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  VaultSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VaultSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VaultSettingsTable createAlias(String alias) {
    return $VaultSettingsTable(attachedDatabase, alias);
  }
}

class VaultSetting extends DataClass implements Insertable<VaultSetting> {
  final String key;
  final String value;
  final DateTime updatedAt;
  const VaultSetting({
    required this.key,
    required this.value,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VaultSettingsCompanion toCompanion(bool nullToAbsent) {
    return VaultSettingsCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory VaultSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VaultSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  VaultSetting copyWith({String? key, String? value, DateTime? updatedAt}) =>
      VaultSetting(
        key: key ?? this.key,
        value: value ?? this.value,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  VaultSetting copyWithCompanion(VaultSettingsCompanion data) {
    return VaultSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VaultSetting(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VaultSetting &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class VaultSettingsCompanion extends UpdateCompanion<VaultSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const VaultSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VaultSettingsCompanion.insert({
    required String key,
    required String value,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value),
       updatedAt = Value(updatedAt);
  static Insertable<VaultSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VaultSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return VaultSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VaultSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BackupHistoryTable extends BackupHistory
    with TableInfo<$BackupHistoryTable, BackupHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    status,
    sizeBytes,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BackupHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $BackupHistoryTable createAlias(String alias) {
    return $BackupHistoryTable(attachedDatabase, alias);
  }
}

class BackupHistoryData extends DataClass
    implements Insertable<BackupHistoryData> {
  final int id;
  final DateTime createdAt;
  final String status;
  final int sizeBytes;
  final String? note;
  const BackupHistoryData({
    required this.id,
    required this.createdAt,
    required this.status,
    required this.sizeBytes,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['status'] = Variable<String>(status);
    map['size_bytes'] = Variable<int>(sizeBytes);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  BackupHistoryCompanion toCompanion(bool nullToAbsent) {
    return BackupHistoryCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      status: Value(status),
      sizeBytes: Value(sizeBytes),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory BackupHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupHistoryData(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      status: serializer.fromJson<String>(json['status']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'status': serializer.toJson<String>(status),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'note': serializer.toJson<String?>(note),
    };
  }

  BackupHistoryData copyWith({
    int? id,
    DateTime? createdAt,
    String? status,
    int? sizeBytes,
    Value<String?> note = const Value.absent(),
  }) => BackupHistoryData(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    status: status ?? this.status,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    note: note.present ? note.value : this.note,
  );
  BackupHistoryData copyWithCompanion(BackupHistoryCompanion data) {
    return BackupHistoryData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      status: data.status.present ? data.status.value : this.status,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupHistoryData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, status, sizeBytes, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupHistoryData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.status == this.status &&
          other.sizeBytes == this.sizeBytes &&
          other.note == this.note);
}

class BackupHistoryCompanion extends UpdateCompanion<BackupHistoryData> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<String> status;
  final Value<int> sizeBytes;
  final Value<String?> note;
  const BackupHistoryCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.status = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.note = const Value.absent(),
  });
  BackupHistoryCompanion.insert({
    this.id = const Value.absent(),
    required DateTime createdAt,
    required String status,
    this.sizeBytes = const Value.absent(),
    this.note = const Value.absent(),
  }) : createdAt = Value(createdAt),
       status = Value(status);
  static Insertable<BackupHistoryData> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? status,
    Expression<int>? sizeBytes,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (status != null) 'status': status,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (note != null) 'note': note,
    });
  }

  BackupHistoryCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<String>? status,
    Value<int>? sizeBytes,
    Value<String?>? note,
  }) {
    return BackupHistoryCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupHistoryCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ApplicationsTable applications = $ApplicationsTable(this);
  late final $CredentialsTable credentials = $CredentialsTable(this);
  late final $CredentialFieldsTable credentialFields = $CredentialFieldsTable(
    this,
  );
  late final $SecureNotesTable secureNotes = $SecureNotesTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $CredentialCategoriesTable credentialCategories =
      $CredentialCategoriesTable(this);
  late final $VaultSettingsTable vaultSettings = $VaultSettingsTable(this);
  late final $BackupHistoryTable backupHistory = $BackupHistoryTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    applications,
    credentials,
    credentialFields,
    secureNotes,
    categories,
    credentialCategories,
    vaultSettings,
    backupHistory,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'applications',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('credentials', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'credentials',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('credential_fields', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'credentials',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('credential_categories', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'categories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('credential_categories', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ApplicationsTableCreateCompanionBuilder =
    ApplicationsCompanion Function({
      Value<int> id,
      required String applicationName,
      Value<String?> packageName,
      Value<String?> websiteUrl,
      Value<String?> iconRef,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ApplicationsTableUpdateCompanionBuilder =
    ApplicationsCompanion Function({
      Value<int> id,
      Value<String> applicationName,
      Value<String?> packageName,
      Value<String?> websiteUrl,
      Value<String?> iconRef,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ApplicationsTableReferences
    extends BaseReferences<_$AppDatabase, $ApplicationsTable, Application> {
  $$ApplicationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CredentialsTable, List<Credential>>
  _credentialsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.credentials,
    aliasName: 'applications__id__credentials__application_id',
  );

  $$CredentialsTableProcessedTableManager get credentialsRefs {
    final manager = $$CredentialsTableTableManager(
      $_db,
      $_db.credentials,
    ).filter((f) => f.applicationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_credentialsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ApplicationsTableFilterComposer
    extends Composer<_$AppDatabase, $ApplicationsTable> {
  $$ApplicationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get applicationName => $composableBuilder(
    column: $table.applicationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconRef => $composableBuilder(
    column: $table.iconRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> credentialsRefs(
    Expression<bool> Function($$CredentialsTableFilterComposer f) f,
  ) {
    final $$CredentialsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.credentials,
      getReferencedColumn: (t) => t.applicationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialsTableFilterComposer(
            $db: $db,
            $table: $db.credentials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ApplicationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ApplicationsTable> {
  $$ApplicationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get applicationName => $composableBuilder(
    column: $table.applicationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconRef => $composableBuilder(
    column: $table.iconRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ApplicationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ApplicationsTable> {
  $$ApplicationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get applicationName => $composableBuilder(
    column: $table.applicationName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconRef =>
      $composableBuilder(column: $table.iconRef, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> credentialsRefs<T extends Object>(
    Expression<T> Function($$CredentialsTableAnnotationComposer a) f,
  ) {
    final $$CredentialsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.credentials,
      getReferencedColumn: (t) => t.applicationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialsTableAnnotationComposer(
            $db: $db,
            $table: $db.credentials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ApplicationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ApplicationsTable,
          Application,
          $$ApplicationsTableFilterComposer,
          $$ApplicationsTableOrderingComposer,
          $$ApplicationsTableAnnotationComposer,
          $$ApplicationsTableCreateCompanionBuilder,
          $$ApplicationsTableUpdateCompanionBuilder,
          (Application, $$ApplicationsTableReferences),
          Application,
          PrefetchHooks Function({bool credentialsRefs})
        > {
  $$ApplicationsTableTableManager(_$AppDatabase db, $ApplicationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ApplicationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ApplicationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ApplicationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> applicationName = const Value.absent(),
                Value<String?> packageName = const Value.absent(),
                Value<String?> websiteUrl = const Value.absent(),
                Value<String?> iconRef = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ApplicationsCompanion(
                id: id,
                applicationName: applicationName,
                packageName: packageName,
                websiteUrl: websiteUrl,
                iconRef: iconRef,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String applicationName,
                Value<String?> packageName = const Value.absent(),
                Value<String?> websiteUrl = const Value.absent(),
                Value<String?> iconRef = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ApplicationsCompanion.insert(
                id: id,
                applicationName: applicationName,
                packageName: packageName,
                websiteUrl: websiteUrl,
                iconRef: iconRef,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ApplicationsTable, Application>(table),
                  $$ApplicationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({credentialsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (credentialsRefs) db.credentials],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (credentialsRefs)
                    await $_getPrefetchedDataByColumns<
                      Application,
                      $ApplicationsTable,
                      Credential,
                      $CredentialsTable
                    >(
                      currentTable: table,
                      referencedTable: $$ApplicationsTableReferences
                          ._credentialsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ApplicationsTableReferences(
                            db,
                            table,
                            p0,
                          ).credentialsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'application_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ApplicationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ApplicationsTable,
      Application,
      $$ApplicationsTableFilterComposer,
      $$ApplicationsTableOrderingComposer,
      $$ApplicationsTableAnnotationComposer,
      $$ApplicationsTableCreateCompanionBuilder,
      $$ApplicationsTableUpdateCompanionBuilder,
      (Application, $$ApplicationsTableReferences),
      Application,
      PrefetchHooks Function({bool credentialsRefs})
    >;
typedef $$CredentialsTableCreateCompanionBuilder =
    CredentialsCompanion Function({
      Value<int> id,
      Value<int?> applicationId,
      required String title,
      Value<String?> accountLabel,
      required String usernameEnc,
      required String passwordEnc,
      Value<String?> websiteUrlEnc,
      Value<String?> notesEnc,
      Value<bool> favorite,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$CredentialsTableUpdateCompanionBuilder =
    CredentialsCompanion Function({
      Value<int> id,
      Value<int?> applicationId,
      Value<String> title,
      Value<String?> accountLabel,
      Value<String> usernameEnc,
      Value<String> passwordEnc,
      Value<String?> websiteUrlEnc,
      Value<String?> notesEnc,
      Value<bool> favorite,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$CredentialsTableReferences
    extends BaseReferences<_$AppDatabase, $CredentialsTable, Credential> {
  $$CredentialsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ApplicationsTable _applicationIdTable(_$AppDatabase db) => db
      .applications
      .createAlias('credentials__application_id__applications__id');

  $$ApplicationsTableProcessedTableManager? get applicationId {
    final $_column = $_itemColumn<int>('application_id');
    if ($_column == null) return null;
    final manager = $$ApplicationsTableTableManager(
      $_db,
      $_db.applications,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_applicationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$CredentialFieldsTable, List<CredentialField>>
  _credentialFieldsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.credentialFields,
    aliasName: 'credentials__id__credential_fields__credential_id',
  );

  $$CredentialFieldsTableProcessedTableManager get credentialFieldsRefs {
    final manager = $$CredentialFieldsTableTableManager(
      $_db,
      $_db.credentialFields,
    ).filter((f) => f.credentialId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _credentialFieldsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CredentialCategoriesTable,
    List<CredentialCategory>
  >
  _credentialCategoriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.credentialCategories,
        aliasName: 'credentials__id__credential_categories__credential_id',
      );

  $$CredentialCategoriesTableProcessedTableManager
  get credentialCategoriesRefs {
    final manager = $$CredentialCategoriesTableTableManager(
      $_db,
      $_db.credentialCategories,
    ).filter((f) => f.credentialId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _credentialCategoriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CredentialsTableFilterComposer
    extends Composer<_$AppDatabase, $CredentialsTable> {
  $$CredentialsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountLabel => $composableBuilder(
    column: $table.accountLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get usernameEnc => $composableBuilder(
    column: $table.usernameEnc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordEnc => $composableBuilder(
    column: $table.passwordEnc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get websiteUrlEnc => $composableBuilder(
    column: $table.websiteUrlEnc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notesEnc => $composableBuilder(
    column: $table.notesEnc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get favorite => $composableBuilder(
    column: $table.favorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ApplicationsTableFilterComposer get applicationId {
    final $$ApplicationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.applicationId,
      referencedTable: $db.applications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApplicationsTableFilterComposer(
            $db: $db,
            $table: $db.applications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> credentialFieldsRefs(
    Expression<bool> Function($$CredentialFieldsTableFilterComposer f) f,
  ) {
    final $$CredentialFieldsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.credentialFields,
      getReferencedColumn: (t) => t.credentialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialFieldsTableFilterComposer(
            $db: $db,
            $table: $db.credentialFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> credentialCategoriesRefs(
    Expression<bool> Function($$CredentialCategoriesTableFilterComposer f) f,
  ) {
    final $$CredentialCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.credentialCategories,
      getReferencedColumn: (t) => t.credentialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.credentialCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CredentialsTableOrderingComposer
    extends Composer<_$AppDatabase, $CredentialsTable> {
  $$CredentialsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountLabel => $composableBuilder(
    column: $table.accountLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get usernameEnc => $composableBuilder(
    column: $table.usernameEnc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordEnc => $composableBuilder(
    column: $table.passwordEnc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get websiteUrlEnc => $composableBuilder(
    column: $table.websiteUrlEnc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notesEnc => $composableBuilder(
    column: $table.notesEnc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get favorite => $composableBuilder(
    column: $table.favorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ApplicationsTableOrderingComposer get applicationId {
    final $$ApplicationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.applicationId,
      referencedTable: $db.applications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApplicationsTableOrderingComposer(
            $db: $db,
            $table: $db.applications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CredentialsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CredentialsTable> {
  $$CredentialsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get accountLabel => $composableBuilder(
    column: $table.accountLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get usernameEnc => $composableBuilder(
    column: $table.usernameEnc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get passwordEnc => $composableBuilder(
    column: $table.passwordEnc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get websiteUrlEnc => $composableBuilder(
    column: $table.websiteUrlEnc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notesEnc =>
      $composableBuilder(column: $table.notesEnc, builder: (column) => column);

  GeneratedColumn<bool> get favorite =>
      $composableBuilder(column: $table.favorite, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ApplicationsTableAnnotationComposer get applicationId {
    final $$ApplicationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.applicationId,
      referencedTable: $db.applications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApplicationsTableAnnotationComposer(
            $db: $db,
            $table: $db.applications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> credentialFieldsRefs<T extends Object>(
    Expression<T> Function($$CredentialFieldsTableAnnotationComposer a) f,
  ) {
    final $$CredentialFieldsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.credentialFields,
      getReferencedColumn: (t) => t.credentialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialFieldsTableAnnotationComposer(
            $db: $db,
            $table: $db.credentialFields,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> credentialCategoriesRefs<T extends Object>(
    Expression<T> Function($$CredentialCategoriesTableAnnotationComposer a) f,
  ) {
    final $$CredentialCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.credentialCategories,
          getReferencedColumn: (t) => t.credentialId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CredentialCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.credentialCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CredentialsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CredentialsTable,
          Credential,
          $$CredentialsTableFilterComposer,
          $$CredentialsTableOrderingComposer,
          $$CredentialsTableAnnotationComposer,
          $$CredentialsTableCreateCompanionBuilder,
          $$CredentialsTableUpdateCompanionBuilder,
          (Credential, $$CredentialsTableReferences),
          Credential,
          PrefetchHooks Function({
            bool applicationId,
            bool credentialFieldsRefs,
            bool credentialCategoriesRefs,
          })
        > {
  $$CredentialsTableTableManager(_$AppDatabase db, $CredentialsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CredentialsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CredentialsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CredentialsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> applicationId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> accountLabel = const Value.absent(),
                Value<String> usernameEnc = const Value.absent(),
                Value<String> passwordEnc = const Value.absent(),
                Value<String?> websiteUrlEnc = const Value.absent(),
                Value<String?> notesEnc = const Value.absent(),
                Value<bool> favorite = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CredentialsCompanion(
                id: id,
                applicationId: applicationId,
                title: title,
                accountLabel: accountLabel,
                usernameEnc: usernameEnc,
                passwordEnc: passwordEnc,
                websiteUrlEnc: websiteUrlEnc,
                notesEnc: notesEnc,
                favorite: favorite,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> applicationId = const Value.absent(),
                required String title,
                Value<String?> accountLabel = const Value.absent(),
                required String usernameEnc,
                required String passwordEnc,
                Value<String?> websiteUrlEnc = const Value.absent(),
                Value<String?> notesEnc = const Value.absent(),
                Value<bool> favorite = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => CredentialsCompanion.insert(
                id: id,
                applicationId: applicationId,
                title: title,
                accountLabel: accountLabel,
                usernameEnc: usernameEnc,
                passwordEnc: passwordEnc,
                websiteUrlEnc: websiteUrlEnc,
                notesEnc: notesEnc,
                favorite: favorite,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CredentialsTable, Credential>(table),
                  $$CredentialsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                applicationId = false,
                credentialFieldsRefs = false,
                credentialCategoriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (credentialFieldsRefs) db.credentialFields,
                    if (credentialCategoriesRefs) db.credentialCategories,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (applicationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.applicationId,
                            referencedTable: $$CredentialsTableReferences
                                ._applicationIdTable(db),
                            referencedColumn: $$CredentialsTableReferences
                                ._applicationIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (credentialFieldsRefs)
                        await $_getPrefetchedDataByColumns<
                          Credential,
                          $CredentialsTable,
                          CredentialField,
                          $CredentialFieldsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CredentialsTableReferences
                              ._credentialFieldsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CredentialsTableReferences(
                                db,
                                table,
                                p0,
                              ).credentialFieldsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'credential_id',
                          typedResults: items,
                        ),
                      if (credentialCategoriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Credential,
                          $CredentialsTable,
                          CredentialCategory,
                          $CredentialCategoriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CredentialsTableReferences
                              ._credentialCategoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CredentialsTableReferences(
                                db,
                                table,
                                p0,
                              ).credentialCategoriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'credential_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CredentialsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CredentialsTable,
      Credential,
      $$CredentialsTableFilterComposer,
      $$CredentialsTableOrderingComposer,
      $$CredentialsTableAnnotationComposer,
      $$CredentialsTableCreateCompanionBuilder,
      $$CredentialsTableUpdateCompanionBuilder,
      (Credential, $$CredentialsTableReferences),
      Credential,
      PrefetchHooks Function({
        bool applicationId,
        bool credentialFieldsRefs,
        bool credentialCategoriesRefs,
      })
    >;
typedef $$CredentialFieldsTableCreateCompanionBuilder =
    CredentialFieldsCompanion Function({
      Value<int> id,
      required int credentialId,
      required String fieldNameEnc,
      required String fieldValueEnc,
      required String fieldType,
      Value<int> displayOrder,
    });
typedef $$CredentialFieldsTableUpdateCompanionBuilder =
    CredentialFieldsCompanion Function({
      Value<int> id,
      Value<int> credentialId,
      Value<String> fieldNameEnc,
      Value<String> fieldValueEnc,
      Value<String> fieldType,
      Value<int> displayOrder,
    });

final class $$CredentialFieldsTableReferences
    extends
        BaseReferences<_$AppDatabase, $CredentialFieldsTable, CredentialField> {
  $$CredentialFieldsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CredentialsTable _credentialIdTable(_$AppDatabase db) => db
      .credentials
      .createAlias('credential_fields__credential_id__credentials__id');

  $$CredentialsTableProcessedTableManager get credentialId {
    final $_column = $_itemColumn<int>('credential_id')!;

    final manager = $$CredentialsTableTableManager(
      $_db,
      $_db.credentials,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_credentialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CredentialFieldsTableFilterComposer
    extends Composer<_$AppDatabase, $CredentialFieldsTable> {
  $$CredentialFieldsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldNameEnc => $composableBuilder(
    column: $table.fieldNameEnc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldValueEnc => $composableBuilder(
    column: $table.fieldValueEnc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldType => $composableBuilder(
    column: $table.fieldType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$CredentialsTableFilterComposer get credentialId {
    final $$CredentialsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.credentialId,
      referencedTable: $db.credentials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialsTableFilterComposer(
            $db: $db,
            $table: $db.credentials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CredentialFieldsTableOrderingComposer
    extends Composer<_$AppDatabase, $CredentialFieldsTable> {
  $$CredentialFieldsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldNameEnc => $composableBuilder(
    column: $table.fieldNameEnc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldValueEnc => $composableBuilder(
    column: $table.fieldValueEnc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldType => $composableBuilder(
    column: $table.fieldType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$CredentialsTableOrderingComposer get credentialId {
    final $$CredentialsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.credentialId,
      referencedTable: $db.credentials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialsTableOrderingComposer(
            $db: $db,
            $table: $db.credentials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CredentialFieldsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CredentialFieldsTable> {
  $$CredentialFieldsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fieldNameEnc => $composableBuilder(
    column: $table.fieldNameEnc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fieldValueEnc => $composableBuilder(
    column: $table.fieldValueEnc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fieldType =>
      $composableBuilder(column: $table.fieldType, builder: (column) => column);

  GeneratedColumn<int> get displayOrder => $composableBuilder(
    column: $table.displayOrder,
    builder: (column) => column,
  );

  $$CredentialsTableAnnotationComposer get credentialId {
    final $$CredentialsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.credentialId,
      referencedTable: $db.credentials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialsTableAnnotationComposer(
            $db: $db,
            $table: $db.credentials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CredentialFieldsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CredentialFieldsTable,
          CredentialField,
          $$CredentialFieldsTableFilterComposer,
          $$CredentialFieldsTableOrderingComposer,
          $$CredentialFieldsTableAnnotationComposer,
          $$CredentialFieldsTableCreateCompanionBuilder,
          $$CredentialFieldsTableUpdateCompanionBuilder,
          (CredentialField, $$CredentialFieldsTableReferences),
          CredentialField,
          PrefetchHooks Function({bool credentialId})
        > {
  $$CredentialFieldsTableTableManager(
    _$AppDatabase db,
    $CredentialFieldsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CredentialFieldsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CredentialFieldsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CredentialFieldsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> credentialId = const Value.absent(),
                Value<String> fieldNameEnc = const Value.absent(),
                Value<String> fieldValueEnc = const Value.absent(),
                Value<String> fieldType = const Value.absent(),
                Value<int> displayOrder = const Value.absent(),
              }) => CredentialFieldsCompanion(
                id: id,
                credentialId: credentialId,
                fieldNameEnc: fieldNameEnc,
                fieldValueEnc: fieldValueEnc,
                fieldType: fieldType,
                displayOrder: displayOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int credentialId,
                required String fieldNameEnc,
                required String fieldValueEnc,
                required String fieldType,
                Value<int> displayOrder = const Value.absent(),
              }) => CredentialFieldsCompanion.insert(
                id: id,
                credentialId: credentialId,
                fieldNameEnc: fieldNameEnc,
                fieldValueEnc: fieldValueEnc,
                fieldType: fieldType,
                displayOrder: displayOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CredentialFieldsTable, CredentialField>(table),
                  $$CredentialFieldsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({credentialId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (credentialId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.credentialId,
                        referencedTable: $$CredentialFieldsTableReferences
                            ._credentialIdTable(db),
                        referencedColumn: $$CredentialFieldsTableReferences
                            ._credentialIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CredentialFieldsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CredentialFieldsTable,
      CredentialField,
      $$CredentialFieldsTableFilterComposer,
      $$CredentialFieldsTableOrderingComposer,
      $$CredentialFieldsTableAnnotationComposer,
      $$CredentialFieldsTableCreateCompanionBuilder,
      $$CredentialFieldsTableUpdateCompanionBuilder,
      (CredentialField, $$CredentialFieldsTableReferences),
      CredentialField,
      PrefetchHooks Function({bool credentialId})
    >;
typedef $$SecureNotesTableCreateCompanionBuilder =
    SecureNotesCompanion Function({
      Value<int> id,
      required String titleEnc,
      required String contentEnc,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$SecureNotesTableUpdateCompanionBuilder =
    SecureNotesCompanion Function({
      Value<int> id,
      Value<String> titleEnc,
      Value<String> contentEnc,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$SecureNotesTableFilterComposer
    extends Composer<_$AppDatabase, $SecureNotesTable> {
  $$SecureNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleEnc => $composableBuilder(
    column: $table.titleEnc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentEnc => $composableBuilder(
    column: $table.contentEnc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SecureNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $SecureNotesTable> {
  $$SecureNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleEnc => $composableBuilder(
    column: $table.titleEnc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentEnc => $composableBuilder(
    column: $table.contentEnc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SecureNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SecureNotesTable> {
  $$SecureNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titleEnc =>
      $composableBuilder(column: $table.titleEnc, builder: (column) => column);

  GeneratedColumn<String> get contentEnc => $composableBuilder(
    column: $table.contentEnc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SecureNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SecureNotesTable,
          SecureNote,
          $$SecureNotesTableFilterComposer,
          $$SecureNotesTableOrderingComposer,
          $$SecureNotesTableAnnotationComposer,
          $$SecureNotesTableCreateCompanionBuilder,
          $$SecureNotesTableUpdateCompanionBuilder,
          (
            SecureNote,
            BaseReferences<_$AppDatabase, $SecureNotesTable, SecureNote>,
          ),
          SecureNote,
          PrefetchHooks Function()
        > {
  $$SecureNotesTableTableManager(_$AppDatabase db, $SecureNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SecureNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SecureNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SecureNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> titleEnc = const Value.absent(),
                Value<String> contentEnc = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SecureNotesCompanion(
                id: id,
                titleEnc: titleEnc,
                contentEnc: contentEnc,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String titleEnc,
                required String contentEnc,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => SecureNotesCompanion.insert(
                id: id,
                titleEnc: titleEnc,
                contentEnc: contentEnc,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SecureNotesTable, SecureNote>(table),
                  BaseReferences<_$AppDatabase, $SecureNotesTable, SecureNote>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SecureNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SecureNotesTable,
      SecureNote,
      $$SecureNotesTableFilterComposer,
      $$SecureNotesTableOrderingComposer,
      $$SecureNotesTableAnnotationComposer,
      $$SecureNotesTableCreateCompanionBuilder,
      $$SecureNotesTableUpdateCompanionBuilder,
      (
        SecureNote,
        BaseReferences<_$AppDatabase, $SecureNotesTable, SecureNote>,
      ),
      SecureNote,
      PrefetchHooks Function()
    >;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  required String name,
  required DateTime createdAt,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<DateTime> createdAt,
});

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, Category> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $CredentialCategoriesTable,
    List<CredentialCategory>
  >
  _credentialCategoriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.credentialCategories,
        aliasName: 'categories__id__credential_categories__category_id',
      );

  $$CredentialCategoriesTableProcessedTableManager
  get credentialCategoriesRefs {
    final manager = $$CredentialCategoriesTableTableManager(
      $_db,
      $_db.credentialCategories,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _credentialCategoriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> credentialCategoriesRefs(
    Expression<bool> Function($$CredentialCategoriesTableFilterComposer f) f,
  ) {
    final $$CredentialCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.credentialCategories,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.credentialCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> credentialCategoriesRefs<T extends Object>(
    Expression<T> Function($$CredentialCategoriesTableAnnotationComposer a) f,
  ) {
    final $$CredentialCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.credentialCategories,
          getReferencedColumn: (t) => t.categoryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CredentialCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.credentialCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, $$CategoriesTableReferences),
          Category,
          PrefetchHooks Function({bool credentialCategoriesRefs})
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) => CategoriesCompanion(id: id, name: name, createdAt: createdAt),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime createdAt,
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, Category>(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({credentialCategoriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (credentialCategoriesRefs) db.credentialCategories,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (credentialCategoriesRefs)
                    await $_getPrefetchedDataByColumns<
                      Category,
                      $CategoriesTable,
                      CredentialCategory,
                      $CredentialCategoriesTable
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriesTableReferences
                          ._credentialCategoriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).credentialCategoriesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'category_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, $$CategoriesTableReferences),
      Category,
      PrefetchHooks Function({bool credentialCategoriesRefs})
    >;
typedef $$CredentialCategoriesTableCreateCompanionBuilder =
    CredentialCategoriesCompanion Function({
      required int credentialId,
      required int categoryId,
      Value<int> rowid,
    });
typedef $$CredentialCategoriesTableUpdateCompanionBuilder =
    CredentialCategoriesCompanion Function({
      Value<int> credentialId,
      Value<int> categoryId,
      Value<int> rowid,
    });

final class $$CredentialCategoriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CredentialCategoriesTable,
          CredentialCategory
        > {
  $$CredentialCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CredentialsTable _credentialIdTable(_$AppDatabase db) => db
      .credentials
      .createAlias('credential_categories__credential_id__credentials__id');

  $$CredentialsTableProcessedTableManager get credentialId {
    final $_column = $_itemColumn<int>('credential_id')!;

    final manager = $$CredentialsTableTableManager(
      $_db,
      $_db.credentials,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_credentialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) => db.categories
      .createAlias('credential_categories__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CredentialCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CredentialCategoriesTable> {
  $$CredentialCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$CredentialsTableFilterComposer get credentialId {
    final $$CredentialsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.credentialId,
      referencedTable: $db.credentials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialsTableFilterComposer(
            $db: $db,
            $table: $db.credentials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CredentialCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CredentialCategoriesTable> {
  $$CredentialCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$CredentialsTableOrderingComposer get credentialId {
    final $$CredentialsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.credentialId,
      referencedTable: $db.credentials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialsTableOrderingComposer(
            $db: $db,
            $table: $db.credentials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CredentialCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CredentialCategoriesTable> {
  $$CredentialCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$CredentialsTableAnnotationComposer get credentialId {
    final $$CredentialsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.credentialId,
      referencedTable: $db.credentials,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CredentialsTableAnnotationComposer(
            $db: $db,
            $table: $db.credentials,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CredentialCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CredentialCategoriesTable,
          CredentialCategory,
          $$CredentialCategoriesTableFilterComposer,
          $$CredentialCategoriesTableOrderingComposer,
          $$CredentialCategoriesTableAnnotationComposer,
          $$CredentialCategoriesTableCreateCompanionBuilder,
          $$CredentialCategoriesTableUpdateCompanionBuilder,
          (CredentialCategory, $$CredentialCategoriesTableReferences),
          CredentialCategory,
          PrefetchHooks Function({bool credentialId, bool categoryId})
        > {
  $$CredentialCategoriesTableTableManager(
    _$AppDatabase db,
    $CredentialCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CredentialCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CredentialCategoriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CredentialCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> credentialId = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CredentialCategoriesCompanion(
                credentialId: credentialId,
                categoryId: categoryId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int credentialId,
                required int categoryId,
                Value<int> rowid = const Value.absent(),
              }) => CredentialCategoriesCompanion.insert(
                credentialId: credentialId,
                categoryId: categoryId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CredentialCategoriesTable, CredentialCategory>(
                    table,
                  ),
                  $$CredentialCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({credentialId = false, categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (credentialId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.credentialId,
                        referencedTable: $$CredentialCategoriesTableReferences
                            ._credentialIdTable(db),
                        referencedColumn: $$CredentialCategoriesTableReferences
                            ._credentialIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (categoryId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.categoryId,
                        referencedTable: $$CredentialCategoriesTableReferences
                            ._categoryIdTable(db),
                        referencedColumn: $$CredentialCategoriesTableReferences
                            ._categoryIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CredentialCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CredentialCategoriesTable,
      CredentialCategory,
      $$CredentialCategoriesTableFilterComposer,
      $$CredentialCategoriesTableOrderingComposer,
      $$CredentialCategoriesTableAnnotationComposer,
      $$CredentialCategoriesTableCreateCompanionBuilder,
      $$CredentialCategoriesTableUpdateCompanionBuilder,
      (CredentialCategory, $$CredentialCategoriesTableReferences),
      CredentialCategory,
      PrefetchHooks Function({bool credentialId, bool categoryId})
    >;
typedef $$VaultSettingsTableCreateCompanionBuilder =
    VaultSettingsCompanion Function({
      required String key,
      required String value,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$VaultSettingsTableUpdateCompanionBuilder =
    VaultSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$VaultSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $VaultSettingsTable> {
  $$VaultSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VaultSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $VaultSettingsTable> {
  $$VaultSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VaultSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VaultSettingsTable> {
  $$VaultSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$VaultSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VaultSettingsTable,
          VaultSetting,
          $$VaultSettingsTableFilterComposer,
          $$VaultSettingsTableOrderingComposer,
          $$VaultSettingsTableAnnotationComposer,
          $$VaultSettingsTableCreateCompanionBuilder,
          $$VaultSettingsTableUpdateCompanionBuilder,
          (
            VaultSetting,
            BaseReferences<_$AppDatabase, $VaultSettingsTable, VaultSetting>,
          ),
          VaultSetting,
          PrefetchHooks Function()
        > {
  $$VaultSettingsTableTableManager(_$AppDatabase db, $VaultSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VaultSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VaultSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VaultSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VaultSettingsCompanion(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => VaultSettingsCompanion.insert(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VaultSettingsTable, VaultSetting>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VaultSettingsTable,
                    VaultSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VaultSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VaultSettingsTable,
      VaultSetting,
      $$VaultSettingsTableFilterComposer,
      $$VaultSettingsTableOrderingComposer,
      $$VaultSettingsTableAnnotationComposer,
      $$VaultSettingsTableCreateCompanionBuilder,
      $$VaultSettingsTableUpdateCompanionBuilder,
      (
        VaultSetting,
        BaseReferences<_$AppDatabase, $VaultSettingsTable, VaultSetting>,
      ),
      VaultSetting,
      PrefetchHooks Function()
    >;
typedef $$BackupHistoryTableCreateCompanionBuilder =
    BackupHistoryCompanion Function({
      Value<int> id,
      required DateTime createdAt,
      required String status,
      Value<int> sizeBytes,
      Value<String?> note,
    });
typedef $$BackupHistoryTableUpdateCompanionBuilder =
    BackupHistoryCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<String> status,
      Value<int> sizeBytes,
      Value<String?> note,
    });

class $$BackupHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $BackupHistoryTable> {
  $$BackupHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BackupHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $BackupHistoryTable> {
  $$BackupHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BackupHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $BackupHistoryTable> {
  $$BackupHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$BackupHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BackupHistoryTable,
          BackupHistoryData,
          $$BackupHistoryTableFilterComposer,
          $$BackupHistoryTableOrderingComposer,
          $$BackupHistoryTableAnnotationComposer,
          $$BackupHistoryTableCreateCompanionBuilder,
          $$BackupHistoryTableUpdateCompanionBuilder,
          (
            BackupHistoryData,
            BaseReferences<
              _$AppDatabase,
              $BackupHistoryTable,
              BackupHistoryData
            >,
          ),
          BackupHistoryData,
          PrefetchHooks Function()
        > {
  $$BackupHistoryTableTableManager(_$AppDatabase db, $BackupHistoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackupHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BackupHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => BackupHistoryCompanion(
                id: id,
                createdAt: createdAt,
                status: status,
                sizeBytes: sizeBytes,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime createdAt,
                required String status,
                Value<int> sizeBytes = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => BackupHistoryCompanion.insert(
                id: id,
                createdAt: createdAt,
                status: status,
                sizeBytes: sizeBytes,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BackupHistoryTable, BackupHistoryData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BackupHistoryTable,
                    BackupHistoryData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackupHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BackupHistoryTable,
      BackupHistoryData,
      $$BackupHistoryTableFilterComposer,
      $$BackupHistoryTableOrderingComposer,
      $$BackupHistoryTableAnnotationComposer,
      $$BackupHistoryTableCreateCompanionBuilder,
      $$BackupHistoryTableUpdateCompanionBuilder,
      (
        BackupHistoryData,
        BaseReferences<_$AppDatabase, $BackupHistoryTable, BackupHistoryData>,
      ),
      BackupHistoryData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ApplicationsTableTableManager get applications =>
      $$ApplicationsTableTableManager(_db, _db.applications);
  $$CredentialsTableTableManager get credentials =>
      $$CredentialsTableTableManager(_db, _db.credentials);
  $$CredentialFieldsTableTableManager get credentialFields =>
      $$CredentialFieldsTableTableManager(_db, _db.credentialFields);
  $$SecureNotesTableTableManager get secureNotes =>
      $$SecureNotesTableTableManager(_db, _db.secureNotes);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$CredentialCategoriesTableTableManager get credentialCategories =>
      $$CredentialCategoriesTableTableManager(_db, _db.credentialCategories);
  $$VaultSettingsTableTableManager get vaultSettings =>
      $$VaultSettingsTableTableManager(_db, _db.vaultSettings);
  $$BackupHistoryTableTableManager get backupHistory =>
      $$BackupHistoryTableTableManager(_db, _db.backupHistory);
}
