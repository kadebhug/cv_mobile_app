// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ResumesTable extends Resumes with TableInfo<$ResumesTable, Resume> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ResumesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateMeta = const VerificationMeta(
    'template',
  );
  @override
  late final GeneratedColumn<String> template = GeneratedColumn<String>(
    'template',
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
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    template,
    createdAt,
    updatedAt,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'resumes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Resume> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('template')) {
      context.handle(
        _templateMeta,
        template.isAcceptableOrUnknown(data['template']!, _templateMeta),
      );
    } else if (isInserting) {
      context.missing(_templateMeta);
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
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Resume map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Resume(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      template: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $ResumesTable createAlias(String alias) {
    return $ResumesTable(attachedDatabase, alias);
  }
}

class Resume extends DataClass implements Insertable<Resume> {
  final String id;
  final String title;
  final String template;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  const Resume({
    required this.id,
    required this.title,
    required this.template,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['template'] = Variable<String>(template);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  ResumesCompanion toCompanion(bool nullToAbsent) {
    return ResumesCompanion(
      id: Value(id),
      title: Value(title),
      template: Value(template),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isActive: Value(isActive),
    );
  }

  factory Resume.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Resume(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      template: serializer.fromJson<String>(json['template']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'template': serializer.toJson<String>(template),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Resume copyWith({
    String? id,
    String? title,
    String? template,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) => Resume(
    id: id ?? this.id,
    title: title ?? this.title,
    template: template ?? this.template,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isActive: isActive ?? this.isActive,
  );
  Resume copyWithCompanion(ResumesCompanion data) {
    return Resume(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      template: data.template.present ? data.template.value : this.template,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Resume(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('template: $template, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, template, createdAt, updatedAt, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Resume &&
          other.id == this.id &&
          other.title == this.title &&
          other.template == this.template &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isActive == this.isActive);
}

class ResumesCompanion extends UpdateCompanion<Resume> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> template;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isActive;
  final Value<int> rowid;
  const ResumesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.template = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ResumesCompanion.insert({
    required String id,
    required String title,
    required String template,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       template = Value(template),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Resume> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? template,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (template != null) 'template': template,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ResumesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? template,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isActive,
    Value<int>? rowid,
  }) {
    return ResumesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      template: template ?? this.template,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (template.present) {
      map['template'] = Variable<String>(template.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ResumesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('template: $template, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PersonalInfoTable extends PersonalInfo
    with TableInfo<$PersonalInfoTable, PersonalInfoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonalInfoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumeIdMeta = const VerificationMeta(
    'resumeId',
  );
  @override
  late final GeneratedColumn<String> resumeId = GeneratedColumn<String>(
    'resume_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES resumes (id)',
    ),
  );
  static const VerificationMeta _firstNameMeta = const VerificationMeta(
    'firstName',
  );
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastNameMeta = const VerificationMeta(
    'lastName',
  );
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
    'last_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _zipCodeMeta = const VerificationMeta(
    'zipCode',
  );
  @override
  late final GeneratedColumn<String> zipCode = GeneratedColumn<String>(
    'zip_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedinUrlMeta = const VerificationMeta(
    'linkedinUrl',
  );
  @override
  late final GeneratedColumn<String> linkedinUrl = GeneratedColumn<String>(
    'linkedin_url',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resumeId,
    firstName,
    lastName,
    email,
    phone,
    address,
    city,
    state,
    zipCode,
    country,
    summary,
    photoPath,
    linkedinUrl,
    websiteUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'personal_info';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersonalInfoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('resume_id')) {
      context.handle(
        _resumeIdMeta,
        resumeId.isAcceptableOrUnknown(data['resume_id']!, _resumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resumeIdMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    } else if (isInserting) {
      context.missing(_cityMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('zip_code')) {
      context.handle(
        _zipCodeMeta,
        zipCode.isAcceptableOrUnknown(data['zip_code']!, _zipCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_zipCodeMeta);
    }
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    } else if (isInserting) {
      context.missing(_countryMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('linkedin_url')) {
      context.handle(
        _linkedinUrlMeta,
        linkedinUrl.isAcceptableOrUnknown(
          data['linkedin_url']!,
          _linkedinUrlMeta,
        ),
      );
    }
    if (data.containsKey('website_url')) {
      context.handle(
        _websiteUrlMeta,
        websiteUrl.isAcceptableOrUnknown(data['website_url']!, _websiteUrlMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PersonalInfoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonalInfoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      zipCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zip_code'],
      )!,
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      linkedinUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linkedin_url'],
      ),
      websiteUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website_url'],
      ),
    );
  }

  @override
  $PersonalInfoTable createAlias(String alias) {
    return $PersonalInfoTable(attachedDatabase, alias);
  }
}

class PersonalInfoData extends DataClass
    implements Insertable<PersonalInfoData> {
  final String id;
  final String resumeId;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final String summary;
  final String? photoPath;
  final String? linkedinUrl;
  final String? websiteUrl;
  const PersonalInfoData({
    required this.id,
    required this.resumeId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.summary,
    this.photoPath,
    this.linkedinUrl,
    this.websiteUrl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['first_name'] = Variable<String>(firstName);
    map['last_name'] = Variable<String>(lastName);
    map['email'] = Variable<String>(email);
    map['phone'] = Variable<String>(phone);
    map['address'] = Variable<String>(address);
    map['city'] = Variable<String>(city);
    map['state'] = Variable<String>(state);
    map['zip_code'] = Variable<String>(zipCode);
    map['country'] = Variable<String>(country);
    map['summary'] = Variable<String>(summary);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || linkedinUrl != null) {
      map['linkedin_url'] = Variable<String>(linkedinUrl);
    }
    if (!nullToAbsent || websiteUrl != null) {
      map['website_url'] = Variable<String>(websiteUrl);
    }
    return map;
  }

  PersonalInfoCompanion toCompanion(bool nullToAbsent) {
    return PersonalInfoCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      firstName: Value(firstName),
      lastName: Value(lastName),
      email: Value(email),
      phone: Value(phone),
      address: Value(address),
      city: Value(city),
      state: Value(state),
      zipCode: Value(zipCode),
      country: Value(country),
      summary: Value(summary),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      linkedinUrl: linkedinUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedinUrl),
      websiteUrl: websiteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(websiteUrl),
    );
  }

  factory PersonalInfoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonalInfoData(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      firstName: serializer.fromJson<String>(json['firstName']),
      lastName: serializer.fromJson<String>(json['lastName']),
      email: serializer.fromJson<String>(json['email']),
      phone: serializer.fromJson<String>(json['phone']),
      address: serializer.fromJson<String>(json['address']),
      city: serializer.fromJson<String>(json['city']),
      state: serializer.fromJson<String>(json['state']),
      zipCode: serializer.fromJson<String>(json['zipCode']),
      country: serializer.fromJson<String>(json['country']),
      summary: serializer.fromJson<String>(json['summary']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      linkedinUrl: serializer.fromJson<String?>(json['linkedinUrl']),
      websiteUrl: serializer.fromJson<String?>(json['websiteUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'firstName': serializer.toJson<String>(firstName),
      'lastName': serializer.toJson<String>(lastName),
      'email': serializer.toJson<String>(email),
      'phone': serializer.toJson<String>(phone),
      'address': serializer.toJson<String>(address),
      'city': serializer.toJson<String>(city),
      'state': serializer.toJson<String>(state),
      'zipCode': serializer.toJson<String>(zipCode),
      'country': serializer.toJson<String>(country),
      'summary': serializer.toJson<String>(summary),
      'photoPath': serializer.toJson<String?>(photoPath),
      'linkedinUrl': serializer.toJson<String?>(linkedinUrl),
      'websiteUrl': serializer.toJson<String?>(websiteUrl),
    };
  }

  PersonalInfoData copyWith({
    String? id,
    String? resumeId,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    String? country,
    String? summary,
    Value<String?> photoPath = const Value.absent(),
    Value<String?> linkedinUrl = const Value.absent(),
    Value<String?> websiteUrl = const Value.absent(),
  }) => PersonalInfoData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    city: city ?? this.city,
    state: state ?? this.state,
    zipCode: zipCode ?? this.zipCode,
    country: country ?? this.country,
    summary: summary ?? this.summary,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    linkedinUrl: linkedinUrl.present ? linkedinUrl.value : this.linkedinUrl,
    websiteUrl: websiteUrl.present ? websiteUrl.value : this.websiteUrl,
  );
  PersonalInfoData copyWithCompanion(PersonalInfoCompanion data) {
    return PersonalInfoData(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      city: data.city.present ? data.city.value : this.city,
      state: data.state.present ? data.state.value : this.state,
      zipCode: data.zipCode.present ? data.zipCode.value : this.zipCode,
      country: data.country.present ? data.country.value : this.country,
      summary: data.summary.present ? data.summary.value : this.summary,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      linkedinUrl: data.linkedinUrl.present
          ? data.linkedinUrl.value
          : this.linkedinUrl,
      websiteUrl: data.websiteUrl.present
          ? data.websiteUrl.value
          : this.websiteUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonalInfoData(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('zipCode: $zipCode, ')
          ..write('country: $country, ')
          ..write('summary: $summary, ')
          ..write('photoPath: $photoPath, ')
          ..write('linkedinUrl: $linkedinUrl, ')
          ..write('websiteUrl: $websiteUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    resumeId,
    firstName,
    lastName,
    email,
    phone,
    address,
    city,
    state,
    zipCode,
    country,
    summary,
    photoPath,
    linkedinUrl,
    websiteUrl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonalInfoData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.city == this.city &&
          other.state == this.state &&
          other.zipCode == this.zipCode &&
          other.country == this.country &&
          other.summary == this.summary &&
          other.photoPath == this.photoPath &&
          other.linkedinUrl == this.linkedinUrl &&
          other.websiteUrl == this.websiteUrl);
}

class PersonalInfoCompanion extends UpdateCompanion<PersonalInfoData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> firstName;
  final Value<String> lastName;
  final Value<String> email;
  final Value<String> phone;
  final Value<String> address;
  final Value<String> city;
  final Value<String> state;
  final Value<String> zipCode;
  final Value<String> country;
  final Value<String> summary;
  final Value<String?> photoPath;
  final Value<String?> linkedinUrl;
  final Value<String?> websiteUrl;
  final Value<int> rowid;
  const PersonalInfoCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.city = const Value.absent(),
    this.state = const Value.absent(),
    this.zipCode = const Value.absent(),
    this.country = const Value.absent(),
    this.summary = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.linkedinUrl = const Value.absent(),
    this.websiteUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersonalInfoCompanion.insert({
    required String id,
    required String resumeId,
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String address,
    required String city,
    required String state,
    required String zipCode,
    required String country,
    required String summary,
    this.photoPath = const Value.absent(),
    this.linkedinUrl = const Value.absent(),
    this.websiteUrl = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       firstName = Value(firstName),
       lastName = Value(lastName),
       email = Value(email),
       phone = Value(phone),
       address = Value(address),
       city = Value(city),
       state = Value(state),
       zipCode = Value(zipCode),
       country = Value(country),
       summary = Value(summary);
  static Insertable<PersonalInfoData> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? city,
    Expression<String>? state,
    Expression<String>? zipCode,
    Expression<String>? country,
    Expression<String>? summary,
    Expression<String>? photoPath,
    Expression<String>? linkedinUrl,
    Expression<String>? websiteUrl,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      if (zipCode != null) 'zip_code': zipCode,
      if (country != null) 'country': country,
      if (summary != null) 'summary': summary,
      if (photoPath != null) 'photo_path': photoPath,
      if (linkedinUrl != null) 'linkedin_url': linkedinUrl,
      if (websiteUrl != null) 'website_url': websiteUrl,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersonalInfoCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? firstName,
    Value<String>? lastName,
    Value<String>? email,
    Value<String>? phone,
    Value<String>? address,
    Value<String>? city,
    Value<String>? state,
    Value<String>? zipCode,
    Value<String>? country,
    Value<String>? summary,
    Value<String?>? photoPath,
    Value<String?>? linkedinUrl,
    Value<String?>? websiteUrl,
    Value<int>? rowid,
  }) {
    return PersonalInfoCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      country: country ?? this.country,
      summary: summary ?? this.summary,
      photoPath: photoPath ?? this.photoPath,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (resumeId.present) {
      map['resume_id'] = Variable<String>(resumeId.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (zipCode.present) {
      map['zip_code'] = Variable<String>(zipCode.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (linkedinUrl.present) {
      map['linkedin_url'] = Variable<String>(linkedinUrl.value);
    }
    if (websiteUrl.present) {
      map['website_url'] = Variable<String>(websiteUrl.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonalInfoCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('state: $state, ')
          ..write('zipCode: $zipCode, ')
          ..write('country: $country, ')
          ..write('summary: $summary, ')
          ..write('photoPath: $photoPath, ')
          ..write('linkedinUrl: $linkedinUrl, ')
          ..write('websiteUrl: $websiteUrl, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExperienceTable extends Experience
    with TableInfo<$ExperienceTable, ExperienceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExperienceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumeIdMeta = const VerificationMeta(
    'resumeId',
  );
  @override
  late final GeneratedColumn<String> resumeId = GeneratedColumn<String>(
    'resume_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES resumes (id)',
    ),
  );
  static const VerificationMeta _companyNameMeta = const VerificationMeta(
    'companyName',
  );
  @override
  late final GeneratedColumn<String> companyName = GeneratedColumn<String>(
    'company_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jobTitleMeta = const VerificationMeta(
    'jobTitle',
  );
  @override
  late final GeneratedColumn<String> jobTitle = GeneratedColumn<String>(
    'job_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCurrentMeta = const VerificationMeta(
    'isCurrent',
  );
  @override
  late final GeneratedColumn<bool> isCurrent = GeneratedColumn<bool>(
    'is_current',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_current" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resumeId,
    companyName,
    jobTitle,
    location,
    startDate,
    endDate,
    isCurrent,
    description,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'experience';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExperienceData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('resume_id')) {
      context.handle(
        _resumeIdMeta,
        resumeId.isAcceptableOrUnknown(data['resume_id']!, _resumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resumeIdMeta);
    }
    if (data.containsKey('company_name')) {
      context.handle(
        _companyNameMeta,
        companyName.isAcceptableOrUnknown(
          data['company_name']!,
          _companyNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_companyNameMeta);
    }
    if (data.containsKey('job_title')) {
      context.handle(
        _jobTitleMeta,
        jobTitle.isAcceptableOrUnknown(data['job_title']!, _jobTitleMeta),
      );
    } else if (isInserting) {
      context.missing(_jobTitleMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('is_current')) {
      context.handle(
        _isCurrentMeta,
        isCurrent.isAcceptableOrUnknown(data['is_current']!, _isCurrentMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExperienceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExperienceData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      companyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_name'],
      )!,
      jobTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_title'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      isCurrent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_current'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $ExperienceTable createAlias(String alias) {
    return $ExperienceTable(attachedDatabase, alias);
  }
}

class ExperienceData extends DataClass implements Insertable<ExperienceData> {
  final String id;
  final String resumeId;
  final String companyName;
  final String jobTitle;
  final String location;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final String description;
  final int orderIndex;
  const ExperienceData({
    required this.id,
    required this.resumeId,
    required this.companyName,
    required this.jobTitle,
    required this.location,
    required this.startDate,
    this.endDate,
    required this.isCurrent,
    required this.description,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['company_name'] = Variable<String>(companyName);
    map['job_title'] = Variable<String>(jobTitle);
    map['location'] = Variable<String>(location);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['is_current'] = Variable<bool>(isCurrent);
    map['description'] = Variable<String>(description);
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  ExperienceCompanion toCompanion(bool nullToAbsent) {
    return ExperienceCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      companyName: Value(companyName),
      jobTitle: Value(jobTitle),
      location: Value(location),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      isCurrent: Value(isCurrent),
      description: Value(description),
      orderIndex: Value(orderIndex),
    );
  }

  factory ExperienceData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExperienceData(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      companyName: serializer.fromJson<String>(json['companyName']),
      jobTitle: serializer.fromJson<String>(json['jobTitle']),
      location: serializer.fromJson<String>(json['location']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      isCurrent: serializer.fromJson<bool>(json['isCurrent']),
      description: serializer.fromJson<String>(json['description']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'companyName': serializer.toJson<String>(companyName),
      'jobTitle': serializer.toJson<String>(jobTitle),
      'location': serializer.toJson<String>(location),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'isCurrent': serializer.toJson<bool>(isCurrent),
      'description': serializer.toJson<String>(description),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  ExperienceData copyWith({
    String? id,
    String? resumeId,
    String? companyName,
    String? jobTitle,
    String? location,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    bool? isCurrent,
    String? description,
    int? orderIndex,
  }) => ExperienceData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    companyName: companyName ?? this.companyName,
    jobTitle: jobTitle ?? this.jobTitle,
    location: location ?? this.location,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    isCurrent: isCurrent ?? this.isCurrent,
    description: description ?? this.description,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  ExperienceData copyWithCompanion(ExperienceCompanion data) {
    return ExperienceData(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      companyName: data.companyName.present
          ? data.companyName.value
          : this.companyName,
      jobTitle: data.jobTitle.present ? data.jobTitle.value : this.jobTitle,
      location: data.location.present ? data.location.value : this.location,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      isCurrent: data.isCurrent.present ? data.isCurrent.value : this.isCurrent,
      description: data.description.present
          ? data.description.value
          : this.description,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExperienceData(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('companyName: $companyName, ')
          ..write('jobTitle: $jobTitle, ')
          ..write('location: $location, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('description: $description, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    resumeId,
    companyName,
    jobTitle,
    location,
    startDate,
    endDate,
    isCurrent,
    description,
    orderIndex,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExperienceData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.companyName == this.companyName &&
          other.jobTitle == this.jobTitle &&
          other.location == this.location &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.isCurrent == this.isCurrent &&
          other.description == this.description &&
          other.orderIndex == this.orderIndex);
}

class ExperienceCompanion extends UpdateCompanion<ExperienceData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> companyName;
  final Value<String> jobTitle;
  final Value<String> location;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<bool> isCurrent;
  final Value<String> description;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const ExperienceCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.companyName = const Value.absent(),
    this.jobTitle = const Value.absent(),
    this.location = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.description = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExperienceCompanion.insert({
    required String id,
    required String resumeId,
    required String companyName,
    required String jobTitle,
    required String location,
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.isCurrent = const Value.absent(),
    required String description,
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       companyName = Value(companyName),
       jobTitle = Value(jobTitle),
       location = Value(location),
       startDate = Value(startDate),
       description = Value(description),
       orderIndex = Value(orderIndex);
  static Insertable<ExperienceData> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? companyName,
    Expression<String>? jobTitle,
    Expression<String>? location,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<bool>? isCurrent,
    Expression<String>? description,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (companyName != null) 'company_name': companyName,
      if (jobTitle != null) 'job_title': jobTitle,
      if (location != null) 'location': location,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (isCurrent != null) 'is_current': isCurrent,
      if (description != null) 'description': description,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExperienceCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? companyName,
    Value<String>? jobTitle,
    Value<String>? location,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<bool>? isCurrent,
    Value<String>? description,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return ExperienceCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      companyName: companyName ?? this.companyName,
      jobTitle: jobTitle ?? this.jobTitle,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      description: description ?? this.description,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (resumeId.present) {
      map['resume_id'] = Variable<String>(resumeId.value);
    }
    if (companyName.present) {
      map['company_name'] = Variable<String>(companyName.value);
    }
    if (jobTitle.present) {
      map['job_title'] = Variable<String>(jobTitle.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (isCurrent.present) {
      map['is_current'] = Variable<bool>(isCurrent.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExperienceCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('companyName: $companyName, ')
          ..write('jobTitle: $jobTitle, ')
          ..write('location: $location, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('description: $description, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EducationTable extends Education
    with TableInfo<$EducationTable, EducationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EducationTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumeIdMeta = const VerificationMeta(
    'resumeId',
  );
  @override
  late final GeneratedColumn<String> resumeId = GeneratedColumn<String>(
    'resume_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES resumes (id)',
    ),
  );
  static const VerificationMeta _schoolNameMeta = const VerificationMeta(
    'schoolName',
  );
  @override
  late final GeneratedColumn<String> schoolName = GeneratedColumn<String>(
    'school_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _degreeMeta = const VerificationMeta('degree');
  @override
  late final GeneratedColumn<String> degree = GeneratedColumn<String>(
    'degree',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fieldOfStudyMeta = const VerificationMeta(
    'fieldOfStudy',
  );
  @override
  late final GeneratedColumn<String> fieldOfStudy = GeneratedColumn<String>(
    'field_of_study',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCurrentMeta = const VerificationMeta(
    'isCurrent',
  );
  @override
  late final GeneratedColumn<bool> isCurrent = GeneratedColumn<bool>(
    'is_current',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_current" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _gpaMeta = const VerificationMeta('gpa');
  @override
  late final GeneratedColumn<double> gpa = GeneratedColumn<double>(
    'gpa',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _honorsMeta = const VerificationMeta('honors');
  @override
  late final GeneratedColumn<String> honors = GeneratedColumn<String>(
    'honors',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resumeId,
    schoolName,
    degree,
    fieldOfStudy,
    location,
    startDate,
    endDate,
    isCurrent,
    gpa,
    honors,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'education';
  @override
  VerificationContext validateIntegrity(
    Insertable<EducationData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('resume_id')) {
      context.handle(
        _resumeIdMeta,
        resumeId.isAcceptableOrUnknown(data['resume_id']!, _resumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resumeIdMeta);
    }
    if (data.containsKey('school_name')) {
      context.handle(
        _schoolNameMeta,
        schoolName.isAcceptableOrUnknown(data['school_name']!, _schoolNameMeta),
      );
    } else if (isInserting) {
      context.missing(_schoolNameMeta);
    }
    if (data.containsKey('degree')) {
      context.handle(
        _degreeMeta,
        degree.isAcceptableOrUnknown(data['degree']!, _degreeMeta),
      );
    } else if (isInserting) {
      context.missing(_degreeMeta);
    }
    if (data.containsKey('field_of_study')) {
      context.handle(
        _fieldOfStudyMeta,
        fieldOfStudy.isAcceptableOrUnknown(
          data['field_of_study']!,
          _fieldOfStudyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fieldOfStudyMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('is_current')) {
      context.handle(
        _isCurrentMeta,
        isCurrent.isAcceptableOrUnknown(data['is_current']!, _isCurrentMeta),
      );
    }
    if (data.containsKey('gpa')) {
      context.handle(
        _gpaMeta,
        gpa.isAcceptableOrUnknown(data['gpa']!, _gpaMeta),
      );
    }
    if (data.containsKey('honors')) {
      context.handle(
        _honorsMeta,
        honors.isAcceptableOrUnknown(data['honors']!, _honorsMeta),
      );
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EducationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EducationData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      schoolName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}school_name'],
      )!,
      degree: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}degree'],
      )!,
      fieldOfStudy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}field_of_study'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      isCurrent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_current'],
      )!,
      gpa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gpa'],
      ),
      honors: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}honors'],
      ),
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $EducationTable createAlias(String alias) {
    return $EducationTable(attachedDatabase, alias);
  }
}

class EducationData extends DataClass implements Insertable<EducationData> {
  final String id;
  final String resumeId;
  final String schoolName;
  final String degree;
  final String fieldOfStudy;
  final String location;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final double? gpa;
  final String? honors;
  final int orderIndex;
  const EducationData({
    required this.id,
    required this.resumeId,
    required this.schoolName,
    required this.degree,
    required this.fieldOfStudy,
    required this.location,
    required this.startDate,
    this.endDate,
    required this.isCurrent,
    this.gpa,
    this.honors,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['school_name'] = Variable<String>(schoolName);
    map['degree'] = Variable<String>(degree);
    map['field_of_study'] = Variable<String>(fieldOfStudy);
    map['location'] = Variable<String>(location);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['is_current'] = Variable<bool>(isCurrent);
    if (!nullToAbsent || gpa != null) {
      map['gpa'] = Variable<double>(gpa);
    }
    if (!nullToAbsent || honors != null) {
      map['honors'] = Variable<String>(honors);
    }
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  EducationCompanion toCompanion(bool nullToAbsent) {
    return EducationCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      schoolName: Value(schoolName),
      degree: Value(degree),
      fieldOfStudy: Value(fieldOfStudy),
      location: Value(location),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      isCurrent: Value(isCurrent),
      gpa: gpa == null && nullToAbsent ? const Value.absent() : Value(gpa),
      honors: honors == null && nullToAbsent
          ? const Value.absent()
          : Value(honors),
      orderIndex: Value(orderIndex),
    );
  }

  factory EducationData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EducationData(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      schoolName: serializer.fromJson<String>(json['schoolName']),
      degree: serializer.fromJson<String>(json['degree']),
      fieldOfStudy: serializer.fromJson<String>(json['fieldOfStudy']),
      location: serializer.fromJson<String>(json['location']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      isCurrent: serializer.fromJson<bool>(json['isCurrent']),
      gpa: serializer.fromJson<double?>(json['gpa']),
      honors: serializer.fromJson<String?>(json['honors']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'schoolName': serializer.toJson<String>(schoolName),
      'degree': serializer.toJson<String>(degree),
      'fieldOfStudy': serializer.toJson<String>(fieldOfStudy),
      'location': serializer.toJson<String>(location),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'isCurrent': serializer.toJson<bool>(isCurrent),
      'gpa': serializer.toJson<double?>(gpa),
      'honors': serializer.toJson<String?>(honors),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  EducationData copyWith({
    String? id,
    String? resumeId,
    String? schoolName,
    String? degree,
    String? fieldOfStudy,
    String? location,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    bool? isCurrent,
    Value<double?> gpa = const Value.absent(),
    Value<String?> honors = const Value.absent(),
    int? orderIndex,
  }) => EducationData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    schoolName: schoolName ?? this.schoolName,
    degree: degree ?? this.degree,
    fieldOfStudy: fieldOfStudy ?? this.fieldOfStudy,
    location: location ?? this.location,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    isCurrent: isCurrent ?? this.isCurrent,
    gpa: gpa.present ? gpa.value : this.gpa,
    honors: honors.present ? honors.value : this.honors,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  EducationData copyWithCompanion(EducationCompanion data) {
    return EducationData(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      schoolName: data.schoolName.present
          ? data.schoolName.value
          : this.schoolName,
      degree: data.degree.present ? data.degree.value : this.degree,
      fieldOfStudy: data.fieldOfStudy.present
          ? data.fieldOfStudy.value
          : this.fieldOfStudy,
      location: data.location.present ? data.location.value : this.location,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      isCurrent: data.isCurrent.present ? data.isCurrent.value : this.isCurrent,
      gpa: data.gpa.present ? data.gpa.value : this.gpa,
      honors: data.honors.present ? data.honors.value : this.honors,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EducationData(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('schoolName: $schoolName, ')
          ..write('degree: $degree, ')
          ..write('fieldOfStudy: $fieldOfStudy, ')
          ..write('location: $location, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('gpa: $gpa, ')
          ..write('honors: $honors, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    resumeId,
    schoolName,
    degree,
    fieldOfStudy,
    location,
    startDate,
    endDate,
    isCurrent,
    gpa,
    honors,
    orderIndex,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EducationData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.schoolName == this.schoolName &&
          other.degree == this.degree &&
          other.fieldOfStudy == this.fieldOfStudy &&
          other.location == this.location &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.isCurrent == this.isCurrent &&
          other.gpa == this.gpa &&
          other.honors == this.honors &&
          other.orderIndex == this.orderIndex);
}

class EducationCompanion extends UpdateCompanion<EducationData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> schoolName;
  final Value<String> degree;
  final Value<String> fieldOfStudy;
  final Value<String> location;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<bool> isCurrent;
  final Value<double?> gpa;
  final Value<String?> honors;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const EducationCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.schoolName = const Value.absent(),
    this.degree = const Value.absent(),
    this.fieldOfStudy = const Value.absent(),
    this.location = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.gpa = const Value.absent(),
    this.honors = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EducationCompanion.insert({
    required String id,
    required String resumeId,
    required String schoolName,
    required String degree,
    required String fieldOfStudy,
    required String location,
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.gpa = const Value.absent(),
    this.honors = const Value.absent(),
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       schoolName = Value(schoolName),
       degree = Value(degree),
       fieldOfStudy = Value(fieldOfStudy),
       location = Value(location),
       startDate = Value(startDate),
       orderIndex = Value(orderIndex);
  static Insertable<EducationData> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? schoolName,
    Expression<String>? degree,
    Expression<String>? fieldOfStudy,
    Expression<String>? location,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<bool>? isCurrent,
    Expression<double>? gpa,
    Expression<String>? honors,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (schoolName != null) 'school_name': schoolName,
      if (degree != null) 'degree': degree,
      if (fieldOfStudy != null) 'field_of_study': fieldOfStudy,
      if (location != null) 'location': location,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (isCurrent != null) 'is_current': isCurrent,
      if (gpa != null) 'gpa': gpa,
      if (honors != null) 'honors': honors,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EducationCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? schoolName,
    Value<String>? degree,
    Value<String>? fieldOfStudy,
    Value<String>? location,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<bool>? isCurrent,
    Value<double?>? gpa,
    Value<String?>? honors,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return EducationCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      schoolName: schoolName ?? this.schoolName,
      degree: degree ?? this.degree,
      fieldOfStudy: fieldOfStudy ?? this.fieldOfStudy,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      gpa: gpa ?? this.gpa,
      honors: honors ?? this.honors,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (resumeId.present) {
      map['resume_id'] = Variable<String>(resumeId.value);
    }
    if (schoolName.present) {
      map['school_name'] = Variable<String>(schoolName.value);
    }
    if (degree.present) {
      map['degree'] = Variable<String>(degree.value);
    }
    if (fieldOfStudy.present) {
      map['field_of_study'] = Variable<String>(fieldOfStudy.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (isCurrent.present) {
      map['is_current'] = Variable<bool>(isCurrent.value);
    }
    if (gpa.present) {
      map['gpa'] = Variable<double>(gpa.value);
    }
    if (honors.present) {
      map['honors'] = Variable<String>(honors.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EducationCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('schoolName: $schoolName, ')
          ..write('degree: $degree, ')
          ..write('fieldOfStudy: $fieldOfStudy, ')
          ..write('location: $location, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('gpa: $gpa, ')
          ..write('honors: $honors, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SkillsTable extends Skills with TableInfo<$SkillsTable, Skill> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SkillsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumeIdMeta = const VerificationMeta(
    'resumeId',
  );
  @override
  late final GeneratedColumn<String> resumeId = GeneratedColumn<String>(
    'resume_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES resumes (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proficiencyLevelMeta = const VerificationMeta(
    'proficiencyLevel',
  );
  @override
  late final GeneratedColumn<int> proficiencyLevel = GeneratedColumn<int>(
    'proficiency_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resumeId,
    name,
    category,
    proficiencyLevel,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'skills';
  @override
  VerificationContext validateIntegrity(
    Insertable<Skill> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('resume_id')) {
      context.handle(
        _resumeIdMeta,
        resumeId.isAcceptableOrUnknown(data['resume_id']!, _resumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resumeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('proficiency_level')) {
      context.handle(
        _proficiencyLevelMeta,
        proficiencyLevel.isAcceptableOrUnknown(
          data['proficiency_level']!,
          _proficiencyLevelMeta,
        ),
      );
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Skill map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Skill(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      proficiencyLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}proficiency_level'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $SkillsTable createAlias(String alias) {
    return $SkillsTable(attachedDatabase, alias);
  }
}

class Skill extends DataClass implements Insertable<Skill> {
  final String id;
  final String resumeId;
  final String name;
  final String category;
  final int proficiencyLevel;
  final int orderIndex;
  const Skill({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.category,
    required this.proficiencyLevel,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['proficiency_level'] = Variable<int>(proficiencyLevel);
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  SkillsCompanion toCompanion(bool nullToAbsent) {
    return SkillsCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      category: Value(category),
      proficiencyLevel: Value(proficiencyLevel),
      orderIndex: Value(orderIndex),
    );
  }

  factory Skill.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Skill(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      proficiencyLevel: serializer.fromJson<int>(json['proficiencyLevel']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'proficiencyLevel': serializer.toJson<int>(proficiencyLevel),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  Skill copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? category,
    int? proficiencyLevel,
    int? orderIndex,
  }) => Skill(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    category: category ?? this.category,
    proficiencyLevel: proficiencyLevel ?? this.proficiencyLevel,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  Skill copyWithCompanion(SkillsCompanion data) {
    return Skill(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      proficiencyLevel: data.proficiencyLevel.present
          ? data.proficiencyLevel.value
          : this.proficiencyLevel,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Skill(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('proficiencyLevel: $proficiencyLevel, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, resumeId, name, category, proficiencyLevel, orderIndex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Skill &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.category == this.category &&
          other.proficiencyLevel == this.proficiencyLevel &&
          other.orderIndex == this.orderIndex);
}

class SkillsCompanion extends UpdateCompanion<Skill> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> category;
  final Value<int> proficiencyLevel;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const SkillsCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.proficiencyLevel = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SkillsCompanion.insert({
    required String id,
    required String resumeId,
    required String name,
    required String category,
    this.proficiencyLevel = const Value.absent(),
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       name = Value(name),
       category = Value(category),
       orderIndex = Value(orderIndex);
  static Insertable<Skill> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? name,
    Expression<String>? category,
    Expression<int>? proficiencyLevel,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (proficiencyLevel != null) 'proficiency_level': proficiencyLevel,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SkillsCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? category,
    Value<int>? proficiencyLevel,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return SkillsCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      category: category ?? this.category,
      proficiencyLevel: proficiencyLevel ?? this.proficiencyLevel,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (resumeId.present) {
      map['resume_id'] = Variable<String>(resumeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (proficiencyLevel.present) {
      map['proficiency_level'] = Variable<int>(proficiencyLevel.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SkillsCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('proficiencyLevel: $proficiencyLevel, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectsTable extends Projects with TableInfo<$ProjectsTable, Project> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumeIdMeta = const VerificationMeta(
    'resumeId',
  );
  @override
  late final GeneratedColumn<String> resumeId = GeneratedColumn<String>(
    'resume_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES resumes (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _technologiesMeta = const VerificationMeta(
    'technologies',
  );
  @override
  late final GeneratedColumn<String> technologies = GeneratedColumn<String>(
    'technologies',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCurrentMeta = const VerificationMeta(
    'isCurrent',
  );
  @override
  late final GeneratedColumn<bool> isCurrent = GeneratedColumn<bool>(
    'is_current',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_current" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resumeId,
    name,
    description,
    technologies,
    url,
    startDate,
    endDate,
    isCurrent,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'projects';
  @override
  VerificationContext validateIntegrity(
    Insertable<Project> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('resume_id')) {
      context.handle(
        _resumeIdMeta,
        resumeId.isAcceptableOrUnknown(data['resume_id']!, _resumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resumeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('technologies')) {
      context.handle(
        _technologiesMeta,
        technologies.isAcceptableOrUnknown(
          data['technologies']!,
          _technologiesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_technologiesMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('is_current')) {
      context.handle(
        _isCurrentMeta,
        isCurrent.isAcceptableOrUnknown(data['is_current']!, _isCurrentMeta),
      );
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Project map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Project(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      technologies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}technologies'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      isCurrent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_current'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $ProjectsTable createAlias(String alias) {
    return $ProjectsTable(attachedDatabase, alias);
  }
}

class Project extends DataClass implements Insertable<Project> {
  final String id;
  final String resumeId;
  final String name;
  final String description;
  final String technologies;
  final String? url;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final int orderIndex;
  const Project({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.description,
    required this.technologies,
    this.url,
    required this.startDate,
    this.endDate,
    required this.isCurrent,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['technologies'] = Variable<String>(technologies);
    if (!nullToAbsent || url != null) {
      map['url'] = Variable<String>(url);
    }
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['is_current'] = Variable<bool>(isCurrent);
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  ProjectsCompanion toCompanion(bool nullToAbsent) {
    return ProjectsCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      description: Value(description),
      technologies: Value(technologies),
      url: url == null && nullToAbsent ? const Value.absent() : Value(url),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      isCurrent: Value(isCurrent),
      orderIndex: Value(orderIndex),
    );
  }

  factory Project.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Project(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      technologies: serializer.fromJson<String>(json['technologies']),
      url: serializer.fromJson<String?>(json['url']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      isCurrent: serializer.fromJson<bool>(json['isCurrent']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'technologies': serializer.toJson<String>(technologies),
      'url': serializer.toJson<String?>(url),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'isCurrent': serializer.toJson<bool>(isCurrent),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  Project copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? description,
    String? technologies,
    Value<String?> url = const Value.absent(),
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    bool? isCurrent,
    int? orderIndex,
  }) => Project(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    description: description ?? this.description,
    technologies: technologies ?? this.technologies,
    url: url.present ? url.value : this.url,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    isCurrent: isCurrent ?? this.isCurrent,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  Project copyWithCompanion(ProjectsCompanion data) {
    return Project(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      technologies: data.technologies.present
          ? data.technologies.value
          : this.technologies,
      url: data.url.present ? data.url.value : this.url,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      isCurrent: data.isCurrent.present ? data.isCurrent.value : this.isCurrent,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Project(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('technologies: $technologies, ')
          ..write('url: $url, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    resumeId,
    name,
    description,
    technologies,
    url,
    startDate,
    endDate,
    isCurrent,
    orderIndex,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Project &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.description == this.description &&
          other.technologies == this.technologies &&
          other.url == this.url &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.isCurrent == this.isCurrent &&
          other.orderIndex == this.orderIndex);
}

class ProjectsCompanion extends UpdateCompanion<Project> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> description;
  final Value<String> technologies;
  final Value<String?> url;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<bool> isCurrent;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const ProjectsCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.technologies = const Value.absent(),
    this.url = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectsCompanion.insert({
    required String id,
    required String resumeId,
    required String name,
    required String description,
    required String technologies,
    this.url = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.isCurrent = const Value.absent(),
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       name = Value(name),
       description = Value(description),
       technologies = Value(technologies),
       startDate = Value(startDate),
       orderIndex = Value(orderIndex);
  static Insertable<Project> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? technologies,
    Expression<String>? url,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<bool>? isCurrent,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (technologies != null) 'technologies': technologies,
      if (url != null) 'url': url,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (isCurrent != null) 'is_current': isCurrent,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectsCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? description,
    Value<String>? technologies,
    Value<String?>? url,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<bool>? isCurrent,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return ProjectsCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      description: description ?? this.description,
      technologies: technologies ?? this.technologies,
      url: url ?? this.url,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isCurrent: isCurrent ?? this.isCurrent,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (resumeId.present) {
      map['resume_id'] = Variable<String>(resumeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (technologies.present) {
      map['technologies'] = Variable<String>(technologies.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (isCurrent.present) {
      map['is_current'] = Variable<bool>(isCurrent.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectsCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('technologies: $technologies, ')
          ..write('url: $url, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CertificationsTable extends Certifications
    with TableInfo<$CertificationsTable, Certification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CertificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumeIdMeta = const VerificationMeta(
    'resumeId',
  );
  @override
  late final GeneratedColumn<String> resumeId = GeneratedColumn<String>(
    'resume_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES resumes (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _issuingOrganizationMeta =
      const VerificationMeta('issuingOrganization');
  @override
  late final GeneratedColumn<String> issuingOrganization =
      GeneratedColumn<String>(
        'issuing_organization',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _issueDateMeta = const VerificationMeta(
    'issueDate',
  );
  @override
  late final GeneratedColumn<DateTime> issueDate = GeneratedColumn<DateTime>(
    'issue_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiryDateMeta = const VerificationMeta(
    'expiryDate',
  );
  @override
  late final GeneratedColumn<DateTime> expiryDate = GeneratedColumn<DateTime>(
    'expiry_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _credentialIdMeta = const VerificationMeta(
    'credentialId',
  );
  @override
  late final GeneratedColumn<String> credentialId = GeneratedColumn<String>(
    'credential_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resumeId,
    name,
    issuingOrganization,
    issueDate,
    expiryDate,
    credentialId,
    url,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'certifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Certification> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('resume_id')) {
      context.handle(
        _resumeIdMeta,
        resumeId.isAcceptableOrUnknown(data['resume_id']!, _resumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resumeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('issuing_organization')) {
      context.handle(
        _issuingOrganizationMeta,
        issuingOrganization.isAcceptableOrUnknown(
          data['issuing_organization']!,
          _issuingOrganizationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_issuingOrganizationMeta);
    }
    if (data.containsKey('issue_date')) {
      context.handle(
        _issueDateMeta,
        issueDate.isAcceptableOrUnknown(data['issue_date']!, _issueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_issueDateMeta);
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
        _expiryDateMeta,
        expiryDate.isAcceptableOrUnknown(data['expiry_date']!, _expiryDateMeta),
      );
    }
    if (data.containsKey('credential_id')) {
      context.handle(
        _credentialIdMeta,
        credentialId.isAcceptableOrUnknown(
          data['credential_id']!,
          _credentialIdMeta,
        ),
      );
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Certification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Certification(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      issuingOrganization: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}issuing_organization'],
      )!,
      issueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}issue_date'],
      )!,
      expiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiry_date'],
      ),
      credentialId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}credential_id'],
      ),
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      ),
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $CertificationsTable createAlias(String alias) {
    return $CertificationsTable(attachedDatabase, alias);
  }
}

class Certification extends DataClass implements Insertable<Certification> {
  final String id;
  final String resumeId;
  final String name;
  final String issuingOrganization;
  final DateTime issueDate;
  final DateTime? expiryDate;
  final String? credentialId;
  final String? url;
  final int orderIndex;
  const Certification({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.issuingOrganization,
    required this.issueDate,
    this.expiryDate,
    this.credentialId,
    this.url,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['name'] = Variable<String>(name);
    map['issuing_organization'] = Variable<String>(issuingOrganization);
    map['issue_date'] = Variable<DateTime>(issueDate);
    if (!nullToAbsent || expiryDate != null) {
      map['expiry_date'] = Variable<DateTime>(expiryDate);
    }
    if (!nullToAbsent || credentialId != null) {
      map['credential_id'] = Variable<String>(credentialId);
    }
    if (!nullToAbsent || url != null) {
      map['url'] = Variable<String>(url);
    }
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  CertificationsCompanion toCompanion(bool nullToAbsent) {
    return CertificationsCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      issuingOrganization: Value(issuingOrganization),
      issueDate: Value(issueDate),
      expiryDate: expiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryDate),
      credentialId: credentialId == null && nullToAbsent
          ? const Value.absent()
          : Value(credentialId),
      url: url == null && nullToAbsent ? const Value.absent() : Value(url),
      orderIndex: Value(orderIndex),
    );
  }

  factory Certification.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Certification(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      name: serializer.fromJson<String>(json['name']),
      issuingOrganization: serializer.fromJson<String>(
        json['issuingOrganization'],
      ),
      issueDate: serializer.fromJson<DateTime>(json['issueDate']),
      expiryDate: serializer.fromJson<DateTime?>(json['expiryDate']),
      credentialId: serializer.fromJson<String?>(json['credentialId']),
      url: serializer.fromJson<String?>(json['url']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'name': serializer.toJson<String>(name),
      'issuingOrganization': serializer.toJson<String>(issuingOrganization),
      'issueDate': serializer.toJson<DateTime>(issueDate),
      'expiryDate': serializer.toJson<DateTime?>(expiryDate),
      'credentialId': serializer.toJson<String?>(credentialId),
      'url': serializer.toJson<String?>(url),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  Certification copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? issuingOrganization,
    DateTime? issueDate,
    Value<DateTime?> expiryDate = const Value.absent(),
    Value<String?> credentialId = const Value.absent(),
    Value<String?> url = const Value.absent(),
    int? orderIndex,
  }) => Certification(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    issuingOrganization: issuingOrganization ?? this.issuingOrganization,
    issueDate: issueDate ?? this.issueDate,
    expiryDate: expiryDate.present ? expiryDate.value : this.expiryDate,
    credentialId: credentialId.present ? credentialId.value : this.credentialId,
    url: url.present ? url.value : this.url,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  Certification copyWithCompanion(CertificationsCompanion data) {
    return Certification(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      name: data.name.present ? data.name.value : this.name,
      issuingOrganization: data.issuingOrganization.present
          ? data.issuingOrganization.value
          : this.issuingOrganization,
      issueDate: data.issueDate.present ? data.issueDate.value : this.issueDate,
      expiryDate: data.expiryDate.present
          ? data.expiryDate.value
          : this.expiryDate,
      credentialId: data.credentialId.present
          ? data.credentialId.value
          : this.credentialId,
      url: data.url.present ? data.url.value : this.url,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Certification(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('issuingOrganization: $issuingOrganization, ')
          ..write('issueDate: $issueDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('credentialId: $credentialId, ')
          ..write('url: $url, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    resumeId,
    name,
    issuingOrganization,
    issueDate,
    expiryDate,
    credentialId,
    url,
    orderIndex,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Certification &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.issuingOrganization == this.issuingOrganization &&
          other.issueDate == this.issueDate &&
          other.expiryDate == this.expiryDate &&
          other.credentialId == this.credentialId &&
          other.url == this.url &&
          other.orderIndex == this.orderIndex);
}

class CertificationsCompanion extends UpdateCompanion<Certification> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> issuingOrganization;
  final Value<DateTime> issueDate;
  final Value<DateTime?> expiryDate;
  final Value<String?> credentialId;
  final Value<String?> url;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const CertificationsCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.issuingOrganization = const Value.absent(),
    this.issueDate = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.credentialId = const Value.absent(),
    this.url = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CertificationsCompanion.insert({
    required String id,
    required String resumeId,
    required String name,
    required String issuingOrganization,
    required DateTime issueDate,
    this.expiryDate = const Value.absent(),
    this.credentialId = const Value.absent(),
    this.url = const Value.absent(),
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       name = Value(name),
       issuingOrganization = Value(issuingOrganization),
       issueDate = Value(issueDate),
       orderIndex = Value(orderIndex);
  static Insertable<Certification> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? name,
    Expression<String>? issuingOrganization,
    Expression<DateTime>? issueDate,
    Expression<DateTime>? expiryDate,
    Expression<String>? credentialId,
    Expression<String>? url,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (name != null) 'name': name,
      if (issuingOrganization != null)
        'issuing_organization': issuingOrganization,
      if (issueDate != null) 'issue_date': issueDate,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (credentialId != null) 'credential_id': credentialId,
      if (url != null) 'url': url,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CertificationsCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? issuingOrganization,
    Value<DateTime>? issueDate,
    Value<DateTime?>? expiryDate,
    Value<String?>? credentialId,
    Value<String?>? url,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return CertificationsCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      issuingOrganization: issuingOrganization ?? this.issuingOrganization,
      issueDate: issueDate ?? this.issueDate,
      expiryDate: expiryDate ?? this.expiryDate,
      credentialId: credentialId ?? this.credentialId,
      url: url ?? this.url,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (resumeId.present) {
      map['resume_id'] = Variable<String>(resumeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (issuingOrganization.present) {
      map['issuing_organization'] = Variable<String>(issuingOrganization.value);
    }
    if (issueDate.present) {
      map['issue_date'] = Variable<DateTime>(issueDate.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<DateTime>(expiryDate.value);
    }
    if (credentialId.present) {
      map['credential_id'] = Variable<String>(credentialId.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CertificationsCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('issuingOrganization: $issuingOrganization, ')
          ..write('issueDate: $issueDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('credentialId: $credentialId, ')
          ..write('url: $url, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LanguagesTable extends Languages
    with TableInfo<$LanguagesTable, Language> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LanguagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumeIdMeta = const VerificationMeta(
    'resumeId',
  );
  @override
  late final GeneratedColumn<String> resumeId = GeneratedColumn<String>(
    'resume_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES resumes (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proficiencyMeta = const VerificationMeta(
    'proficiency',
  );
  @override
  late final GeneratedColumn<String> proficiency = GeneratedColumn<String>(
    'proficiency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resumeId,
    name,
    proficiency,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'languages';
  @override
  VerificationContext validateIntegrity(
    Insertable<Language> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('resume_id')) {
      context.handle(
        _resumeIdMeta,
        resumeId.isAcceptableOrUnknown(data['resume_id']!, _resumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resumeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('proficiency')) {
      context.handle(
        _proficiencyMeta,
        proficiency.isAcceptableOrUnknown(
          data['proficiency']!,
          _proficiencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_proficiencyMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Language map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Language(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      proficiency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proficiency'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $LanguagesTable createAlias(String alias) {
    return $LanguagesTable(attachedDatabase, alias);
  }
}

class Language extends DataClass implements Insertable<Language> {
  final String id;
  final String resumeId;
  final String name;
  final String proficiency;
  final int orderIndex;
  const Language({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.proficiency,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['name'] = Variable<String>(name);
    map['proficiency'] = Variable<String>(proficiency);
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  LanguagesCompanion toCompanion(bool nullToAbsent) {
    return LanguagesCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      proficiency: Value(proficiency),
      orderIndex: Value(orderIndex),
    );
  }

  factory Language.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Language(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      name: serializer.fromJson<String>(json['name']),
      proficiency: serializer.fromJson<String>(json['proficiency']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'name': serializer.toJson<String>(name),
      'proficiency': serializer.toJson<String>(proficiency),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  Language copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? proficiency,
    int? orderIndex,
  }) => Language(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    proficiency: proficiency ?? this.proficiency,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  Language copyWithCompanion(LanguagesCompanion data) {
    return Language(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      name: data.name.present ? data.name.value : this.name,
      proficiency: data.proficiency.present
          ? data.proficiency.value
          : this.proficiency,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Language(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('proficiency: $proficiency, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, resumeId, name, proficiency, orderIndex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Language &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.proficiency == this.proficiency &&
          other.orderIndex == this.orderIndex);
}

class LanguagesCompanion extends UpdateCompanion<Language> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> proficiency;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const LanguagesCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.proficiency = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LanguagesCompanion.insert({
    required String id,
    required String resumeId,
    required String name,
    required String proficiency,
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       name = Value(name),
       proficiency = Value(proficiency),
       orderIndex = Value(orderIndex);
  static Insertable<Language> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? name,
    Expression<String>? proficiency,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (name != null) 'name': name,
      if (proficiency != null) 'proficiency': proficiency,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LanguagesCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? proficiency,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return LanguagesCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      proficiency: proficiency ?? this.proficiency,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (resumeId.present) {
      map['resume_id'] = Variable<String>(resumeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (proficiency.present) {
      map['proficiency'] = Variable<String>(proficiency.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LanguagesCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('proficiency: $proficiency, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HobbiesTable extends Hobbies with TableInfo<$HobbiesTable, Hobby> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HobbiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumeIdMeta = const VerificationMeta(
    'resumeId',
  );
  @override
  late final GeneratedColumn<String> resumeId = GeneratedColumn<String>(
    'resume_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES resumes (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resumeId,
    name,
    description,
    category,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hobbies';
  @override
  VerificationContext validateIntegrity(
    Insertable<Hobby> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('resume_id')) {
      context.handle(
        _resumeIdMeta,
        resumeId.isAcceptableOrUnknown(data['resume_id']!, _resumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resumeIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Hobby map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Hobby(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $HobbiesTable createAlias(String alias) {
    return $HobbiesTable(attachedDatabase, alias);
  }
}

class Hobby extends DataClass implements Insertable<Hobby> {
  final String id;
  final String resumeId;
  final String name;
  final String description;
  final String category;
  final int orderIndex;
  const Hobby({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.description,
    required this.category,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['category'] = Variable<String>(category);
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  HobbiesCompanion toCompanion(bool nullToAbsent) {
    return HobbiesCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      description: Value(description),
      category: Value(category),
      orderIndex: Value(orderIndex),
    );
  }

  factory Hobby.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Hobby(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(category),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  Hobby copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? description,
    String? category,
    int? orderIndex,
  }) => Hobby(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    description: description ?? this.description,
    category: category ?? this.category,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  Hobby copyWithCompanion(HobbiesCompanion data) {
    return Hobby(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Hobby(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, resumeId, name, description, category, orderIndex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Hobby &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.description == this.description &&
          other.category == this.category &&
          other.orderIndex == this.orderIndex);
}

class HobbiesCompanion extends UpdateCompanion<Hobby> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> description;
  final Value<String> category;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const HobbiesCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HobbiesCompanion.insert({
    required String id,
    required String resumeId,
    required String name,
    required String description,
    required String category,
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       name = Value(name),
       description = Value(description),
       category = Value(category),
       orderIndex = Value(orderIndex);
  static Insertable<Hobby> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? category,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HobbiesCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? description,
    Value<String>? category,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return HobbiesCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (resumeId.present) {
      map['resume_id'] = Variable<String>(resumeId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HobbiesCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomSectionsTable extends CustomSections
    with TableInfo<$CustomSectionsTable, CustomSection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomSectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resumeIdMeta = const VerificationMeta(
    'resumeId',
  );
  @override
  late final GeneratedColumn<String> resumeId = GeneratedColumn<String>(
    'resume_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES resumes (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderIndexMeta = const VerificationMeta(
    'orderIndex',
  );
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
    'order_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resumeId,
    title,
    content,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_sections';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomSection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('resume_id')) {
      context.handle(
        _resumeIdMeta,
        resumeId.isAcceptableOrUnknown(data['resume_id']!, _resumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resumeIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('order_index')) {
      context.handle(
        _orderIndexMeta,
        orderIndex.isAcceptableOrUnknown(data['order_index']!, _orderIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomSection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomSection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $CustomSectionsTable createAlias(String alias) {
    return $CustomSectionsTable(attachedDatabase, alias);
  }
}

class CustomSection extends DataClass implements Insertable<CustomSection> {
  final String id;
  final String resumeId;
  final String title;
  final String content;
  final int orderIndex;
  const CustomSection({
    required this.id,
    required this.resumeId,
    required this.title,
    required this.content,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['title'] = Variable<String>(title);
    map['content'] = Variable<String>(content);
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  CustomSectionsCompanion toCompanion(bool nullToAbsent) {
    return CustomSectionsCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      title: Value(title),
      content: Value(content),
      orderIndex: Value(orderIndex),
    );
  }

  factory CustomSection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomSection(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      title: serializer.fromJson<String>(json['title']),
      content: serializer.fromJson<String>(json['content']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'title': serializer.toJson<String>(title),
      'content': serializer.toJson<String>(content),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  CustomSection copyWith({
    String? id,
    String? resumeId,
    String? title,
    String? content,
    int? orderIndex,
  }) => CustomSection(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    title: title ?? this.title,
    content: content ?? this.content,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  CustomSection copyWithCompanion(CustomSectionsCompanion data) {
    return CustomSection(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomSection(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, resumeId, title, content, orderIndex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomSection &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.title == this.title &&
          other.content == this.content &&
          other.orderIndex == this.orderIndex);
}

class CustomSectionsCompanion extends UpdateCompanion<CustomSection> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> title;
  final Value<String> content;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const CustomSectionsCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomSectionsCompanion.insert({
    required String id,
    required String resumeId,
    required String title,
    required String content,
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       title = Value(title),
       content = Value(content),
       orderIndex = Value(orderIndex);
  static Insertable<CustomSection> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? title,
    Expression<String>? content,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomSectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? title,
    Value<String>? content,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return CustomSectionsCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      title: title ?? this.title,
      content: content ?? this.content,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (resumeId.present) {
      map['resume_id'] = Variable<String>(resumeId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomSectionsCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$ResumeDatabase extends GeneratedDatabase {
  _$ResumeDatabase(QueryExecutor e) : super(e);
  $ResumeDatabaseManager get managers => $ResumeDatabaseManager(this);
  late final $ResumesTable resumes = $ResumesTable(this);
  late final $PersonalInfoTable personalInfo = $PersonalInfoTable(this);
  late final $ExperienceTable experience = $ExperienceTable(this);
  late final $EducationTable education = $EducationTable(this);
  late final $SkillsTable skills = $SkillsTable(this);
  late final $ProjectsTable projects = $ProjectsTable(this);
  late final $CertificationsTable certifications = $CertificationsTable(this);
  late final $LanguagesTable languages = $LanguagesTable(this);
  late final $HobbiesTable hobbies = $HobbiesTable(this);
  late final $CustomSectionsTable customSections = $CustomSectionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    resumes,
    personalInfo,
    experience,
    education,
    skills,
    projects,
    certifications,
    languages,
    hobbies,
    customSections,
  ];
}

typedef $$ResumesTableCreateCompanionBuilder =
    ResumesCompanion Function({
      required String id,
      required String title,
      required String template,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isActive,
      Value<int> rowid,
    });
typedef $$ResumesTableUpdateCompanionBuilder =
    ResumesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> template,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isActive,
      Value<int> rowid,
    });

final class $$ResumesTableReferences
    extends BaseReferences<_$ResumeDatabase, $ResumesTable, Resume> {
  $$ResumesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PersonalInfoTable, List<PersonalInfoData>>
  _personalInfoRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.personalInfo,
    aliasName: $_aliasNameGenerator(db.resumes.id, db.personalInfo.resumeId),
  );

  $$PersonalInfoTableProcessedTableManager get personalInfoRefs {
    final manager = $$PersonalInfoTableTableManager(
      $_db,
      $_db.personalInfo,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_personalInfoRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExperienceTable, List<ExperienceData>>
  _experienceRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.experience,
    aliasName: $_aliasNameGenerator(db.resumes.id, db.experience.resumeId),
  );

  $$ExperienceTableProcessedTableManager get experienceRefs {
    final manager = $$ExperienceTableTableManager(
      $_db,
      $_db.experience,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_experienceRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EducationTable, List<EducationData>>
  _educationRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.education,
    aliasName: $_aliasNameGenerator(db.resumes.id, db.education.resumeId),
  );

  $$EducationTableProcessedTableManager get educationRefs {
    final manager = $$EducationTableTableManager(
      $_db,
      $_db.education,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_educationRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SkillsTable, List<Skill>> _skillsRefsTable(
    _$ResumeDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.skills,
    aliasName: $_aliasNameGenerator(db.resumes.id, db.skills.resumeId),
  );

  $$SkillsTableProcessedTableManager get skillsRefs {
    final manager = $$SkillsTableTableManager(
      $_db,
      $_db.skills,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_skillsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectsTable, List<Project>> _projectsRefsTable(
    _$ResumeDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.projects,
    aliasName: $_aliasNameGenerator(db.resumes.id, db.projects.resumeId),
  );

  $$ProjectsTableProcessedTableManager get projectsRefs {
    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CertificationsTable, List<Certification>>
  _certificationsRefsTable(_$ResumeDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.certifications,
        aliasName: $_aliasNameGenerator(
          db.resumes.id,
          db.certifications.resumeId,
        ),
      );

  $$CertificationsTableProcessedTableManager get certificationsRefs {
    final manager = $$CertificationsTableTableManager(
      $_db,
      $_db.certifications,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_certificationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LanguagesTable, List<Language>>
  _languagesRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.languages,
    aliasName: $_aliasNameGenerator(db.resumes.id, db.languages.resumeId),
  );

  $$LanguagesTableProcessedTableManager get languagesRefs {
    final manager = $$LanguagesTableTableManager(
      $_db,
      $_db.languages,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_languagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HobbiesTable, List<Hobby>> _hobbiesRefsTable(
    _$ResumeDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.hobbies,
    aliasName: $_aliasNameGenerator(db.resumes.id, db.hobbies.resumeId),
  );

  $$HobbiesTableProcessedTableManager get hobbiesRefs {
    final manager = $$HobbiesTableTableManager(
      $_db,
      $_db.hobbies,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_hobbiesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CustomSectionsTable, List<CustomSection>>
  _customSectionsRefsTable(_$ResumeDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customSections,
        aliasName: $_aliasNameGenerator(
          db.resumes.id,
          db.customSections.resumeId,
        ),
      );

  $$CustomSectionsTableProcessedTableManager get customSectionsRefs {
    final manager = $$CustomSectionsTableTableManager(
      $_db,
      $_db.customSections,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_customSectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ResumesTableFilterComposer
    extends Composer<_$ResumeDatabase, $ResumesTable> {
  $$ResumesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get template => $composableBuilder(
    column: $table.template,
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

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> personalInfoRefs(
    Expression<bool> Function($$PersonalInfoTableFilterComposer f) f,
  ) {
    final $$PersonalInfoTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalInfo,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonalInfoTableFilterComposer(
            $db: $db,
            $table: $db.personalInfo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> experienceRefs(
    Expression<bool> Function($$ExperienceTableFilterComposer f) f,
  ) {
    final $$ExperienceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.experience,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperienceTableFilterComposer(
            $db: $db,
            $table: $db.experience,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> educationRefs(
    Expression<bool> Function($$EducationTableFilterComposer f) f,
  ) {
    final $$EducationTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.education,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EducationTableFilterComposer(
            $db: $db,
            $table: $db.education,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> skillsRefs(
    Expression<bool> Function($$SkillsTableFilterComposer f) f,
  ) {
    final $$SkillsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skills,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillsTableFilterComposer(
            $db: $db,
            $table: $db.skills,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectsRefs(
    Expression<bool> Function($$ProjectsTableFilterComposer f) f,
  ) {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> certificationsRefs(
    Expression<bool> Function($$CertificationsTableFilterComposer f) f,
  ) {
    final $$CertificationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.certifications,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CertificationsTableFilterComposer(
            $db: $db,
            $table: $db.certifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> languagesRefs(
    Expression<bool> Function($$LanguagesTableFilterComposer f) f,
  ) {
    final $$LanguagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.languages,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguagesTableFilterComposer(
            $db: $db,
            $table: $db.languages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hobbiesRefs(
    Expression<bool> Function($$HobbiesTableFilterComposer f) f,
  ) {
    final $$HobbiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hobbies,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HobbiesTableFilterComposer(
            $db: $db,
            $table: $db.hobbies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customSectionsRefs(
    Expression<bool> Function($$CustomSectionsTableFilterComposer f) f,
  ) {
    final $$CustomSectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customSections,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomSectionsTableFilterComposer(
            $db: $db,
            $table: $db.customSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ResumesTableOrderingComposer
    extends Composer<_$ResumeDatabase, $ResumesTable> {
  $$ResumesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get template => $composableBuilder(
    column: $table.template,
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

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ResumesTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $ResumesTable> {
  $$ResumesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get template =>
      $composableBuilder(column: $table.template, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> personalInfoRefs<T extends Object>(
    Expression<T> Function($$PersonalInfoTableAnnotationComposer a) f,
  ) {
    final $$PersonalInfoTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.personalInfo,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonalInfoTableAnnotationComposer(
            $db: $db,
            $table: $db.personalInfo,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> experienceRefs<T extends Object>(
    Expression<T> Function($$ExperienceTableAnnotationComposer a) f,
  ) {
    final $$ExperienceTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.experience,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperienceTableAnnotationComposer(
            $db: $db,
            $table: $db.experience,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> educationRefs<T extends Object>(
    Expression<T> Function($$EducationTableAnnotationComposer a) f,
  ) {
    final $$EducationTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.education,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EducationTableAnnotationComposer(
            $db: $db,
            $table: $db.education,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> skillsRefs<T extends Object>(
    Expression<T> Function($$SkillsTableAnnotationComposer a) f,
  ) {
    final $$SkillsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skills,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillsTableAnnotationComposer(
            $db: $db,
            $table: $db.skills,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectsRefs<T extends Object>(
    Expression<T> Function($$ProjectsTableAnnotationComposer a) f,
  ) {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> certificationsRefs<T extends Object>(
    Expression<T> Function($$CertificationsTableAnnotationComposer a) f,
  ) {
    final $$CertificationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.certifications,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CertificationsTableAnnotationComposer(
            $db: $db,
            $table: $db.certifications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> languagesRefs<T extends Object>(
    Expression<T> Function($$LanguagesTableAnnotationComposer a) f,
  ) {
    final $$LanguagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.languages,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguagesTableAnnotationComposer(
            $db: $db,
            $table: $db.languages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hobbiesRefs<T extends Object>(
    Expression<T> Function($$HobbiesTableAnnotationComposer a) f,
  ) {
    final $$HobbiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hobbies,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HobbiesTableAnnotationComposer(
            $db: $db,
            $table: $db.hobbies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customSectionsRefs<T extends Object>(
    Expression<T> Function($$CustomSectionsTableAnnotationComposer a) f,
  ) {
    final $$CustomSectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customSections,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomSectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.customSections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ResumesTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $ResumesTable,
          Resume,
          $$ResumesTableFilterComposer,
          $$ResumesTableOrderingComposer,
          $$ResumesTableAnnotationComposer,
          $$ResumesTableCreateCompanionBuilder,
          $$ResumesTableUpdateCompanionBuilder,
          (Resume, $$ResumesTableReferences),
          Resume,
          PrefetchHooks Function({
            bool personalInfoRefs,
            bool experienceRefs,
            bool educationRefs,
            bool skillsRefs,
            bool projectsRefs,
            bool certificationsRefs,
            bool languagesRefs,
            bool hobbiesRefs,
            bool customSectionsRefs,
          })
        > {
  $$ResumesTableTableManager(_$ResumeDatabase db, $ResumesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ResumesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ResumesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ResumesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> template = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ResumesCompanion(
                id: id,
                title: title,
                template: template,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isActive: isActive,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String template,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ResumesCompanion.insert(
                id: id,
                title: title,
                template: template,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isActive: isActive,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ResumesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                personalInfoRefs = false,
                experienceRefs = false,
                educationRefs = false,
                skillsRefs = false,
                projectsRefs = false,
                certificationsRefs = false,
                languagesRefs = false,
                hobbiesRefs = false,
                customSectionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (personalInfoRefs) db.personalInfo,
                    if (experienceRefs) db.experience,
                    if (educationRefs) db.education,
                    if (skillsRefs) db.skills,
                    if (projectsRefs) db.projects,
                    if (certificationsRefs) db.certifications,
                    if (languagesRefs) db.languages,
                    if (hobbiesRefs) db.hobbies,
                    if (customSectionsRefs) db.customSections,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (personalInfoRefs)
                        await $_getPrefetchedData<
                          Resume,
                          $ResumesTable,
                          PersonalInfoData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumesTableReferences
                              ._personalInfoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumesTableReferences(
                                db,
                                table,
                                p0,
                              ).personalInfoRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (experienceRefs)
                        await $_getPrefetchedData<
                          Resume,
                          $ResumesTable,
                          ExperienceData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumesTableReferences
                              ._experienceRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumesTableReferences(
                                db,
                                table,
                                p0,
                              ).experienceRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (educationRefs)
                        await $_getPrefetchedData<
                          Resume,
                          $ResumesTable,
                          EducationData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumesTableReferences
                              ._educationRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumesTableReferences(
                                db,
                                table,
                                p0,
                              ).educationRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (skillsRefs)
                        await $_getPrefetchedData<Resume, $ResumesTable, Skill>(
                          currentTable: table,
                          referencedTable: $$ResumesTableReferences
                              ._skillsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumesTableReferences(
                                db,
                                table,
                                p0,
                              ).skillsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (projectsRefs)
                        await $_getPrefetchedData<
                          Resume,
                          $ResumesTable,
                          Project
                        >(
                          currentTable: table,
                          referencedTable: $$ResumesTableReferences
                              ._projectsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumesTableReferences(
                                db,
                                table,
                                p0,
                              ).projectsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (certificationsRefs)
                        await $_getPrefetchedData<
                          Resume,
                          $ResumesTable,
                          Certification
                        >(
                          currentTable: table,
                          referencedTable: $$ResumesTableReferences
                              ._certificationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumesTableReferences(
                                db,
                                table,
                                p0,
                              ).certificationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (languagesRefs)
                        await $_getPrefetchedData<
                          Resume,
                          $ResumesTable,
                          Language
                        >(
                          currentTable: table,
                          referencedTable: $$ResumesTableReferences
                              ._languagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumesTableReferences(
                                db,
                                table,
                                p0,
                              ).languagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hobbiesRefs)
                        await $_getPrefetchedData<Resume, $ResumesTable, Hobby>(
                          currentTable: table,
                          referencedTable: $$ResumesTableReferences
                              ._hobbiesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumesTableReferences(
                                db,
                                table,
                                p0,
                              ).hobbiesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (customSectionsRefs)
                        await $_getPrefetchedData<
                          Resume,
                          $ResumesTable,
                          CustomSection
                        >(
                          currentTable: table,
                          referencedTable: $$ResumesTableReferences
                              ._customSectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumesTableReferences(
                                db,
                                table,
                                p0,
                              ).customSectionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ResumesTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $ResumesTable,
      Resume,
      $$ResumesTableFilterComposer,
      $$ResumesTableOrderingComposer,
      $$ResumesTableAnnotationComposer,
      $$ResumesTableCreateCompanionBuilder,
      $$ResumesTableUpdateCompanionBuilder,
      (Resume, $$ResumesTableReferences),
      Resume,
      PrefetchHooks Function({
        bool personalInfoRefs,
        bool experienceRefs,
        bool educationRefs,
        bool skillsRefs,
        bool projectsRefs,
        bool certificationsRefs,
        bool languagesRefs,
        bool hobbiesRefs,
        bool customSectionsRefs,
      })
    >;
typedef $$PersonalInfoTableCreateCompanionBuilder =
    PersonalInfoCompanion Function({
      required String id,
      required String resumeId,
      required String firstName,
      required String lastName,
      required String email,
      required String phone,
      required String address,
      required String city,
      required String state,
      required String zipCode,
      required String country,
      required String summary,
      Value<String?> photoPath,
      Value<String?> linkedinUrl,
      Value<String?> websiteUrl,
      Value<int> rowid,
    });
typedef $$PersonalInfoTableUpdateCompanionBuilder =
    PersonalInfoCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> firstName,
      Value<String> lastName,
      Value<String> email,
      Value<String> phone,
      Value<String> address,
      Value<String> city,
      Value<String> state,
      Value<String> zipCode,
      Value<String> country,
      Value<String> summary,
      Value<String?> photoPath,
      Value<String?> linkedinUrl,
      Value<String?> websiteUrl,
      Value<int> rowid,
    });

final class $$PersonalInfoTableReferences
    extends
        BaseReferences<_$ResumeDatabase, $PersonalInfoTable, PersonalInfoData> {
  $$PersonalInfoTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumesTable _resumeIdTable(_$ResumeDatabase db) =>
      db.resumes.createAlias(
        $_aliasNameGenerator(db.personalInfo.resumeId, db.resumes.id),
      );

  $$ResumesTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumesTableTableManager(
      $_db,
      $_db.resumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PersonalInfoTableFilterComposer
    extends Composer<_$ResumeDatabase, $PersonalInfoTable> {
  $$PersonalInfoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zipCode => $composableBuilder(
    column: $table.zipCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedinUrl => $composableBuilder(
    column: $table.linkedinUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumesTableFilterComposer get resumeId {
    final $$ResumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableFilterComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PersonalInfoTableOrderingComposer
    extends Composer<_$ResumeDatabase, $PersonalInfoTable> {
  $$PersonalInfoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zipCode => $composableBuilder(
    column: $table.zipCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedinUrl => $composableBuilder(
    column: $table.linkedinUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumesTableOrderingComposer get resumeId {
    final $$ResumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableOrderingComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PersonalInfoTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $PersonalInfoTable> {
  $$PersonalInfoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get zipCode =>
      $composableBuilder(column: $table.zipCode, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get linkedinUrl => $composableBuilder(
    column: $table.linkedinUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => column,
  );

  $$ResumesTableAnnotationComposer get resumeId {
    final $$ResumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableAnnotationComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PersonalInfoTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $PersonalInfoTable,
          PersonalInfoData,
          $$PersonalInfoTableFilterComposer,
          $$PersonalInfoTableOrderingComposer,
          $$PersonalInfoTableAnnotationComposer,
          $$PersonalInfoTableCreateCompanionBuilder,
          $$PersonalInfoTableUpdateCompanionBuilder,
          (PersonalInfoData, $$PersonalInfoTableReferences),
          PersonalInfoData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$PersonalInfoTableTableManager(_$ResumeDatabase db, $PersonalInfoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PersonalInfoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PersonalInfoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PersonalInfoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> zipCode = const Value.absent(),
                Value<String> country = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> linkedinUrl = const Value.absent(),
                Value<String?> websiteUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonalInfoCompanion(
                id: id,
                resumeId: resumeId,
                firstName: firstName,
                lastName: lastName,
                email: email,
                phone: phone,
                address: address,
                city: city,
                state: state,
                zipCode: zipCode,
                country: country,
                summary: summary,
                photoPath: photoPath,
                linkedinUrl: linkedinUrl,
                websiteUrl: websiteUrl,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String firstName,
                required String lastName,
                required String email,
                required String phone,
                required String address,
                required String city,
                required String state,
                required String zipCode,
                required String country,
                required String summary,
                Value<String?> photoPath = const Value.absent(),
                Value<String?> linkedinUrl = const Value.absent(),
                Value<String?> websiteUrl = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonalInfoCompanion.insert(
                id: id,
                resumeId: resumeId,
                firstName: firstName,
                lastName: lastName,
                email: email,
                phone: phone,
                address: address,
                city: city,
                state: state,
                zipCode: zipCode,
                country: country,
                summary: summary,
                photoPath: photoPath,
                linkedinUrl: linkedinUrl,
                websiteUrl: websiteUrl,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PersonalInfoTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resumeId = false}) {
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
                    if (resumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resumeId,
                                referencedTable: $$PersonalInfoTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$PersonalInfoTableReferences
                                    ._resumeIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$PersonalInfoTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $PersonalInfoTable,
      PersonalInfoData,
      $$PersonalInfoTableFilterComposer,
      $$PersonalInfoTableOrderingComposer,
      $$PersonalInfoTableAnnotationComposer,
      $$PersonalInfoTableCreateCompanionBuilder,
      $$PersonalInfoTableUpdateCompanionBuilder,
      (PersonalInfoData, $$PersonalInfoTableReferences),
      PersonalInfoData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$ExperienceTableCreateCompanionBuilder =
    ExperienceCompanion Function({
      required String id,
      required String resumeId,
      required String companyName,
      required String jobTitle,
      required String location,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<bool> isCurrent,
      required String description,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$ExperienceTableUpdateCompanionBuilder =
    ExperienceCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> companyName,
      Value<String> jobTitle,
      Value<String> location,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<bool> isCurrent,
      Value<String> description,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$ExperienceTableReferences
    extends BaseReferences<_$ResumeDatabase, $ExperienceTable, ExperienceData> {
  $$ExperienceTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumesTable _resumeIdTable(_$ResumeDatabase db) => db.resumes
      .createAlias($_aliasNameGenerator(db.experience.resumeId, db.resumes.id));

  $$ResumesTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumesTableTableManager(
      $_db,
      $_db.resumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExperienceTableFilterComposer
    extends Composer<_$ResumeDatabase, $ExperienceTable> {
  $$ExperienceTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jobTitle => $composableBuilder(
    column: $table.jobTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumesTableFilterComposer get resumeId {
    final $$ResumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableFilterComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperienceTableOrderingComposer
    extends Composer<_$ResumeDatabase, $ExperienceTable> {
  $$ExperienceTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jobTitle => $composableBuilder(
    column: $table.jobTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumesTableOrderingComposer get resumeId {
    final $$ResumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableOrderingComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperienceTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $ExperienceTable> {
  $$ExperienceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get jobTitle =>
      $composableBuilder(column: $table.jobTitle, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get isCurrent =>
      $composableBuilder(column: $table.isCurrent, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumesTableAnnotationComposer get resumeId {
    final $$ResumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableAnnotationComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperienceTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $ExperienceTable,
          ExperienceData,
          $$ExperienceTableFilterComposer,
          $$ExperienceTableOrderingComposer,
          $$ExperienceTableAnnotationComposer,
          $$ExperienceTableCreateCompanionBuilder,
          $$ExperienceTableUpdateCompanionBuilder,
          (ExperienceData, $$ExperienceTableReferences),
          ExperienceData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$ExperienceTableTableManager(_$ResumeDatabase db, $ExperienceTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExperienceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExperienceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExperienceTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> companyName = const Value.absent(),
                Value<String> jobTitle = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExperienceCompanion(
                id: id,
                resumeId: resumeId,
                companyName: companyName,
                jobTitle: jobTitle,
                location: location,
                startDate: startDate,
                endDate: endDate,
                isCurrent: isCurrent,
                description: description,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String companyName,
                required String jobTitle,
                required String location,
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                required String description,
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => ExperienceCompanion.insert(
                id: id,
                resumeId: resumeId,
                companyName: companyName,
                jobTitle: jobTitle,
                location: location,
                startDate: startDate,
                endDate: endDate,
                isCurrent: isCurrent,
                description: description,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExperienceTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resumeId = false}) {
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
                    if (resumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resumeId,
                                referencedTable: $$ExperienceTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$ExperienceTableReferences
                                    ._resumeIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$ExperienceTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $ExperienceTable,
      ExperienceData,
      $$ExperienceTableFilterComposer,
      $$ExperienceTableOrderingComposer,
      $$ExperienceTableAnnotationComposer,
      $$ExperienceTableCreateCompanionBuilder,
      $$ExperienceTableUpdateCompanionBuilder,
      (ExperienceData, $$ExperienceTableReferences),
      ExperienceData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$EducationTableCreateCompanionBuilder =
    EducationCompanion Function({
      required String id,
      required String resumeId,
      required String schoolName,
      required String degree,
      required String fieldOfStudy,
      required String location,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<bool> isCurrent,
      Value<double?> gpa,
      Value<String?> honors,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$EducationTableUpdateCompanionBuilder =
    EducationCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> schoolName,
      Value<String> degree,
      Value<String> fieldOfStudy,
      Value<String> location,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<bool> isCurrent,
      Value<double?> gpa,
      Value<String?> honors,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$EducationTableReferences
    extends BaseReferences<_$ResumeDatabase, $EducationTable, EducationData> {
  $$EducationTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumesTable _resumeIdTable(_$ResumeDatabase db) => db.resumes
      .createAlias($_aliasNameGenerator(db.education.resumeId, db.resumes.id));

  $$ResumesTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumesTableTableManager(
      $_db,
      $_db.resumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EducationTableFilterComposer
    extends Composer<_$ResumeDatabase, $EducationTable> {
  $$EducationTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get schoolName => $composableBuilder(
    column: $table.schoolName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get degree => $composableBuilder(
    column: $table.degree,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fieldOfStudy => $composableBuilder(
    column: $table.fieldOfStudy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gpa => $composableBuilder(
    column: $table.gpa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get honors => $composableBuilder(
    column: $table.honors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumesTableFilterComposer get resumeId {
    final $$ResumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableFilterComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EducationTableOrderingComposer
    extends Composer<_$ResumeDatabase, $EducationTable> {
  $$EducationTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get schoolName => $composableBuilder(
    column: $table.schoolName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get degree => $composableBuilder(
    column: $table.degree,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fieldOfStudy => $composableBuilder(
    column: $table.fieldOfStudy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gpa => $composableBuilder(
    column: $table.gpa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get honors => $composableBuilder(
    column: $table.honors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumesTableOrderingComposer get resumeId {
    final $$ResumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableOrderingComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EducationTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $EducationTable> {
  $$EducationTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get schoolName => $composableBuilder(
    column: $table.schoolName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get degree =>
      $composableBuilder(column: $table.degree, builder: (column) => column);

  GeneratedColumn<String> get fieldOfStudy => $composableBuilder(
    column: $table.fieldOfStudy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get isCurrent =>
      $composableBuilder(column: $table.isCurrent, builder: (column) => column);

  GeneratedColumn<double> get gpa =>
      $composableBuilder(column: $table.gpa, builder: (column) => column);

  GeneratedColumn<String> get honors =>
      $composableBuilder(column: $table.honors, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumesTableAnnotationComposer get resumeId {
    final $$ResumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableAnnotationComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EducationTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $EducationTable,
          EducationData,
          $$EducationTableFilterComposer,
          $$EducationTableOrderingComposer,
          $$EducationTableAnnotationComposer,
          $$EducationTableCreateCompanionBuilder,
          $$EducationTableUpdateCompanionBuilder,
          (EducationData, $$EducationTableReferences),
          EducationData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$EducationTableTableManager(_$ResumeDatabase db, $EducationTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EducationTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EducationTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EducationTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> schoolName = const Value.absent(),
                Value<String> degree = const Value.absent(),
                Value<String> fieldOfStudy = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                Value<double?> gpa = const Value.absent(),
                Value<String?> honors = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EducationCompanion(
                id: id,
                resumeId: resumeId,
                schoolName: schoolName,
                degree: degree,
                fieldOfStudy: fieldOfStudy,
                location: location,
                startDate: startDate,
                endDate: endDate,
                isCurrent: isCurrent,
                gpa: gpa,
                honors: honors,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String schoolName,
                required String degree,
                required String fieldOfStudy,
                required String location,
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                Value<double?> gpa = const Value.absent(),
                Value<String?> honors = const Value.absent(),
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => EducationCompanion.insert(
                id: id,
                resumeId: resumeId,
                schoolName: schoolName,
                degree: degree,
                fieldOfStudy: fieldOfStudy,
                location: location,
                startDate: startDate,
                endDate: endDate,
                isCurrent: isCurrent,
                gpa: gpa,
                honors: honors,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$EducationTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resumeId = false}) {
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
                    if (resumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resumeId,
                                referencedTable: $$EducationTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$EducationTableReferences
                                    ._resumeIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$EducationTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $EducationTable,
      EducationData,
      $$EducationTableFilterComposer,
      $$EducationTableOrderingComposer,
      $$EducationTableAnnotationComposer,
      $$EducationTableCreateCompanionBuilder,
      $$EducationTableUpdateCompanionBuilder,
      (EducationData, $$EducationTableReferences),
      EducationData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$SkillsTableCreateCompanionBuilder =
    SkillsCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String category,
      Value<int> proficiencyLevel,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$SkillsTableUpdateCompanionBuilder =
    SkillsCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> category,
      Value<int> proficiencyLevel,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$SkillsTableReferences
    extends BaseReferences<_$ResumeDatabase, $SkillsTable, Skill> {
  $$SkillsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumesTable _resumeIdTable(_$ResumeDatabase db) => db.resumes
      .createAlias($_aliasNameGenerator(db.skills.resumeId, db.resumes.id));

  $$ResumesTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumesTableTableManager(
      $_db,
      $_db.resumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SkillsTableFilterComposer
    extends Composer<_$ResumeDatabase, $SkillsTable> {
  $$SkillsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proficiencyLevel => $composableBuilder(
    column: $table.proficiencyLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumesTableFilterComposer get resumeId {
    final $$ResumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableFilterComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillsTableOrderingComposer
    extends Composer<_$ResumeDatabase, $SkillsTable> {
  $$SkillsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proficiencyLevel => $composableBuilder(
    column: $table.proficiencyLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumesTableOrderingComposer get resumeId {
    final $$ResumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableOrderingComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillsTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $SkillsTable> {
  $$SkillsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get proficiencyLevel => $composableBuilder(
    column: $table.proficiencyLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumesTableAnnotationComposer get resumeId {
    final $$ResumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableAnnotationComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillsTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $SkillsTable,
          Skill,
          $$SkillsTableFilterComposer,
          $$SkillsTableOrderingComposer,
          $$SkillsTableAnnotationComposer,
          $$SkillsTableCreateCompanionBuilder,
          $$SkillsTableUpdateCompanionBuilder,
          (Skill, $$SkillsTableReferences),
          Skill,
          PrefetchHooks Function({bool resumeId})
        > {
  $$SkillsTableTableManager(_$ResumeDatabase db, $SkillsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SkillsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SkillsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SkillsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> proficiencyLevel = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkillsCompanion(
                id: id,
                resumeId: resumeId,
                name: name,
                category: category,
                proficiencyLevel: proficiencyLevel,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String name,
                required String category,
                Value<int> proficiencyLevel = const Value.absent(),
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => SkillsCompanion.insert(
                id: id,
                resumeId: resumeId,
                name: name,
                category: category,
                proficiencyLevel: proficiencyLevel,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$SkillsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({resumeId = false}) {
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
                    if (resumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resumeId,
                                referencedTable: $$SkillsTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$SkillsTableReferences
                                    ._resumeIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$SkillsTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $SkillsTable,
      Skill,
      $$SkillsTableFilterComposer,
      $$SkillsTableOrderingComposer,
      $$SkillsTableAnnotationComposer,
      $$SkillsTableCreateCompanionBuilder,
      $$SkillsTableUpdateCompanionBuilder,
      (Skill, $$SkillsTableReferences),
      Skill,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$ProjectsTableCreateCompanionBuilder =
    ProjectsCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String description,
      required String technologies,
      Value<String?> url,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<bool> isCurrent,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$ProjectsTableUpdateCompanionBuilder =
    ProjectsCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> description,
      Value<String> technologies,
      Value<String?> url,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<bool> isCurrent,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$ProjectsTableReferences
    extends BaseReferences<_$ResumeDatabase, $ProjectsTable, Project> {
  $$ProjectsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumesTable _resumeIdTable(_$ResumeDatabase db) => db.resumes
      .createAlias($_aliasNameGenerator(db.projects.resumeId, db.resumes.id));

  $$ResumesTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumesTableTableManager(
      $_db,
      $_db.resumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectsTableFilterComposer
    extends Composer<_$ResumeDatabase, $ProjectsTable> {
  $$ProjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get technologies => $composableBuilder(
    column: $table.technologies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumesTableFilterComposer get resumeId {
    final $$ResumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableFilterComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectsTableOrderingComposer
    extends Composer<_$ResumeDatabase, $ProjectsTable> {
  $$ProjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get technologies => $composableBuilder(
    column: $table.technologies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCurrent => $composableBuilder(
    column: $table.isCurrent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumesTableOrderingComposer get resumeId {
    final $$ResumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableOrderingComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectsTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $ProjectsTable> {
  $$ProjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get technologies => $composableBuilder(
    column: $table.technologies,
    builder: (column) => column,
  );

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get isCurrent =>
      $composableBuilder(column: $table.isCurrent, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumesTableAnnotationComposer get resumeId {
    final $$ResumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableAnnotationComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectsTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $ProjectsTable,
          Project,
          $$ProjectsTableFilterComposer,
          $$ProjectsTableOrderingComposer,
          $$ProjectsTableAnnotationComposer,
          $$ProjectsTableCreateCompanionBuilder,
          $$ProjectsTableUpdateCompanionBuilder,
          (Project, $$ProjectsTableReferences),
          Project,
          PrefetchHooks Function({bool resumeId})
        > {
  $$ProjectsTableTableManager(_$ResumeDatabase db, $ProjectsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> technologies = const Value.absent(),
                Value<String?> url = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion(
                id: id,
                resumeId: resumeId,
                name: name,
                description: description,
                technologies: technologies,
                url: url,
                startDate: startDate,
                endDate: endDate,
                isCurrent: isCurrent,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String name,
                required String description,
                required String technologies,
                Value<String?> url = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isCurrent = const Value.absent(),
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion.insert(
                id: id,
                resumeId: resumeId,
                name: name,
                description: description,
                technologies: technologies,
                url: url,
                startDate: startDate,
                endDate: endDate,
                isCurrent: isCurrent,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resumeId = false}) {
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
                    if (resumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resumeId,
                                referencedTable: $$ProjectsTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$ProjectsTableReferences
                                    ._resumeIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$ProjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $ProjectsTable,
      Project,
      $$ProjectsTableFilterComposer,
      $$ProjectsTableOrderingComposer,
      $$ProjectsTableAnnotationComposer,
      $$ProjectsTableCreateCompanionBuilder,
      $$ProjectsTableUpdateCompanionBuilder,
      (Project, $$ProjectsTableReferences),
      Project,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$CertificationsTableCreateCompanionBuilder =
    CertificationsCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String issuingOrganization,
      required DateTime issueDate,
      Value<DateTime?> expiryDate,
      Value<String?> credentialId,
      Value<String?> url,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$CertificationsTableUpdateCompanionBuilder =
    CertificationsCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> issuingOrganization,
      Value<DateTime> issueDate,
      Value<DateTime?> expiryDate,
      Value<String?> credentialId,
      Value<String?> url,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$CertificationsTableReferences
    extends
        BaseReferences<_$ResumeDatabase, $CertificationsTable, Certification> {
  $$CertificationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ResumesTable _resumeIdTable(_$ResumeDatabase db) =>
      db.resumes.createAlias(
        $_aliasNameGenerator(db.certifications.resumeId, db.resumes.id),
      );

  $$ResumesTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumesTableTableManager(
      $_db,
      $_db.resumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CertificationsTableFilterComposer
    extends Composer<_$ResumeDatabase, $CertificationsTable> {
  $$CertificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get issuingOrganization => $composableBuilder(
    column: $table.issuingOrganization,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get issueDate => $composableBuilder(
    column: $table.issueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get credentialId => $composableBuilder(
    column: $table.credentialId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumesTableFilterComposer get resumeId {
    final $$ResumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableFilterComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CertificationsTableOrderingComposer
    extends Composer<_$ResumeDatabase, $CertificationsTable> {
  $$CertificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get issuingOrganization => $composableBuilder(
    column: $table.issuingOrganization,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get issueDate => $composableBuilder(
    column: $table.issueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get credentialId => $composableBuilder(
    column: $table.credentialId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumesTableOrderingComposer get resumeId {
    final $$ResumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableOrderingComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CertificationsTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $CertificationsTable> {
  $$CertificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get issuingOrganization => $composableBuilder(
    column: $table.issuingOrganization,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get issueDate =>
      $composableBuilder(column: $table.issueDate, builder: (column) => column);

  GeneratedColumn<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get credentialId => $composableBuilder(
    column: $table.credentialId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumesTableAnnotationComposer get resumeId {
    final $$ResumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableAnnotationComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CertificationsTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $CertificationsTable,
          Certification,
          $$CertificationsTableFilterComposer,
          $$CertificationsTableOrderingComposer,
          $$CertificationsTableAnnotationComposer,
          $$CertificationsTableCreateCompanionBuilder,
          $$CertificationsTableUpdateCompanionBuilder,
          (Certification, $$CertificationsTableReferences),
          Certification,
          PrefetchHooks Function({bool resumeId})
        > {
  $$CertificationsTableTableManager(
    _$ResumeDatabase db,
    $CertificationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CertificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CertificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CertificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> issuingOrganization = const Value.absent(),
                Value<DateTime> issueDate = const Value.absent(),
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<String?> credentialId = const Value.absent(),
                Value<String?> url = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CertificationsCompanion(
                id: id,
                resumeId: resumeId,
                name: name,
                issuingOrganization: issuingOrganization,
                issueDate: issueDate,
                expiryDate: expiryDate,
                credentialId: credentialId,
                url: url,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String name,
                required String issuingOrganization,
                required DateTime issueDate,
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<String?> credentialId = const Value.absent(),
                Value<String?> url = const Value.absent(),
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => CertificationsCompanion.insert(
                id: id,
                resumeId: resumeId,
                name: name,
                issuingOrganization: issuingOrganization,
                issueDate: issueDate,
                expiryDate: expiryDate,
                credentialId: credentialId,
                url: url,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CertificationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resumeId = false}) {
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
                    if (resumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resumeId,
                                referencedTable: $$CertificationsTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn:
                                    $$CertificationsTableReferences
                                        ._resumeIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$CertificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $CertificationsTable,
      Certification,
      $$CertificationsTableFilterComposer,
      $$CertificationsTableOrderingComposer,
      $$CertificationsTableAnnotationComposer,
      $$CertificationsTableCreateCompanionBuilder,
      $$CertificationsTableUpdateCompanionBuilder,
      (Certification, $$CertificationsTableReferences),
      Certification,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$LanguagesTableCreateCompanionBuilder =
    LanguagesCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String proficiency,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$LanguagesTableUpdateCompanionBuilder =
    LanguagesCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> proficiency,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$LanguagesTableReferences
    extends BaseReferences<_$ResumeDatabase, $LanguagesTable, Language> {
  $$LanguagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumesTable _resumeIdTable(_$ResumeDatabase db) => db.resumes
      .createAlias($_aliasNameGenerator(db.languages.resumeId, db.resumes.id));

  $$ResumesTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumesTableTableManager(
      $_db,
      $_db.resumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LanguagesTableFilterComposer
    extends Composer<_$ResumeDatabase, $LanguagesTable> {
  $$LanguagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proficiency => $composableBuilder(
    column: $table.proficiency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumesTableFilterComposer get resumeId {
    final $$ResumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableFilterComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LanguagesTableOrderingComposer
    extends Composer<_$ResumeDatabase, $LanguagesTable> {
  $$LanguagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proficiency => $composableBuilder(
    column: $table.proficiency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumesTableOrderingComposer get resumeId {
    final $$ResumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableOrderingComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LanguagesTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $LanguagesTable> {
  $$LanguagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get proficiency => $composableBuilder(
    column: $table.proficiency,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumesTableAnnotationComposer get resumeId {
    final $$ResumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableAnnotationComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LanguagesTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $LanguagesTable,
          Language,
          $$LanguagesTableFilterComposer,
          $$LanguagesTableOrderingComposer,
          $$LanguagesTableAnnotationComposer,
          $$LanguagesTableCreateCompanionBuilder,
          $$LanguagesTableUpdateCompanionBuilder,
          (Language, $$LanguagesTableReferences),
          Language,
          PrefetchHooks Function({bool resumeId})
        > {
  $$LanguagesTableTableManager(_$ResumeDatabase db, $LanguagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LanguagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LanguagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LanguagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> proficiency = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LanguagesCompanion(
                id: id,
                resumeId: resumeId,
                name: name,
                proficiency: proficiency,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String name,
                required String proficiency,
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => LanguagesCompanion.insert(
                id: id,
                resumeId: resumeId,
                name: name,
                proficiency: proficiency,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LanguagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resumeId = false}) {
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
                    if (resumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resumeId,
                                referencedTable: $$LanguagesTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$LanguagesTableReferences
                                    ._resumeIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$LanguagesTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $LanguagesTable,
      Language,
      $$LanguagesTableFilterComposer,
      $$LanguagesTableOrderingComposer,
      $$LanguagesTableAnnotationComposer,
      $$LanguagesTableCreateCompanionBuilder,
      $$LanguagesTableUpdateCompanionBuilder,
      (Language, $$LanguagesTableReferences),
      Language,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$HobbiesTableCreateCompanionBuilder =
    HobbiesCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String description,
      required String category,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$HobbiesTableUpdateCompanionBuilder =
    HobbiesCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> description,
      Value<String> category,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$HobbiesTableReferences
    extends BaseReferences<_$ResumeDatabase, $HobbiesTable, Hobby> {
  $$HobbiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumesTable _resumeIdTable(_$ResumeDatabase db) => db.resumes
      .createAlias($_aliasNameGenerator(db.hobbies.resumeId, db.resumes.id));

  $$ResumesTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumesTableTableManager(
      $_db,
      $_db.resumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HobbiesTableFilterComposer
    extends Composer<_$ResumeDatabase, $HobbiesTable> {
  $$HobbiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumesTableFilterComposer get resumeId {
    final $$ResumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableFilterComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HobbiesTableOrderingComposer
    extends Composer<_$ResumeDatabase, $HobbiesTable> {
  $$HobbiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumesTableOrderingComposer get resumeId {
    final $$ResumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableOrderingComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HobbiesTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $HobbiesTable> {
  $$HobbiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumesTableAnnotationComposer get resumeId {
    final $$ResumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableAnnotationComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HobbiesTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $HobbiesTable,
          Hobby,
          $$HobbiesTableFilterComposer,
          $$HobbiesTableOrderingComposer,
          $$HobbiesTableAnnotationComposer,
          $$HobbiesTableCreateCompanionBuilder,
          $$HobbiesTableUpdateCompanionBuilder,
          (Hobby, $$HobbiesTableReferences),
          Hobby,
          PrefetchHooks Function({bool resumeId})
        > {
  $$HobbiesTableTableManager(_$ResumeDatabase db, $HobbiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HobbiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HobbiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HobbiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HobbiesCompanion(
                id: id,
                resumeId: resumeId,
                name: name,
                description: description,
                category: category,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String name,
                required String description,
                required String category,
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => HobbiesCompanion.insert(
                id: id,
                resumeId: resumeId,
                name: name,
                description: description,
                category: category,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HobbiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resumeId = false}) {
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
                    if (resumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resumeId,
                                referencedTable: $$HobbiesTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$HobbiesTableReferences
                                    ._resumeIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$HobbiesTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $HobbiesTable,
      Hobby,
      $$HobbiesTableFilterComposer,
      $$HobbiesTableOrderingComposer,
      $$HobbiesTableAnnotationComposer,
      $$HobbiesTableCreateCompanionBuilder,
      $$HobbiesTableUpdateCompanionBuilder,
      (Hobby, $$HobbiesTableReferences),
      Hobby,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$CustomSectionsTableCreateCompanionBuilder =
    CustomSectionsCompanion Function({
      required String id,
      required String resumeId,
      required String title,
      required String content,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$CustomSectionsTableUpdateCompanionBuilder =
    CustomSectionsCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> title,
      Value<String> content,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$CustomSectionsTableReferences
    extends
        BaseReferences<_$ResumeDatabase, $CustomSectionsTable, CustomSection> {
  $$CustomSectionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ResumesTable _resumeIdTable(_$ResumeDatabase db) =>
      db.resumes.createAlias(
        $_aliasNameGenerator(db.customSections.resumeId, db.resumes.id),
      );

  $$ResumesTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumesTableTableManager(
      $_db,
      $_db.resumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomSectionsTableFilterComposer
    extends Composer<_$ResumeDatabase, $CustomSectionsTable> {
  $$CustomSectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumesTableFilterComposer get resumeId {
    final $$ResumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableFilterComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomSectionsTableOrderingComposer
    extends Composer<_$ResumeDatabase, $CustomSectionsTable> {
  $$CustomSectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumesTableOrderingComposer get resumeId {
    final $$ResumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableOrderingComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomSectionsTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $CustomSectionsTable> {
  $$CustomSectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumesTableAnnotationComposer get resumeId {
    final $$ResumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumesTableAnnotationComposer(
            $db: $db,
            $table: $db.resumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomSectionsTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $CustomSectionsTable,
          CustomSection,
          $$CustomSectionsTableFilterComposer,
          $$CustomSectionsTableOrderingComposer,
          $$CustomSectionsTableAnnotationComposer,
          $$CustomSectionsTableCreateCompanionBuilder,
          $$CustomSectionsTableUpdateCompanionBuilder,
          (CustomSection, $$CustomSectionsTableReferences),
          CustomSection,
          PrefetchHooks Function({bool resumeId})
        > {
  $$CustomSectionsTableTableManager(
    _$ResumeDatabase db,
    $CustomSectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomSectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomSectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomSectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomSectionsCompanion(
                id: id,
                resumeId: resumeId,
                title: title,
                content: content,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String title,
                required String content,
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => CustomSectionsCompanion.insert(
                id: id,
                resumeId: resumeId,
                title: title,
                content: content,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CustomSectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resumeId = false}) {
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
                    if (resumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.resumeId,
                                referencedTable: $$CustomSectionsTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn:
                                    $$CustomSectionsTableReferences
                                        ._resumeIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$CustomSectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $CustomSectionsTable,
      CustomSection,
      $$CustomSectionsTableFilterComposer,
      $$CustomSectionsTableOrderingComposer,
      $$CustomSectionsTableAnnotationComposer,
      $$CustomSectionsTableCreateCompanionBuilder,
      $$CustomSectionsTableUpdateCompanionBuilder,
      (CustomSection, $$CustomSectionsTableReferences),
      CustomSection,
      PrefetchHooks Function({bool resumeId})
    >;

class $ResumeDatabaseManager {
  final _$ResumeDatabase _db;
  $ResumeDatabaseManager(this._db);
  $$ResumesTableTableManager get resumes =>
      $$ResumesTableTableManager(_db, _db.resumes);
  $$PersonalInfoTableTableManager get personalInfo =>
      $$PersonalInfoTableTableManager(_db, _db.personalInfo);
  $$ExperienceTableTableManager get experience =>
      $$ExperienceTableTableManager(_db, _db.experience);
  $$EducationTableTableManager get education =>
      $$EducationTableTableManager(_db, _db.education);
  $$SkillsTableTableManager get skills =>
      $$SkillsTableTableManager(_db, _db.skills);
  $$ProjectsTableTableManager get projects =>
      $$ProjectsTableTableManager(_db, _db.projects);
  $$CertificationsTableTableManager get certifications =>
      $$CertificationsTableTableManager(_db, _db.certifications);
  $$LanguagesTableTableManager get languages =>
      $$LanguagesTableTableManager(_db, _db.languages);
  $$HobbiesTableTableManager get hobbies =>
      $$HobbiesTableTableManager(_db, _db.hobbies);
  $$CustomSectionsTableTableManager get customSections =>
      $$CustomSectionsTableTableManager(_db, _db.customSections);
}
