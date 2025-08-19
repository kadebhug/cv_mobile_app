// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ResumeTable extends Resume with TableInfo<$ResumeTable, ResumeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ResumeTable(this.attachedDatabase, [this._alias]);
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
  static const String $name = 'resume';
  @override
  VerificationContext validateIntegrity(
    Insertable<ResumeData> instance, {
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
  ResumeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ResumeData(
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
  $ResumeTable createAlias(String alias) {
    return $ResumeTable(attachedDatabase, alias);
  }
}

class ResumeData extends DataClass implements Insertable<ResumeData> {
  final String id;
  final String title;
  final String template;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  const ResumeData({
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

  ResumeCompanion toCompanion(bool nullToAbsent) {
    return ResumeCompanion(
      id: Value(id),
      title: Value(title),
      template: Value(template),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isActive: Value(isActive),
    );
  }

  factory ResumeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ResumeData(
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

  ResumeData copyWith({
    String? id,
    String? title,
    String? template,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) => ResumeData(
    id: id ?? this.id,
    title: title ?? this.title,
    template: template ?? this.template,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    isActive: isActive ?? this.isActive,
  );
  ResumeData copyWithCompanion(ResumeCompanion data) {
    return ResumeData(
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
    return (StringBuffer('ResumeData(')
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
      (other is ResumeData &&
          other.id == this.id &&
          other.title == this.title &&
          other.template == this.template &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isActive == this.isActive);
}

class ResumeCompanion extends UpdateCompanion<ResumeData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> template;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<bool> isActive;
  final Value<int> rowid;
  const ResumeCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.template = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ResumeCompanion.insert({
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
  static Insertable<ResumeData> custom({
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

  ResumeCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? template,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<bool>? isActive,
    Value<int>? rowid,
  }) {
    return ResumeCompanion(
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
    return (StringBuffer('ResumeCompanion(')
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
  static const VerificationMeta _jobTitleMeta = const VerificationMeta(
    'jobTitle',
  );
  @override
  late final GeneratedColumn<String> jobTitle = GeneratedColumn<String>(
    'job_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    jobTitle,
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
    if (data.containsKey('job_title')) {
      context.handle(
        _jobTitleMeta,
        jobTitle.isAcceptableOrUnknown(data['job_title']!, _jobTitleMeta),
      );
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
      jobTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}job_title'],
      ),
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
  final String? jobTitle;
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
    this.jobTitle,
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
    if (!nullToAbsent || jobTitle != null) {
      map['job_title'] = Variable<String>(jobTitle);
    }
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
      jobTitle: jobTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(jobTitle),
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
      jobTitle: serializer.fromJson<String?>(json['jobTitle']),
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
      'jobTitle': serializer.toJson<String?>(jobTitle),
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
    Value<String?> jobTitle = const Value.absent(),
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
    jobTitle: jobTitle.present ? jobTitle.value : this.jobTitle,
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
      jobTitle: data.jobTitle.present ? data.jobTitle.value : this.jobTitle,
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
          ..write('jobTitle: $jobTitle, ')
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
    jobTitle,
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
          other.jobTitle == this.jobTitle &&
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
  final Value<String?> jobTitle;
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
    this.jobTitle = const Value.absent(),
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
    this.jobTitle = const Value.absent(),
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
    Expression<String>? jobTitle,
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
      if (jobTitle != null) 'job_title': jobTitle,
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
    Value<String?>? jobTitle,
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
      jobTitle: jobTitle ?? this.jobTitle,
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
    if (jobTitle.present) {
      map['job_title'] = Variable<String>(jobTitle.value);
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
          ..write('jobTitle: $jobTitle, ')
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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

class $SkillTable extends Skill with TableInfo<$SkillTable, SkillData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SkillTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
  static const String $name = 'skill';
  @override
  VerificationContext validateIntegrity(
    Insertable<SkillData> instance, {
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
  SkillData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SkillData(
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
  $SkillTable createAlias(String alias) {
    return $SkillTable(attachedDatabase, alias);
  }
}

class SkillData extends DataClass implements Insertable<SkillData> {
  final String id;
  final String resumeId;
  final String name;
  final String category;
  final int proficiencyLevel;
  final int orderIndex;
  const SkillData({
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

  SkillCompanion toCompanion(bool nullToAbsent) {
    return SkillCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      category: Value(category),
      proficiencyLevel: Value(proficiencyLevel),
      orderIndex: Value(orderIndex),
    );
  }

  factory SkillData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SkillData(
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

  SkillData copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? category,
    int? proficiencyLevel,
    int? orderIndex,
  }) => SkillData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    category: category ?? this.category,
    proficiencyLevel: proficiencyLevel ?? this.proficiencyLevel,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  SkillData copyWithCompanion(SkillCompanion data) {
    return SkillData(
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
    return (StringBuffer('SkillData(')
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
      (other is SkillData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.category == this.category &&
          other.proficiencyLevel == this.proficiencyLevel &&
          other.orderIndex == this.orderIndex);
}

class SkillCompanion extends UpdateCompanion<SkillData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> category;
  final Value<int> proficiencyLevel;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const SkillCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.proficiencyLevel = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SkillCompanion.insert({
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
  static Insertable<SkillData> custom({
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

  SkillCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? category,
    Value<int>? proficiencyLevel,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return SkillCompanion(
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
    return (StringBuffer('SkillCompanion(')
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

class $ProjectTable extends Project with TableInfo<$ProjectTable, ProjectData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
  static const String $name = 'project';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectData> instance, {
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
  ProjectData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectData(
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
  $ProjectTable createAlias(String alias) {
    return $ProjectTable(attachedDatabase, alias);
  }
}

class ProjectData extends DataClass implements Insertable<ProjectData> {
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
  const ProjectData({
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

  ProjectCompanion toCompanion(bool nullToAbsent) {
    return ProjectCompanion(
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

  factory ProjectData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectData(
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

  ProjectData copyWith({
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
  }) => ProjectData(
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
  ProjectData copyWithCompanion(ProjectCompanion data) {
    return ProjectData(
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
    return (StringBuffer('ProjectData(')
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
      (other is ProjectData &&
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

class ProjectCompanion extends UpdateCompanion<ProjectData> {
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
  const ProjectCompanion({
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
  ProjectCompanion.insert({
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
  static Insertable<ProjectData> custom({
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

  ProjectCompanion copyWith({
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
    return ProjectCompanion(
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
    return (StringBuffer('ProjectCompanion(')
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

class $CertificationTable extends Certification
    with TableInfo<$CertificationTable, CertificationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CertificationTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
  static const String $name = 'certification';
  @override
  VerificationContext validateIntegrity(
    Insertable<CertificationData> instance, {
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
  CertificationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CertificationData(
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
  $CertificationTable createAlias(String alias) {
    return $CertificationTable(attachedDatabase, alias);
  }
}

class CertificationData extends DataClass
    implements Insertable<CertificationData> {
  final String id;
  final String resumeId;
  final String name;
  final String issuingOrganization;
  final DateTime issueDate;
  final DateTime? expiryDate;
  final String? credentialId;
  final String? url;
  final int orderIndex;
  const CertificationData({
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

  CertificationCompanion toCompanion(bool nullToAbsent) {
    return CertificationCompanion(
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

  factory CertificationData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CertificationData(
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

  CertificationData copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? issuingOrganization,
    DateTime? issueDate,
    Value<DateTime?> expiryDate = const Value.absent(),
    Value<String?> credentialId = const Value.absent(),
    Value<String?> url = const Value.absent(),
    int? orderIndex,
  }) => CertificationData(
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
  CertificationData copyWithCompanion(CertificationCompanion data) {
    return CertificationData(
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
    return (StringBuffer('CertificationData(')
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
      (other is CertificationData &&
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

class CertificationCompanion extends UpdateCompanion<CertificationData> {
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
  const CertificationCompanion({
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
  CertificationCompanion.insert({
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
  static Insertable<CertificationData> custom({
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

  CertificationCompanion copyWith({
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
    return CertificationCompanion(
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
    return (StringBuffer('CertificationCompanion(')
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

class $LanguageTable extends Language
    with TableInfo<$LanguageTable, LanguageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LanguageTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
  static const String $name = 'language';
  @override
  VerificationContext validateIntegrity(
    Insertable<LanguageData> instance, {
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
  LanguageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LanguageData(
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
  $LanguageTable createAlias(String alias) {
    return $LanguageTable(attachedDatabase, alias);
  }
}

class LanguageData extends DataClass implements Insertable<LanguageData> {
  final String id;
  final String resumeId;
  final String name;
  final String proficiency;
  final int orderIndex;
  const LanguageData({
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

  LanguageCompanion toCompanion(bool nullToAbsent) {
    return LanguageCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      proficiency: Value(proficiency),
      orderIndex: Value(orderIndex),
    );
  }

  factory LanguageData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LanguageData(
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

  LanguageData copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? proficiency,
    int? orderIndex,
  }) => LanguageData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    proficiency: proficiency ?? this.proficiency,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  LanguageData copyWithCompanion(LanguageCompanion data) {
    return LanguageData(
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
    return (StringBuffer('LanguageData(')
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
      (other is LanguageData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.proficiency == this.proficiency &&
          other.orderIndex == this.orderIndex);
}

class LanguageCompanion extends UpdateCompanion<LanguageData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> proficiency;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const LanguageCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.proficiency = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LanguageCompanion.insert({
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
  static Insertable<LanguageData> custom({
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

  LanguageCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? proficiency,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return LanguageCompanion(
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
    return (StringBuffer('LanguageCompanion(')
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

class $HobbyTable extends Hobby with TableInfo<$HobbyTable, HobbyData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HobbyTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
  static const String $name = 'hobby';
  @override
  VerificationContext validateIntegrity(
    Insertable<HobbyData> instance, {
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
  HobbyData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HobbyData(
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
  $HobbyTable createAlias(String alias) {
    return $HobbyTable(attachedDatabase, alias);
  }
}

class HobbyData extends DataClass implements Insertable<HobbyData> {
  final String id;
  final String resumeId;
  final String name;
  final String description;
  final String category;
  final int orderIndex;
  const HobbyData({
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

  HobbyCompanion toCompanion(bool nullToAbsent) {
    return HobbyCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      description: Value(description),
      category: Value(category),
      orderIndex: Value(orderIndex),
    );
  }

  factory HobbyData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HobbyData(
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

  HobbyData copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? description,
    String? category,
    int? orderIndex,
  }) => HobbyData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    description: description ?? this.description,
    category: category ?? this.category,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  HobbyData copyWithCompanion(HobbyCompanion data) {
    return HobbyData(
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
    return (StringBuffer('HobbyData(')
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
      (other is HobbyData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.description == this.description &&
          other.category == this.category &&
          other.orderIndex == this.orderIndex);
}

class HobbyCompanion extends UpdateCompanion<HobbyData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> description;
  final Value<String> category;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const HobbyCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HobbyCompanion.insert({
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
  static Insertable<HobbyData> custom({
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

  HobbyCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? description,
    Value<String>? category,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return HobbyCompanion(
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
    return (StringBuffer('HobbyCompanion(')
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

class $CustomSectionTable extends CustomSection
    with TableInfo<$CustomSectionTable, CustomSectionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomSectionTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
  static const String $name = 'custom_section';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomSectionData> instance, {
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
  CustomSectionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomSectionData(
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
  $CustomSectionTable createAlias(String alias) {
    return $CustomSectionTable(attachedDatabase, alias);
  }
}

class CustomSectionData extends DataClass
    implements Insertable<CustomSectionData> {
  final String id;
  final String resumeId;
  final String title;
  final String content;
  final int orderIndex;
  const CustomSectionData({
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

  CustomSectionCompanion toCompanion(bool nullToAbsent) {
    return CustomSectionCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      title: Value(title),
      content: Value(content),
      orderIndex: Value(orderIndex),
    );
  }

  factory CustomSectionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomSectionData(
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

  CustomSectionData copyWith({
    String? id,
    String? resumeId,
    String? title,
    String? content,
    int? orderIndex,
  }) => CustomSectionData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    title: title ?? this.title,
    content: content ?? this.content,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  CustomSectionData copyWithCompanion(CustomSectionCompanion data) {
    return CustomSectionData(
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
    return (StringBuffer('CustomSectionData(')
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
      (other is CustomSectionData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.title == this.title &&
          other.content == this.content &&
          other.orderIndex == this.orderIndex);
}

class CustomSectionCompanion extends UpdateCompanion<CustomSectionData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> title;
  final Value<String> content;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const CustomSectionCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomSectionCompanion.insert({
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
  static Insertable<CustomSectionData> custom({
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

  CustomSectionCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? title,
    Value<String>? content,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return CustomSectionCompanion(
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
    return (StringBuffer('CustomSectionCompanion(')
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

class $ReferenceTable extends Reference
    with TableInfo<$ReferenceTable, ReferenceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReferenceTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<String> position = GeneratedColumn<String>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _companyMeta = const VerificationMeta(
    'company',
  );
  @override
  late final GeneratedColumn<String> company = GeneratedColumn<String>(
    'company',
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
    position,
    company,
    email,
    phone,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reference';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReferenceData> instance, {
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
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('company')) {
      context.handle(
        _companyMeta,
        company.isAcceptableOrUnknown(data['company']!, _companyMeta),
      );
    } else if (isInserting) {
      context.missing(_companyMeta);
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
  ReferenceData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReferenceData(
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
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}position'],
      )!,
      company: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $ReferenceTable createAlias(String alias) {
    return $ReferenceTable(attachedDatabase, alias);
  }
}

class ReferenceData extends DataClass implements Insertable<ReferenceData> {
  final String id;
  final String resumeId;
  final String name;
  final String position;
  final String company;
  final String email;
  final String phone;
  final int orderIndex;
  const ReferenceData({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.position,
    required this.company,
    required this.email,
    required this.phone,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['name'] = Variable<String>(name);
    map['position'] = Variable<String>(position);
    map['company'] = Variable<String>(company);
    map['email'] = Variable<String>(email);
    map['phone'] = Variable<String>(phone);
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  ReferenceCompanion toCompanion(bool nullToAbsent) {
    return ReferenceCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      position: Value(position),
      company: Value(company),
      email: Value(email),
      phone: Value(phone),
      orderIndex: Value(orderIndex),
    );
  }

  factory ReferenceData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReferenceData(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      name: serializer.fromJson<String>(json['name']),
      position: serializer.fromJson<String>(json['position']),
      company: serializer.fromJson<String>(json['company']),
      email: serializer.fromJson<String>(json['email']),
      phone: serializer.fromJson<String>(json['phone']),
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
      'position': serializer.toJson<String>(position),
      'company': serializer.toJson<String>(company),
      'email': serializer.toJson<String>(email),
      'phone': serializer.toJson<String>(phone),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  ReferenceData copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? position,
    String? company,
    String? email,
    String? phone,
    int? orderIndex,
  }) => ReferenceData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    position: position ?? this.position,
    company: company ?? this.company,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  ReferenceData copyWithCompanion(ReferenceCompanion data) {
    return ReferenceData(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      name: data.name.present ? data.name.value : this.name,
      position: data.position.present ? data.position.value : this.position,
      company: data.company.present ? data.company.value : this.company,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReferenceData(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('position: $position, ')
          ..write('company: $company, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    resumeId,
    name,
    position,
    company,
    email,
    phone,
    orderIndex,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReferenceData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.position == this.position &&
          other.company == this.company &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.orderIndex == this.orderIndex);
}

class ReferenceCompanion extends UpdateCompanion<ReferenceData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> position;
  final Value<String> company;
  final Value<String> email;
  final Value<String> phone;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const ReferenceCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.position = const Value.absent(),
    this.company = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReferenceCompanion.insert({
    required String id,
    required String resumeId,
    required String name,
    required String position,
    required String company,
    required String email,
    required String phone,
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       name = Value(name),
       position = Value(position),
       company = Value(company),
       email = Value(email),
       phone = Value(phone),
       orderIndex = Value(orderIndex);
  static Insertable<ReferenceData> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? name,
    Expression<String>? position,
    Expression<String>? company,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (name != null) 'name': name,
      if (position != null) 'position': position,
      if (company != null) 'company': company,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReferenceCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? position,
    Value<String>? company,
    Value<String>? email,
    Value<String>? phone,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return ReferenceCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      position: position ?? this.position,
      company: company ?? this.company,
      email: email ?? this.email,
      phone: phone ?? this.phone,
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
    if (position.present) {
      map['position'] = Variable<String>(position.value);
    }
    if (company.present) {
      map['company'] = Variable<String>(company.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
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
    return (StringBuffer('ReferenceCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('position: $position, ')
          ..write('company: $company, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CourseTable extends Course with TableInfo<$CourseTable, CourseData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES resume (id) ON DELETE CASCADE',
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
  static const VerificationMeta _institutionMeta = const VerificationMeta(
    'institution',
  );
  @override
  late final GeneratedColumn<String> institution = GeneratedColumn<String>(
    'institution',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completionDateMeta = const VerificationMeta(
    'completionDate',
  );
  @override
  late final GeneratedColumn<DateTime> completionDate =
      GeneratedColumn<DateTime>(
        'completion_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _certificateUrlMeta = const VerificationMeta(
    'certificateUrl',
  );
  @override
  late final GeneratedColumn<String> certificateUrl = GeneratedColumn<String>(
    'certificate_url',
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
    institution,
    completionDate,
    description,
    certificateUrl,
    orderIndex,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseData> instance, {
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
    if (data.containsKey('institution')) {
      context.handle(
        _institutionMeta,
        institution.isAcceptableOrUnknown(
          data['institution']!,
          _institutionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_institutionMeta);
    }
    if (data.containsKey('completion_date')) {
      context.handle(
        _completionDateMeta,
        completionDate.isAcceptableOrUnknown(
          data['completion_date']!,
          _completionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completionDateMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('certificate_url')) {
      context.handle(
        _certificateUrlMeta,
        certificateUrl.isAcceptableOrUnknown(
          data['certificate_url']!,
          _certificateUrlMeta,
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
  CourseData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseData(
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
      institution: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}institution'],
      )!,
      completionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completion_date'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      certificateUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}certificate_url'],
      ),
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $CourseTable createAlias(String alias) {
    return $CourseTable(attachedDatabase, alias);
  }
}

class CourseData extends DataClass implements Insertable<CourseData> {
  final String id;
  final String resumeId;
  final String name;
  final String institution;
  final DateTime completionDate;
  final String? description;
  final String? certificateUrl;
  final int orderIndex;
  const CourseData({
    required this.id,
    required this.resumeId,
    required this.name,
    required this.institution,
    required this.completionDate,
    this.description,
    this.certificateUrl,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['name'] = Variable<String>(name);
    map['institution'] = Variable<String>(institution);
    map['completion_date'] = Variable<DateTime>(completionDate);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || certificateUrl != null) {
      map['certificate_url'] = Variable<String>(certificateUrl);
    }
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  CourseCompanion toCompanion(bool nullToAbsent) {
    return CourseCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      name: Value(name),
      institution: Value(institution),
      completionDate: Value(completionDate),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      certificateUrl: certificateUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(certificateUrl),
      orderIndex: Value(orderIndex),
    );
  }

  factory CourseData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseData(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      name: serializer.fromJson<String>(json['name']),
      institution: serializer.fromJson<String>(json['institution']),
      completionDate: serializer.fromJson<DateTime>(json['completionDate']),
      description: serializer.fromJson<String?>(json['description']),
      certificateUrl: serializer.fromJson<String?>(json['certificateUrl']),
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
      'institution': serializer.toJson<String>(institution),
      'completionDate': serializer.toJson<DateTime>(completionDate),
      'description': serializer.toJson<String?>(description),
      'certificateUrl': serializer.toJson<String?>(certificateUrl),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  CourseData copyWith({
    String? id,
    String? resumeId,
    String? name,
    String? institution,
    DateTime? completionDate,
    Value<String?> description = const Value.absent(),
    Value<String?> certificateUrl = const Value.absent(),
    int? orderIndex,
  }) => CourseData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    name: name ?? this.name,
    institution: institution ?? this.institution,
    completionDate: completionDate ?? this.completionDate,
    description: description.present ? description.value : this.description,
    certificateUrl: certificateUrl.present
        ? certificateUrl.value
        : this.certificateUrl,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  CourseData copyWithCompanion(CourseCompanion data) {
    return CourseData(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      name: data.name.present ? data.name.value : this.name,
      institution: data.institution.present
          ? data.institution.value
          : this.institution,
      completionDate: data.completionDate.present
          ? data.completionDate.value
          : this.completionDate,
      description: data.description.present
          ? data.description.value
          : this.description,
      certificateUrl: data.certificateUrl.present
          ? data.certificateUrl.value
          : this.certificateUrl,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseData(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('institution: $institution, ')
          ..write('completionDate: $completionDate, ')
          ..write('description: $description, ')
          ..write('certificateUrl: $certificateUrl, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    resumeId,
    name,
    institution,
    completionDate,
    description,
    certificateUrl,
    orderIndex,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.name == this.name &&
          other.institution == this.institution &&
          other.completionDate == this.completionDate &&
          other.description == this.description &&
          other.certificateUrl == this.certificateUrl &&
          other.orderIndex == this.orderIndex);
}

class CourseCompanion extends UpdateCompanion<CourseData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> name;
  final Value<String> institution;
  final Value<DateTime> completionDate;
  final Value<String?> description;
  final Value<String?> certificateUrl;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const CourseCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.name = const Value.absent(),
    this.institution = const Value.absent(),
    this.completionDate = const Value.absent(),
    this.description = const Value.absent(),
    this.certificateUrl = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CourseCompanion.insert({
    required String id,
    required String resumeId,
    required String name,
    required String institution,
    required DateTime completionDate,
    this.description = const Value.absent(),
    this.certificateUrl = const Value.absent(),
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       name = Value(name),
       institution = Value(institution),
       completionDate = Value(completionDate),
       orderIndex = Value(orderIndex);
  static Insertable<CourseData> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? name,
    Expression<String>? institution,
    Expression<DateTime>? completionDate,
    Expression<String>? description,
    Expression<String>? certificateUrl,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (name != null) 'name': name,
      if (institution != null) 'institution': institution,
      if (completionDate != null) 'completion_date': completionDate,
      if (description != null) 'description': description,
      if (certificateUrl != null) 'certificate_url': certificateUrl,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CourseCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? name,
    Value<String>? institution,
    Value<DateTime>? completionDate,
    Value<String?>? description,
    Value<String?>? certificateUrl,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return CourseCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      name: name ?? this.name,
      institution: institution ?? this.institution,
      completionDate: completionDate ?? this.completionDate,
      description: description ?? this.description,
      certificateUrl: certificateUrl ?? this.certificateUrl,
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
    if (institution.present) {
      map['institution'] = Variable<String>(institution.value);
    }
    if (completionDate.present) {
      map['completion_date'] = Variable<DateTime>(completionDate.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (certificateUrl.present) {
      map['certificate_url'] = Variable<String>(certificateUrl.value);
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
    return (StringBuffer('CourseCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('name: $name, ')
          ..write('institution: $institution, ')
          ..write('completionDate: $completionDate, ')
          ..write('description: $description, ')
          ..write('certificateUrl: $certificateUrl, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WebsiteSocialTable extends WebsiteSocial
    with TableInfo<$WebsiteSocialTable, WebsiteSocialData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WebsiteSocialTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES resume (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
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
  List<GeneratedColumn> get $columns => [id, resumeId, label, url, orderIndex];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'website_social';
  @override
  VerificationContext validateIntegrity(
    Insertable<WebsiteSocialData> instance, {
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
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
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
  WebsiteSocialData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WebsiteSocialData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      resumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resume_id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      orderIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_index'],
      )!,
    );
  }

  @override
  $WebsiteSocialTable createAlias(String alias) {
    return $WebsiteSocialTable(attachedDatabase, alias);
  }
}

class WebsiteSocialData extends DataClass
    implements Insertable<WebsiteSocialData> {
  final String id;
  final String resumeId;
  final String label;
  final String url;
  final int orderIndex;
  const WebsiteSocialData({
    required this.id,
    required this.resumeId,
    required this.label,
    required this.url,
    required this.orderIndex,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['resume_id'] = Variable<String>(resumeId);
    map['label'] = Variable<String>(label);
    map['url'] = Variable<String>(url);
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  WebsiteSocialCompanion toCompanion(bool nullToAbsent) {
    return WebsiteSocialCompanion(
      id: Value(id),
      resumeId: Value(resumeId),
      label: Value(label),
      url: Value(url),
      orderIndex: Value(orderIndex),
    );
  }

  factory WebsiteSocialData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WebsiteSocialData(
      id: serializer.fromJson<String>(json['id']),
      resumeId: serializer.fromJson<String>(json['resumeId']),
      label: serializer.fromJson<String>(json['label']),
      url: serializer.fromJson<String>(json['url']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'resumeId': serializer.toJson<String>(resumeId),
      'label': serializer.toJson<String>(label),
      'url': serializer.toJson<String>(url),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  WebsiteSocialData copyWith({
    String? id,
    String? resumeId,
    String? label,
    String? url,
    int? orderIndex,
  }) => WebsiteSocialData(
    id: id ?? this.id,
    resumeId: resumeId ?? this.resumeId,
    label: label ?? this.label,
    url: url ?? this.url,
    orderIndex: orderIndex ?? this.orderIndex,
  );
  WebsiteSocialData copyWithCompanion(WebsiteSocialCompanion data) {
    return WebsiteSocialData(
      id: data.id.present ? data.id.value : this.id,
      resumeId: data.resumeId.present ? data.resumeId.value : this.resumeId,
      label: data.label.present ? data.label.value : this.label,
      url: data.url.present ? data.url.value : this.url,
      orderIndex: data.orderIndex.present
          ? data.orderIndex.value
          : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WebsiteSocialData(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('label: $label, ')
          ..write('url: $url, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, resumeId, label, url, orderIndex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WebsiteSocialData &&
          other.id == this.id &&
          other.resumeId == this.resumeId &&
          other.label == this.label &&
          other.url == this.url &&
          other.orderIndex == this.orderIndex);
}

class WebsiteSocialCompanion extends UpdateCompanion<WebsiteSocialData> {
  final Value<String> id;
  final Value<String> resumeId;
  final Value<String> label;
  final Value<String> url;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const WebsiteSocialCompanion({
    this.id = const Value.absent(),
    this.resumeId = const Value.absent(),
    this.label = const Value.absent(),
    this.url = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WebsiteSocialCompanion.insert({
    required String id,
    required String resumeId,
    required String label,
    required String url,
    required int orderIndex,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       resumeId = Value(resumeId),
       label = Value(label),
       url = Value(url),
       orderIndex = Value(orderIndex);
  static Insertable<WebsiteSocialData> custom({
    Expression<String>? id,
    Expression<String>? resumeId,
    Expression<String>? label,
    Expression<String>? url,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resumeId != null) 'resume_id': resumeId,
      if (label != null) 'label': label,
      if (url != null) 'url': url,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WebsiteSocialCompanion copyWith({
    Value<String>? id,
    Value<String>? resumeId,
    Value<String>? label,
    Value<String>? url,
    Value<int>? orderIndex,
    Value<int>? rowid,
  }) {
    return WebsiteSocialCompanion(
      id: id ?? this.id,
      resumeId: resumeId ?? this.resumeId,
      label: label ?? this.label,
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
    if (label.present) {
      map['label'] = Variable<String>(label.value);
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
    return (StringBuffer('WebsiteSocialCompanion(')
          ..write('id: $id, ')
          ..write('resumeId: $resumeId, ')
          ..write('label: $label, ')
          ..write('url: $url, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$ResumeDatabase extends GeneratedDatabase {
  _$ResumeDatabase(QueryExecutor e) : super(e);
  $ResumeDatabaseManager get managers => $ResumeDatabaseManager(this);
  late final $ResumeTable resume = $ResumeTable(this);
  late final $PersonalInfoTable personalInfo = $PersonalInfoTable(this);
  late final $ExperienceTable experience = $ExperienceTable(this);
  late final $EducationTable education = $EducationTable(this);
  late final $SkillTable skill = $SkillTable(this);
  late final $ProjectTable project = $ProjectTable(this);
  late final $CertificationTable certification = $CertificationTable(this);
  late final $LanguageTable language = $LanguageTable(this);
  late final $HobbyTable hobby = $HobbyTable(this);
  late final $CustomSectionTable customSection = $CustomSectionTable(this);
  late final $ReferenceTable reference = $ReferenceTable(this);
  late final $CourseTable course = $CourseTable(this);
  late final $WebsiteSocialTable websiteSocial = $WebsiteSocialTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    resume,
    personalInfo,
    experience,
    education,
    skill,
    project,
    certification,
    language,
    hobby,
    customSection,
    reference,
    course,
    websiteSocial,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('personal_info', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('experience', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('education', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('skill', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('certification', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('language', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('hobby', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('custom_section', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reference', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('course', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'resume',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('website_social', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ResumeTableCreateCompanionBuilder =
    ResumeCompanion Function({
      required String id,
      required String title,
      required String template,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<bool> isActive,
      Value<int> rowid,
    });
typedef $$ResumeTableUpdateCompanionBuilder =
    ResumeCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> template,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<bool> isActive,
      Value<int> rowid,
    });

final class $$ResumeTableReferences
    extends BaseReferences<_$ResumeDatabase, $ResumeTable, ResumeData> {
  $$ResumeTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PersonalInfoTable, List<PersonalInfoData>>
  _personalInfoRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.personalInfo,
    aliasName: $_aliasNameGenerator(db.resume.id, db.personalInfo.resumeId),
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
    aliasName: $_aliasNameGenerator(db.resume.id, db.experience.resumeId),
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
    aliasName: $_aliasNameGenerator(db.resume.id, db.education.resumeId),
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

  static MultiTypedResultKey<$SkillTable, List<SkillData>> _skillRefsTable(
    _$ResumeDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.skill,
    aliasName: $_aliasNameGenerator(db.resume.id, db.skill.resumeId),
  );

  $$SkillTableProcessedTableManager get skillRefs {
    final manager = $$SkillTableTableManager(
      $_db,
      $_db.skill,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_skillRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectTable, List<ProjectData>>
  _projectRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.project,
    aliasName: $_aliasNameGenerator(db.resume.id, db.project.resumeId),
  );

  $$ProjectTableProcessedTableManager get projectRefs {
    final manager = $$ProjectTableTableManager(
      $_db,
      $_db.project,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CertificationTable, List<CertificationData>>
  _certificationRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.certification,
    aliasName: $_aliasNameGenerator(db.resume.id, db.certification.resumeId),
  );

  $$CertificationTableProcessedTableManager get certificationRefs {
    final manager = $$CertificationTableTableManager(
      $_db,
      $_db.certification,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_certificationRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LanguageTable, List<LanguageData>>
  _languageRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.language,
    aliasName: $_aliasNameGenerator(db.resume.id, db.language.resumeId),
  );

  $$LanguageTableProcessedTableManager get languageRefs {
    final manager = $$LanguageTableTableManager(
      $_db,
      $_db.language,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_languageRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HobbyTable, List<HobbyData>> _hobbyRefsTable(
    _$ResumeDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.hobby,
    aliasName: $_aliasNameGenerator(db.resume.id, db.hobby.resumeId),
  );

  $$HobbyTableProcessedTableManager get hobbyRefs {
    final manager = $$HobbyTableTableManager(
      $_db,
      $_db.hobby,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_hobbyRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CustomSectionTable, List<CustomSectionData>>
  _customSectionRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.customSection,
    aliasName: $_aliasNameGenerator(db.resume.id, db.customSection.resumeId),
  );

  $$CustomSectionTableProcessedTableManager get customSectionRefs {
    final manager = $$CustomSectionTableTableManager(
      $_db,
      $_db.customSection,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_customSectionRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReferenceTable, List<ReferenceData>>
  _referenceRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.reference,
    aliasName: $_aliasNameGenerator(db.resume.id, db.reference.resumeId),
  );

  $$ReferenceTableProcessedTableManager get referenceRefs {
    final manager = $$ReferenceTableTableManager(
      $_db,
      $_db.reference,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_referenceRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CourseTable, List<CourseData>> _courseRefsTable(
    _$ResumeDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.course,
    aliasName: $_aliasNameGenerator(db.resume.id, db.course.resumeId),
  );

  $$CourseTableProcessedTableManager get courseRefs {
    final manager = $$CourseTableTableManager(
      $_db,
      $_db.course,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WebsiteSocialTable, List<WebsiteSocialData>>
  _websiteSocialRefsTable(_$ResumeDatabase db) => MultiTypedResultKey.fromTable(
    db.websiteSocial,
    aliasName: $_aliasNameGenerator(db.resume.id, db.websiteSocial.resumeId),
  );

  $$WebsiteSocialTableProcessedTableManager get websiteSocialRefs {
    final manager = $$WebsiteSocialTableTableManager(
      $_db,
      $_db.websiteSocial,
    ).filter((f) => f.resumeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_websiteSocialRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ResumeTableFilterComposer
    extends Composer<_$ResumeDatabase, $ResumeTable> {
  $$ResumeTableFilterComposer({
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

  Expression<bool> skillRefs(
    Expression<bool> Function($$SkillTableFilterComposer f) f,
  ) {
    final $$SkillTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skill,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillTableFilterComposer(
            $db: $db,
            $table: $db.skill,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectRefs(
    Expression<bool> Function($$ProjectTableFilterComposer f) f,
  ) {
    final $$ProjectTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.project,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTableFilterComposer(
            $db: $db,
            $table: $db.project,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> certificationRefs(
    Expression<bool> Function($$CertificationTableFilterComposer f) f,
  ) {
    final $$CertificationTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.certification,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CertificationTableFilterComposer(
            $db: $db,
            $table: $db.certification,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> languageRefs(
    Expression<bool> Function($$LanguageTableFilterComposer f) f,
  ) {
    final $$LanguageTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.language,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTableFilterComposer(
            $db: $db,
            $table: $db.language,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hobbyRefs(
    Expression<bool> Function($$HobbyTableFilterComposer f) f,
  ) {
    final $$HobbyTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hobby,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HobbyTableFilterComposer(
            $db: $db,
            $table: $db.hobby,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> customSectionRefs(
    Expression<bool> Function($$CustomSectionTableFilterComposer f) f,
  ) {
    final $$CustomSectionTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customSection,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomSectionTableFilterComposer(
            $db: $db,
            $table: $db.customSection,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> referenceRefs(
    Expression<bool> Function($$ReferenceTableFilterComposer f) f,
  ) {
    final $$ReferenceTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reference,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReferenceTableFilterComposer(
            $db: $db,
            $table: $db.reference,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> courseRefs(
    Expression<bool> Function($$CourseTableFilterComposer f) f,
  ) {
    final $$CourseTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.course,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseTableFilterComposer(
            $db: $db,
            $table: $db.course,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> websiteSocialRefs(
    Expression<bool> Function($$WebsiteSocialTableFilterComposer f) f,
  ) {
    final $$WebsiteSocialTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.websiteSocial,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WebsiteSocialTableFilterComposer(
            $db: $db,
            $table: $db.websiteSocial,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ResumeTableOrderingComposer
    extends Composer<_$ResumeDatabase, $ResumeTable> {
  $$ResumeTableOrderingComposer({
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

class $$ResumeTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $ResumeTable> {
  $$ResumeTableAnnotationComposer({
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

  Expression<T> skillRefs<T extends Object>(
    Expression<T> Function($$SkillTableAnnotationComposer a) f,
  ) {
    final $$SkillTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.skill,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SkillTableAnnotationComposer(
            $db: $db,
            $table: $db.skill,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectRefs<T extends Object>(
    Expression<T> Function($$ProjectTableAnnotationComposer a) f,
  ) {
    final $$ProjectTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.project,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTableAnnotationComposer(
            $db: $db,
            $table: $db.project,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> certificationRefs<T extends Object>(
    Expression<T> Function($$CertificationTableAnnotationComposer a) f,
  ) {
    final $$CertificationTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.certification,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CertificationTableAnnotationComposer(
            $db: $db,
            $table: $db.certification,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> languageRefs<T extends Object>(
    Expression<T> Function($$LanguageTableAnnotationComposer a) f,
  ) {
    final $$LanguageTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.language,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LanguageTableAnnotationComposer(
            $db: $db,
            $table: $db.language,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hobbyRefs<T extends Object>(
    Expression<T> Function($$HobbyTableAnnotationComposer a) f,
  ) {
    final $$HobbyTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hobby,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HobbyTableAnnotationComposer(
            $db: $db,
            $table: $db.hobby,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> customSectionRefs<T extends Object>(
    Expression<T> Function($$CustomSectionTableAnnotationComposer a) f,
  ) {
    final $$CustomSectionTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customSection,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomSectionTableAnnotationComposer(
            $db: $db,
            $table: $db.customSection,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> referenceRefs<T extends Object>(
    Expression<T> Function($$ReferenceTableAnnotationComposer a) f,
  ) {
    final $$ReferenceTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reference,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReferenceTableAnnotationComposer(
            $db: $db,
            $table: $db.reference,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> courseRefs<T extends Object>(
    Expression<T> Function($$CourseTableAnnotationComposer a) f,
  ) {
    final $$CourseTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.course,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CourseTableAnnotationComposer(
            $db: $db,
            $table: $db.course,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> websiteSocialRefs<T extends Object>(
    Expression<T> Function($$WebsiteSocialTableAnnotationComposer a) f,
  ) {
    final $$WebsiteSocialTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.websiteSocial,
      getReferencedColumn: (t) => t.resumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WebsiteSocialTableAnnotationComposer(
            $db: $db,
            $table: $db.websiteSocial,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ResumeTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $ResumeTable,
          ResumeData,
          $$ResumeTableFilterComposer,
          $$ResumeTableOrderingComposer,
          $$ResumeTableAnnotationComposer,
          $$ResumeTableCreateCompanionBuilder,
          $$ResumeTableUpdateCompanionBuilder,
          (ResumeData, $$ResumeTableReferences),
          ResumeData,
          PrefetchHooks Function({
            bool personalInfoRefs,
            bool experienceRefs,
            bool educationRefs,
            bool skillRefs,
            bool projectRefs,
            bool certificationRefs,
            bool languageRefs,
            bool hobbyRefs,
            bool customSectionRefs,
            bool referenceRefs,
            bool courseRefs,
            bool websiteSocialRefs,
          })
        > {
  $$ResumeTableTableManager(_$ResumeDatabase db, $ResumeTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ResumeTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ResumeTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ResumeTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> template = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ResumeCompanion(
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
              }) => ResumeCompanion.insert(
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
                (e) =>
                    (e.readTable(table), $$ResumeTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                personalInfoRefs = false,
                experienceRefs = false,
                educationRefs = false,
                skillRefs = false,
                projectRefs = false,
                certificationRefs = false,
                languageRefs = false,
                hobbyRefs = false,
                customSectionRefs = false,
                referenceRefs = false,
                courseRefs = false,
                websiteSocialRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (personalInfoRefs) db.personalInfo,
                    if (experienceRefs) db.experience,
                    if (educationRefs) db.education,
                    if (skillRefs) db.skill,
                    if (projectRefs) db.project,
                    if (certificationRefs) db.certification,
                    if (languageRefs) db.language,
                    if (hobbyRefs) db.hobby,
                    if (customSectionRefs) db.customSection,
                    if (referenceRefs) db.reference,
                    if (courseRefs) db.course,
                    if (websiteSocialRefs) db.websiteSocial,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (personalInfoRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          PersonalInfoData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._personalInfoRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(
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
                          ResumeData,
                          $ResumeTable,
                          ExperienceData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._experienceRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(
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
                          ResumeData,
                          $ResumeTable,
                          EducationData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._educationRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(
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
                      if (skillRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          SkillData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._skillRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(db, table, p0).skillRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (projectRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          ProjectData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._projectRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(
                                db,
                                table,
                                p0,
                              ).projectRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (certificationRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          CertificationData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._certificationRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(
                                db,
                                table,
                                p0,
                              ).certificationRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (languageRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          LanguageData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._languageRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(
                                db,
                                table,
                                p0,
                              ).languageRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hobbyRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          HobbyData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._hobbyRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(db, table, p0).hobbyRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (customSectionRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          CustomSectionData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._customSectionRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(
                                db,
                                table,
                                p0,
                              ).customSectionRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (referenceRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          ReferenceData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._referenceRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(
                                db,
                                table,
                                p0,
                              ).referenceRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (courseRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          CourseData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._courseRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(db, table, p0).courseRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.resumeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (websiteSocialRefs)
                        await $_getPrefetchedData<
                          ResumeData,
                          $ResumeTable,
                          WebsiteSocialData
                        >(
                          currentTable: table,
                          referencedTable: $$ResumeTableReferences
                              ._websiteSocialRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ResumeTableReferences(
                                db,
                                table,
                                p0,
                              ).websiteSocialRefs,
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

typedef $$ResumeTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $ResumeTable,
      ResumeData,
      $$ResumeTableFilterComposer,
      $$ResumeTableOrderingComposer,
      $$ResumeTableAnnotationComposer,
      $$ResumeTableCreateCompanionBuilder,
      $$ResumeTableUpdateCompanionBuilder,
      (ResumeData, $$ResumeTableReferences),
      ResumeData,
      PrefetchHooks Function({
        bool personalInfoRefs,
        bool experienceRefs,
        bool educationRefs,
        bool skillRefs,
        bool projectRefs,
        bool certificationRefs,
        bool languageRefs,
        bool hobbyRefs,
        bool customSectionRefs,
        bool referenceRefs,
        bool courseRefs,
        bool websiteSocialRefs,
      })
    >;
typedef $$PersonalInfoTableCreateCompanionBuilder =
    PersonalInfoCompanion Function({
      required String id,
      required String resumeId,
      required String firstName,
      required String lastName,
      Value<String?> jobTitle,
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
      Value<String?> jobTitle,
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

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) =>
      db.resume.createAlias(
        $_aliasNameGenerator(db.personalInfo.resumeId, db.resume.id),
      );

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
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

  ColumnFilters<String> get jobTitle => $composableBuilder(
    column: $table.jobTitle,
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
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

  ColumnOrderings<String> get jobTitle => $composableBuilder(
    column: $table.jobTitle,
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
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

  GeneratedColumn<String> get jobTitle =>
      $composableBuilder(column: $table.jobTitle, builder: (column) => column);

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

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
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
                Value<String?> jobTitle = const Value.absent(),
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
                jobTitle: jobTitle,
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
                Value<String?> jobTitle = const Value.absent(),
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
                jobTitle: jobTitle,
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

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) => db.resume
      .createAlias($_aliasNameGenerator(db.experience.resumeId, db.resume.id));

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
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

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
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

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) => db.resume
      .createAlias($_aliasNameGenerator(db.education.resumeId, db.resume.id));

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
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

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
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
typedef $$SkillTableCreateCompanionBuilder =
    SkillCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String category,
      Value<int> proficiencyLevel,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$SkillTableUpdateCompanionBuilder =
    SkillCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> category,
      Value<int> proficiencyLevel,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$SkillTableReferences
    extends BaseReferences<_$ResumeDatabase, $SkillTable, SkillData> {
  $$SkillTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) => db.resume
      .createAlias($_aliasNameGenerator(db.skill.resumeId, db.resume.id));

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SkillTableFilterComposer
    extends Composer<_$ResumeDatabase, $SkillTable> {
  $$SkillTableFilterComposer({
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillTableOrderingComposer
    extends Composer<_$ResumeDatabase, $SkillTable> {
  $$SkillTableOrderingComposer({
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $SkillTable> {
  $$SkillTableAnnotationComposer({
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

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SkillTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $SkillTable,
          SkillData,
          $$SkillTableFilterComposer,
          $$SkillTableOrderingComposer,
          $$SkillTableAnnotationComposer,
          $$SkillTableCreateCompanionBuilder,
          $$SkillTableUpdateCompanionBuilder,
          (SkillData, $$SkillTableReferences),
          SkillData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$SkillTableTableManager(_$ResumeDatabase db, $SkillTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SkillTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SkillTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SkillTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> proficiencyLevel = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkillCompanion(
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
              }) => SkillCompanion.insert(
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
                    (e.readTable(table), $$SkillTableReferences(db, table, e)),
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
                                referencedTable: $$SkillTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$SkillTableReferences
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

typedef $$SkillTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $SkillTable,
      SkillData,
      $$SkillTableFilterComposer,
      $$SkillTableOrderingComposer,
      $$SkillTableAnnotationComposer,
      $$SkillTableCreateCompanionBuilder,
      $$SkillTableUpdateCompanionBuilder,
      (SkillData, $$SkillTableReferences),
      SkillData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$ProjectTableCreateCompanionBuilder =
    ProjectCompanion Function({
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
typedef $$ProjectTableUpdateCompanionBuilder =
    ProjectCompanion Function({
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

final class $$ProjectTableReferences
    extends BaseReferences<_$ResumeDatabase, $ProjectTable, ProjectData> {
  $$ProjectTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) => db.resume
      .createAlias($_aliasNameGenerator(db.project.resumeId, db.resume.id));

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectTableFilterComposer
    extends Composer<_$ResumeDatabase, $ProjectTable> {
  $$ProjectTableFilterComposer({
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectTableOrderingComposer
    extends Composer<_$ResumeDatabase, $ProjectTable> {
  $$ProjectTableOrderingComposer({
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $ProjectTable> {
  $$ProjectTableAnnotationComposer({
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

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $ProjectTable,
          ProjectData,
          $$ProjectTableFilterComposer,
          $$ProjectTableOrderingComposer,
          $$ProjectTableAnnotationComposer,
          $$ProjectTableCreateCompanionBuilder,
          $$ProjectTableUpdateCompanionBuilder,
          (ProjectData, $$ProjectTableReferences),
          ProjectData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$ProjectTableTableManager(_$ResumeDatabase db, $ProjectTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectTableAnnotationComposer($db: db, $table: table),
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
              }) => ProjectCompanion(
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
              }) => ProjectCompanion.insert(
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
                  $$ProjectTableReferences(db, table, e),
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
                                referencedTable: $$ProjectTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$ProjectTableReferences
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

typedef $$ProjectTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $ProjectTable,
      ProjectData,
      $$ProjectTableFilterComposer,
      $$ProjectTableOrderingComposer,
      $$ProjectTableAnnotationComposer,
      $$ProjectTableCreateCompanionBuilder,
      $$ProjectTableUpdateCompanionBuilder,
      (ProjectData, $$ProjectTableReferences),
      ProjectData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$CertificationTableCreateCompanionBuilder =
    CertificationCompanion Function({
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
typedef $$CertificationTableUpdateCompanionBuilder =
    CertificationCompanion Function({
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

final class $$CertificationTableReferences
    extends
        BaseReferences<
          _$ResumeDatabase,
          $CertificationTable,
          CertificationData
        > {
  $$CertificationTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) =>
      db.resume.createAlias(
        $_aliasNameGenerator(db.certification.resumeId, db.resume.id),
      );

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CertificationTableFilterComposer
    extends Composer<_$ResumeDatabase, $CertificationTable> {
  $$CertificationTableFilterComposer({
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CertificationTableOrderingComposer
    extends Composer<_$ResumeDatabase, $CertificationTable> {
  $$CertificationTableOrderingComposer({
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CertificationTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $CertificationTable> {
  $$CertificationTableAnnotationComposer({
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

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CertificationTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $CertificationTable,
          CertificationData,
          $$CertificationTableFilterComposer,
          $$CertificationTableOrderingComposer,
          $$CertificationTableAnnotationComposer,
          $$CertificationTableCreateCompanionBuilder,
          $$CertificationTableUpdateCompanionBuilder,
          (CertificationData, $$CertificationTableReferences),
          CertificationData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$CertificationTableTableManager(
    _$ResumeDatabase db,
    $CertificationTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CertificationTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CertificationTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CertificationTableAnnotationComposer($db: db, $table: table),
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
              }) => CertificationCompanion(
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
              }) => CertificationCompanion.insert(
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
                  $$CertificationTableReferences(db, table, e),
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
                                referencedTable: $$CertificationTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$CertificationTableReferences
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

typedef $$CertificationTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $CertificationTable,
      CertificationData,
      $$CertificationTableFilterComposer,
      $$CertificationTableOrderingComposer,
      $$CertificationTableAnnotationComposer,
      $$CertificationTableCreateCompanionBuilder,
      $$CertificationTableUpdateCompanionBuilder,
      (CertificationData, $$CertificationTableReferences),
      CertificationData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$LanguageTableCreateCompanionBuilder =
    LanguageCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String proficiency,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$LanguageTableUpdateCompanionBuilder =
    LanguageCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> proficiency,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$LanguageTableReferences
    extends BaseReferences<_$ResumeDatabase, $LanguageTable, LanguageData> {
  $$LanguageTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) => db.resume
      .createAlias($_aliasNameGenerator(db.language.resumeId, db.resume.id));

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LanguageTableFilterComposer
    extends Composer<_$ResumeDatabase, $LanguageTable> {
  $$LanguageTableFilterComposer({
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LanguageTableOrderingComposer
    extends Composer<_$ResumeDatabase, $LanguageTable> {
  $$LanguageTableOrderingComposer({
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LanguageTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $LanguageTable> {
  $$LanguageTableAnnotationComposer({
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

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LanguageTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $LanguageTable,
          LanguageData,
          $$LanguageTableFilterComposer,
          $$LanguageTableOrderingComposer,
          $$LanguageTableAnnotationComposer,
          $$LanguageTableCreateCompanionBuilder,
          $$LanguageTableUpdateCompanionBuilder,
          (LanguageData, $$LanguageTableReferences),
          LanguageData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$LanguageTableTableManager(_$ResumeDatabase db, $LanguageTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LanguageTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LanguageTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LanguageTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> proficiency = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LanguageCompanion(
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
              }) => LanguageCompanion.insert(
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
                  $$LanguageTableReferences(db, table, e),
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
                                referencedTable: $$LanguageTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$LanguageTableReferences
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

typedef $$LanguageTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $LanguageTable,
      LanguageData,
      $$LanguageTableFilterComposer,
      $$LanguageTableOrderingComposer,
      $$LanguageTableAnnotationComposer,
      $$LanguageTableCreateCompanionBuilder,
      $$LanguageTableUpdateCompanionBuilder,
      (LanguageData, $$LanguageTableReferences),
      LanguageData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$HobbyTableCreateCompanionBuilder =
    HobbyCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String description,
      required String category,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$HobbyTableUpdateCompanionBuilder =
    HobbyCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> description,
      Value<String> category,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$HobbyTableReferences
    extends BaseReferences<_$ResumeDatabase, $HobbyTable, HobbyData> {
  $$HobbyTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) => db.resume
      .createAlias($_aliasNameGenerator(db.hobby.resumeId, db.resume.id));

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HobbyTableFilterComposer
    extends Composer<_$ResumeDatabase, $HobbyTable> {
  $$HobbyTableFilterComposer({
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HobbyTableOrderingComposer
    extends Composer<_$ResumeDatabase, $HobbyTable> {
  $$HobbyTableOrderingComposer({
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HobbyTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $HobbyTable> {
  $$HobbyTableAnnotationComposer({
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

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HobbyTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $HobbyTable,
          HobbyData,
          $$HobbyTableFilterComposer,
          $$HobbyTableOrderingComposer,
          $$HobbyTableAnnotationComposer,
          $$HobbyTableCreateCompanionBuilder,
          $$HobbyTableUpdateCompanionBuilder,
          (HobbyData, $$HobbyTableReferences),
          HobbyData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$HobbyTableTableManager(_$ResumeDatabase db, $HobbyTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HobbyTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HobbyTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HobbyTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HobbyCompanion(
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
              }) => HobbyCompanion.insert(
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
                (e) =>
                    (e.readTable(table), $$HobbyTableReferences(db, table, e)),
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
                                referencedTable: $$HobbyTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$HobbyTableReferences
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

typedef $$HobbyTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $HobbyTable,
      HobbyData,
      $$HobbyTableFilterComposer,
      $$HobbyTableOrderingComposer,
      $$HobbyTableAnnotationComposer,
      $$HobbyTableCreateCompanionBuilder,
      $$HobbyTableUpdateCompanionBuilder,
      (HobbyData, $$HobbyTableReferences),
      HobbyData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$CustomSectionTableCreateCompanionBuilder =
    CustomSectionCompanion Function({
      required String id,
      required String resumeId,
      required String title,
      required String content,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$CustomSectionTableUpdateCompanionBuilder =
    CustomSectionCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> title,
      Value<String> content,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$CustomSectionTableReferences
    extends
        BaseReferences<
          _$ResumeDatabase,
          $CustomSectionTable,
          CustomSectionData
        > {
  $$CustomSectionTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) =>
      db.resume.createAlias(
        $_aliasNameGenerator(db.customSection.resumeId, db.resume.id),
      );

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomSectionTableFilterComposer
    extends Composer<_$ResumeDatabase, $CustomSectionTable> {
  $$CustomSectionTableFilterComposer({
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomSectionTableOrderingComposer
    extends Composer<_$ResumeDatabase, $CustomSectionTable> {
  $$CustomSectionTableOrderingComposer({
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomSectionTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $CustomSectionTable> {
  $$CustomSectionTableAnnotationComposer({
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

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomSectionTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $CustomSectionTable,
          CustomSectionData,
          $$CustomSectionTableFilterComposer,
          $$CustomSectionTableOrderingComposer,
          $$CustomSectionTableAnnotationComposer,
          $$CustomSectionTableCreateCompanionBuilder,
          $$CustomSectionTableUpdateCompanionBuilder,
          (CustomSectionData, $$CustomSectionTableReferences),
          CustomSectionData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$CustomSectionTableTableManager(
    _$ResumeDatabase db,
    $CustomSectionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomSectionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomSectionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomSectionTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomSectionCompanion(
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
              }) => CustomSectionCompanion.insert(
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
                  $$CustomSectionTableReferences(db, table, e),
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
                                referencedTable: $$CustomSectionTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$CustomSectionTableReferences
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

typedef $$CustomSectionTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $CustomSectionTable,
      CustomSectionData,
      $$CustomSectionTableFilterComposer,
      $$CustomSectionTableOrderingComposer,
      $$CustomSectionTableAnnotationComposer,
      $$CustomSectionTableCreateCompanionBuilder,
      $$CustomSectionTableUpdateCompanionBuilder,
      (CustomSectionData, $$CustomSectionTableReferences),
      CustomSectionData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$ReferenceTableCreateCompanionBuilder =
    ReferenceCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String position,
      required String company,
      required String email,
      required String phone,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$ReferenceTableUpdateCompanionBuilder =
    ReferenceCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> position,
      Value<String> company,
      Value<String> email,
      Value<String> phone,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$ReferenceTableReferences
    extends BaseReferences<_$ResumeDatabase, $ReferenceTable, ReferenceData> {
  $$ReferenceTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) => db.resume
      .createAlias($_aliasNameGenerator(db.reference.resumeId, db.resume.id));

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReferenceTableFilterComposer
    extends Composer<_$ResumeDatabase, $ReferenceTable> {
  $$ReferenceTableFilterComposer({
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

  ColumnFilters<String> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get company => $composableBuilder(
    column: $table.company,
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

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReferenceTableOrderingComposer
    extends Composer<_$ResumeDatabase, $ReferenceTable> {
  $$ReferenceTableOrderingComposer({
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

  ColumnOrderings<String> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get company => $composableBuilder(
    column: $table.company,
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

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReferenceTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $ReferenceTable> {
  $$ReferenceTableAnnotationComposer({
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

  GeneratedColumn<String> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get company =>
      $composableBuilder(column: $table.company, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReferenceTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $ReferenceTable,
          ReferenceData,
          $$ReferenceTableFilterComposer,
          $$ReferenceTableOrderingComposer,
          $$ReferenceTableAnnotationComposer,
          $$ReferenceTableCreateCompanionBuilder,
          $$ReferenceTableUpdateCompanionBuilder,
          (ReferenceData, $$ReferenceTableReferences),
          ReferenceData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$ReferenceTableTableManager(_$ResumeDatabase db, $ReferenceTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReferenceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReferenceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReferenceTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> position = const Value.absent(),
                Value<String> company = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReferenceCompanion(
                id: id,
                resumeId: resumeId,
                name: name,
                position: position,
                company: company,
                email: email,
                phone: phone,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String name,
                required String position,
                required String company,
                required String email,
                required String phone,
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => ReferenceCompanion.insert(
                id: id,
                resumeId: resumeId,
                name: name,
                position: position,
                company: company,
                email: email,
                phone: phone,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReferenceTableReferences(db, table, e),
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
                                referencedTable: $$ReferenceTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$ReferenceTableReferences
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

typedef $$ReferenceTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $ReferenceTable,
      ReferenceData,
      $$ReferenceTableFilterComposer,
      $$ReferenceTableOrderingComposer,
      $$ReferenceTableAnnotationComposer,
      $$ReferenceTableCreateCompanionBuilder,
      $$ReferenceTableUpdateCompanionBuilder,
      (ReferenceData, $$ReferenceTableReferences),
      ReferenceData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$CourseTableCreateCompanionBuilder =
    CourseCompanion Function({
      required String id,
      required String resumeId,
      required String name,
      required String institution,
      required DateTime completionDate,
      Value<String?> description,
      Value<String?> certificateUrl,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$CourseTableUpdateCompanionBuilder =
    CourseCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> name,
      Value<String> institution,
      Value<DateTime> completionDate,
      Value<String?> description,
      Value<String?> certificateUrl,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$CourseTableReferences
    extends BaseReferences<_$ResumeDatabase, $CourseTable, CourseData> {
  $$CourseTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) => db.resume
      .createAlias($_aliasNameGenerator(db.course.resumeId, db.resume.id));

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CourseTableFilterComposer
    extends Composer<_$ResumeDatabase, $CourseTable> {
  $$CourseTableFilterComposer({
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

  ColumnFilters<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completionDate => $composableBuilder(
    column: $table.completionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get certificateUrl => $composableBuilder(
    column: $table.certificateUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnFilters(column),
  );

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseTableOrderingComposer
    extends Composer<_$ResumeDatabase, $CourseTable> {
  $$CourseTableOrderingComposer({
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

  ColumnOrderings<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completionDate => $composableBuilder(
    column: $table.completionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get certificateUrl => $composableBuilder(
    column: $table.certificateUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => ColumnOrderings(column),
  );

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $CourseTable> {
  $$CourseTableAnnotationComposer({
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

  GeneratedColumn<String> get institution => $composableBuilder(
    column: $table.institution,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completionDate => $composableBuilder(
    column: $table.completionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get certificateUrl => $composableBuilder(
    column: $table.certificateUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CourseTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $CourseTable,
          CourseData,
          $$CourseTableFilterComposer,
          $$CourseTableOrderingComposer,
          $$CourseTableAnnotationComposer,
          $$CourseTableCreateCompanionBuilder,
          $$CourseTableUpdateCompanionBuilder,
          (CourseData, $$CourseTableReferences),
          CourseData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$CourseTableTableManager(_$ResumeDatabase db, $CourseTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> institution = const Value.absent(),
                Value<DateTime> completionDate = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> certificateUrl = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CourseCompanion(
                id: id,
                resumeId: resumeId,
                name: name,
                institution: institution,
                completionDate: completionDate,
                description: description,
                certificateUrl: certificateUrl,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String name,
                required String institution,
                required DateTime completionDate,
                Value<String?> description = const Value.absent(),
                Value<String?> certificateUrl = const Value.absent(),
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => CourseCompanion.insert(
                id: id,
                resumeId: resumeId,
                name: name,
                institution: institution,
                completionDate: completionDate,
                description: description,
                certificateUrl: certificateUrl,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$CourseTableReferences(db, table, e)),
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
                                referencedTable: $$CourseTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$CourseTableReferences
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

typedef $$CourseTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $CourseTable,
      CourseData,
      $$CourseTableFilterComposer,
      $$CourseTableOrderingComposer,
      $$CourseTableAnnotationComposer,
      $$CourseTableCreateCompanionBuilder,
      $$CourseTableUpdateCompanionBuilder,
      (CourseData, $$CourseTableReferences),
      CourseData,
      PrefetchHooks Function({bool resumeId})
    >;
typedef $$WebsiteSocialTableCreateCompanionBuilder =
    WebsiteSocialCompanion Function({
      required String id,
      required String resumeId,
      required String label,
      required String url,
      required int orderIndex,
      Value<int> rowid,
    });
typedef $$WebsiteSocialTableUpdateCompanionBuilder =
    WebsiteSocialCompanion Function({
      Value<String> id,
      Value<String> resumeId,
      Value<String> label,
      Value<String> url,
      Value<int> orderIndex,
      Value<int> rowid,
    });

final class $$WebsiteSocialTableReferences
    extends
        BaseReferences<
          _$ResumeDatabase,
          $WebsiteSocialTable,
          WebsiteSocialData
        > {
  $$WebsiteSocialTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ResumeTable _resumeIdTable(_$ResumeDatabase db) =>
      db.resume.createAlias(
        $_aliasNameGenerator(db.websiteSocial.resumeId, db.resume.id),
      );

  $$ResumeTableProcessedTableManager get resumeId {
    final $_column = $_itemColumn<String>('resume_id')!;

    final manager = $$ResumeTableTableManager(
      $_db,
      $_db.resume,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WebsiteSocialTableFilterComposer
    extends Composer<_$ResumeDatabase, $WebsiteSocialTable> {
  $$WebsiteSocialTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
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

  $$ResumeTableFilterComposer get resumeId {
    final $$ResumeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableFilterComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WebsiteSocialTableOrderingComposer
    extends Composer<_$ResumeDatabase, $WebsiteSocialTable> {
  $$WebsiteSocialTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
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

  $$ResumeTableOrderingComposer get resumeId {
    final $$ResumeTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableOrderingComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WebsiteSocialTableAnnotationComposer
    extends Composer<_$ResumeDatabase, $WebsiteSocialTable> {
  $$WebsiteSocialTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
    column: $table.orderIndex,
    builder: (column) => column,
  );

  $$ResumeTableAnnotationComposer get resumeId {
    final $$ResumeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resumeId,
      referencedTable: $db.resume,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResumeTableAnnotationComposer(
            $db: $db,
            $table: $db.resume,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WebsiteSocialTableTableManager
    extends
        RootTableManager<
          _$ResumeDatabase,
          $WebsiteSocialTable,
          WebsiteSocialData,
          $$WebsiteSocialTableFilterComposer,
          $$WebsiteSocialTableOrderingComposer,
          $$WebsiteSocialTableAnnotationComposer,
          $$WebsiteSocialTableCreateCompanionBuilder,
          $$WebsiteSocialTableUpdateCompanionBuilder,
          (WebsiteSocialData, $$WebsiteSocialTableReferences),
          WebsiteSocialData,
          PrefetchHooks Function({bool resumeId})
        > {
  $$WebsiteSocialTableTableManager(
    _$ResumeDatabase db,
    $WebsiteSocialTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WebsiteSocialTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WebsiteSocialTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WebsiteSocialTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> resumeId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<int> orderIndex = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WebsiteSocialCompanion(
                id: id,
                resumeId: resumeId,
                label: label,
                url: url,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String resumeId,
                required String label,
                required String url,
                required int orderIndex,
                Value<int> rowid = const Value.absent(),
              }) => WebsiteSocialCompanion.insert(
                id: id,
                resumeId: resumeId,
                label: label,
                url: url,
                orderIndex: orderIndex,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WebsiteSocialTableReferences(db, table, e),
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
                                referencedTable: $$WebsiteSocialTableReferences
                                    ._resumeIdTable(db),
                                referencedColumn: $$WebsiteSocialTableReferences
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

typedef $$WebsiteSocialTableProcessedTableManager =
    ProcessedTableManager<
      _$ResumeDatabase,
      $WebsiteSocialTable,
      WebsiteSocialData,
      $$WebsiteSocialTableFilterComposer,
      $$WebsiteSocialTableOrderingComposer,
      $$WebsiteSocialTableAnnotationComposer,
      $$WebsiteSocialTableCreateCompanionBuilder,
      $$WebsiteSocialTableUpdateCompanionBuilder,
      (WebsiteSocialData, $$WebsiteSocialTableReferences),
      WebsiteSocialData,
      PrefetchHooks Function({bool resumeId})
    >;

class $ResumeDatabaseManager {
  final _$ResumeDatabase _db;
  $ResumeDatabaseManager(this._db);
  $$ResumeTableTableManager get resume =>
      $$ResumeTableTableManager(_db, _db.resume);
  $$PersonalInfoTableTableManager get personalInfo =>
      $$PersonalInfoTableTableManager(_db, _db.personalInfo);
  $$ExperienceTableTableManager get experience =>
      $$ExperienceTableTableManager(_db, _db.experience);
  $$EducationTableTableManager get education =>
      $$EducationTableTableManager(_db, _db.education);
  $$SkillTableTableManager get skill =>
      $$SkillTableTableManager(_db, _db.skill);
  $$ProjectTableTableManager get project =>
      $$ProjectTableTableManager(_db, _db.project);
  $$CertificationTableTableManager get certification =>
      $$CertificationTableTableManager(_db, _db.certification);
  $$LanguageTableTableManager get language =>
      $$LanguageTableTableManager(_db, _db.language);
  $$HobbyTableTableManager get hobby =>
      $$HobbyTableTableManager(_db, _db.hobby);
  $$CustomSectionTableTableManager get customSection =>
      $$CustomSectionTableTableManager(_db, _db.customSection);
  $$ReferenceTableTableManager get reference =>
      $$ReferenceTableTableManager(_db, _db.reference);
  $$CourseTableTableManager get course =>
      $$CourseTableTableManager(_db, _db.course);
  $$WebsiteSocialTableTableManager get websiteSocial =>
      $$WebsiteSocialTableTableManager(_db, _db.websiteSocial);
}
