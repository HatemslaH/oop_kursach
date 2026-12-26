// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CommissariatRowsTable extends CommissariatRows
    with TableInfo<$CommissariatRowsTable, CommissariatRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CommissariatRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, address, phone];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'commissariat_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<CommissariatRow> instance, {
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
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CommissariatRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CommissariatRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
    );
  }

  @override
  $CommissariatRowsTable createAlias(String alias) {
    return $CommissariatRowsTable(attachedDatabase, alias);
  }
}

class CommissariatRow extends DataClass implements Insertable<CommissariatRow> {
  final int id;
  final String name;
  final String address;
  final String phone;
  const CommissariatRow({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['address'] = Variable<String>(address);
    map['phone'] = Variable<String>(phone);
    return map;
  }

  CommissariatRowsCompanion toCompanion(bool nullToAbsent) {
    return CommissariatRowsCompanion(
      id: Value(id),
      name: Value(name),
      address: Value(address),
      phone: Value(phone),
    );
  }

  factory CommissariatRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CommissariatRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String>(json['address']),
      phone: serializer.fromJson<String>(json['phone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String>(address),
      'phone': serializer.toJson<String>(phone),
    };
  }

  CommissariatRow copyWith({
    int? id,
    String? name,
    String? address,
    String? phone,
  }) => CommissariatRow(
    id: id ?? this.id,
    name: name ?? this.name,
    address: address ?? this.address,
    phone: phone ?? this.phone,
  );
  CommissariatRow copyWithCompanion(CommissariatRowsCompanion data) {
    return CommissariatRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      phone: data.phone.present ? data.phone.value : this.phone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CommissariatRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('phone: $phone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, address, phone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CommissariatRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.address == this.address &&
          other.phone == this.phone);
}

class CommissariatRowsCompanion extends UpdateCompanion<CommissariatRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> address;
  final Value<String> phone;
  const CommissariatRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.phone = const Value.absent(),
  });
  CommissariatRowsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String address,
    required String phone,
  }) : name = Value(name),
       address = Value(address),
       phone = Value(phone);
  static Insertable<CommissariatRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? phone,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (phone != null) 'phone': phone,
    });
  }

  CommissariatRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? address,
    Value<String>? phone,
  }) {
    return CommissariatRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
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
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CommissariatRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('phone: $phone')
          ..write(')'))
        .toString();
  }
}

class $EmployeeRowsTable extends EmployeeRows
    with TableInfo<$EmployeeRowsTable, EmployeeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmployeeRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _middleNameMeta = const VerificationMeta(
    'middleName',
  );
  @override
  late final GeneratedColumn<String> middleName = GeneratedColumn<String>(
    'middle_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<int> role = GeneratedColumn<int>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lastName,
    firstName,
    middleName,
    birthDate,
    role,
    phone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'employee_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmployeeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('middle_name')) {
      context.handle(
        _middleNameMeta,
        middleName.isAcceptableOrUnknown(data['middle_name']!, _middleNameMeta),
      );
    } else if (isInserting) {
      context.missing(_middleNameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    } else if (isInserting) {
      context.missing(_birthDateMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  EmployeeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmployeeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      middleName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}middle_name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}role'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
    );
  }

  @override
  $EmployeeRowsTable createAlias(String alias) {
    return $EmployeeRowsTable(attachedDatabase, alias);
  }
}

class EmployeeRow extends DataClass implements Insertable<EmployeeRow> {
  final int id;
  final String lastName;
  final String firstName;
  final String middleName;
  final DateTime birthDate;
  final int role;
  final String phone;
  const EmployeeRow({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.middleName,
    required this.birthDate,
    required this.role,
    required this.phone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['last_name'] = Variable<String>(lastName);
    map['first_name'] = Variable<String>(firstName);
    map['middle_name'] = Variable<String>(middleName);
    map['birth_date'] = Variable<DateTime>(birthDate);
    map['role'] = Variable<int>(role);
    map['phone'] = Variable<String>(phone);
    return map;
  }

  EmployeeRowsCompanion toCompanion(bool nullToAbsent) {
    return EmployeeRowsCompanion(
      id: Value(id),
      lastName: Value(lastName),
      firstName: Value(firstName),
      middleName: Value(middleName),
      birthDate: Value(birthDate),
      role: Value(role),
      phone: Value(phone),
    );
  }

  factory EmployeeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmployeeRow(
      id: serializer.fromJson<int>(json['id']),
      lastName: serializer.fromJson<String>(json['lastName']),
      firstName: serializer.fromJson<String>(json['firstName']),
      middleName: serializer.fromJson<String>(json['middleName']),
      birthDate: serializer.fromJson<DateTime>(json['birthDate']),
      role: serializer.fromJson<int>(json['role']),
      phone: serializer.fromJson<String>(json['phone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lastName': serializer.toJson<String>(lastName),
      'firstName': serializer.toJson<String>(firstName),
      'middleName': serializer.toJson<String>(middleName),
      'birthDate': serializer.toJson<DateTime>(birthDate),
      'role': serializer.toJson<int>(role),
      'phone': serializer.toJson<String>(phone),
    };
  }

  EmployeeRow copyWith({
    int? id,
    String? lastName,
    String? firstName,
    String? middleName,
    DateTime? birthDate,
    int? role,
    String? phone,
  }) => EmployeeRow(
    id: id ?? this.id,
    lastName: lastName ?? this.lastName,
    firstName: firstName ?? this.firstName,
    middleName: middleName ?? this.middleName,
    birthDate: birthDate ?? this.birthDate,
    role: role ?? this.role,
    phone: phone ?? this.phone,
  );
  EmployeeRow copyWithCompanion(EmployeeRowsCompanion data) {
    return EmployeeRow(
      id: data.id.present ? data.id.value : this.id,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      middleName: data.middleName.present
          ? data.middleName.value
          : this.middleName,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      role: data.role.present ? data.role.value : this.role,
      phone: data.phone.present ? data.phone.value : this.phone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeRow(')
          ..write('id: $id, ')
          ..write('lastName: $lastName, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('birthDate: $birthDate, ')
          ..write('role: $role, ')
          ..write('phone: $phone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, lastName, firstName, middleName, birthDate, role, phone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmployeeRow &&
          other.id == this.id &&
          other.lastName == this.lastName &&
          other.firstName == this.firstName &&
          other.middleName == this.middleName &&
          other.birthDate == this.birthDate &&
          other.role == this.role &&
          other.phone == this.phone);
}

class EmployeeRowsCompanion extends UpdateCompanion<EmployeeRow> {
  final Value<int> id;
  final Value<String> lastName;
  final Value<String> firstName;
  final Value<String> middleName;
  final Value<DateTime> birthDate;
  final Value<int> role;
  final Value<String> phone;
  final Value<int> rowid;
  const EmployeeRowsCompanion({
    this.id = const Value.absent(),
    this.lastName = const Value.absent(),
    this.firstName = const Value.absent(),
    this.middleName = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.role = const Value.absent(),
    this.phone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmployeeRowsCompanion.insert({
    required int id,
    required String lastName,
    required String firstName,
    required String middleName,
    required DateTime birthDate,
    required int role,
    required String phone,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       lastName = Value(lastName),
       firstName = Value(firstName),
       middleName = Value(middleName),
       birthDate = Value(birthDate),
       role = Value(role),
       phone = Value(phone);
  static Insertable<EmployeeRow> custom({
    Expression<int>? id,
    Expression<String>? lastName,
    Expression<String>? firstName,
    Expression<String>? middleName,
    Expression<DateTime>? birthDate,
    Expression<int>? role,
    Expression<String>? phone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lastName != null) 'last_name': lastName,
      if (firstName != null) 'first_name': firstName,
      if (middleName != null) 'middle_name': middleName,
      if (birthDate != null) 'birth_date': birthDate,
      if (role != null) 'role': role,
      if (phone != null) 'phone': phone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmployeeRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? lastName,
    Value<String>? firstName,
    Value<String>? middleName,
    Value<DateTime>? birthDate,
    Value<int>? role,
    Value<String>? phone,
    Value<int>? rowid,
  }) {
    return EmployeeRowsCompanion(
      id: id ?? this.id,
      lastName: lastName ?? this.lastName,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      birthDate: birthDate ?? this.birthDate,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (middleName.present) {
      map['middle_name'] = Variable<String>(middleName.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (role.present) {
      map['role'] = Variable<int>(role.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeRowsCompanion(')
          ..write('id: $id, ')
          ..write('lastName: $lastName, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('birthDate: $birthDate, ')
          ..write('role: $role, ')
          ..write('phone: $phone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoctorRowsTable extends DoctorRows
    with TableInfo<$DoctorRowsTable, DoctorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoctorRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _middleNameMeta = const VerificationMeta(
    'middleName',
  );
  @override
  late final GeneratedColumn<String> middleName = GeneratedColumn<String>(
    'middle_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _specialtyMeta = const VerificationMeta(
    'specialty',
  );
  @override
  late final GeneratedColumn<int> specialty = GeneratedColumn<int>(
    'specialty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearsOfPracticeMeta = const VerificationMeta(
    'yearsOfPractice',
  );
  @override
  late final GeneratedColumn<int> yearsOfPractice = GeneratedColumn<int>(
    'years_of_practice',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lastName,
    firstName,
    middleName,
    birthDate,
    specialty,
    yearsOfPractice,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'doctor_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<DoctorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('middle_name')) {
      context.handle(
        _middleNameMeta,
        middleName.isAcceptableOrUnknown(data['middle_name']!, _middleNameMeta),
      );
    } else if (isInserting) {
      context.missing(_middleNameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    } else if (isInserting) {
      context.missing(_birthDateMeta);
    }
    if (data.containsKey('specialty')) {
      context.handle(
        _specialtyMeta,
        specialty.isAcceptableOrUnknown(data['specialty']!, _specialtyMeta),
      );
    } else if (isInserting) {
      context.missing(_specialtyMeta);
    }
    if (data.containsKey('years_of_practice')) {
      context.handle(
        _yearsOfPracticeMeta,
        yearsOfPractice.isAcceptableOrUnknown(
          data['years_of_practice']!,
          _yearsOfPracticeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_yearsOfPracticeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  DoctorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoctorRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      middleName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}middle_name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      )!,
      specialty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}specialty'],
      )!,
      yearsOfPractice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}years_of_practice'],
      )!,
    );
  }

  @override
  $DoctorRowsTable createAlias(String alias) {
    return $DoctorRowsTable(attachedDatabase, alias);
  }
}

class DoctorRow extends DataClass implements Insertable<DoctorRow> {
  final int id;
  final String lastName;
  final String firstName;
  final String middleName;
  final DateTime birthDate;
  final int specialty;
  final int yearsOfPractice;
  const DoctorRow({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.middleName,
    required this.birthDate,
    required this.specialty,
    required this.yearsOfPractice,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['last_name'] = Variable<String>(lastName);
    map['first_name'] = Variable<String>(firstName);
    map['middle_name'] = Variable<String>(middleName);
    map['birth_date'] = Variable<DateTime>(birthDate);
    map['specialty'] = Variable<int>(specialty);
    map['years_of_practice'] = Variable<int>(yearsOfPractice);
    return map;
  }

  DoctorRowsCompanion toCompanion(bool nullToAbsent) {
    return DoctorRowsCompanion(
      id: Value(id),
      lastName: Value(lastName),
      firstName: Value(firstName),
      middleName: Value(middleName),
      birthDate: Value(birthDate),
      specialty: Value(specialty),
      yearsOfPractice: Value(yearsOfPractice),
    );
  }

  factory DoctorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoctorRow(
      id: serializer.fromJson<int>(json['id']),
      lastName: serializer.fromJson<String>(json['lastName']),
      firstName: serializer.fromJson<String>(json['firstName']),
      middleName: serializer.fromJson<String>(json['middleName']),
      birthDate: serializer.fromJson<DateTime>(json['birthDate']),
      specialty: serializer.fromJson<int>(json['specialty']),
      yearsOfPractice: serializer.fromJson<int>(json['yearsOfPractice']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lastName': serializer.toJson<String>(lastName),
      'firstName': serializer.toJson<String>(firstName),
      'middleName': serializer.toJson<String>(middleName),
      'birthDate': serializer.toJson<DateTime>(birthDate),
      'specialty': serializer.toJson<int>(specialty),
      'yearsOfPractice': serializer.toJson<int>(yearsOfPractice),
    };
  }

  DoctorRow copyWith({
    int? id,
    String? lastName,
    String? firstName,
    String? middleName,
    DateTime? birthDate,
    int? specialty,
    int? yearsOfPractice,
  }) => DoctorRow(
    id: id ?? this.id,
    lastName: lastName ?? this.lastName,
    firstName: firstName ?? this.firstName,
    middleName: middleName ?? this.middleName,
    birthDate: birthDate ?? this.birthDate,
    specialty: specialty ?? this.specialty,
    yearsOfPractice: yearsOfPractice ?? this.yearsOfPractice,
  );
  DoctorRow copyWithCompanion(DoctorRowsCompanion data) {
    return DoctorRow(
      id: data.id.present ? data.id.value : this.id,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      middleName: data.middleName.present
          ? data.middleName.value
          : this.middleName,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      specialty: data.specialty.present ? data.specialty.value : this.specialty,
      yearsOfPractice: data.yearsOfPractice.present
          ? data.yearsOfPractice.value
          : this.yearsOfPractice,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoctorRow(')
          ..write('id: $id, ')
          ..write('lastName: $lastName, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('birthDate: $birthDate, ')
          ..write('specialty: $specialty, ')
          ..write('yearsOfPractice: $yearsOfPractice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    lastName,
    firstName,
    middleName,
    birthDate,
    specialty,
    yearsOfPractice,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoctorRow &&
          other.id == this.id &&
          other.lastName == this.lastName &&
          other.firstName == this.firstName &&
          other.middleName == this.middleName &&
          other.birthDate == this.birthDate &&
          other.specialty == this.specialty &&
          other.yearsOfPractice == this.yearsOfPractice);
}

class DoctorRowsCompanion extends UpdateCompanion<DoctorRow> {
  final Value<int> id;
  final Value<String> lastName;
  final Value<String> firstName;
  final Value<String> middleName;
  final Value<DateTime> birthDate;
  final Value<int> specialty;
  final Value<int> yearsOfPractice;
  final Value<int> rowid;
  const DoctorRowsCompanion({
    this.id = const Value.absent(),
    this.lastName = const Value.absent(),
    this.firstName = const Value.absent(),
    this.middleName = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.specialty = const Value.absent(),
    this.yearsOfPractice = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoctorRowsCompanion.insert({
    required int id,
    required String lastName,
    required String firstName,
    required String middleName,
    required DateTime birthDate,
    required int specialty,
    required int yearsOfPractice,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       lastName = Value(lastName),
       firstName = Value(firstName),
       middleName = Value(middleName),
       birthDate = Value(birthDate),
       specialty = Value(specialty),
       yearsOfPractice = Value(yearsOfPractice);
  static Insertable<DoctorRow> custom({
    Expression<int>? id,
    Expression<String>? lastName,
    Expression<String>? firstName,
    Expression<String>? middleName,
    Expression<DateTime>? birthDate,
    Expression<int>? specialty,
    Expression<int>? yearsOfPractice,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lastName != null) 'last_name': lastName,
      if (firstName != null) 'first_name': firstName,
      if (middleName != null) 'middle_name': middleName,
      if (birthDate != null) 'birth_date': birthDate,
      if (specialty != null) 'specialty': specialty,
      if (yearsOfPractice != null) 'years_of_practice': yearsOfPractice,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoctorRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? lastName,
    Value<String>? firstName,
    Value<String>? middleName,
    Value<DateTime>? birthDate,
    Value<int>? specialty,
    Value<int>? yearsOfPractice,
    Value<int>? rowid,
  }) {
    return DoctorRowsCompanion(
      id: id ?? this.id,
      lastName: lastName ?? this.lastName,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      birthDate: birthDate ?? this.birthDate,
      specialty: specialty ?? this.specialty,
      yearsOfPractice: yearsOfPractice ?? this.yearsOfPractice,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (middleName.present) {
      map['middle_name'] = Variable<String>(middleName.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (specialty.present) {
      map['specialty'] = Variable<int>(specialty.value);
    }
    if (yearsOfPractice.present) {
      map['years_of_practice'] = Variable<int>(yearsOfPractice.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoctorRowsCompanion(')
          ..write('id: $id, ')
          ..write('lastName: $lastName, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('birthDate: $birthDate, ')
          ..write('specialty: $specialty, ')
          ..write('yearsOfPractice: $yearsOfPractice, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConscriptRowsTable extends ConscriptRows
    with TableInfo<$ConscriptRowsTable, ConscriptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConscriptRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _middleNameMeta = const VerificationMeta(
    'middleName',
  );
  @override
  late final GeneratedColumn<String> middleName = GeneratedColumn<String>(
    'middle_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
  static const VerificationMeta _educationMeta = const VerificationMeta(
    'education',
  );
  @override
  late final GeneratedColumn<String> education = GeneratedColumn<String>(
    'education',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _specialtyCodeMeta = const VerificationMeta(
    'specialtyCode',
  );
  @override
  late final GeneratedColumn<String> specialtyCode = GeneratedColumn<String>(
    'specialty_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fitnessMeta = const VerificationMeta(
    'fitness',
  );
  @override
  late final GeneratedColumn<int> fitness = GeneratedColumn<int>(
    'fitness',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lastName,
    firstName,
    middleName,
    birthDate,
    address,
    education,
    specialtyCode,
    fitness,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conscript_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConscriptRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('middle_name')) {
      context.handle(
        _middleNameMeta,
        middleName.isAcceptableOrUnknown(data['middle_name']!, _middleNameMeta),
      );
    } else if (isInserting) {
      context.missing(_middleNameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    } else if (isInserting) {
      context.missing(_birthDateMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('education')) {
      context.handle(
        _educationMeta,
        education.isAcceptableOrUnknown(data['education']!, _educationMeta),
      );
    } else if (isInserting) {
      context.missing(_educationMeta);
    }
    if (data.containsKey('specialty_code')) {
      context.handle(
        _specialtyCodeMeta,
        specialtyCode.isAcceptableOrUnknown(
          data['specialty_code']!,
          _specialtyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_specialtyCodeMeta);
    }
    if (data.containsKey('fitness')) {
      context.handle(
        _fitnessMeta,
        fitness.isAcceptableOrUnknown(data['fitness']!, _fitnessMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  ConscriptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConscriptRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      middleName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}middle_name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      education: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}education'],
      )!,
      specialtyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}specialty_code'],
      )!,
      fitness: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fitness'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $ConscriptRowsTable createAlias(String alias) {
    return $ConscriptRowsTable(attachedDatabase, alias);
  }
}

class ConscriptRow extends DataClass implements Insertable<ConscriptRow> {
  final int id;
  final String lastName;
  final String firstName;
  final String middleName;
  final DateTime birthDate;
  final String address;
  final String education;
  final String specialtyCode;
  final int? fitness;
  final int status;
  const ConscriptRow({
    required this.id,
    required this.lastName,
    required this.firstName,
    required this.middleName,
    required this.birthDate,
    required this.address,
    required this.education,
    required this.specialtyCode,
    this.fitness,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['last_name'] = Variable<String>(lastName);
    map['first_name'] = Variable<String>(firstName);
    map['middle_name'] = Variable<String>(middleName);
    map['birth_date'] = Variable<DateTime>(birthDate);
    map['address'] = Variable<String>(address);
    map['education'] = Variable<String>(education);
    map['specialty_code'] = Variable<String>(specialtyCode);
    if (!nullToAbsent || fitness != null) {
      map['fitness'] = Variable<int>(fitness);
    }
    map['status'] = Variable<int>(status);
    return map;
  }

  ConscriptRowsCompanion toCompanion(bool nullToAbsent) {
    return ConscriptRowsCompanion(
      id: Value(id),
      lastName: Value(lastName),
      firstName: Value(firstName),
      middleName: Value(middleName),
      birthDate: Value(birthDate),
      address: Value(address),
      education: Value(education),
      specialtyCode: Value(specialtyCode),
      fitness: fitness == null && nullToAbsent
          ? const Value.absent()
          : Value(fitness),
      status: Value(status),
    );
  }

  factory ConscriptRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConscriptRow(
      id: serializer.fromJson<int>(json['id']),
      lastName: serializer.fromJson<String>(json['lastName']),
      firstName: serializer.fromJson<String>(json['firstName']),
      middleName: serializer.fromJson<String>(json['middleName']),
      birthDate: serializer.fromJson<DateTime>(json['birthDate']),
      address: serializer.fromJson<String>(json['address']),
      education: serializer.fromJson<String>(json['education']),
      specialtyCode: serializer.fromJson<String>(json['specialtyCode']),
      fitness: serializer.fromJson<int?>(json['fitness']),
      status: serializer.fromJson<int>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lastName': serializer.toJson<String>(lastName),
      'firstName': serializer.toJson<String>(firstName),
      'middleName': serializer.toJson<String>(middleName),
      'birthDate': serializer.toJson<DateTime>(birthDate),
      'address': serializer.toJson<String>(address),
      'education': serializer.toJson<String>(education),
      'specialtyCode': serializer.toJson<String>(specialtyCode),
      'fitness': serializer.toJson<int?>(fitness),
      'status': serializer.toJson<int>(status),
    };
  }

  ConscriptRow copyWith({
    int? id,
    String? lastName,
    String? firstName,
    String? middleName,
    DateTime? birthDate,
    String? address,
    String? education,
    String? specialtyCode,
    Value<int?> fitness = const Value.absent(),
    int? status,
  }) => ConscriptRow(
    id: id ?? this.id,
    lastName: lastName ?? this.lastName,
    firstName: firstName ?? this.firstName,
    middleName: middleName ?? this.middleName,
    birthDate: birthDate ?? this.birthDate,
    address: address ?? this.address,
    education: education ?? this.education,
    specialtyCode: specialtyCode ?? this.specialtyCode,
    fitness: fitness.present ? fitness.value : this.fitness,
    status: status ?? this.status,
  );
  ConscriptRow copyWithCompanion(ConscriptRowsCompanion data) {
    return ConscriptRow(
      id: data.id.present ? data.id.value : this.id,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      middleName: data.middleName.present
          ? data.middleName.value
          : this.middleName,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      address: data.address.present ? data.address.value : this.address,
      education: data.education.present ? data.education.value : this.education,
      specialtyCode: data.specialtyCode.present
          ? data.specialtyCode.value
          : this.specialtyCode,
      fitness: data.fitness.present ? data.fitness.value : this.fitness,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConscriptRow(')
          ..write('id: $id, ')
          ..write('lastName: $lastName, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('birthDate: $birthDate, ')
          ..write('address: $address, ')
          ..write('education: $education, ')
          ..write('specialtyCode: $specialtyCode, ')
          ..write('fitness: $fitness, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    lastName,
    firstName,
    middleName,
    birthDate,
    address,
    education,
    specialtyCode,
    fitness,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConscriptRow &&
          other.id == this.id &&
          other.lastName == this.lastName &&
          other.firstName == this.firstName &&
          other.middleName == this.middleName &&
          other.birthDate == this.birthDate &&
          other.address == this.address &&
          other.education == this.education &&
          other.specialtyCode == this.specialtyCode &&
          other.fitness == this.fitness &&
          other.status == this.status);
}

class ConscriptRowsCompanion extends UpdateCompanion<ConscriptRow> {
  final Value<int> id;
  final Value<String> lastName;
  final Value<String> firstName;
  final Value<String> middleName;
  final Value<DateTime> birthDate;
  final Value<String> address;
  final Value<String> education;
  final Value<String> specialtyCode;
  final Value<int?> fitness;
  final Value<int> status;
  final Value<int> rowid;
  const ConscriptRowsCompanion({
    this.id = const Value.absent(),
    this.lastName = const Value.absent(),
    this.firstName = const Value.absent(),
    this.middleName = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.address = const Value.absent(),
    this.education = const Value.absent(),
    this.specialtyCode = const Value.absent(),
    this.fitness = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConscriptRowsCompanion.insert({
    required int id,
    required String lastName,
    required String firstName,
    required String middleName,
    required DateTime birthDate,
    required String address,
    required String education,
    required String specialtyCode,
    this.fitness = const Value.absent(),
    required int status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       lastName = Value(lastName),
       firstName = Value(firstName),
       middleName = Value(middleName),
       birthDate = Value(birthDate),
       address = Value(address),
       education = Value(education),
       specialtyCode = Value(specialtyCode),
       status = Value(status);
  static Insertable<ConscriptRow> custom({
    Expression<int>? id,
    Expression<String>? lastName,
    Expression<String>? firstName,
    Expression<String>? middleName,
    Expression<DateTime>? birthDate,
    Expression<String>? address,
    Expression<String>? education,
    Expression<String>? specialtyCode,
    Expression<int>? fitness,
    Expression<int>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lastName != null) 'last_name': lastName,
      if (firstName != null) 'first_name': firstName,
      if (middleName != null) 'middle_name': middleName,
      if (birthDate != null) 'birth_date': birthDate,
      if (address != null) 'address': address,
      if (education != null) 'education': education,
      if (specialtyCode != null) 'specialty_code': specialtyCode,
      if (fitness != null) 'fitness': fitness,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConscriptRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? lastName,
    Value<String>? firstName,
    Value<String>? middleName,
    Value<DateTime>? birthDate,
    Value<String>? address,
    Value<String>? education,
    Value<String>? specialtyCode,
    Value<int?>? fitness,
    Value<int>? status,
    Value<int>? rowid,
  }) {
    return ConscriptRowsCompanion(
      id: id ?? this.id,
      lastName: lastName ?? this.lastName,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      birthDate: birthDate ?? this.birthDate,
      address: address ?? this.address,
      education: education ?? this.education,
      specialtyCode: specialtyCode ?? this.specialtyCode,
      fitness: fitness ?? this.fitness,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (middleName.present) {
      map['middle_name'] = Variable<String>(middleName.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (education.present) {
      map['education'] = Variable<String>(education.value);
    }
    if (specialtyCode.present) {
      map['specialty_code'] = Variable<String>(specialtyCode.value);
    }
    if (fitness.present) {
      map['fitness'] = Variable<int>(fitness.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConscriptRowsCompanion(')
          ..write('id: $id, ')
          ..write('lastName: $lastName, ')
          ..write('firstName: $firstName, ')
          ..write('middleName: $middleName, ')
          ..write('birthDate: $birthDate, ')
          ..write('address: $address, ')
          ..write('education: $education, ')
          ..write('specialtyCode: $specialtyCode, ')
          ..write('fitness: $fitness, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UnitRowsTable extends UnitRows with TableInfo<$UnitRowsTable, UnitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UnitRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
    'number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<int> branch = GeneratedColumn<int>(
    'branch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localityMeta = const VerificationMeta(
    'locality',
  );
  @override
  late final GeneratedColumn<String> locality = GeneratedColumn<String>(
    'locality',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, number, name, branch, locality];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'unit_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<UnitRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    } else if (isInserting) {
      context.missing(_branchMeta);
    }
    if (data.containsKey('locality')) {
      context.handle(
        _localityMeta,
        locality.isAcceptableOrUnknown(data['locality']!, _localityMeta),
      );
    } else if (isInserting) {
      context.missing(_localityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  UnitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UnitRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}number'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}branch'],
      )!,
      locality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locality'],
      )!,
    );
  }

  @override
  $UnitRowsTable createAlias(String alias) {
    return $UnitRowsTable(attachedDatabase, alias);
  }
}

class UnitRow extends DataClass implements Insertable<UnitRow> {
  final int id;
  final String number;
  final String name;
  final int branch;
  final String locality;
  const UnitRow({
    required this.id,
    required this.number,
    required this.name,
    required this.branch,
    required this.locality,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['number'] = Variable<String>(number);
    map['name'] = Variable<String>(name);
    map['branch'] = Variable<int>(branch);
    map['locality'] = Variable<String>(locality);
    return map;
  }

  UnitRowsCompanion toCompanion(bool nullToAbsent) {
    return UnitRowsCompanion(
      id: Value(id),
      number: Value(number),
      name: Value(name),
      branch: Value(branch),
      locality: Value(locality),
    );
  }

  factory UnitRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UnitRow(
      id: serializer.fromJson<int>(json['id']),
      number: serializer.fromJson<String>(json['number']),
      name: serializer.fromJson<String>(json['name']),
      branch: serializer.fromJson<int>(json['branch']),
      locality: serializer.fromJson<String>(json['locality']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'number': serializer.toJson<String>(number),
      'name': serializer.toJson<String>(name),
      'branch': serializer.toJson<int>(branch),
      'locality': serializer.toJson<String>(locality),
    };
  }

  UnitRow copyWith({
    int? id,
    String? number,
    String? name,
    int? branch,
    String? locality,
  }) => UnitRow(
    id: id ?? this.id,
    number: number ?? this.number,
    name: name ?? this.name,
    branch: branch ?? this.branch,
    locality: locality ?? this.locality,
  );
  UnitRow copyWithCompanion(UnitRowsCompanion data) {
    return UnitRow(
      id: data.id.present ? data.id.value : this.id,
      number: data.number.present ? data.number.value : this.number,
      name: data.name.present ? data.name.value : this.name,
      branch: data.branch.present ? data.branch.value : this.branch,
      locality: data.locality.present ? data.locality.value : this.locality,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UnitRow(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('branch: $branch, ')
          ..write('locality: $locality')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, number, name, branch, locality);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnitRow &&
          other.id == this.id &&
          other.number == this.number &&
          other.name == this.name &&
          other.branch == this.branch &&
          other.locality == this.locality);
}

class UnitRowsCompanion extends UpdateCompanion<UnitRow> {
  final Value<int> id;
  final Value<String> number;
  final Value<String> name;
  final Value<int> branch;
  final Value<String> locality;
  final Value<int> rowid;
  const UnitRowsCompanion({
    this.id = const Value.absent(),
    this.number = const Value.absent(),
    this.name = const Value.absent(),
    this.branch = const Value.absent(),
    this.locality = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UnitRowsCompanion.insert({
    required int id,
    required String number,
    required String name,
    required int branch,
    required String locality,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       number = Value(number),
       name = Value(name),
       branch = Value(branch),
       locality = Value(locality);
  static Insertable<UnitRow> custom({
    Expression<int>? id,
    Expression<String>? number,
    Expression<String>? name,
    Expression<int>? branch,
    Expression<String>? locality,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (number != null) 'number': number,
      if (name != null) 'name': name,
      if (branch != null) 'branch': branch,
      if (locality != null) 'locality': locality,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UnitRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? number,
    Value<String>? name,
    Value<int>? branch,
    Value<String>? locality,
    Value<int>? rowid,
  }) {
    return UnitRowsCompanion(
      id: id ?? this.id,
      number: number ?? this.number,
      name: name ?? this.name,
      branch: branch ?? this.branch,
      locality: locality ?? this.locality,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (branch.present) {
      map['branch'] = Variable<int>(branch.value);
    }
    if (locality.present) {
      map['locality'] = Variable<String>(locality.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnitRowsCompanion(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('name: $name, ')
          ..write('branch: $branch, ')
          ..write('locality: $locality, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PostRowsTable extends PostRows with TableInfo<$PostRowsTable, PostRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PostRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitIdMeta = const VerificationMeta('unitId');
  @override
  late final GeneratedColumn<int> unitId = GeneratedColumn<int>(
    'unit_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _postTitleMeta = const VerificationMeta(
    'postTitle',
  );
  @override
  late final GeneratedColumn<String> postTitle = GeneratedColumn<String>(
    'post_title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _specialtyCodeMeta = const VerificationMeta(
    'specialtyCode',
  );
  @override
  late final GeneratedColumn<String> specialtyCode = GeneratedColumn<String>(
    'specialty_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acceptsMinorLimitsMeta =
      const VerificationMeta('acceptsMinorLimits');
  @override
  late final GeneratedColumn<bool> acceptsMinorLimits = GeneratedColumn<bool>(
    'accepts_minor_limits',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("accepts_minor_limits" IN (0, 1))',
    ),
  );
  static const VerificationMeta _slotCountMeta = const VerificationMeta(
    'slotCount',
  );
  @override
  late final GeneratedColumn<int> slotCount = GeneratedColumn<int>(
    'slot_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    unitId,
    postTitle,
    specialtyCode,
    acceptsMinorLimits,
    slotCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'post_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<PostRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('unit_id')) {
      context.handle(
        _unitIdMeta,
        unitId.isAcceptableOrUnknown(data['unit_id']!, _unitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_unitIdMeta);
    }
    if (data.containsKey('post_title')) {
      context.handle(
        _postTitleMeta,
        postTitle.isAcceptableOrUnknown(data['post_title']!, _postTitleMeta),
      );
    } else if (isInserting) {
      context.missing(_postTitleMeta);
    }
    if (data.containsKey('specialty_code')) {
      context.handle(
        _specialtyCodeMeta,
        specialtyCode.isAcceptableOrUnknown(
          data['specialty_code']!,
          _specialtyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_specialtyCodeMeta);
    }
    if (data.containsKey('accepts_minor_limits')) {
      context.handle(
        _acceptsMinorLimitsMeta,
        acceptsMinorLimits.isAcceptableOrUnknown(
          data['accepts_minor_limits']!,
          _acceptsMinorLimitsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acceptsMinorLimitsMeta);
    }
    if (data.containsKey('slot_count')) {
      context.handle(
        _slotCountMeta,
        slotCount.isAcceptableOrUnknown(data['slot_count']!, _slotCountMeta),
      );
    } else if (isInserting) {
      context.missing(_slotCountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  PostRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PostRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      unitId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_id'],
      )!,
      postTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}post_title'],
      )!,
      specialtyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}specialty_code'],
      )!,
      acceptsMinorLimits: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}accepts_minor_limits'],
      )!,
      slotCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot_count'],
      )!,
    );
  }

  @override
  $PostRowsTable createAlias(String alias) {
    return $PostRowsTable(attachedDatabase, alias);
  }
}

class PostRow extends DataClass implements Insertable<PostRow> {
  final int id;
  final int unitId;
  final String postTitle;
  final String specialtyCode;
  final bool acceptsMinorLimits;
  final int slotCount;
  const PostRow({
    required this.id,
    required this.unitId,
    required this.postTitle,
    required this.specialtyCode,
    required this.acceptsMinorLimits,
    required this.slotCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['unit_id'] = Variable<int>(unitId);
    map['post_title'] = Variable<String>(postTitle);
    map['specialty_code'] = Variable<String>(specialtyCode);
    map['accepts_minor_limits'] = Variable<bool>(acceptsMinorLimits);
    map['slot_count'] = Variable<int>(slotCount);
    return map;
  }

  PostRowsCompanion toCompanion(bool nullToAbsent) {
    return PostRowsCompanion(
      id: Value(id),
      unitId: Value(unitId),
      postTitle: Value(postTitle),
      specialtyCode: Value(specialtyCode),
      acceptsMinorLimits: Value(acceptsMinorLimits),
      slotCount: Value(slotCount),
    );
  }

  factory PostRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PostRow(
      id: serializer.fromJson<int>(json['id']),
      unitId: serializer.fromJson<int>(json['unitId']),
      postTitle: serializer.fromJson<String>(json['postTitle']),
      specialtyCode: serializer.fromJson<String>(json['specialtyCode']),
      acceptsMinorLimits: serializer.fromJson<bool>(json['acceptsMinorLimits']),
      slotCount: serializer.fromJson<int>(json['slotCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'unitId': serializer.toJson<int>(unitId),
      'postTitle': serializer.toJson<String>(postTitle),
      'specialtyCode': serializer.toJson<String>(specialtyCode),
      'acceptsMinorLimits': serializer.toJson<bool>(acceptsMinorLimits),
      'slotCount': serializer.toJson<int>(slotCount),
    };
  }

  PostRow copyWith({
    int? id,
    int? unitId,
    String? postTitle,
    String? specialtyCode,
    bool? acceptsMinorLimits,
    int? slotCount,
  }) => PostRow(
    id: id ?? this.id,
    unitId: unitId ?? this.unitId,
    postTitle: postTitle ?? this.postTitle,
    specialtyCode: specialtyCode ?? this.specialtyCode,
    acceptsMinorLimits: acceptsMinorLimits ?? this.acceptsMinorLimits,
    slotCount: slotCount ?? this.slotCount,
  );
  PostRow copyWithCompanion(PostRowsCompanion data) {
    return PostRow(
      id: data.id.present ? data.id.value : this.id,
      unitId: data.unitId.present ? data.unitId.value : this.unitId,
      postTitle: data.postTitle.present ? data.postTitle.value : this.postTitle,
      specialtyCode: data.specialtyCode.present
          ? data.specialtyCode.value
          : this.specialtyCode,
      acceptsMinorLimits: data.acceptsMinorLimits.present
          ? data.acceptsMinorLimits.value
          : this.acceptsMinorLimits,
      slotCount: data.slotCount.present ? data.slotCount.value : this.slotCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PostRow(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('postTitle: $postTitle, ')
          ..write('specialtyCode: $specialtyCode, ')
          ..write('acceptsMinorLimits: $acceptsMinorLimits, ')
          ..write('slotCount: $slotCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    unitId,
    postTitle,
    specialtyCode,
    acceptsMinorLimits,
    slotCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PostRow &&
          other.id == this.id &&
          other.unitId == this.unitId &&
          other.postTitle == this.postTitle &&
          other.specialtyCode == this.specialtyCode &&
          other.acceptsMinorLimits == this.acceptsMinorLimits &&
          other.slotCount == this.slotCount);
}

class PostRowsCompanion extends UpdateCompanion<PostRow> {
  final Value<int> id;
  final Value<int> unitId;
  final Value<String> postTitle;
  final Value<String> specialtyCode;
  final Value<bool> acceptsMinorLimits;
  final Value<int> slotCount;
  final Value<int> rowid;
  const PostRowsCompanion({
    this.id = const Value.absent(),
    this.unitId = const Value.absent(),
    this.postTitle = const Value.absent(),
    this.specialtyCode = const Value.absent(),
    this.acceptsMinorLimits = const Value.absent(),
    this.slotCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PostRowsCompanion.insert({
    required int id,
    required int unitId,
    required String postTitle,
    required String specialtyCode,
    required bool acceptsMinorLimits,
    required int slotCount,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       unitId = Value(unitId),
       postTitle = Value(postTitle),
       specialtyCode = Value(specialtyCode),
       acceptsMinorLimits = Value(acceptsMinorLimits),
       slotCount = Value(slotCount);
  static Insertable<PostRow> custom({
    Expression<int>? id,
    Expression<int>? unitId,
    Expression<String>? postTitle,
    Expression<String>? specialtyCode,
    Expression<bool>? acceptsMinorLimits,
    Expression<int>? slotCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unitId != null) 'unit_id': unitId,
      if (postTitle != null) 'post_title': postTitle,
      if (specialtyCode != null) 'specialty_code': specialtyCode,
      if (acceptsMinorLimits != null)
        'accepts_minor_limits': acceptsMinorLimits,
      if (slotCount != null) 'slot_count': slotCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PostRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? unitId,
    Value<String>? postTitle,
    Value<String>? specialtyCode,
    Value<bool>? acceptsMinorLimits,
    Value<int>? slotCount,
    Value<int>? rowid,
  }) {
    return PostRowsCompanion(
      id: id ?? this.id,
      unitId: unitId ?? this.unitId,
      postTitle: postTitle ?? this.postTitle,
      specialtyCode: specialtyCode ?? this.specialtyCode,
      acceptsMinorLimits: acceptsMinorLimits ?? this.acceptsMinorLimits,
      slotCount: slotCount ?? this.slotCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (unitId.present) {
      map['unit_id'] = Variable<int>(unitId.value);
    }
    if (postTitle.present) {
      map['post_title'] = Variable<String>(postTitle.value);
    }
    if (specialtyCode.present) {
      map['specialty_code'] = Variable<String>(specialtyCode.value);
    }
    if (acceptsMinorLimits.present) {
      map['accepts_minor_limits'] = Variable<bool>(acceptsMinorLimits.value);
    }
    if (slotCount.present) {
      map['slot_count'] = Variable<int>(slotCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PostRowsCompanion(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('postTitle: $postTitle, ')
          ..write('specialtyCode: $specialtyCode, ')
          ..write('acceptsMinorLimits: $acceptsMinorLimits, ')
          ..write('slotCount: $slotCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExaminationRowsTable extends ExaminationRows
    with TableInfo<$ExaminationRowsTable, ExaminationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExaminationRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conscriptIdMeta = const VerificationMeta(
    'conscriptId',
  );
  @override
  late final GeneratedColumn<int> conscriptId = GeneratedColumn<int>(
    'conscript_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doctorIdMeta = const VerificationMeta(
    'doctorId',
  );
  @override
  late final GeneratedColumn<int> doctorId = GeneratedColumn<int>(
    'doctor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _examDateMeta = const VerificationMeta(
    'examDate',
  );
  @override
  late final GeneratedColumn<DateTime> examDate = GeneratedColumn<DateTime>(
    'exam_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partialFitnessMeta = const VerificationMeta(
    'partialFitness',
  );
  @override
  late final GeneratedColumn<int> partialFitness = GeneratedColumn<int>(
    'partial_fitness',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conclusionMeta = const VerificationMeta(
    'conclusion',
  );
  @override
  late final GeneratedColumn<String> conclusion = GeneratedColumn<String>(
    'conclusion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    conscriptId,
    doctorId,
    examDate,
    partialFitness,
    conclusion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'examination_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExaminationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('conscript_id')) {
      context.handle(
        _conscriptIdMeta,
        conscriptId.isAcceptableOrUnknown(
          data['conscript_id']!,
          _conscriptIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conscriptIdMeta);
    }
    if (data.containsKey('doctor_id')) {
      context.handle(
        _doctorIdMeta,
        doctorId.isAcceptableOrUnknown(data['doctor_id']!, _doctorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_doctorIdMeta);
    }
    if (data.containsKey('exam_date')) {
      context.handle(
        _examDateMeta,
        examDate.isAcceptableOrUnknown(data['exam_date']!, _examDateMeta),
      );
    } else if (isInserting) {
      context.missing(_examDateMeta);
    }
    if (data.containsKey('partial_fitness')) {
      context.handle(
        _partialFitnessMeta,
        partialFitness.isAcceptableOrUnknown(
          data['partial_fitness']!,
          _partialFitnessMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_partialFitnessMeta);
    }
    if (data.containsKey('conclusion')) {
      context.handle(
        _conclusionMeta,
        conclusion.isAcceptableOrUnknown(data['conclusion']!, _conclusionMeta),
      );
    } else if (isInserting) {
      context.missing(_conclusionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {conscriptId, doctorId},
  ];
  @override
  ExaminationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExaminationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      conscriptId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conscript_id'],
      )!,
      doctorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}doctor_id'],
      )!,
      examDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}exam_date'],
      )!,
      partialFitness: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}partial_fitness'],
      )!,
      conclusion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conclusion'],
      )!,
    );
  }

  @override
  $ExaminationRowsTable createAlias(String alias) {
    return $ExaminationRowsTable(attachedDatabase, alias);
  }
}

class ExaminationRow extends DataClass implements Insertable<ExaminationRow> {
  final int id;
  final int conscriptId;
  final int doctorId;
  final DateTime examDate;
  final int partialFitness;
  final String conclusion;
  const ExaminationRow({
    required this.id,
    required this.conscriptId,
    required this.doctorId,
    required this.examDate,
    required this.partialFitness,
    required this.conclusion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['conscript_id'] = Variable<int>(conscriptId);
    map['doctor_id'] = Variable<int>(doctorId);
    map['exam_date'] = Variable<DateTime>(examDate);
    map['partial_fitness'] = Variable<int>(partialFitness);
    map['conclusion'] = Variable<String>(conclusion);
    return map;
  }

  ExaminationRowsCompanion toCompanion(bool nullToAbsent) {
    return ExaminationRowsCompanion(
      id: Value(id),
      conscriptId: Value(conscriptId),
      doctorId: Value(doctorId),
      examDate: Value(examDate),
      partialFitness: Value(partialFitness),
      conclusion: Value(conclusion),
    );
  }

  factory ExaminationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExaminationRow(
      id: serializer.fromJson<int>(json['id']),
      conscriptId: serializer.fromJson<int>(json['conscriptId']),
      doctorId: serializer.fromJson<int>(json['doctorId']),
      examDate: serializer.fromJson<DateTime>(json['examDate']),
      partialFitness: serializer.fromJson<int>(json['partialFitness']),
      conclusion: serializer.fromJson<String>(json['conclusion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'conscriptId': serializer.toJson<int>(conscriptId),
      'doctorId': serializer.toJson<int>(doctorId),
      'examDate': serializer.toJson<DateTime>(examDate),
      'partialFitness': serializer.toJson<int>(partialFitness),
      'conclusion': serializer.toJson<String>(conclusion),
    };
  }

  ExaminationRow copyWith({
    int? id,
    int? conscriptId,
    int? doctorId,
    DateTime? examDate,
    int? partialFitness,
    String? conclusion,
  }) => ExaminationRow(
    id: id ?? this.id,
    conscriptId: conscriptId ?? this.conscriptId,
    doctorId: doctorId ?? this.doctorId,
    examDate: examDate ?? this.examDate,
    partialFitness: partialFitness ?? this.partialFitness,
    conclusion: conclusion ?? this.conclusion,
  );
  ExaminationRow copyWithCompanion(ExaminationRowsCompanion data) {
    return ExaminationRow(
      id: data.id.present ? data.id.value : this.id,
      conscriptId: data.conscriptId.present
          ? data.conscriptId.value
          : this.conscriptId,
      doctorId: data.doctorId.present ? data.doctorId.value : this.doctorId,
      examDate: data.examDate.present ? data.examDate.value : this.examDate,
      partialFitness: data.partialFitness.present
          ? data.partialFitness.value
          : this.partialFitness,
      conclusion: data.conclusion.present
          ? data.conclusion.value
          : this.conclusion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationRow(')
          ..write('id: $id, ')
          ..write('conscriptId: $conscriptId, ')
          ..write('doctorId: $doctorId, ')
          ..write('examDate: $examDate, ')
          ..write('partialFitness: $partialFitness, ')
          ..write('conclusion: $conclusion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    conscriptId,
    doctorId,
    examDate,
    partialFitness,
    conclusion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExaminationRow &&
          other.id == this.id &&
          other.conscriptId == this.conscriptId &&
          other.doctorId == this.doctorId &&
          other.examDate == this.examDate &&
          other.partialFitness == this.partialFitness &&
          other.conclusion == this.conclusion);
}

class ExaminationRowsCompanion extends UpdateCompanion<ExaminationRow> {
  final Value<int> id;
  final Value<int> conscriptId;
  final Value<int> doctorId;
  final Value<DateTime> examDate;
  final Value<int> partialFitness;
  final Value<String> conclusion;
  final Value<int> rowid;
  const ExaminationRowsCompanion({
    this.id = const Value.absent(),
    this.conscriptId = const Value.absent(),
    this.doctorId = const Value.absent(),
    this.examDate = const Value.absent(),
    this.partialFitness = const Value.absent(),
    this.conclusion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExaminationRowsCompanion.insert({
    required int id,
    required int conscriptId,
    required int doctorId,
    required DateTime examDate,
    required int partialFitness,
    required String conclusion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       conscriptId = Value(conscriptId),
       doctorId = Value(doctorId),
       examDate = Value(examDate),
       partialFitness = Value(partialFitness),
       conclusion = Value(conclusion);
  static Insertable<ExaminationRow> custom({
    Expression<int>? id,
    Expression<int>? conscriptId,
    Expression<int>? doctorId,
    Expression<DateTime>? examDate,
    Expression<int>? partialFitness,
    Expression<String>? conclusion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conscriptId != null) 'conscript_id': conscriptId,
      if (doctorId != null) 'doctor_id': doctorId,
      if (examDate != null) 'exam_date': examDate,
      if (partialFitness != null) 'partial_fitness': partialFitness,
      if (conclusion != null) 'conclusion': conclusion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExaminationRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? conscriptId,
    Value<int>? doctorId,
    Value<DateTime>? examDate,
    Value<int>? partialFitness,
    Value<String>? conclusion,
    Value<int>? rowid,
  }) {
    return ExaminationRowsCompanion(
      id: id ?? this.id,
      conscriptId: conscriptId ?? this.conscriptId,
      doctorId: doctorId ?? this.doctorId,
      examDate: examDate ?? this.examDate,
      partialFitness: partialFitness ?? this.partialFitness,
      conclusion: conclusion ?? this.conclusion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (conscriptId.present) {
      map['conscript_id'] = Variable<int>(conscriptId.value);
    }
    if (doctorId.present) {
      map['doctor_id'] = Variable<int>(doctorId.value);
    }
    if (examDate.present) {
      map['exam_date'] = Variable<DateTime>(examDate.value);
    }
    if (partialFitness.present) {
      map['partial_fitness'] = Variable<int>(partialFitness.value);
    }
    if (conclusion.present) {
      map['conclusion'] = Variable<String>(conclusion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExaminationRowsCompanion(')
          ..write('id: $id, ')
          ..write('conscriptId: $conscriptId, ')
          ..write('doctorId: $doctorId, ')
          ..write('examDate: $examDate, ')
          ..write('partialFitness: $partialFitness, ')
          ..write('conclusion: $conclusion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AssignmentRowsTable extends AssignmentRows
    with TableInfo<$AssignmentRowsTable, AssignmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AssignmentRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conscriptIdMeta = const VerificationMeta(
    'conscriptId',
  );
  @override
  late final GeneratedColumn<int> conscriptId = GeneratedColumn<int>(
    'conscript_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _postIdMeta = const VerificationMeta('postId');
  @override
  late final GeneratedColumn<int> postId = GeneratedColumn<int>(
    'post_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<int> employeeId = GeneratedColumn<int>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assignedOnMeta = const VerificationMeta(
    'assignedOn',
  );
  @override
  late final GeneratedColumn<DateTime> assignedOn = GeneratedColumn<DateTime>(
    'assigned_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderNumberMeta = const VerificationMeta(
    'orderNumber',
  );
  @override
  late final GeneratedColumn<String> orderNumber = GeneratedColumn<String>(
    'order_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    conscriptId,
    postId,
    employeeId,
    assignedOn,
    orderNumber,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'assignment_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<AssignmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('conscript_id')) {
      context.handle(
        _conscriptIdMeta,
        conscriptId.isAcceptableOrUnknown(
          data['conscript_id']!,
          _conscriptIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conscriptIdMeta);
    }
    if (data.containsKey('post_id')) {
      context.handle(
        _postIdMeta,
        postId.isAcceptableOrUnknown(data['post_id']!, _postIdMeta),
      );
    } else if (isInserting) {
      context.missing(_postIdMeta);
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('assigned_on')) {
      context.handle(
        _assignedOnMeta,
        assignedOn.isAcceptableOrUnknown(data['assigned_on']!, _assignedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_assignedOnMeta);
    }
    if (data.containsKey('order_number')) {
      context.handle(
        _orderNumberMeta,
        orderNumber.isAcceptableOrUnknown(
          data['order_number']!,
          _orderNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderNumberMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  AssignmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AssignmentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      conscriptId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conscript_id'],
      )!,
      postId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}post_id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_id'],
      )!,
      assignedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}assigned_on'],
      )!,
      orderNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_number'],
      )!,
    );
  }

  @override
  $AssignmentRowsTable createAlias(String alias) {
    return $AssignmentRowsTable(attachedDatabase, alias);
  }
}

class AssignmentRow extends DataClass implements Insertable<AssignmentRow> {
  final int id;
  final int conscriptId;
  final int postId;
  final int employeeId;
  final DateTime assignedOn;
  final String orderNumber;
  const AssignmentRow({
    required this.id,
    required this.conscriptId,
    required this.postId,
    required this.employeeId,
    required this.assignedOn,
    required this.orderNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['conscript_id'] = Variable<int>(conscriptId);
    map['post_id'] = Variable<int>(postId);
    map['employee_id'] = Variable<int>(employeeId);
    map['assigned_on'] = Variable<DateTime>(assignedOn);
    map['order_number'] = Variable<String>(orderNumber);
    return map;
  }

  AssignmentRowsCompanion toCompanion(bool nullToAbsent) {
    return AssignmentRowsCompanion(
      id: Value(id),
      conscriptId: Value(conscriptId),
      postId: Value(postId),
      employeeId: Value(employeeId),
      assignedOn: Value(assignedOn),
      orderNumber: Value(orderNumber),
    );
  }

  factory AssignmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AssignmentRow(
      id: serializer.fromJson<int>(json['id']),
      conscriptId: serializer.fromJson<int>(json['conscriptId']),
      postId: serializer.fromJson<int>(json['postId']),
      employeeId: serializer.fromJson<int>(json['employeeId']),
      assignedOn: serializer.fromJson<DateTime>(json['assignedOn']),
      orderNumber: serializer.fromJson<String>(json['orderNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'conscriptId': serializer.toJson<int>(conscriptId),
      'postId': serializer.toJson<int>(postId),
      'employeeId': serializer.toJson<int>(employeeId),
      'assignedOn': serializer.toJson<DateTime>(assignedOn),
      'orderNumber': serializer.toJson<String>(orderNumber),
    };
  }

  AssignmentRow copyWith({
    int? id,
    int? conscriptId,
    int? postId,
    int? employeeId,
    DateTime? assignedOn,
    String? orderNumber,
  }) => AssignmentRow(
    id: id ?? this.id,
    conscriptId: conscriptId ?? this.conscriptId,
    postId: postId ?? this.postId,
    employeeId: employeeId ?? this.employeeId,
    assignedOn: assignedOn ?? this.assignedOn,
    orderNumber: orderNumber ?? this.orderNumber,
  );
  AssignmentRow copyWithCompanion(AssignmentRowsCompanion data) {
    return AssignmentRow(
      id: data.id.present ? data.id.value : this.id,
      conscriptId: data.conscriptId.present
          ? data.conscriptId.value
          : this.conscriptId,
      postId: data.postId.present ? data.postId.value : this.postId,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      assignedOn: data.assignedOn.present
          ? data.assignedOn.value
          : this.assignedOn,
      orderNumber: data.orderNumber.present
          ? data.orderNumber.value
          : this.orderNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AssignmentRow(')
          ..write('id: $id, ')
          ..write('conscriptId: $conscriptId, ')
          ..write('postId: $postId, ')
          ..write('employeeId: $employeeId, ')
          ..write('assignedOn: $assignedOn, ')
          ..write('orderNumber: $orderNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, conscriptId, postId, employeeId, assignedOn, orderNumber);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AssignmentRow &&
          other.id == this.id &&
          other.conscriptId == this.conscriptId &&
          other.postId == this.postId &&
          other.employeeId == this.employeeId &&
          other.assignedOn == this.assignedOn &&
          other.orderNumber == this.orderNumber);
}

class AssignmentRowsCompanion extends UpdateCompanion<AssignmentRow> {
  final Value<int> id;
  final Value<int> conscriptId;
  final Value<int> postId;
  final Value<int> employeeId;
  final Value<DateTime> assignedOn;
  final Value<String> orderNumber;
  final Value<int> rowid;
  const AssignmentRowsCompanion({
    this.id = const Value.absent(),
    this.conscriptId = const Value.absent(),
    this.postId = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.assignedOn = const Value.absent(),
    this.orderNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AssignmentRowsCompanion.insert({
    required int id,
    required int conscriptId,
    required int postId,
    required int employeeId,
    required DateTime assignedOn,
    required String orderNumber,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       conscriptId = Value(conscriptId),
       postId = Value(postId),
       employeeId = Value(employeeId),
       assignedOn = Value(assignedOn),
       orderNumber = Value(orderNumber);
  static Insertable<AssignmentRow> custom({
    Expression<int>? id,
    Expression<int>? conscriptId,
    Expression<int>? postId,
    Expression<int>? employeeId,
    Expression<DateTime>? assignedOn,
    Expression<String>? orderNumber,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conscriptId != null) 'conscript_id': conscriptId,
      if (postId != null) 'post_id': postId,
      if (employeeId != null) 'employee_id': employeeId,
      if (assignedOn != null) 'assigned_on': assignedOn,
      if (orderNumber != null) 'order_number': orderNumber,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AssignmentRowsCompanion copyWith({
    Value<int>? id,
    Value<int>? conscriptId,
    Value<int>? postId,
    Value<int>? employeeId,
    Value<DateTime>? assignedOn,
    Value<String>? orderNumber,
    Value<int>? rowid,
  }) {
    return AssignmentRowsCompanion(
      id: id ?? this.id,
      conscriptId: conscriptId ?? this.conscriptId,
      postId: postId ?? this.postId,
      employeeId: employeeId ?? this.employeeId,
      assignedOn: assignedOn ?? this.assignedOn,
      orderNumber: orderNumber ?? this.orderNumber,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (conscriptId.present) {
      map['conscript_id'] = Variable<int>(conscriptId.value);
    }
    if (postId.present) {
      map['post_id'] = Variable<int>(postId.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<int>(employeeId.value);
    }
    if (assignedOn.present) {
      map['assigned_on'] = Variable<DateTime>(assignedOn.value);
    }
    if (orderNumber.present) {
      map['order_number'] = Variable<String>(orderNumber.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AssignmentRowsCompanion(')
          ..write('id: $id, ')
          ..write('conscriptId: $conscriptId, ')
          ..write('postId: $postId, ')
          ..write('employeeId: $employeeId, ')
          ..write('assignedOn: $assignedOn, ')
          ..write('orderNumber: $orderNumber, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IdSequenceRowsTable extends IdSequenceRows
    with TableInfo<$IdSequenceRowsTable, IdSequenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IdSequenceRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextIdMeta = const VerificationMeta('nextId');
  @override
  late final GeneratedColumn<int> nextId = GeneratedColumn<int>(
    'next_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, nextId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'id_sequence_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<IdSequenceRow> instance, {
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
    if (data.containsKey('next_id')) {
      context.handle(
        _nextIdMeta,
        nextId.isAcceptableOrUnknown(data['next_id']!, _nextIdMeta),
      );
    } else if (isInserting) {
      context.missing(_nextIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  IdSequenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IdSequenceRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      nextId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_id'],
      )!,
    );
  }

  @override
  $IdSequenceRowsTable createAlias(String alias) {
    return $IdSequenceRowsTable(attachedDatabase, alias);
  }
}

class IdSequenceRow extends DataClass implements Insertable<IdSequenceRow> {
  final String key;
  final int nextId;
  const IdSequenceRow({required this.key, required this.nextId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['next_id'] = Variable<int>(nextId);
    return map;
  }

  IdSequenceRowsCompanion toCompanion(bool nullToAbsent) {
    return IdSequenceRowsCompanion(key: Value(key), nextId: Value(nextId));
  }

  factory IdSequenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IdSequenceRow(
      key: serializer.fromJson<String>(json['key']),
      nextId: serializer.fromJson<int>(json['nextId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'nextId': serializer.toJson<int>(nextId),
    };
  }

  IdSequenceRow copyWith({String? key, int? nextId}) =>
      IdSequenceRow(key: key ?? this.key, nextId: nextId ?? this.nextId);
  IdSequenceRow copyWithCompanion(IdSequenceRowsCompanion data) {
    return IdSequenceRow(
      key: data.key.present ? data.key.value : this.key,
      nextId: data.nextId.present ? data.nextId.value : this.nextId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IdSequenceRow(')
          ..write('key: $key, ')
          ..write('nextId: $nextId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, nextId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IdSequenceRow &&
          other.key == this.key &&
          other.nextId == this.nextId);
}

class IdSequenceRowsCompanion extends UpdateCompanion<IdSequenceRow> {
  final Value<String> key;
  final Value<int> nextId;
  final Value<int> rowid;
  const IdSequenceRowsCompanion({
    this.key = const Value.absent(),
    this.nextId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IdSequenceRowsCompanion.insert({
    required String key,
    required int nextId,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       nextId = Value(nextId);
  static Insertable<IdSequenceRow> custom({
    Expression<String>? key,
    Expression<int>? nextId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (nextId != null) 'next_id': nextId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IdSequenceRowsCompanion copyWith({
    Value<String>? key,
    Value<int>? nextId,
    Value<int>? rowid,
  }) {
    return IdSequenceRowsCompanion(
      key: key ?? this.key,
      nextId: nextId ?? this.nextId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (nextId.present) {
      map['next_id'] = Variable<int>(nextId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IdSequenceRowsCompanion(')
          ..write('key: $key, ')
          ..write('nextId: $nextId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CommissariatRowsTable commissariatRows = $CommissariatRowsTable(
    this,
  );
  late final $EmployeeRowsTable employeeRows = $EmployeeRowsTable(this);
  late final $DoctorRowsTable doctorRows = $DoctorRowsTable(this);
  late final $ConscriptRowsTable conscriptRows = $ConscriptRowsTable(this);
  late final $UnitRowsTable unitRows = $UnitRowsTable(this);
  late final $PostRowsTable postRows = $PostRowsTable(this);
  late final $ExaminationRowsTable examinationRows = $ExaminationRowsTable(
    this,
  );
  late final $AssignmentRowsTable assignmentRows = $AssignmentRowsTable(this);
  late final $IdSequenceRowsTable idSequenceRows = $IdSequenceRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    commissariatRows,
    employeeRows,
    doctorRows,
    conscriptRows,
    unitRows,
    postRows,
    examinationRows,
    assignmentRows,
    idSequenceRows,
  ];
}

typedef $$CommissariatRowsTableCreateCompanionBuilder =
    CommissariatRowsCompanion Function({
      Value<int> id,
      required String name,
      required String address,
      required String phone,
    });
typedef $$CommissariatRowsTableUpdateCompanionBuilder =
    CommissariatRowsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> address,
      Value<String> phone,
    });

class $$CommissariatRowsTableFilterComposer
    extends Composer<_$AppDatabase, $CommissariatRowsTable> {
  $$CommissariatRowsTableFilterComposer({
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

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CommissariatRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $CommissariatRowsTable> {
  $$CommissariatRowsTableOrderingComposer({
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

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CommissariatRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CommissariatRowsTable> {
  $$CommissariatRowsTableAnnotationComposer({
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

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);
}

class $$CommissariatRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CommissariatRowsTable,
          CommissariatRow,
          $$CommissariatRowsTableFilterComposer,
          $$CommissariatRowsTableOrderingComposer,
          $$CommissariatRowsTableAnnotationComposer,
          $$CommissariatRowsTableCreateCompanionBuilder,
          $$CommissariatRowsTableUpdateCompanionBuilder,
          (
            CommissariatRow,
            BaseReferences<
              _$AppDatabase,
              $CommissariatRowsTable,
              CommissariatRow
            >,
          ),
          CommissariatRow,
          PrefetchHooks Function()
        > {
  $$CommissariatRowsTableTableManager(
    _$AppDatabase db,
    $CommissariatRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CommissariatRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CommissariatRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CommissariatRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> phone = const Value.absent(),
              }) => CommissariatRowsCompanion(
                id: id,
                name: name,
                address: address,
                phone: phone,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String address,
                required String phone,
              }) => CommissariatRowsCompanion.insert(
                id: id,
                name: name,
                address: address,
                phone: phone,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CommissariatRowsTable, CommissariatRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CommissariatRowsTable,
                    CommissariatRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CommissariatRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CommissariatRowsTable,
      CommissariatRow,
      $$CommissariatRowsTableFilterComposer,
      $$CommissariatRowsTableOrderingComposer,
      $$CommissariatRowsTableAnnotationComposer,
      $$CommissariatRowsTableCreateCompanionBuilder,
      $$CommissariatRowsTableUpdateCompanionBuilder,
      (
        CommissariatRow,
        BaseReferences<_$AppDatabase, $CommissariatRowsTable, CommissariatRow>,
      ),
      CommissariatRow,
      PrefetchHooks Function()
    >;
typedef $$EmployeeRowsTableCreateCompanionBuilder =
    EmployeeRowsCompanion Function({
      required int id,
      required String lastName,
      required String firstName,
      required String middleName,
      required DateTime birthDate,
      required int role,
      required String phone,
      Value<int> rowid,
    });
typedef $$EmployeeRowsTableUpdateCompanionBuilder =
    EmployeeRowsCompanion Function({
      Value<int> id,
      Value<String> lastName,
      Value<String> firstName,
      Value<String> middleName,
      Value<DateTime> birthDate,
      Value<int> role,
      Value<String> phone,
      Value<int> rowid,
    });

class $$EmployeeRowsTableFilterComposer
    extends Composer<_$AppDatabase, $EmployeeRowsTable> {
  $$EmployeeRowsTableFilterComposer({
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

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EmployeeRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $EmployeeRowsTable> {
  $$EmployeeRowsTableOrderingComposer({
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

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmployeeRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmployeeRowsTable> {
  $$EmployeeRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<int> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);
}

class $$EmployeeRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmployeeRowsTable,
          EmployeeRow,
          $$EmployeeRowsTableFilterComposer,
          $$EmployeeRowsTableOrderingComposer,
          $$EmployeeRowsTableAnnotationComposer,
          $$EmployeeRowsTableCreateCompanionBuilder,
          $$EmployeeRowsTableUpdateCompanionBuilder,
          (
            EmployeeRow,
            BaseReferences<_$AppDatabase, $EmployeeRowsTable, EmployeeRow>,
          ),
          EmployeeRow,
          PrefetchHooks Function()
        > {
  $$EmployeeRowsTableTableManager(_$AppDatabase db, $EmployeeRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmployeeRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmployeeRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmployeeRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String> middleName = const Value.absent(),
                Value<DateTime> birthDate = const Value.absent(),
                Value<int> role = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmployeeRowsCompanion(
                id: id,
                lastName: lastName,
                firstName: firstName,
                middleName: middleName,
                birthDate: birthDate,
                role: role,
                phone: phone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int id,
                required String lastName,
                required String firstName,
                required String middleName,
                required DateTime birthDate,
                required int role,
                required String phone,
                Value<int> rowid = const Value.absent(),
              }) => EmployeeRowsCompanion.insert(
                id: id,
                lastName: lastName,
                firstName: firstName,
                middleName: middleName,
                birthDate: birthDate,
                role: role,
                phone: phone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EmployeeRowsTable, EmployeeRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $EmployeeRowsTable,
                    EmployeeRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EmployeeRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmployeeRowsTable,
      EmployeeRow,
      $$EmployeeRowsTableFilterComposer,
      $$EmployeeRowsTableOrderingComposer,
      $$EmployeeRowsTableAnnotationComposer,
      $$EmployeeRowsTableCreateCompanionBuilder,
      $$EmployeeRowsTableUpdateCompanionBuilder,
      (
        EmployeeRow,
        BaseReferences<_$AppDatabase, $EmployeeRowsTable, EmployeeRow>,
      ),
      EmployeeRow,
      PrefetchHooks Function()
    >;
typedef $$DoctorRowsTableCreateCompanionBuilder = DoctorRowsCompanion Function({
  required int id,
  required String lastName,
  required String firstName,
  required String middleName,
  required DateTime birthDate,
  required int specialty,
  required int yearsOfPractice,
  Value<int> rowid,
});
typedef $$DoctorRowsTableUpdateCompanionBuilder = DoctorRowsCompanion Function({
  Value<int> id,
  Value<String> lastName,
  Value<String> firstName,
  Value<String> middleName,
  Value<DateTime> birthDate,
  Value<int> specialty,
  Value<int> yearsOfPractice,
  Value<int> rowid,
});

class $$DoctorRowsTableFilterComposer
    extends Composer<_$AppDatabase, $DoctorRowsTable> {
  $$DoctorRowsTableFilterComposer({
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

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get specialty => $composableBuilder(
    column: $table.specialty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get yearsOfPractice => $composableBuilder(
    column: $table.yearsOfPractice,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DoctorRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $DoctorRowsTable> {
  $$DoctorRowsTableOrderingComposer({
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

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get specialty => $composableBuilder(
    column: $table.specialty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get yearsOfPractice => $composableBuilder(
    column: $table.yearsOfPractice,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DoctorRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoctorRowsTable> {
  $$DoctorRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<int> get specialty =>
      $composableBuilder(column: $table.specialty, builder: (column) => column);

  GeneratedColumn<int> get yearsOfPractice => $composableBuilder(
    column: $table.yearsOfPractice,
    builder: (column) => column,
  );
}

class $$DoctorRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoctorRowsTable,
          DoctorRow,
          $$DoctorRowsTableFilterComposer,
          $$DoctorRowsTableOrderingComposer,
          $$DoctorRowsTableAnnotationComposer,
          $$DoctorRowsTableCreateCompanionBuilder,
          $$DoctorRowsTableUpdateCompanionBuilder,
          (
            DoctorRow,
            BaseReferences<_$AppDatabase, $DoctorRowsTable, DoctorRow>,
          ),
          DoctorRow,
          PrefetchHooks Function()
        > {
  $$DoctorRowsTableTableManager(_$AppDatabase db, $DoctorRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoctorRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoctorRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoctorRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String> middleName = const Value.absent(),
                Value<DateTime> birthDate = const Value.absent(),
                Value<int> specialty = const Value.absent(),
                Value<int> yearsOfPractice = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DoctorRowsCompanion(
                id: id,
                lastName: lastName,
                firstName: firstName,
                middleName: middleName,
                birthDate: birthDate,
                specialty: specialty,
                yearsOfPractice: yearsOfPractice,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int id,
                required String lastName,
                required String firstName,
                required String middleName,
                required DateTime birthDate,
                required int specialty,
                required int yearsOfPractice,
                Value<int> rowid = const Value.absent(),
              }) => DoctorRowsCompanion.insert(
                id: id,
                lastName: lastName,
                firstName: firstName,
                middleName: middleName,
                birthDate: birthDate,
                specialty: specialty,
                yearsOfPractice: yearsOfPractice,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DoctorRowsTable, DoctorRow>(table),
                  BaseReferences<_$AppDatabase, $DoctorRowsTable, DoctorRow>(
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

typedef $$DoctorRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoctorRowsTable,
      DoctorRow,
      $$DoctorRowsTableFilterComposer,
      $$DoctorRowsTableOrderingComposer,
      $$DoctorRowsTableAnnotationComposer,
      $$DoctorRowsTableCreateCompanionBuilder,
      $$DoctorRowsTableUpdateCompanionBuilder,
      (DoctorRow, BaseReferences<_$AppDatabase, $DoctorRowsTable, DoctorRow>),
      DoctorRow,
      PrefetchHooks Function()
    >;
typedef $$ConscriptRowsTableCreateCompanionBuilder =
    ConscriptRowsCompanion Function({
      required int id,
      required String lastName,
      required String firstName,
      required String middleName,
      required DateTime birthDate,
      required String address,
      required String education,
      required String specialtyCode,
      Value<int?> fitness,
      required int status,
      Value<int> rowid,
    });
typedef $$ConscriptRowsTableUpdateCompanionBuilder =
    ConscriptRowsCompanion Function({
      Value<int> id,
      Value<String> lastName,
      Value<String> firstName,
      Value<String> middleName,
      Value<DateTime> birthDate,
      Value<String> address,
      Value<String> education,
      Value<String> specialtyCode,
      Value<int?> fitness,
      Value<int> status,
      Value<int> rowid,
    });

class $$ConscriptRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ConscriptRowsTable> {
  $$ConscriptRowsTableFilterComposer({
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

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get education => $composableBuilder(
    column: $table.education,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get specialtyCode => $composableBuilder(
    column: $table.specialtyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fitness => $composableBuilder(
    column: $table.fitness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConscriptRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConscriptRowsTable> {
  $$ConscriptRowsTableOrderingComposer({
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

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get education => $composableBuilder(
    column: $table.education,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get specialtyCode => $composableBuilder(
    column: $table.specialtyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fitness => $composableBuilder(
    column: $table.fitness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConscriptRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConscriptRowsTable> {
  $$ConscriptRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get middleName => $composableBuilder(
    column: $table.middleName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get education =>
      $composableBuilder(column: $table.education, builder: (column) => column);

  GeneratedColumn<String> get specialtyCode => $composableBuilder(
    column: $table.specialtyCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fitness =>
      $composableBuilder(column: $table.fitness, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$ConscriptRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConscriptRowsTable,
          ConscriptRow,
          $$ConscriptRowsTableFilterComposer,
          $$ConscriptRowsTableOrderingComposer,
          $$ConscriptRowsTableAnnotationComposer,
          $$ConscriptRowsTableCreateCompanionBuilder,
          $$ConscriptRowsTableUpdateCompanionBuilder,
          (
            ConscriptRow,
            BaseReferences<_$AppDatabase, $ConscriptRowsTable, ConscriptRow>,
          ),
          ConscriptRow,
          PrefetchHooks Function()
        > {
  $$ConscriptRowsTableTableManager(_$AppDatabase db, $ConscriptRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConscriptRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConscriptRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConscriptRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String> middleName = const Value.absent(),
                Value<DateTime> birthDate = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> education = const Value.absent(),
                Value<String> specialtyCode = const Value.absent(),
                Value<int?> fitness = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConscriptRowsCompanion(
                id: id,
                lastName: lastName,
                firstName: firstName,
                middleName: middleName,
                birthDate: birthDate,
                address: address,
                education: education,
                specialtyCode: specialtyCode,
                fitness: fitness,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int id,
                required String lastName,
                required String firstName,
                required String middleName,
                required DateTime birthDate,
                required String address,
                required String education,
                required String specialtyCode,
                Value<int?> fitness = const Value.absent(),
                required int status,
                Value<int> rowid = const Value.absent(),
              }) => ConscriptRowsCompanion.insert(
                id: id,
                lastName: lastName,
                firstName: firstName,
                middleName: middleName,
                birthDate: birthDate,
                address: address,
                education: education,
                specialtyCode: specialtyCode,
                fitness: fitness,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConscriptRowsTable, ConscriptRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ConscriptRowsTable,
                    ConscriptRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConscriptRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConscriptRowsTable,
      ConscriptRow,
      $$ConscriptRowsTableFilterComposer,
      $$ConscriptRowsTableOrderingComposer,
      $$ConscriptRowsTableAnnotationComposer,
      $$ConscriptRowsTableCreateCompanionBuilder,
      $$ConscriptRowsTableUpdateCompanionBuilder,
      (
        ConscriptRow,
        BaseReferences<_$AppDatabase, $ConscriptRowsTable, ConscriptRow>,
      ),
      ConscriptRow,
      PrefetchHooks Function()
    >;
typedef $$UnitRowsTableCreateCompanionBuilder = UnitRowsCompanion Function({
  required int id,
  required String number,
  required String name,
  required int branch,
  required String locality,
  Value<int> rowid,
});
typedef $$UnitRowsTableUpdateCompanionBuilder = UnitRowsCompanion Function({
  Value<int> id,
  Value<String> number,
  Value<String> name,
  Value<int> branch,
  Value<String> locality,
  Value<int> rowid,
});

class $$UnitRowsTableFilterComposer
    extends Composer<_$AppDatabase, $UnitRowsTable> {
  $$UnitRowsTableFilterComposer({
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

  ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locality => $composableBuilder(
    column: $table.locality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UnitRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $UnitRowsTable> {
  $$UnitRowsTableOrderingComposer({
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

  ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locality => $composableBuilder(
    column: $table.locality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UnitRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UnitRowsTable> {
  $$UnitRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get locality =>
      $composableBuilder(column: $table.locality, builder: (column) => column);
}

class $$UnitRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UnitRowsTable,
          UnitRow,
          $$UnitRowsTableFilterComposer,
          $$UnitRowsTableOrderingComposer,
          $$UnitRowsTableAnnotationComposer,
          $$UnitRowsTableCreateCompanionBuilder,
          $$UnitRowsTableUpdateCompanionBuilder,
          (UnitRow, BaseReferences<_$AppDatabase, $UnitRowsTable, UnitRow>),
          UnitRow,
          PrefetchHooks Function()
        > {
  $$UnitRowsTableTableManager(_$AppDatabase db, $UnitRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UnitRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UnitRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UnitRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> number = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> branch = const Value.absent(),
                Value<String> locality = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UnitRowsCompanion(
                id: id,
                number: number,
                name: name,
                branch: branch,
                locality: locality,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int id,
                required String number,
                required String name,
                required int branch,
                required String locality,
                Value<int> rowid = const Value.absent(),
              }) => UnitRowsCompanion.insert(
                id: id,
                number: number,
                name: name,
                branch: branch,
                locality: locality,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UnitRowsTable, UnitRow>(table),
                  BaseReferences<_$AppDatabase, $UnitRowsTable, UnitRow>(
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

typedef $$UnitRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UnitRowsTable,
      UnitRow,
      $$UnitRowsTableFilterComposer,
      $$UnitRowsTableOrderingComposer,
      $$UnitRowsTableAnnotationComposer,
      $$UnitRowsTableCreateCompanionBuilder,
      $$UnitRowsTableUpdateCompanionBuilder,
      (UnitRow, BaseReferences<_$AppDatabase, $UnitRowsTable, UnitRow>),
      UnitRow,
      PrefetchHooks Function()
    >;
typedef $$PostRowsTableCreateCompanionBuilder = PostRowsCompanion Function({
  required int id,
  required int unitId,
  required String postTitle,
  required String specialtyCode,
  required bool acceptsMinorLimits,
  required int slotCount,
  Value<int> rowid,
});
typedef $$PostRowsTableUpdateCompanionBuilder = PostRowsCompanion Function({
  Value<int> id,
  Value<int> unitId,
  Value<String> postTitle,
  Value<String> specialtyCode,
  Value<bool> acceptsMinorLimits,
  Value<int> slotCount,
  Value<int> rowid,
});

class $$PostRowsTableFilterComposer
    extends Composer<_$AppDatabase, $PostRowsTable> {
  $$PostRowsTableFilterComposer({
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

  ColumnFilters<int> get unitId => $composableBuilder(
    column: $table.unitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get postTitle => $composableBuilder(
    column: $table.postTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get specialtyCode => $composableBuilder(
    column: $table.specialtyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get acceptsMinorLimits => $composableBuilder(
    column: $table.acceptsMinorLimits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slotCount => $composableBuilder(
    column: $table.slotCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PostRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $PostRowsTable> {
  $$PostRowsTableOrderingComposer({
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

  ColumnOrderings<int> get unitId => $composableBuilder(
    column: $table.unitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get postTitle => $composableBuilder(
    column: $table.postTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get specialtyCode => $composableBuilder(
    column: $table.specialtyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get acceptsMinorLimits => $composableBuilder(
    column: $table.acceptsMinorLimits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slotCount => $composableBuilder(
    column: $table.slotCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PostRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PostRowsTable> {
  $$PostRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get unitId =>
      $composableBuilder(column: $table.unitId, builder: (column) => column);

  GeneratedColumn<String> get postTitle =>
      $composableBuilder(column: $table.postTitle, builder: (column) => column);

  GeneratedColumn<String> get specialtyCode => $composableBuilder(
    column: $table.specialtyCode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get acceptsMinorLimits => $composableBuilder(
    column: $table.acceptsMinorLimits,
    builder: (column) => column,
  );

  GeneratedColumn<int> get slotCount =>
      $composableBuilder(column: $table.slotCount, builder: (column) => column);
}

class $$PostRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PostRowsTable,
          PostRow,
          $$PostRowsTableFilterComposer,
          $$PostRowsTableOrderingComposer,
          $$PostRowsTableAnnotationComposer,
          $$PostRowsTableCreateCompanionBuilder,
          $$PostRowsTableUpdateCompanionBuilder,
          (PostRow, BaseReferences<_$AppDatabase, $PostRowsTable, PostRow>),
          PostRow,
          PrefetchHooks Function()
        > {
  $$PostRowsTableTableManager(_$AppDatabase db, $PostRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PostRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PostRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PostRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> unitId = const Value.absent(),
                Value<String> postTitle = const Value.absent(),
                Value<String> specialtyCode = const Value.absent(),
                Value<bool> acceptsMinorLimits = const Value.absent(),
                Value<int> slotCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PostRowsCompanion(
                id: id,
                unitId: unitId,
                postTitle: postTitle,
                specialtyCode: specialtyCode,
                acceptsMinorLimits: acceptsMinorLimits,
                slotCount: slotCount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int id,
                required int unitId,
                required String postTitle,
                required String specialtyCode,
                required bool acceptsMinorLimits,
                required int slotCount,
                Value<int> rowid = const Value.absent(),
              }) => PostRowsCompanion.insert(
                id: id,
                unitId: unitId,
                postTitle: postTitle,
                specialtyCode: specialtyCode,
                acceptsMinorLimits: acceptsMinorLimits,
                slotCount: slotCount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PostRowsTable, PostRow>(table),
                  BaseReferences<_$AppDatabase, $PostRowsTable, PostRow>(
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

typedef $$PostRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PostRowsTable,
      PostRow,
      $$PostRowsTableFilterComposer,
      $$PostRowsTableOrderingComposer,
      $$PostRowsTableAnnotationComposer,
      $$PostRowsTableCreateCompanionBuilder,
      $$PostRowsTableUpdateCompanionBuilder,
      (PostRow, BaseReferences<_$AppDatabase, $PostRowsTable, PostRow>),
      PostRow,
      PrefetchHooks Function()
    >;
typedef $$ExaminationRowsTableCreateCompanionBuilder =
    ExaminationRowsCompanion Function({
      required int id,
      required int conscriptId,
      required int doctorId,
      required DateTime examDate,
      required int partialFitness,
      required String conclusion,
      Value<int> rowid,
    });
typedef $$ExaminationRowsTableUpdateCompanionBuilder =
    ExaminationRowsCompanion Function({
      Value<int> id,
      Value<int> conscriptId,
      Value<int> doctorId,
      Value<DateTime> examDate,
      Value<int> partialFitness,
      Value<String> conclusion,
      Value<int> rowid,
    });

class $$ExaminationRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ExaminationRowsTable> {
  $$ExaminationRowsTableFilterComposer({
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

  ColumnFilters<int> get conscriptId => $composableBuilder(
    column: $table.conscriptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get doctorId => $composableBuilder(
    column: $table.doctorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get examDate => $composableBuilder(
    column: $table.examDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partialFitness => $composableBuilder(
    column: $table.partialFitness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conclusion => $composableBuilder(
    column: $table.conclusion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExaminationRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExaminationRowsTable> {
  $$ExaminationRowsTableOrderingComposer({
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

  ColumnOrderings<int> get conscriptId => $composableBuilder(
    column: $table.conscriptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doctorId => $composableBuilder(
    column: $table.doctorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get examDate => $composableBuilder(
    column: $table.examDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partialFitness => $composableBuilder(
    column: $table.partialFitness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conclusion => $composableBuilder(
    column: $table.conclusion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExaminationRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExaminationRowsTable> {
  $$ExaminationRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get conscriptId => $composableBuilder(
    column: $table.conscriptId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get doctorId =>
      $composableBuilder(column: $table.doctorId, builder: (column) => column);

  GeneratedColumn<DateTime> get examDate =>
      $composableBuilder(column: $table.examDate, builder: (column) => column);

  GeneratedColumn<int> get partialFitness => $composableBuilder(
    column: $table.partialFitness,
    builder: (column) => column,
  );

  GeneratedColumn<String> get conclusion => $composableBuilder(
    column: $table.conclusion,
    builder: (column) => column,
  );
}

class $$ExaminationRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExaminationRowsTable,
          ExaminationRow,
          $$ExaminationRowsTableFilterComposer,
          $$ExaminationRowsTableOrderingComposer,
          $$ExaminationRowsTableAnnotationComposer,
          $$ExaminationRowsTableCreateCompanionBuilder,
          $$ExaminationRowsTableUpdateCompanionBuilder,
          (
            ExaminationRow,
            BaseReferences<
              _$AppDatabase,
              $ExaminationRowsTable,
              ExaminationRow
            >,
          ),
          ExaminationRow,
          PrefetchHooks Function()
        > {
  $$ExaminationRowsTableTableManager(
    _$AppDatabase db,
    $ExaminationRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExaminationRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExaminationRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExaminationRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> conscriptId = const Value.absent(),
                Value<int> doctorId = const Value.absent(),
                Value<DateTime> examDate = const Value.absent(),
                Value<int> partialFitness = const Value.absent(),
                Value<String> conclusion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExaminationRowsCompanion(
                id: id,
                conscriptId: conscriptId,
                doctorId: doctorId,
                examDate: examDate,
                partialFitness: partialFitness,
                conclusion: conclusion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int id,
                required int conscriptId,
                required int doctorId,
                required DateTime examDate,
                required int partialFitness,
                required String conclusion,
                Value<int> rowid = const Value.absent(),
              }) => ExaminationRowsCompanion.insert(
                id: id,
                conscriptId: conscriptId,
                doctorId: doctorId,
                examDate: examDate,
                partialFitness: partialFitness,
                conclusion: conclusion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExaminationRowsTable, ExaminationRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ExaminationRowsTable,
                    ExaminationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExaminationRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExaminationRowsTable,
      ExaminationRow,
      $$ExaminationRowsTableFilterComposer,
      $$ExaminationRowsTableOrderingComposer,
      $$ExaminationRowsTableAnnotationComposer,
      $$ExaminationRowsTableCreateCompanionBuilder,
      $$ExaminationRowsTableUpdateCompanionBuilder,
      (
        ExaminationRow,
        BaseReferences<_$AppDatabase, $ExaminationRowsTable, ExaminationRow>,
      ),
      ExaminationRow,
      PrefetchHooks Function()
    >;
typedef $$AssignmentRowsTableCreateCompanionBuilder =
    AssignmentRowsCompanion Function({
      required int id,
      required int conscriptId,
      required int postId,
      required int employeeId,
      required DateTime assignedOn,
      required String orderNumber,
      Value<int> rowid,
    });
typedef $$AssignmentRowsTableUpdateCompanionBuilder =
    AssignmentRowsCompanion Function({
      Value<int> id,
      Value<int> conscriptId,
      Value<int> postId,
      Value<int> employeeId,
      Value<DateTime> assignedOn,
      Value<String> orderNumber,
      Value<int> rowid,
    });

class $$AssignmentRowsTableFilterComposer
    extends Composer<_$AppDatabase, $AssignmentRowsTable> {
  $$AssignmentRowsTableFilterComposer({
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

  ColumnFilters<int> get conscriptId => $composableBuilder(
    column: $table.conscriptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get postId => $composableBuilder(
    column: $table.postId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get assignedOn => $composableBuilder(
    column: $table.assignedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AssignmentRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $AssignmentRowsTable> {
  $$AssignmentRowsTableOrderingComposer({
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

  ColumnOrderings<int> get conscriptId => $composableBuilder(
    column: $table.conscriptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get postId => $composableBuilder(
    column: $table.postId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get assignedOn => $composableBuilder(
    column: $table.assignedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AssignmentRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AssignmentRowsTable> {
  $$AssignmentRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get conscriptId => $composableBuilder(
    column: $table.conscriptId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get postId =>
      $composableBuilder(column: $table.postId, builder: (column) => column);

  GeneratedColumn<int> get employeeId => $composableBuilder(
    column: $table.employeeId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get assignedOn => $composableBuilder(
    column: $table.assignedOn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => column,
  );
}

class $$AssignmentRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AssignmentRowsTable,
          AssignmentRow,
          $$AssignmentRowsTableFilterComposer,
          $$AssignmentRowsTableOrderingComposer,
          $$AssignmentRowsTableAnnotationComposer,
          $$AssignmentRowsTableCreateCompanionBuilder,
          $$AssignmentRowsTableUpdateCompanionBuilder,
          (
            AssignmentRow,
            BaseReferences<_$AppDatabase, $AssignmentRowsTable, AssignmentRow>,
          ),
          AssignmentRow,
          PrefetchHooks Function()
        > {
  $$AssignmentRowsTableTableManager(
    _$AppDatabase db,
    $AssignmentRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AssignmentRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AssignmentRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AssignmentRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> conscriptId = const Value.absent(),
                Value<int> postId = const Value.absent(),
                Value<int> employeeId = const Value.absent(),
                Value<DateTime> assignedOn = const Value.absent(),
                Value<String> orderNumber = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AssignmentRowsCompanion(
                id: id,
                conscriptId: conscriptId,
                postId: postId,
                employeeId: employeeId,
                assignedOn: assignedOn,
                orderNumber: orderNumber,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int id,
                required int conscriptId,
                required int postId,
                required int employeeId,
                required DateTime assignedOn,
                required String orderNumber,
                Value<int> rowid = const Value.absent(),
              }) => AssignmentRowsCompanion.insert(
                id: id,
                conscriptId: conscriptId,
                postId: postId,
                employeeId: employeeId,
                assignedOn: assignedOn,
                orderNumber: orderNumber,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AssignmentRowsTable, AssignmentRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AssignmentRowsTable,
                    AssignmentRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AssignmentRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AssignmentRowsTable,
      AssignmentRow,
      $$AssignmentRowsTableFilterComposer,
      $$AssignmentRowsTableOrderingComposer,
      $$AssignmentRowsTableAnnotationComposer,
      $$AssignmentRowsTableCreateCompanionBuilder,
      $$AssignmentRowsTableUpdateCompanionBuilder,
      (
        AssignmentRow,
        BaseReferences<_$AppDatabase, $AssignmentRowsTable, AssignmentRow>,
      ),
      AssignmentRow,
      PrefetchHooks Function()
    >;
typedef $$IdSequenceRowsTableCreateCompanionBuilder =
    IdSequenceRowsCompanion Function({
      required String key,
      required int nextId,
      Value<int> rowid,
    });
typedef $$IdSequenceRowsTableUpdateCompanionBuilder =
    IdSequenceRowsCompanion Function({
      Value<String> key,
      Value<int> nextId,
      Value<int> rowid,
    });

class $$IdSequenceRowsTableFilterComposer
    extends Composer<_$AppDatabase, $IdSequenceRowsTable> {
  $$IdSequenceRowsTableFilterComposer({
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

  ColumnFilters<int> get nextId => $composableBuilder(
    column: $table.nextId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$IdSequenceRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $IdSequenceRowsTable> {
  $$IdSequenceRowsTableOrderingComposer({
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

  ColumnOrderings<int> get nextId => $composableBuilder(
    column: $table.nextId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IdSequenceRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IdSequenceRowsTable> {
  $$IdSequenceRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<int> get nextId =>
      $composableBuilder(column: $table.nextId, builder: (column) => column);
}

class $$IdSequenceRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IdSequenceRowsTable,
          IdSequenceRow,
          $$IdSequenceRowsTableFilterComposer,
          $$IdSequenceRowsTableOrderingComposer,
          $$IdSequenceRowsTableAnnotationComposer,
          $$IdSequenceRowsTableCreateCompanionBuilder,
          $$IdSequenceRowsTableUpdateCompanionBuilder,
          (
            IdSequenceRow,
            BaseReferences<_$AppDatabase, $IdSequenceRowsTable, IdSequenceRow>,
          ),
          IdSequenceRow,
          PrefetchHooks Function()
        > {
  $$IdSequenceRowsTableTableManager(
    _$AppDatabase db,
    $IdSequenceRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IdSequenceRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IdSequenceRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IdSequenceRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<int> nextId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => IdSequenceRowsCompanion(key: key, nextId: nextId, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required int nextId,
                Value<int> rowid = const Value.absent(),
              }) => IdSequenceRowsCompanion.insert(
                key: key,
                nextId: nextId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$IdSequenceRowsTable, IdSequenceRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $IdSequenceRowsTable,
                    IdSequenceRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$IdSequenceRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IdSequenceRowsTable,
      IdSequenceRow,
      $$IdSequenceRowsTableFilterComposer,
      $$IdSequenceRowsTableOrderingComposer,
      $$IdSequenceRowsTableAnnotationComposer,
      $$IdSequenceRowsTableCreateCompanionBuilder,
      $$IdSequenceRowsTableUpdateCompanionBuilder,
      (
        IdSequenceRow,
        BaseReferences<_$AppDatabase, $IdSequenceRowsTable, IdSequenceRow>,
      ),
      IdSequenceRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CommissariatRowsTableTableManager get commissariatRows =>
      $$CommissariatRowsTableTableManager(_db, _db.commissariatRows);
  $$EmployeeRowsTableTableManager get employeeRows =>
      $$EmployeeRowsTableTableManager(_db, _db.employeeRows);
  $$DoctorRowsTableTableManager get doctorRows =>
      $$DoctorRowsTableTableManager(_db, _db.doctorRows);
  $$ConscriptRowsTableTableManager get conscriptRows =>
      $$ConscriptRowsTableTableManager(_db, _db.conscriptRows);
  $$UnitRowsTableTableManager get unitRows =>
      $$UnitRowsTableTableManager(_db, _db.unitRows);
  $$PostRowsTableTableManager get postRows =>
      $$PostRowsTableTableManager(_db, _db.postRows);
  $$ExaminationRowsTableTableManager get examinationRows =>
      $$ExaminationRowsTableTableManager(_db, _db.examinationRows);
  $$AssignmentRowsTableTableManager get assignmentRows =>
      $$AssignmentRowsTableTableManager(_db, _db.assignmentRows);
  $$IdSequenceRowsTableTableManager get idSequenceRows =>
      $$IdSequenceRowsTableTableManager(_db, _db.idSequenceRows);
}
