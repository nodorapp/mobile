// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalProjectsTable extends LocalProjects
    with TableInfo<$LocalProjectsTable, LocalProject> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalProjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
      'server_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _organizationIdMeta =
      const VerificationMeta('organizationId');
  @override
  late final GeneratedColumn<String> organizationId = GeneratedColumn<String>(
      'organization_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addressJsonMeta =
      const VerificationMeta('addressJson');
  @override
  late final GeneratedColumn<String> addressJson = GeneratedColumn<String>(
      'address_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('{}'));
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _investmentAmountMeta =
      const VerificationMeta('investmentAmount');
  @override
  late final GeneratedColumn<double> investmentAmount = GeneratedColumn<double>(
      'investment_amount', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _surfaceAreaMeta =
      const VerificationMeta('surfaceArea');
  @override
  late final GeneratedColumn<double> surfaceArea = GeneratedColumn<double>(
      'surface_area', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _finishedAtMeta =
      const VerificationMeta('finishedAt');
  @override
  late final GeneratedColumn<DateTime> finishedAt = GeneratedColumn<DateTime>(
      'finished_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _isFinishedMeta =
      const VerificationMeta('isFinished');
  @override
  late final GeneratedColumn<bool> isFinished = GeneratedColumn<bool>(
      'is_finished', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_finished" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _locationRecordedAtMeta =
      const VerificationMeta('locationRecordedAt');
  @override
  late final GeneratedColumn<DateTime> locationRecordedAt =
      GeneratedColumn<DateTime>('location_recorded_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _locationRecordedByMeta =
      const VerificationMeta('locationRecordedBy');
  @override
  late final GeneratedColumn<String> locationRecordedBy =
      GeneratedColumn<String>('location_recorded_by', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _deletedAtMeta =
      const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
      'deleted_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncSeqMeta =
      const VerificationMeta('syncSeq');
  @override
  late final GeneratedColumn<int> syncSeq = GeneratedColumn<int>(
      'sync_seq', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        serverId,
        organizationId,
        name,
        addressJson,
        latitude,
        longitude,
        investmentAmount,
        surfaceArea,
        startedAt,
        finishedAt,
        isFinished,
        locationRecordedAt,
        locationRecordedBy,
        createdBy,
        createdAt,
        updatedAt,
        deletedAt,
        syncSeq
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_projects';
  @override
  VerificationContext validateIntegrity(Insertable<LocalProject> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('organization_id')) {
      context.handle(
          _organizationIdMeta,
          organizationId.isAcceptableOrUnknown(
              data['organization_id']!, _organizationIdMeta));
    } else if (isInserting) {
      context.missing(_organizationIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address_json')) {
      context.handle(
          _addressJsonMeta,
          addressJson.isAcceptableOrUnknown(
              data['address_json']!, _addressJsonMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    }
    if (data.containsKey('investment_amount')) {
      context.handle(
          _investmentAmountMeta,
          investmentAmount.isAcceptableOrUnknown(
              data['investment_amount']!, _investmentAmountMeta));
    }
    if (data.containsKey('surface_area')) {
      context.handle(
          _surfaceAreaMeta,
          surfaceArea.isAcceptableOrUnknown(
              data['surface_area']!, _surfaceAreaMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    }
    if (data.containsKey('finished_at')) {
      context.handle(
          _finishedAtMeta,
          finishedAt.isAcceptableOrUnknown(
              data['finished_at']!, _finishedAtMeta));
    }
    if (data.containsKey('is_finished')) {
      context.handle(
          _isFinishedMeta,
          isFinished.isAcceptableOrUnknown(
              data['is_finished']!, _isFinishedMeta));
    }
    if (data.containsKey('location_recorded_at')) {
      context.handle(
          _locationRecordedAtMeta,
          locationRecordedAt.isAcceptableOrUnknown(
              data['location_recorded_at']!, _locationRecordedAtMeta));
    }
    if (data.containsKey('location_recorded_by')) {
      context.handle(
          _locationRecordedByMeta,
          locationRecordedBy.isAcceptableOrUnknown(
              data['location_recorded_by']!, _locationRecordedByMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta,
          deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_seq')) {
      context.handle(_syncSeqMeta,
          syncSeq.isAcceptableOrUnknown(data['sync_seq']!, _syncSeqMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalProject map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalProject(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}server_id']),
      organizationId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}organization_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      addressJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address_json'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude']),
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude']),
      investmentAmount: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}investment_amount']),
      surfaceArea: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}surface_area']),
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at']),
      finishedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}finished_at']),
      isFinished: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_finished'])!,
      locationRecordedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}location_recorded_at']),
      locationRecordedBy: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}location_recorded_by']),
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at']),
      deletedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncSeq: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_seq']),
    );
  }

  @override
  $LocalProjectsTable createAlias(String alias) {
    return $LocalProjectsTable(attachedDatabase, alias);
  }
}

class LocalProject extends DataClass implements Insertable<LocalProject> {
  final String id;
  final String? serverId;
  final String organizationId;
  final String name;
  final String addressJson;
  final double? latitude;
  final double? longitude;
  final double? investmentAmount;
  final double? surfaceArea;
  final DateTime? startedAt;
  final DateTime? finishedAt;
  final bool isFinished;
  final DateTime? locationRecordedAt;
  final String? locationRecordedBy;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;
  final int? syncSeq;
  const LocalProject(
      {required this.id,
      this.serverId,
      required this.organizationId,
      required this.name,
      required this.addressJson,
      this.latitude,
      this.longitude,
      this.investmentAmount,
      this.surfaceArea,
      this.startedAt,
      this.finishedAt,
      required this.isFinished,
      this.locationRecordedAt,
      this.locationRecordedBy,
      this.createdBy,
      required this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.syncSeq});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    map['organization_id'] = Variable<String>(organizationId);
    map['name'] = Variable<String>(name);
    map['address_json'] = Variable<String>(addressJson);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || investmentAmount != null) {
      map['investment_amount'] = Variable<double>(investmentAmount);
    }
    if (!nullToAbsent || surfaceArea != null) {
      map['surface_area'] = Variable<double>(surfaceArea);
    }
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<DateTime>(finishedAt);
    }
    map['is_finished'] = Variable<bool>(isFinished);
    if (!nullToAbsent || locationRecordedAt != null) {
      map['location_recorded_at'] = Variable<DateTime>(locationRecordedAt);
    }
    if (!nullToAbsent || locationRecordedBy != null) {
      map['location_recorded_by'] = Variable<String>(locationRecordedBy);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || syncSeq != null) {
      map['sync_seq'] = Variable<int>(syncSeq);
    }
    return map;
  }

  LocalProjectsCompanion toCompanion(bool nullToAbsent) {
    return LocalProjectsCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      organizationId: Value(organizationId),
      name: Value(name),
      addressJson: Value(addressJson),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      investmentAmount: investmentAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(investmentAmount),
      surfaceArea: surfaceArea == null && nullToAbsent
          ? const Value.absent()
          : Value(surfaceArea),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
      isFinished: Value(isFinished),
      locationRecordedAt: locationRecordedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(locationRecordedAt),
      locationRecordedBy: locationRecordedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(locationRecordedBy),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      syncSeq: syncSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(syncSeq),
    );
  }

  factory LocalProject.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalProject(
      id: serializer.fromJson<String>(json['id']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      organizationId: serializer.fromJson<String>(json['organizationId']),
      name: serializer.fromJson<String>(json['name']),
      addressJson: serializer.fromJson<String>(json['addressJson']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      investmentAmount: serializer.fromJson<double?>(json['investmentAmount']),
      surfaceArea: serializer.fromJson<double?>(json['surfaceArea']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      finishedAt: serializer.fromJson<DateTime?>(json['finishedAt']),
      isFinished: serializer.fromJson<bool>(json['isFinished']),
      locationRecordedAt:
          serializer.fromJson<DateTime?>(json['locationRecordedAt']),
      locationRecordedBy:
          serializer.fromJson<String?>(json['locationRecordedBy']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncSeq: serializer.fromJson<int?>(json['syncSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'serverId': serializer.toJson<String?>(serverId),
      'organizationId': serializer.toJson<String>(organizationId),
      'name': serializer.toJson<String>(name),
      'addressJson': serializer.toJson<String>(addressJson),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'investmentAmount': serializer.toJson<double?>(investmentAmount),
      'surfaceArea': serializer.toJson<double?>(surfaceArea),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'finishedAt': serializer.toJson<DateTime?>(finishedAt),
      'isFinished': serializer.toJson<bool>(isFinished),
      'locationRecordedAt': serializer.toJson<DateTime?>(locationRecordedAt),
      'locationRecordedBy': serializer.toJson<String?>(locationRecordedBy),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncSeq': serializer.toJson<int?>(syncSeq),
    };
  }

  LocalProject copyWith(
          {String? id,
          Value<String?> serverId = const Value.absent(),
          String? organizationId,
          String? name,
          String? addressJson,
          Value<double?> latitude = const Value.absent(),
          Value<double?> longitude = const Value.absent(),
          Value<double?> investmentAmount = const Value.absent(),
          Value<double?> surfaceArea = const Value.absent(),
          Value<DateTime?> startedAt = const Value.absent(),
          Value<DateTime?> finishedAt = const Value.absent(),
          bool? isFinished,
          Value<DateTime?> locationRecordedAt = const Value.absent(),
          Value<String?> locationRecordedBy = const Value.absent(),
          Value<String?> createdBy = const Value.absent(),
          DateTime? createdAt,
          Value<DateTime?> updatedAt = const Value.absent(),
          Value<DateTime?> deletedAt = const Value.absent(),
          Value<int?> syncSeq = const Value.absent()}) =>
      LocalProject(
        id: id ?? this.id,
        serverId: serverId.present ? serverId.value : this.serverId,
        organizationId: organizationId ?? this.organizationId,
        name: name ?? this.name,
        addressJson: addressJson ?? this.addressJson,
        latitude: latitude.present ? latitude.value : this.latitude,
        longitude: longitude.present ? longitude.value : this.longitude,
        investmentAmount: investmentAmount.present
            ? investmentAmount.value
            : this.investmentAmount,
        surfaceArea: surfaceArea.present ? surfaceArea.value : this.surfaceArea,
        startedAt: startedAt.present ? startedAt.value : this.startedAt,
        finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
        isFinished: isFinished ?? this.isFinished,
        locationRecordedAt: locationRecordedAt.present
            ? locationRecordedAt.value
            : this.locationRecordedAt,
        locationRecordedBy: locationRecordedBy.present
            ? locationRecordedBy.value
            : this.locationRecordedBy,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
        deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
        syncSeq: syncSeq.present ? syncSeq.value : this.syncSeq,
      );
  LocalProject copyWithCompanion(LocalProjectsCompanion data) {
    return LocalProject(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      organizationId: data.organizationId.present
          ? data.organizationId.value
          : this.organizationId,
      name: data.name.present ? data.name.value : this.name,
      addressJson:
          data.addressJson.present ? data.addressJson.value : this.addressJson,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      investmentAmount: data.investmentAmount.present
          ? data.investmentAmount.value
          : this.investmentAmount,
      surfaceArea:
          data.surfaceArea.present ? data.surfaceArea.value : this.surfaceArea,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt:
          data.finishedAt.present ? data.finishedAt.value : this.finishedAt,
      isFinished:
          data.isFinished.present ? data.isFinished.value : this.isFinished,
      locationRecordedAt: data.locationRecordedAt.present
          ? data.locationRecordedAt.value
          : this.locationRecordedAt,
      locationRecordedBy: data.locationRecordedBy.present
          ? data.locationRecordedBy.value
          : this.locationRecordedBy,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncSeq: data.syncSeq.present ? data.syncSeq.value : this.syncSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalProject(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('organizationId: $organizationId, ')
          ..write('name: $name, ')
          ..write('addressJson: $addressJson, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('investmentAmount: $investmentAmount, ')
          ..write('surfaceArea: $surfaceArea, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('isFinished: $isFinished, ')
          ..write('locationRecordedAt: $locationRecordedAt, ')
          ..write('locationRecordedBy: $locationRecordedBy, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncSeq: $syncSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      serverId,
      organizationId,
      name,
      addressJson,
      latitude,
      longitude,
      investmentAmount,
      surfaceArea,
      startedAt,
      finishedAt,
      isFinished,
      locationRecordedAt,
      locationRecordedBy,
      createdBy,
      createdAt,
      updatedAt,
      deletedAt,
      syncSeq);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalProject &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.organizationId == this.organizationId &&
          other.name == this.name &&
          other.addressJson == this.addressJson &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.investmentAmount == this.investmentAmount &&
          other.surfaceArea == this.surfaceArea &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt &&
          other.isFinished == this.isFinished &&
          other.locationRecordedAt == this.locationRecordedAt &&
          other.locationRecordedBy == this.locationRecordedBy &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncSeq == this.syncSeq);
}

class LocalProjectsCompanion extends UpdateCompanion<LocalProject> {
  final Value<String> id;
  final Value<String?> serverId;
  final Value<String> organizationId;
  final Value<String> name;
  final Value<String> addressJson;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<double?> investmentAmount;
  final Value<double?> surfaceArea;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> finishedAt;
  final Value<bool> isFinished;
  final Value<DateTime?> locationRecordedAt;
  final Value<String?> locationRecordedBy;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int?> syncSeq;
  final Value<int> rowid;
  const LocalProjectsCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.organizationId = const Value.absent(),
    this.name = const Value.absent(),
    this.addressJson = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.investmentAmount = const Value.absent(),
    this.surfaceArea = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.isFinished = const Value.absent(),
    this.locationRecordedAt = const Value.absent(),
    this.locationRecordedBy = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalProjectsCompanion.insert({
    required String id,
    this.serverId = const Value.absent(),
    required String organizationId,
    required String name,
    this.addressJson = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.investmentAmount = const Value.absent(),
    this.surfaceArea = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.isFinished = const Value.absent(),
    this.locationRecordedAt = const Value.absent(),
    this.locationRecordedBy = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        organizationId = Value(organizationId),
        name = Value(name),
        createdAt = Value(createdAt);
  static Insertable<LocalProject> custom({
    Expression<String>? id,
    Expression<String>? serverId,
    Expression<String>? organizationId,
    Expression<String>? name,
    Expression<String>? addressJson,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? investmentAmount,
    Expression<double>? surfaceArea,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? finishedAt,
    Expression<bool>? isFinished,
    Expression<DateTime>? locationRecordedAt,
    Expression<String>? locationRecordedBy,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? syncSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (organizationId != null) 'organization_id': organizationId,
      if (name != null) 'name': name,
      if (addressJson != null) 'address_json': addressJson,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (investmentAmount != null) 'investment_amount': investmentAmount,
      if (surfaceArea != null) 'surface_area': surfaceArea,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (isFinished != null) 'is_finished': isFinished,
      if (locationRecordedAt != null)
        'location_recorded_at': locationRecordedAt,
      if (locationRecordedBy != null)
        'location_recorded_by': locationRecordedBy,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncSeq != null) 'sync_seq': syncSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalProjectsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? serverId,
      Value<String>? organizationId,
      Value<String>? name,
      Value<String>? addressJson,
      Value<double?>? latitude,
      Value<double?>? longitude,
      Value<double?>? investmentAmount,
      Value<double?>? surfaceArea,
      Value<DateTime?>? startedAt,
      Value<DateTime?>? finishedAt,
      Value<bool>? isFinished,
      Value<DateTime?>? locationRecordedAt,
      Value<String?>? locationRecordedBy,
      Value<String?>? createdBy,
      Value<DateTime>? createdAt,
      Value<DateTime?>? updatedAt,
      Value<DateTime?>? deletedAt,
      Value<int?>? syncSeq,
      Value<int>? rowid}) {
    return LocalProjectsCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      organizationId: organizationId ?? this.organizationId,
      name: name ?? this.name,
      addressJson: addressJson ?? this.addressJson,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      investmentAmount: investmentAmount ?? this.investmentAmount,
      surfaceArea: surfaceArea ?? this.surfaceArea,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      isFinished: isFinished ?? this.isFinished,
      locationRecordedAt: locationRecordedAt ?? this.locationRecordedAt,
      locationRecordedBy: locationRecordedBy ?? this.locationRecordedBy,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncSeq: syncSeq ?? this.syncSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (organizationId.present) {
      map['organization_id'] = Variable<String>(organizationId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (addressJson.present) {
      map['address_json'] = Variable<String>(addressJson.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (investmentAmount.present) {
      map['investment_amount'] = Variable<double>(investmentAmount.value);
    }
    if (surfaceArea.present) {
      map['surface_area'] = Variable<double>(surfaceArea.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<DateTime>(finishedAt.value);
    }
    if (isFinished.present) {
      map['is_finished'] = Variable<bool>(isFinished.value);
    }
    if (locationRecordedAt.present) {
      map['location_recorded_at'] =
          Variable<DateTime>(locationRecordedAt.value);
    }
    if (locationRecordedBy.present) {
      map['location_recorded_by'] = Variable<String>(locationRecordedBy.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncSeq.present) {
      map['sync_seq'] = Variable<int>(syncSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalProjectsCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('organizationId: $organizationId, ')
          ..write('name: $name, ')
          ..write('addressJson: $addressJson, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('investmentAmount: $investmentAmount, ')
          ..write('surfaceArea: $surfaceArea, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('isFinished: $isFinished, ')
          ..write('locationRecordedAt: $locationRecordedAt, ')
          ..write('locationRecordedBy: $locationRecordedBy, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncSeq: $syncSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalProjectProgressSnapshotsTable extends LocalProjectProgressSnapshots
    with
        TableInfo<$LocalProjectProgressSnapshotsTable,
            LocalProjectProgressSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalProjectProgressSnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
      'server_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _projectIdMeta =
      const VerificationMeta('projectId');
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
      'project_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordedOnMeta =
      const VerificationMeta('recordedOn');
  @override
  late final GeneratedColumn<DateTime> recordedOn = GeneratedColumn<DateTime>(
      'recorded_on', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _percentMeta =
      const VerificationMeta('percent');
  @override
  late final GeneratedColumn<int> percent = GeneratedColumn<int>(
      'percent', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _syncSeqMeta =
      const VerificationMeta('syncSeq');
  @override
  late final GeneratedColumn<int> syncSeq = GeneratedColumn<int>(
      'sync_seq', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, serverId, projectId, recordedOn, percent, syncSeq];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_project_progress_snapshots';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocalProjectProgressSnapshot> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('project_id')) {
      context.handle(_projectIdMeta,
          projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta));
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('recorded_on')) {
      context.handle(
          _recordedOnMeta,
          recordedOn.isAcceptableOrUnknown(
              data['recorded_on']!, _recordedOnMeta));
    } else if (isInserting) {
      context.missing(_recordedOnMeta);
    }
    if (data.containsKey('percent')) {
      context.handle(_percentMeta,
          percent.isAcceptableOrUnknown(data['percent']!, _percentMeta));
    } else if (isInserting) {
      context.missing(_percentMeta);
    }
    if (data.containsKey('sync_seq')) {
      context.handle(_syncSeqMeta,
          syncSeq.isAcceptableOrUnknown(data['sync_seq']!, _syncSeqMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalProjectProgressSnapshot map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalProjectProgressSnapshot(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}server_id']),
      projectId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}project_id'])!,
      recordedOn: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_on'])!,
      percent: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}percent'])!,
      syncSeq: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_seq']),
    );
  }

  @override
  $LocalProjectProgressSnapshotsTable createAlias(String alias) {
    return $LocalProjectProgressSnapshotsTable(attachedDatabase, alias);
  }
}

class LocalProjectProgressSnapshot extends DataClass
    implements Insertable<LocalProjectProgressSnapshot> {
  final String id;
  final String? serverId;
  final String projectId;
  final DateTime recordedOn;
  final int percent;
  final int? syncSeq;
  const LocalProjectProgressSnapshot(
      {required this.id,
      this.serverId,
      required this.projectId,
      required this.recordedOn,
      required this.percent,
      this.syncSeq});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    map['project_id'] = Variable<String>(projectId);
    map['recorded_on'] = Variable<DateTime>(recordedOn);
    map['percent'] = Variable<int>(percent);
    if (!nullToAbsent || syncSeq != null) {
      map['sync_seq'] = Variable<int>(syncSeq);
    }
    return map;
  }

  LocalProjectProgressSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return LocalProjectProgressSnapshotsCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      projectId: Value(projectId),
      recordedOn: Value(recordedOn),
      percent: Value(percent),
      syncSeq: syncSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(syncSeq),
    );
  }

  factory LocalProjectProgressSnapshot.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalProjectProgressSnapshot(
      id: serializer.fromJson<String>(json['id']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      projectId: serializer.fromJson<String>(json['projectId']),
      recordedOn: serializer.fromJson<DateTime>(json['recordedOn']),
      percent: serializer.fromJson<int>(json['percent']),
      syncSeq: serializer.fromJson<int?>(json['syncSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'serverId': serializer.toJson<String?>(serverId),
      'projectId': serializer.toJson<String>(projectId),
      'recordedOn': serializer.toJson<DateTime>(recordedOn),
      'percent': serializer.toJson<int>(percent),
      'syncSeq': serializer.toJson<int?>(syncSeq),
    };
  }

  LocalProjectProgressSnapshot copyWith(
          {String? id,
          Value<String?> serverId = const Value.absent(),
          String? projectId,
          DateTime? recordedOn,
          int? percent,
          Value<int?> syncSeq = const Value.absent()}) =>
      LocalProjectProgressSnapshot(
        id: id ?? this.id,
        serverId: serverId.present ? serverId.value : this.serverId,
        projectId: projectId ?? this.projectId,
        recordedOn: recordedOn ?? this.recordedOn,
        percent: percent ?? this.percent,
        syncSeq: syncSeq.present ? syncSeq.value : this.syncSeq,
      );
  LocalProjectProgressSnapshot copyWithCompanion(
      LocalProjectProgressSnapshotsCompanion data) {
    return LocalProjectProgressSnapshot(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      recordedOn:
          data.recordedOn.present ? data.recordedOn.value : this.recordedOn,
      percent: data.percent.present ? data.percent.value : this.percent,
      syncSeq: data.syncSeq.present ? data.syncSeq.value : this.syncSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalProjectProgressSnapshot(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('recordedOn: $recordedOn, ')
          ..write('percent: $percent, ')
          ..write('syncSeq: $syncSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, serverId, projectId, recordedOn, percent, syncSeq);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalProjectProgressSnapshot &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.projectId == this.projectId &&
          other.recordedOn == this.recordedOn &&
          other.percent == this.percent &&
          other.syncSeq == this.syncSeq);
}

class LocalProjectProgressSnapshotsCompanion
    extends UpdateCompanion<LocalProjectProgressSnapshot> {
  final Value<String> id;
  final Value<String?> serverId;
  final Value<String> projectId;
  final Value<DateTime> recordedOn;
  final Value<int> percent;
  final Value<int?> syncSeq;
  final Value<int> rowid;
  const LocalProjectProgressSnapshotsCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.projectId = const Value.absent(),
    this.recordedOn = const Value.absent(),
    this.percent = const Value.absent(),
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalProjectProgressSnapshotsCompanion.insert({
    required String id,
    this.serverId = const Value.absent(),
    required String projectId,
    required DateTime recordedOn,
    required int percent,
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        projectId = Value(projectId),
        recordedOn = Value(recordedOn),
        percent = Value(percent);
  static Insertable<LocalProjectProgressSnapshot> custom({
    Expression<String>? id,
    Expression<String>? serverId,
    Expression<String>? projectId,
    Expression<DateTime>? recordedOn,
    Expression<int>? percent,
    Expression<int>? syncSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (projectId != null) 'project_id': projectId,
      if (recordedOn != null) 'recorded_on': recordedOn,
      if (percent != null) 'percent': percent,
      if (syncSeq != null) 'sync_seq': syncSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalProjectProgressSnapshotsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? serverId,
      Value<String>? projectId,
      Value<DateTime>? recordedOn,
      Value<int>? percent,
      Value<int?>? syncSeq,
      Value<int>? rowid}) {
    return LocalProjectProgressSnapshotsCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      projectId: projectId ?? this.projectId,
      recordedOn: recordedOn ?? this.recordedOn,
      percent: percent ?? this.percent,
      syncSeq: syncSeq ?? this.syncSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (recordedOn.present) {
      map['recorded_on'] = Variable<DateTime>(recordedOn.value);
    }
    if (percent.present) {
      map['percent'] = Variable<int>(percent.value);
    }
    if (syncSeq.present) {
      map['sync_seq'] = Variable<int>(syncSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalProjectProgressSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('recordedOn: $recordedOn, ')
          ..write('percent: $percent, ')
          ..write('syncSeq: $syncSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalObservationsTable extends LocalObservations
    with TableInfo<$LocalObservationsTable, LocalObservation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalObservationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
      'server_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _projectIdMeta =
      const VerificationMeta('projectId');
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
      'project_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sequenceNumberMeta =
      const VerificationMeta('sequenceNumber');
  @override
  late final GeneratedColumn<int> sequenceNumber = GeneratedColumn<int>(
      'sequence_number', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('photo_report'));
  static const VerificationMeta _commentMeta =
      const VerificationMeta('comment');
  @override
  late final GeneratedColumn<String> comment = GeneratedColumn<String>(
      'comment', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _classificationMeta =
      const VerificationMeta('classification');
  @override
  late final GeneratedColumn<int> classification = GeneratedColumn<int>(
      'classification', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('open'));
  static const VerificationMeta _isHiddenMeta =
      const VerificationMeta('isHidden');
  @override
  late final GeneratedColumn<bool> isHidden = GeneratedColumn<bool>(
      'is_hidden', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_hidden" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _syncSeqMeta =
      const VerificationMeta('syncSeq');
  @override
  late final GeneratedColumn<int> syncSeq = GeneratedColumn<int>(
      'sync_seq', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        serverId,
        projectId,
        sequenceNumber,
        kind,
        comment,
        classification,
        latitude,
        longitude,
        status,
        isHidden,
        createdBy,
        createdAt,
        updatedAt,
        syncSeq
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_observations';
  @override
  VerificationContext validateIntegrity(Insertable<LocalObservation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('project_id')) {
      context.handle(_projectIdMeta,
          projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta));
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('sequence_number')) {
      context.handle(
          _sequenceNumberMeta,
          sequenceNumber.isAcceptableOrUnknown(
              data['sequence_number']!, _sequenceNumberMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    }
    if (data.containsKey('comment')) {
      context.handle(_commentMeta,
          comment.isAcceptableOrUnknown(data['comment']!, _commentMeta));
    }
    if (data.containsKey('classification')) {
      context.handle(
          _classificationMeta,
          classification.isAcceptableOrUnknown(
              data['classification']!, _classificationMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('is_hidden')) {
      context.handle(_isHiddenMeta,
          isHidden.isAcceptableOrUnknown(data['is_hidden']!, _isHiddenMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    if (data.containsKey('sync_seq')) {
      context.handle(_syncSeqMeta,
          syncSeq.isAcceptableOrUnknown(data['sync_seq']!, _syncSeqMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalObservation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalObservation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}server_id']),
      projectId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}project_id'])!,
      sequenceNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sequence_number']),
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      comment: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}comment']),
      classification: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}classification']),
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude']),
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      isHidden: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_hidden'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at']),
      syncSeq: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_seq']),
    );
  }

  @override
  $LocalObservationsTable createAlias(String alias) {
    return $LocalObservationsTable(attachedDatabase, alias);
  }
}

class LocalObservation extends DataClass
    implements Insertable<LocalObservation> {
  final String id;
  final String? serverId;
  final String projectId;
  final int? sequenceNumber;
  final String kind;
  final String? comment;
  final int? classification;
  final double? latitude;
  final double? longitude;
  final String status;
  final bool isHidden;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final int? syncSeq;
  const LocalObservation(
      {required this.id,
      this.serverId,
      required this.projectId,
      this.sequenceNumber,
      required this.kind,
      this.comment,
      this.classification,
      this.latitude,
      this.longitude,
      required this.status,
      required this.isHidden,
      this.createdBy,
      required this.createdAt,
      this.updatedAt,
      this.syncSeq});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    map['project_id'] = Variable<String>(projectId);
    if (!nullToAbsent || sequenceNumber != null) {
      map['sequence_number'] = Variable<int>(sequenceNumber);
    }
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || comment != null) {
      map['comment'] = Variable<String>(comment);
    }
    if (!nullToAbsent || classification != null) {
      map['classification'] = Variable<int>(classification);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['status'] = Variable<String>(status);
    map['is_hidden'] = Variable<bool>(isHidden);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || syncSeq != null) {
      map['sync_seq'] = Variable<int>(syncSeq);
    }
    return map;
  }

  LocalObservationsCompanion toCompanion(bool nullToAbsent) {
    return LocalObservationsCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      projectId: Value(projectId),
      sequenceNumber: sequenceNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(sequenceNumber),
      kind: Value(kind),
      comment: comment == null && nullToAbsent
          ? const Value.absent()
          : Value(comment),
      classification: classification == null && nullToAbsent
          ? const Value.absent()
          : Value(classification),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      status: Value(status),
      isHidden: Value(isHidden),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      syncSeq: syncSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(syncSeq),
    );
  }

  factory LocalObservation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalObservation(
      id: serializer.fromJson<String>(json['id']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      projectId: serializer.fromJson<String>(json['projectId']),
      sequenceNumber: serializer.fromJson<int?>(json['sequenceNumber']),
      kind: serializer.fromJson<String>(json['kind']),
      comment: serializer.fromJson<String?>(json['comment']),
      classification: serializer.fromJson<int?>(json['classification']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      status: serializer.fromJson<String>(json['status']),
      isHidden: serializer.fromJson<bool>(json['isHidden']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      syncSeq: serializer.fromJson<int?>(json['syncSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'serverId': serializer.toJson<String?>(serverId),
      'projectId': serializer.toJson<String>(projectId),
      'sequenceNumber': serializer.toJson<int?>(sequenceNumber),
      'kind': serializer.toJson<String>(kind),
      'comment': serializer.toJson<String?>(comment),
      'classification': serializer.toJson<int?>(classification),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'status': serializer.toJson<String>(status),
      'isHidden': serializer.toJson<bool>(isHidden),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'syncSeq': serializer.toJson<int?>(syncSeq),
    };
  }

  LocalObservation copyWith(
          {String? id,
          Value<String?> serverId = const Value.absent(),
          String? projectId,
          Value<int?> sequenceNumber = const Value.absent(),
          String? kind,
          Value<String?> comment = const Value.absent(),
          Value<int?> classification = const Value.absent(),
          Value<double?> latitude = const Value.absent(),
          Value<double?> longitude = const Value.absent(),
          String? status,
          bool? isHidden,
          Value<String?> createdBy = const Value.absent(),
          DateTime? createdAt,
          Value<DateTime?> updatedAt = const Value.absent(),
          Value<int?> syncSeq = const Value.absent()}) =>
      LocalObservation(
        id: id ?? this.id,
        serverId: serverId.present ? serverId.value : this.serverId,
        projectId: projectId ?? this.projectId,
        sequenceNumber:
            sequenceNumber.present ? sequenceNumber.value : this.sequenceNumber,
        kind: kind ?? this.kind,
        comment: comment.present ? comment.value : this.comment,
        classification:
            classification.present ? classification.value : this.classification,
        latitude: latitude.present ? latitude.value : this.latitude,
        longitude: longitude.present ? longitude.value : this.longitude,
        status: status ?? this.status,
        isHidden: isHidden ?? this.isHidden,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
        syncSeq: syncSeq.present ? syncSeq.value : this.syncSeq,
      );
  LocalObservation copyWithCompanion(LocalObservationsCompanion data) {
    return LocalObservation(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      sequenceNumber: data.sequenceNumber.present
          ? data.sequenceNumber.value
          : this.sequenceNumber,
      kind: data.kind.present ? data.kind.value : this.kind,
      comment: data.comment.present ? data.comment.value : this.comment,
      classification: data.classification.present
          ? data.classification.value
          : this.classification,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      status: data.status.present ? data.status.value : this.status,
      isHidden: data.isHidden.present ? data.isHidden.value : this.isHidden,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncSeq: data.syncSeq.present ? data.syncSeq.value : this.syncSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalObservation(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('sequenceNumber: $sequenceNumber, ')
          ..write('kind: $kind, ')
          ..write('comment: $comment, ')
          ..write('classification: $classification, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status, ')
          ..write('isHidden: $isHidden, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncSeq: $syncSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      serverId,
      projectId,
      sequenceNumber,
      kind,
      comment,
      classification,
      latitude,
      longitude,
      status,
      isHidden,
      createdBy,
      createdAt,
      updatedAt,
      syncSeq);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalObservation &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.projectId == this.projectId &&
          other.sequenceNumber == this.sequenceNumber &&
          other.kind == this.kind &&
          other.comment == this.comment &&
          other.classification == this.classification &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.status == this.status &&
          other.isHidden == this.isHidden &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncSeq == this.syncSeq);
}

class LocalObservationsCompanion extends UpdateCompanion<LocalObservation> {
  final Value<String> id;
  final Value<String?> serverId;
  final Value<String> projectId;
  final Value<int?> sequenceNumber;
  final Value<String> kind;
  final Value<String?> comment;
  final Value<int?> classification;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> status;
  final Value<bool> isHidden;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<int?> syncSeq;
  final Value<int> rowid;
  const LocalObservationsCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.projectId = const Value.absent(),
    this.sequenceNumber = const Value.absent(),
    this.kind = const Value.absent(),
    this.comment = const Value.absent(),
    this.classification = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
    this.isHidden = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalObservationsCompanion.insert({
    required String id,
    this.serverId = const Value.absent(),
    required String projectId,
    this.sequenceNumber = const Value.absent(),
    this.kind = const Value.absent(),
    this.comment = const Value.absent(),
    this.classification = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
    this.isHidden = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        projectId = Value(projectId),
        createdAt = Value(createdAt);
  static Insertable<LocalObservation> custom({
    Expression<String>? id,
    Expression<String>? serverId,
    Expression<String>? projectId,
    Expression<int>? sequenceNumber,
    Expression<String>? kind,
    Expression<String>? comment,
    Expression<int>? classification,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? status,
    Expression<bool>? isHidden,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? syncSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (projectId != null) 'project_id': projectId,
      if (sequenceNumber != null) 'sequence_number': sequenceNumber,
      if (kind != null) 'kind': kind,
      if (comment != null) 'comment': comment,
      if (classification != null) 'classification': classification,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (status != null) 'status': status,
      if (isHidden != null) 'is_hidden': isHidden,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncSeq != null) 'sync_seq': syncSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalObservationsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? serverId,
      Value<String>? projectId,
      Value<int?>? sequenceNumber,
      Value<String>? kind,
      Value<String?>? comment,
      Value<int?>? classification,
      Value<double?>? latitude,
      Value<double?>? longitude,
      Value<String>? status,
      Value<bool>? isHidden,
      Value<String?>? createdBy,
      Value<DateTime>? createdAt,
      Value<DateTime?>? updatedAt,
      Value<int?>? syncSeq,
      Value<int>? rowid}) {
    return LocalObservationsCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      projectId: projectId ?? this.projectId,
      sequenceNumber: sequenceNumber ?? this.sequenceNumber,
      kind: kind ?? this.kind,
      comment: comment ?? this.comment,
      classification: classification ?? this.classification,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      isHidden: isHidden ?? this.isHidden,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncSeq: syncSeq ?? this.syncSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (sequenceNumber.present) {
      map['sequence_number'] = Variable<int>(sequenceNumber.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (comment.present) {
      map['comment'] = Variable<String>(comment.value);
    }
    if (classification.present) {
      map['classification'] = Variable<int>(classification.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isHidden.present) {
      map['is_hidden'] = Variable<bool>(isHidden.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncSeq.present) {
      map['sync_seq'] = Variable<int>(syncSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalObservationsCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('sequenceNumber: $sequenceNumber, ')
          ..write('kind: $kind, ')
          ..write('comment: $comment, ')
          ..write('classification: $classification, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status, ')
          ..write('isHidden: $isHidden, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncSeq: $syncSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalDocumentsTable extends LocalDocuments
    with TableInfo<$LocalDocumentsTable, LocalDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalDocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
      'server_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _projectIdMeta =
      const VerificationMeta('projectId');
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
      'project_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('general'));
  static const VerificationMeta _mimeTypeMeta =
      const VerificationMeta('mimeType');
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
      'mime_type', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sizeBytesMeta =
      const VerificationMeta('sizeBytes');
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
      'size_bytes', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _mediaAssetIdMeta =
      const VerificationMeta('mediaAssetId');
  @override
  late final GeneratedColumn<String> mediaAssetId = GeneratedColumn<String>(
      'media_asset_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _localFilePathMeta =
      const VerificationMeta('localFilePath');
  @override
  late final GeneratedColumn<String> localFilePath = GeneratedColumn<String>(
      'local_file_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncSeqMeta =
      const VerificationMeta('syncSeq');
  @override
  late final GeneratedColumn<int> syncSeq = GeneratedColumn<int>(
      'sync_seq', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        serverId,
        projectId,
        title,
        category,
        mimeType,
        sizeBytes,
        mediaAssetId,
        localFilePath,
        createdBy,
        createdAt,
        syncSeq
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_documents';
  @override
  VerificationContext validateIntegrity(Insertable<LocalDocument> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('project_id')) {
      context.handle(_projectIdMeta,
          projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta));
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    }
    if (data.containsKey('mime_type')) {
      context.handle(_mimeTypeMeta,
          mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta));
    }
    if (data.containsKey('size_bytes')) {
      context.handle(_sizeBytesMeta,
          sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta));
    }
    if (data.containsKey('media_asset_id')) {
      context.handle(
          _mediaAssetIdMeta,
          mediaAssetId.isAcceptableOrUnknown(
              data['media_asset_id']!, _mediaAssetIdMeta));
    }
    if (data.containsKey('local_file_path')) {
      context.handle(
          _localFilePathMeta,
          localFilePath.isAcceptableOrUnknown(
              data['local_file_path']!, _localFilePathMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('sync_seq')) {
      context.handle(_syncSeqMeta,
          syncSeq.isAcceptableOrUnknown(data['sync_seq']!, _syncSeqMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalDocument(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}server_id']),
      projectId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}project_id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      mimeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mime_type']),
      sizeBytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}size_bytes']),
      mediaAssetId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}media_asset_id']),
      localFilePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_file_path']),
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      syncSeq: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_seq']),
    );
  }

  @override
  $LocalDocumentsTable createAlias(String alias) {
    return $LocalDocumentsTable(attachedDatabase, alias);
  }
}

class LocalDocument extends DataClass implements Insertable<LocalDocument> {
  final String id;
  final String? serverId;
  final String projectId;
  final String title;
  final String category;
  final String? mimeType;
  final int? sizeBytes;
  final String? mediaAssetId;
  final String? localFilePath;
  final String? createdBy;
  final DateTime createdAt;
  final int? syncSeq;
  const LocalDocument(
      {required this.id,
      this.serverId,
      required this.projectId,
      required this.title,
      required this.category,
      this.mimeType,
      this.sizeBytes,
      this.mediaAssetId,
      this.localFilePath,
      this.createdBy,
      required this.createdAt,
      this.syncSeq});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    map['project_id'] = Variable<String>(projectId);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || sizeBytes != null) {
      map['size_bytes'] = Variable<int>(sizeBytes);
    }
    if (!nullToAbsent || mediaAssetId != null) {
      map['media_asset_id'] = Variable<String>(mediaAssetId);
    }
    if (!nullToAbsent || localFilePath != null) {
      map['local_file_path'] = Variable<String>(localFilePath);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || syncSeq != null) {
      map['sync_seq'] = Variable<int>(syncSeq);
    }
    return map;
  }

  LocalDocumentsCompanion toCompanion(bool nullToAbsent) {
    return LocalDocumentsCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      projectId: Value(projectId),
      title: Value(title),
      category: Value(category),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      sizeBytes: sizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(sizeBytes),
      mediaAssetId: mediaAssetId == null && nullToAbsent
          ? const Value.absent()
          : Value(mediaAssetId),
      localFilePath: localFilePath == null && nullToAbsent
          ? const Value.absent()
          : Value(localFilePath),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      syncSeq: syncSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(syncSeq),
    );
  }

  factory LocalDocument.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalDocument(
      id: serializer.fromJson<String>(json['id']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      projectId: serializer.fromJson<String>(json['projectId']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
      sizeBytes: serializer.fromJson<int?>(json['sizeBytes']),
      mediaAssetId: serializer.fromJson<String?>(json['mediaAssetId']),
      localFilePath: serializer.fromJson<String?>(json['localFilePath']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncSeq: serializer.fromJson<int?>(json['syncSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'serverId': serializer.toJson<String?>(serverId),
      'projectId': serializer.toJson<String>(projectId),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'mimeType': serializer.toJson<String?>(mimeType),
      'sizeBytes': serializer.toJson<int?>(sizeBytes),
      'mediaAssetId': serializer.toJson<String?>(mediaAssetId),
      'localFilePath': serializer.toJson<String?>(localFilePath),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncSeq': serializer.toJson<int?>(syncSeq),
    };
  }

  LocalDocument copyWith(
          {String? id,
          Value<String?> serverId = const Value.absent(),
          String? projectId,
          String? title,
          String? category,
          Value<String?> mimeType = const Value.absent(),
          Value<int?> sizeBytes = const Value.absent(),
          Value<String?> mediaAssetId = const Value.absent(),
          Value<String?> localFilePath = const Value.absent(),
          Value<String?> createdBy = const Value.absent(),
          DateTime? createdAt,
          Value<int?> syncSeq = const Value.absent()}) =>
      LocalDocument(
        id: id ?? this.id,
        serverId: serverId.present ? serverId.value : this.serverId,
        projectId: projectId ?? this.projectId,
        title: title ?? this.title,
        category: category ?? this.category,
        mimeType: mimeType.present ? mimeType.value : this.mimeType,
        sizeBytes: sizeBytes.present ? sizeBytes.value : this.sizeBytes,
        mediaAssetId:
            mediaAssetId.present ? mediaAssetId.value : this.mediaAssetId,
        localFilePath:
            localFilePath.present ? localFilePath.value : this.localFilePath,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        syncSeq: syncSeq.present ? syncSeq.value : this.syncSeq,
      );
  LocalDocument copyWithCompanion(LocalDocumentsCompanion data) {
    return LocalDocument(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      mediaAssetId: data.mediaAssetId.present
          ? data.mediaAssetId.value
          : this.mediaAssetId,
      localFilePath: data.localFilePath.present
          ? data.localFilePath.value
          : this.localFilePath,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncSeq: data.syncSeq.present ? data.syncSeq.value : this.syncSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalDocument(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('mediaAssetId: $mediaAssetId, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncSeq: $syncSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      serverId,
      projectId,
      title,
      category,
      mimeType,
      sizeBytes,
      mediaAssetId,
      localFilePath,
      createdBy,
      createdAt,
      syncSeq);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalDocument &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.projectId == this.projectId &&
          other.title == this.title &&
          other.category == this.category &&
          other.mimeType == this.mimeType &&
          other.sizeBytes == this.sizeBytes &&
          other.mediaAssetId == this.mediaAssetId &&
          other.localFilePath == this.localFilePath &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.syncSeq == this.syncSeq);
}

class LocalDocumentsCompanion extends UpdateCompanion<LocalDocument> {
  final Value<String> id;
  final Value<String?> serverId;
  final Value<String> projectId;
  final Value<String> title;
  final Value<String> category;
  final Value<String?> mimeType;
  final Value<int?> sizeBytes;
  final Value<String?> mediaAssetId;
  final Value<String?> localFilePath;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<int?> syncSeq;
  final Value<int> rowid;
  const LocalDocumentsCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.projectId = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.mediaAssetId = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalDocumentsCompanion.insert({
    required String id,
    this.serverId = const Value.absent(),
    required String projectId,
    required String title,
    this.category = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.mediaAssetId = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        projectId = Value(projectId),
        title = Value(title),
        createdAt = Value(createdAt);
  static Insertable<LocalDocument> custom({
    Expression<String>? id,
    Expression<String>? serverId,
    Expression<String>? projectId,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? mimeType,
    Expression<int>? sizeBytes,
    Expression<String>? mediaAssetId,
    Expression<String>? localFilePath,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<int>? syncSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (projectId != null) 'project_id': projectId,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (mimeType != null) 'mime_type': mimeType,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (mediaAssetId != null) 'media_asset_id': mediaAssetId,
      if (localFilePath != null) 'local_file_path': localFilePath,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (syncSeq != null) 'sync_seq': syncSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalDocumentsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? serverId,
      Value<String>? projectId,
      Value<String>? title,
      Value<String>? category,
      Value<String?>? mimeType,
      Value<int?>? sizeBytes,
      Value<String?>? mediaAssetId,
      Value<String?>? localFilePath,
      Value<String?>? createdBy,
      Value<DateTime>? createdAt,
      Value<int?>? syncSeq,
      Value<int>? rowid}) {
    return LocalDocumentsCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      projectId: projectId ?? this.projectId,
      title: title ?? this.title,
      category: category ?? this.category,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      mediaAssetId: mediaAssetId ?? this.mediaAssetId,
      localFilePath: localFilePath ?? this.localFilePath,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      syncSeq: syncSeq ?? this.syncSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (mediaAssetId.present) {
      map['media_asset_id'] = Variable<String>(mediaAssetId.value);
    }
    if (localFilePath.present) {
      map['local_file_path'] = Variable<String>(localFilePath.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncSeq.present) {
      map['sync_seq'] = Variable<int>(syncSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('mediaAssetId: $mediaAssetId, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncSeq: $syncSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalChecklistsTable extends LocalChecklists
    with TableInfo<$LocalChecklistsTable, LocalChecklist> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalChecklistsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
      'server_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _projectIdMeta =
      const VerificationMeta('projectId');
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
      'project_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _checklistTemplateIdMeta =
      const VerificationMeta('checklistTemplateId');
  @override
  late final GeneratedColumn<String> checklistTemplateId =
      GeneratedColumn<String>('checklist_template_id', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rootUuidMeta =
      const VerificationMeta('rootUuid');
  @override
  late final GeneratedColumn<String> rootUuid = GeneratedColumn<String>(
      'root_uuid', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _parentIdMeta =
      const VerificationMeta('parentId');
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
      'parent_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _isCurrentMeta =
      const VerificationMeta('isCurrent');
  @override
  late final GeneratedColumn<bool> isCurrent = GeneratedColumn<bool>(
      'is_current', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_current" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _locationMeta =
      const VerificationMeta('location');
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
      'location', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isFinishedMeta =
      const VerificationMeta('isFinished');
  @override
  late final GeneratedColumn<bool> isFinished = GeneratedColumn<bool>(
      'is_finished', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_finished" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncSeqMeta =
      const VerificationMeta('syncSeq');
  @override
  late final GeneratedColumn<int> syncSeq = GeneratedColumn<int>(
      'sync_seq', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        serverId,
        projectId,
        checklistTemplateId,
        rootUuid,
        parentId,
        version,
        isCurrent,
        location,
        isFinished,
        isArchived,
        createdBy,
        createdAt,
        syncSeq
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_checklists';
  @override
  VerificationContext validateIntegrity(Insertable<LocalChecklist> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('project_id')) {
      context.handle(_projectIdMeta,
          projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta));
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('checklist_template_id')) {
      context.handle(
          _checklistTemplateIdMeta,
          checklistTemplateId.isAcceptableOrUnknown(
              data['checklist_template_id']!, _checklistTemplateIdMeta));
    } else if (isInserting) {
      context.missing(_checklistTemplateIdMeta);
    }
    if (data.containsKey('root_uuid')) {
      context.handle(_rootUuidMeta,
          rootUuid.isAcceptableOrUnknown(data['root_uuid']!, _rootUuidMeta));
    }
    if (data.containsKey('parent_id')) {
      context.handle(_parentIdMeta,
          parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('is_current')) {
      context.handle(_isCurrentMeta,
          isCurrent.isAcceptableOrUnknown(data['is_current']!, _isCurrentMeta));
    }
    if (data.containsKey('location')) {
      context.handle(_locationMeta,
          location.isAcceptableOrUnknown(data['location']!, _locationMeta));
    }
    if (data.containsKey('is_finished')) {
      context.handle(
          _isFinishedMeta,
          isFinished.isAcceptableOrUnknown(
              data['is_finished']!, _isFinishedMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('sync_seq')) {
      context.handle(_syncSeqMeta,
          syncSeq.isAcceptableOrUnknown(data['sync_seq']!, _syncSeqMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalChecklist map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalChecklist(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}server_id']),
      projectId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}project_id'])!,
      checklistTemplateId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}checklist_template_id'])!,
      rootUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}root_uuid']),
      parentId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}parent_id']),
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      isCurrent: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_current'])!,
      location: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}location']),
      isFinished: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_finished'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      syncSeq: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_seq']),
    );
  }

  @override
  $LocalChecklistsTable createAlias(String alias) {
    return $LocalChecklistsTable(attachedDatabase, alias);
  }
}

class LocalChecklist extends DataClass implements Insertable<LocalChecklist> {
  final String id;
  final String? serverId;
  final String projectId;
  final String checklistTemplateId;
  final String? rootUuid;
  final String? parentId;
  final int version;
  final bool isCurrent;
  final String? location;
  final bool isFinished;
  final bool isArchived;
  final String? createdBy;
  final DateTime createdAt;
  final int? syncSeq;
  const LocalChecklist(
      {required this.id,
      this.serverId,
      required this.projectId,
      required this.checklistTemplateId,
      this.rootUuid,
      this.parentId,
      required this.version,
      required this.isCurrent,
      this.location,
      required this.isFinished,
      required this.isArchived,
      this.createdBy,
      required this.createdAt,
      this.syncSeq});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    map['project_id'] = Variable<String>(projectId);
    map['checklist_template_id'] = Variable<String>(checklistTemplateId);
    if (!nullToAbsent || rootUuid != null) {
      map['root_uuid'] = Variable<String>(rootUuid);
    }
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['version'] = Variable<int>(version);
    map['is_current'] = Variable<bool>(isCurrent);
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    map['is_finished'] = Variable<bool>(isFinished);
    map['is_archived'] = Variable<bool>(isArchived);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || syncSeq != null) {
      map['sync_seq'] = Variable<int>(syncSeq);
    }
    return map;
  }

  LocalChecklistsCompanion toCompanion(bool nullToAbsent) {
    return LocalChecklistsCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      projectId: Value(projectId),
      checklistTemplateId: Value(checklistTemplateId),
      rootUuid: rootUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(rootUuid),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      version: Value(version),
      isCurrent: Value(isCurrent),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      isFinished: Value(isFinished),
      isArchived: Value(isArchived),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      syncSeq: syncSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(syncSeq),
    );
  }

  factory LocalChecklist.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalChecklist(
      id: serializer.fromJson<String>(json['id']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      projectId: serializer.fromJson<String>(json['projectId']),
      checklistTemplateId:
          serializer.fromJson<String>(json['checklistTemplateId']),
      rootUuid: serializer.fromJson<String?>(json['rootUuid']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      version: serializer.fromJson<int>(json['version']),
      isCurrent: serializer.fromJson<bool>(json['isCurrent']),
      location: serializer.fromJson<String?>(json['location']),
      isFinished: serializer.fromJson<bool>(json['isFinished']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncSeq: serializer.fromJson<int?>(json['syncSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'serverId': serializer.toJson<String?>(serverId),
      'projectId': serializer.toJson<String>(projectId),
      'checklistTemplateId': serializer.toJson<String>(checklistTemplateId),
      'rootUuid': serializer.toJson<String?>(rootUuid),
      'parentId': serializer.toJson<String?>(parentId),
      'version': serializer.toJson<int>(version),
      'isCurrent': serializer.toJson<bool>(isCurrent),
      'location': serializer.toJson<String?>(location),
      'isFinished': serializer.toJson<bool>(isFinished),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncSeq': serializer.toJson<int?>(syncSeq),
    };
  }

  LocalChecklist copyWith(
          {String? id,
          Value<String?> serverId = const Value.absent(),
          String? projectId,
          String? checklistTemplateId,
          Value<String?> rootUuid = const Value.absent(),
          Value<String?> parentId = const Value.absent(),
          int? version,
          bool? isCurrent,
          Value<String?> location = const Value.absent(),
          bool? isFinished,
          bool? isArchived,
          Value<String?> createdBy = const Value.absent(),
          DateTime? createdAt,
          Value<int?> syncSeq = const Value.absent()}) =>
      LocalChecklist(
        id: id ?? this.id,
        serverId: serverId.present ? serverId.value : this.serverId,
        projectId: projectId ?? this.projectId,
        checklistTemplateId: checklistTemplateId ?? this.checklistTemplateId,
        rootUuid: rootUuid.present ? rootUuid.value : this.rootUuid,
        parentId: parentId.present ? parentId.value : this.parentId,
        version: version ?? this.version,
        isCurrent: isCurrent ?? this.isCurrent,
        location: location.present ? location.value : this.location,
        isFinished: isFinished ?? this.isFinished,
        isArchived: isArchived ?? this.isArchived,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        syncSeq: syncSeq.present ? syncSeq.value : this.syncSeq,
      );
  LocalChecklist copyWithCompanion(LocalChecklistsCompanion data) {
    return LocalChecklist(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      checklistTemplateId: data.checklistTemplateId.present
          ? data.checklistTemplateId.value
          : this.checklistTemplateId,
      rootUuid: data.rootUuid.present ? data.rootUuid.value : this.rootUuid,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      version: data.version.present ? data.version.value : this.version,
      isCurrent: data.isCurrent.present ? data.isCurrent.value : this.isCurrent,
      location: data.location.present ? data.location.value : this.location,
      isFinished:
          data.isFinished.present ? data.isFinished.value : this.isFinished,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncSeq: data.syncSeq.present ? data.syncSeq.value : this.syncSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalChecklist(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('checklistTemplateId: $checklistTemplateId, ')
          ..write('rootUuid: $rootUuid, ')
          ..write('parentId: $parentId, ')
          ..write('version: $version, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('location: $location, ')
          ..write('isFinished: $isFinished, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncSeq: $syncSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      serverId,
      projectId,
      checklistTemplateId,
      rootUuid,
      parentId,
      version,
      isCurrent,
      location,
      isFinished,
      isArchived,
      createdBy,
      createdAt,
      syncSeq);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalChecklist &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.projectId == this.projectId &&
          other.checklistTemplateId == this.checklistTemplateId &&
          other.rootUuid == this.rootUuid &&
          other.parentId == this.parentId &&
          other.version == this.version &&
          other.isCurrent == this.isCurrent &&
          other.location == this.location &&
          other.isFinished == this.isFinished &&
          other.isArchived == this.isArchived &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.syncSeq == this.syncSeq);
}

class LocalChecklistsCompanion extends UpdateCompanion<LocalChecklist> {
  final Value<String> id;
  final Value<String?> serverId;
  final Value<String> projectId;
  final Value<String> checklistTemplateId;
  final Value<String?> rootUuid;
  final Value<String?> parentId;
  final Value<int> version;
  final Value<bool> isCurrent;
  final Value<String?> location;
  final Value<bool> isFinished;
  final Value<bool> isArchived;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<int?> syncSeq;
  final Value<int> rowid;
  const LocalChecklistsCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.projectId = const Value.absent(),
    this.checklistTemplateId = const Value.absent(),
    this.rootUuid = const Value.absent(),
    this.parentId = const Value.absent(),
    this.version = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.location = const Value.absent(),
    this.isFinished = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalChecklistsCompanion.insert({
    required String id,
    this.serverId = const Value.absent(),
    required String projectId,
    required String checklistTemplateId,
    this.rootUuid = const Value.absent(),
    this.parentId = const Value.absent(),
    this.version = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.location = const Value.absent(),
    this.isFinished = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        projectId = Value(projectId),
        checklistTemplateId = Value(checklistTemplateId),
        createdAt = Value(createdAt);
  static Insertable<LocalChecklist> custom({
    Expression<String>? id,
    Expression<String>? serverId,
    Expression<String>? projectId,
    Expression<String>? checklistTemplateId,
    Expression<String>? rootUuid,
    Expression<String>? parentId,
    Expression<int>? version,
    Expression<bool>? isCurrent,
    Expression<String>? location,
    Expression<bool>? isFinished,
    Expression<bool>? isArchived,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<int>? syncSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (projectId != null) 'project_id': projectId,
      if (checklistTemplateId != null)
        'checklist_template_id': checklistTemplateId,
      if (rootUuid != null) 'root_uuid': rootUuid,
      if (parentId != null) 'parent_id': parentId,
      if (version != null) 'version': version,
      if (isCurrent != null) 'is_current': isCurrent,
      if (location != null) 'location': location,
      if (isFinished != null) 'is_finished': isFinished,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (syncSeq != null) 'sync_seq': syncSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalChecklistsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? serverId,
      Value<String>? projectId,
      Value<String>? checklistTemplateId,
      Value<String?>? rootUuid,
      Value<String?>? parentId,
      Value<int>? version,
      Value<bool>? isCurrent,
      Value<String?>? location,
      Value<bool>? isFinished,
      Value<bool>? isArchived,
      Value<String?>? createdBy,
      Value<DateTime>? createdAt,
      Value<int?>? syncSeq,
      Value<int>? rowid}) {
    return LocalChecklistsCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      projectId: projectId ?? this.projectId,
      checklistTemplateId: checklistTemplateId ?? this.checklistTemplateId,
      rootUuid: rootUuid ?? this.rootUuid,
      parentId: parentId ?? this.parentId,
      version: version ?? this.version,
      isCurrent: isCurrent ?? this.isCurrent,
      location: location ?? this.location,
      isFinished: isFinished ?? this.isFinished,
      isArchived: isArchived ?? this.isArchived,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      syncSeq: syncSeq ?? this.syncSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (checklistTemplateId.present) {
      map['checklist_template_id'] =
          Variable<String>(checklistTemplateId.value);
    }
    if (rootUuid.present) {
      map['root_uuid'] = Variable<String>(rootUuid.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (isCurrent.present) {
      map['is_current'] = Variable<bool>(isCurrent.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (isFinished.present) {
      map['is_finished'] = Variable<bool>(isFinished.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncSeq.present) {
      map['sync_seq'] = Variable<int>(syncSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalChecklistsCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('checklistTemplateId: $checklistTemplateId, ')
          ..write('rootUuid: $rootUuid, ')
          ..write('parentId: $parentId, ')
          ..write('version: $version, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('location: $location, ')
          ..write('isFinished: $isFinished, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncSeq: $syncSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalChecklistItemsTable extends LocalChecklistItems
    with TableInfo<$LocalChecklistItemsTable, LocalChecklistItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalChecklistItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _checklistIdMeta =
      const VerificationMeta('checklistId');
  @override
  late final GeneratedColumn<String> checklistId = GeneratedColumn<String>(
      'checklist_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _checklistTemplateItemIdMeta =
      const VerificationMeta('checklistTemplateItemId');
  @override
  late final GeneratedColumn<String> checklistTemplateItemId =
      GeneratedColumn<String>('checklist_template_item_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _conceptMeta =
      const VerificationMeta('concept');
  @override
  late final GeneratedColumn<String> concept = GeneratedColumn<String>(
      'concept', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _passesMeta = const VerificationMeta('passes');
  @override
  late final GeneratedColumn<bool> passes = GeneratedColumn<bool>(
      'passes', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("passes" IN (0, 1))'));
  static const VerificationMeta _commentMeta =
      const VerificationMeta('comment');
  @override
  late final GeneratedColumn<String> comment = GeneratedColumn<String>(
      'comment', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, checklistId, checklistTemplateItemId, concept, passes, comment];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_checklist_items';
  @override
  VerificationContext validateIntegrity(Insertable<LocalChecklistItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('checklist_id')) {
      context.handle(
          _checklistIdMeta,
          checklistId.isAcceptableOrUnknown(
              data['checklist_id']!, _checklistIdMeta));
    } else if (isInserting) {
      context.missing(_checklistIdMeta);
    }
    if (data.containsKey('checklist_template_item_id')) {
      context.handle(
          _checklistTemplateItemIdMeta,
          checklistTemplateItemId.isAcceptableOrUnknown(
              data['checklist_template_item_id']!,
              _checklistTemplateItemIdMeta));
    }
    if (data.containsKey('concept')) {
      context.handle(_conceptMeta,
          concept.isAcceptableOrUnknown(data['concept']!, _conceptMeta));
    } else if (isInserting) {
      context.missing(_conceptMeta);
    }
    if (data.containsKey('passes')) {
      context.handle(_passesMeta,
          passes.isAcceptableOrUnknown(data['passes']!, _passesMeta));
    }
    if (data.containsKey('comment')) {
      context.handle(_commentMeta,
          comment.isAcceptableOrUnknown(data['comment']!, _commentMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalChecklistItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalChecklistItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      checklistId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}checklist_id'])!,
      checklistTemplateItemId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}checklist_template_item_id']),
      concept: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept'])!,
      passes: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}passes']),
      comment: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}comment']),
    );
  }

  @override
  $LocalChecklistItemsTable createAlias(String alias) {
    return $LocalChecklistItemsTable(attachedDatabase, alias);
  }
}

class LocalChecklistItem extends DataClass
    implements Insertable<LocalChecklistItem> {
  final String id;
  final String checklistId;
  final String? checklistTemplateItemId;
  final String concept;
  final bool? passes;
  final String? comment;
  const LocalChecklistItem(
      {required this.id,
      required this.checklistId,
      this.checklistTemplateItemId,
      required this.concept,
      this.passes,
      this.comment});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['checklist_id'] = Variable<String>(checklistId);
    if (!nullToAbsent || checklistTemplateItemId != null) {
      map['checklist_template_item_id'] =
          Variable<String>(checklistTemplateItemId);
    }
    map['concept'] = Variable<String>(concept);
    if (!nullToAbsent || passes != null) {
      map['passes'] = Variable<bool>(passes);
    }
    if (!nullToAbsent || comment != null) {
      map['comment'] = Variable<String>(comment);
    }
    return map;
  }

  LocalChecklistItemsCompanion toCompanion(bool nullToAbsent) {
    return LocalChecklistItemsCompanion(
      id: Value(id),
      checklistId: Value(checklistId),
      checklistTemplateItemId: checklistTemplateItemId == null && nullToAbsent
          ? const Value.absent()
          : Value(checklistTemplateItemId),
      concept: Value(concept),
      passes:
          passes == null && nullToAbsent ? const Value.absent() : Value(passes),
      comment: comment == null && nullToAbsent
          ? const Value.absent()
          : Value(comment),
    );
  }

  factory LocalChecklistItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalChecklistItem(
      id: serializer.fromJson<String>(json['id']),
      checklistId: serializer.fromJson<String>(json['checklistId']),
      checklistTemplateItemId:
          serializer.fromJson<String?>(json['checklistTemplateItemId']),
      concept: serializer.fromJson<String>(json['concept']),
      passes: serializer.fromJson<bool?>(json['passes']),
      comment: serializer.fromJson<String?>(json['comment']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'checklistId': serializer.toJson<String>(checklistId),
      'checklistTemplateItemId':
          serializer.toJson<String?>(checklistTemplateItemId),
      'concept': serializer.toJson<String>(concept),
      'passes': serializer.toJson<bool?>(passes),
      'comment': serializer.toJson<String?>(comment),
    };
  }

  LocalChecklistItem copyWith(
          {String? id,
          String? checklistId,
          Value<String?> checklistTemplateItemId = const Value.absent(),
          String? concept,
          Value<bool?> passes = const Value.absent(),
          Value<String?> comment = const Value.absent()}) =>
      LocalChecklistItem(
        id: id ?? this.id,
        checklistId: checklistId ?? this.checklistId,
        checklistTemplateItemId: checklistTemplateItemId.present
            ? checklistTemplateItemId.value
            : this.checklistTemplateItemId,
        concept: concept ?? this.concept,
        passes: passes.present ? passes.value : this.passes,
        comment: comment.present ? comment.value : this.comment,
      );
  LocalChecklistItem copyWithCompanion(LocalChecklistItemsCompanion data) {
    return LocalChecklistItem(
      id: data.id.present ? data.id.value : this.id,
      checklistId:
          data.checklistId.present ? data.checklistId.value : this.checklistId,
      checklistTemplateItemId: data.checklistTemplateItemId.present
          ? data.checklistTemplateItemId.value
          : this.checklistTemplateItemId,
      concept: data.concept.present ? data.concept.value : this.concept,
      passes: data.passes.present ? data.passes.value : this.passes,
      comment: data.comment.present ? data.comment.value : this.comment,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalChecklistItem(')
          ..write('id: $id, ')
          ..write('checklistId: $checklistId, ')
          ..write('checklistTemplateItemId: $checklistTemplateItemId, ')
          ..write('concept: $concept, ')
          ..write('passes: $passes, ')
          ..write('comment: $comment')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, checklistId, checklistTemplateItemId, concept, passes, comment);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalChecklistItem &&
          other.id == this.id &&
          other.checklistId == this.checklistId &&
          other.checklistTemplateItemId == this.checklistTemplateItemId &&
          other.concept == this.concept &&
          other.passes == this.passes &&
          other.comment == this.comment);
}

class LocalChecklistItemsCompanion extends UpdateCompanion<LocalChecklistItem> {
  final Value<String> id;
  final Value<String> checklistId;
  final Value<String?> checklistTemplateItemId;
  final Value<String> concept;
  final Value<bool?> passes;
  final Value<String?> comment;
  final Value<int> rowid;
  const LocalChecklistItemsCompanion({
    this.id = const Value.absent(),
    this.checklistId = const Value.absent(),
    this.checklistTemplateItemId = const Value.absent(),
    this.concept = const Value.absent(),
    this.passes = const Value.absent(),
    this.comment = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalChecklistItemsCompanion.insert({
    required String id,
    required String checklistId,
    this.checklistTemplateItemId = const Value.absent(),
    required String concept,
    this.passes = const Value.absent(),
    this.comment = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        checklistId = Value(checklistId),
        concept = Value(concept);
  static Insertable<LocalChecklistItem> custom({
    Expression<String>? id,
    Expression<String>? checklistId,
    Expression<String>? checklistTemplateItemId,
    Expression<String>? concept,
    Expression<bool>? passes,
    Expression<String>? comment,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (checklistId != null) 'checklist_id': checklistId,
      if (checklistTemplateItemId != null)
        'checklist_template_item_id': checklistTemplateItemId,
      if (concept != null) 'concept': concept,
      if (passes != null) 'passes': passes,
      if (comment != null) 'comment': comment,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalChecklistItemsCompanion copyWith(
      {Value<String>? id,
      Value<String>? checklistId,
      Value<String?>? checklistTemplateItemId,
      Value<String>? concept,
      Value<bool?>? passes,
      Value<String?>? comment,
      Value<int>? rowid}) {
    return LocalChecklistItemsCompanion(
      id: id ?? this.id,
      checklistId: checklistId ?? this.checklistId,
      checklistTemplateItemId:
          checklistTemplateItemId ?? this.checklistTemplateItemId,
      concept: concept ?? this.concept,
      passes: passes ?? this.passes,
      comment: comment ?? this.comment,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (checklistId.present) {
      map['checklist_id'] = Variable<String>(checklistId.value);
    }
    if (checklistTemplateItemId.present) {
      map['checklist_template_item_id'] =
          Variable<String>(checklistTemplateItemId.value);
    }
    if (concept.present) {
      map['concept'] = Variable<String>(concept.value);
    }
    if (passes.present) {
      map['passes'] = Variable<bool>(passes.value);
    }
    if (comment.present) {
      map['comment'] = Variable<String>(comment.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalChecklistItemsCompanion(')
          ..write('id: $id, ')
          ..write('checklistId: $checklistId, ')
          ..write('checklistTemplateItemId: $checklistTemplateItemId, ')
          ..write('concept: $concept, ')
          ..write('passes: $passes, ')
          ..write('comment: $comment, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalMinutesTable extends LocalMinutes
    with TableInfo<$LocalMinutesTable, LocalMinute> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalMinutesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
      'server_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _projectIdMeta =
      const VerificationMeta('projectId');
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
      'project_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rootUuidMeta =
      const VerificationMeta('rootUuid');
  @override
  late final GeneratedColumn<String> rootUuid = GeneratedColumn<String>(
      'root_uuid', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _parentIdMeta =
      const VerificationMeta('parentId');
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
      'parent_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
      'version', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _isCurrentMeta =
      const VerificationMeta('isCurrent');
  @override
  late final GeneratedColumn<bool> isCurrent = GeneratedColumn<bool>(
      'is_current', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_current" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _topicMeta = const VerificationMeta('topic');
  @override
  late final GeneratedColumn<String> topic = GeneratedColumn<String>(
      'topic', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isFinishedMeta =
      const VerificationMeta('isFinished');
  @override
  late final GeneratedColumn<bool> isFinished = GeneratedColumn<bool>(
      'is_finished', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_finished" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _syncSeqMeta =
      const VerificationMeta('syncSeq');
  @override
  late final GeneratedColumn<int> syncSeq = GeneratedColumn<int>(
      'sync_seq', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        serverId,
        projectId,
        rootUuid,
        parentId,
        version,
        isCurrent,
        topic,
        isFinished,
        isArchived,
        createdBy,
        createdAt,
        syncSeq
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_minutes';
  @override
  VerificationContext validateIntegrity(Insertable<LocalMinute> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('project_id')) {
      context.handle(_projectIdMeta,
          projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta));
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('root_uuid')) {
      context.handle(_rootUuidMeta,
          rootUuid.isAcceptableOrUnknown(data['root_uuid']!, _rootUuidMeta));
    }
    if (data.containsKey('parent_id')) {
      context.handle(_parentIdMeta,
          parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta));
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    }
    if (data.containsKey('is_current')) {
      context.handle(_isCurrentMeta,
          isCurrent.isAcceptableOrUnknown(data['is_current']!, _isCurrentMeta));
    }
    if (data.containsKey('topic')) {
      context.handle(
          _topicMeta, topic.isAcceptableOrUnknown(data['topic']!, _topicMeta));
    } else if (isInserting) {
      context.missing(_topicMeta);
    }
    if (data.containsKey('is_finished')) {
      context.handle(
          _isFinishedMeta,
          isFinished.isAcceptableOrUnknown(
              data['is_finished']!, _isFinishedMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('sync_seq')) {
      context.handle(_syncSeqMeta,
          syncSeq.isAcceptableOrUnknown(data['sync_seq']!, _syncSeqMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalMinute map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMinute(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}server_id']),
      projectId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}project_id'])!,
      rootUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}root_uuid']),
      parentId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}parent_id']),
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}version'])!,
      isCurrent: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_current'])!,
      topic: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}topic'])!,
      isFinished: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_finished'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      syncSeq: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sync_seq']),
    );
  }

  @override
  $LocalMinutesTable createAlias(String alias) {
    return $LocalMinutesTable(attachedDatabase, alias);
  }
}

class LocalMinute extends DataClass implements Insertable<LocalMinute> {
  final String id;
  final String? serverId;
  final String projectId;
  final String? rootUuid;
  final String? parentId;
  final int version;
  final bool isCurrent;
  final String topic;
  final bool isFinished;
  final bool isArchived;
  final String? createdBy;
  final DateTime createdAt;
  final int? syncSeq;
  const LocalMinute(
      {required this.id,
      this.serverId,
      required this.projectId,
      this.rootUuid,
      this.parentId,
      required this.version,
      required this.isCurrent,
      required this.topic,
      required this.isFinished,
      required this.isArchived,
      this.createdBy,
      required this.createdAt,
      this.syncSeq});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    map['project_id'] = Variable<String>(projectId);
    if (!nullToAbsent || rootUuid != null) {
      map['root_uuid'] = Variable<String>(rootUuid);
    }
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['version'] = Variable<int>(version);
    map['is_current'] = Variable<bool>(isCurrent);
    map['topic'] = Variable<String>(topic);
    map['is_finished'] = Variable<bool>(isFinished);
    map['is_archived'] = Variable<bool>(isArchived);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || syncSeq != null) {
      map['sync_seq'] = Variable<int>(syncSeq);
    }
    return map;
  }

  LocalMinutesCompanion toCompanion(bool nullToAbsent) {
    return LocalMinutesCompanion(
      id: Value(id),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      projectId: Value(projectId),
      rootUuid: rootUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(rootUuid),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      version: Value(version),
      isCurrent: Value(isCurrent),
      topic: Value(topic),
      isFinished: Value(isFinished),
      isArchived: Value(isArchived),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      syncSeq: syncSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(syncSeq),
    );
  }

  factory LocalMinute.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMinute(
      id: serializer.fromJson<String>(json['id']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      projectId: serializer.fromJson<String>(json['projectId']),
      rootUuid: serializer.fromJson<String?>(json['rootUuid']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      version: serializer.fromJson<int>(json['version']),
      isCurrent: serializer.fromJson<bool>(json['isCurrent']),
      topic: serializer.fromJson<String>(json['topic']),
      isFinished: serializer.fromJson<bool>(json['isFinished']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncSeq: serializer.fromJson<int?>(json['syncSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'serverId': serializer.toJson<String?>(serverId),
      'projectId': serializer.toJson<String>(projectId),
      'rootUuid': serializer.toJson<String?>(rootUuid),
      'parentId': serializer.toJson<String?>(parentId),
      'version': serializer.toJson<int>(version),
      'isCurrent': serializer.toJson<bool>(isCurrent),
      'topic': serializer.toJson<String>(topic),
      'isFinished': serializer.toJson<bool>(isFinished),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncSeq': serializer.toJson<int?>(syncSeq),
    };
  }

  LocalMinute copyWith(
          {String? id,
          Value<String?> serverId = const Value.absent(),
          String? projectId,
          Value<String?> rootUuid = const Value.absent(),
          Value<String?> parentId = const Value.absent(),
          int? version,
          bool? isCurrent,
          String? topic,
          bool? isFinished,
          bool? isArchived,
          Value<String?> createdBy = const Value.absent(),
          DateTime? createdAt,
          Value<int?> syncSeq = const Value.absent()}) =>
      LocalMinute(
        id: id ?? this.id,
        serverId: serverId.present ? serverId.value : this.serverId,
        projectId: projectId ?? this.projectId,
        rootUuid: rootUuid.present ? rootUuid.value : this.rootUuid,
        parentId: parentId.present ? parentId.value : this.parentId,
        version: version ?? this.version,
        isCurrent: isCurrent ?? this.isCurrent,
        topic: topic ?? this.topic,
        isFinished: isFinished ?? this.isFinished,
        isArchived: isArchived ?? this.isArchived,
        createdBy: createdBy.present ? createdBy.value : this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        syncSeq: syncSeq.present ? syncSeq.value : this.syncSeq,
      );
  LocalMinute copyWithCompanion(LocalMinutesCompanion data) {
    return LocalMinute(
      id: data.id.present ? data.id.value : this.id,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      rootUuid: data.rootUuid.present ? data.rootUuid.value : this.rootUuid,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      version: data.version.present ? data.version.value : this.version,
      isCurrent: data.isCurrent.present ? data.isCurrent.value : this.isCurrent,
      topic: data.topic.present ? data.topic.value : this.topic,
      isFinished:
          data.isFinished.present ? data.isFinished.value : this.isFinished,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncSeq: data.syncSeq.present ? data.syncSeq.value : this.syncSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMinute(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('rootUuid: $rootUuid, ')
          ..write('parentId: $parentId, ')
          ..write('version: $version, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('topic: $topic, ')
          ..write('isFinished: $isFinished, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncSeq: $syncSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      serverId,
      projectId,
      rootUuid,
      parentId,
      version,
      isCurrent,
      topic,
      isFinished,
      isArchived,
      createdBy,
      createdAt,
      syncSeq);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMinute &&
          other.id == this.id &&
          other.serverId == this.serverId &&
          other.projectId == this.projectId &&
          other.rootUuid == this.rootUuid &&
          other.parentId == this.parentId &&
          other.version == this.version &&
          other.isCurrent == this.isCurrent &&
          other.topic == this.topic &&
          other.isFinished == this.isFinished &&
          other.isArchived == this.isArchived &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.syncSeq == this.syncSeq);
}

class LocalMinutesCompanion extends UpdateCompanion<LocalMinute> {
  final Value<String> id;
  final Value<String?> serverId;
  final Value<String> projectId;
  final Value<String?> rootUuid;
  final Value<String?> parentId;
  final Value<int> version;
  final Value<bool> isCurrent;
  final Value<String> topic;
  final Value<bool> isFinished;
  final Value<bool> isArchived;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<int?> syncSeq;
  final Value<int> rowid;
  const LocalMinutesCompanion({
    this.id = const Value.absent(),
    this.serverId = const Value.absent(),
    this.projectId = const Value.absent(),
    this.rootUuid = const Value.absent(),
    this.parentId = const Value.absent(),
    this.version = const Value.absent(),
    this.isCurrent = const Value.absent(),
    this.topic = const Value.absent(),
    this.isFinished = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalMinutesCompanion.insert({
    required String id,
    this.serverId = const Value.absent(),
    required String projectId,
    this.rootUuid = const Value.absent(),
    this.parentId = const Value.absent(),
    this.version = const Value.absent(),
    this.isCurrent = const Value.absent(),
    required String topic,
    this.isFinished = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    this.syncSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        projectId = Value(projectId),
        topic = Value(topic),
        createdAt = Value(createdAt);
  static Insertable<LocalMinute> custom({
    Expression<String>? id,
    Expression<String>? serverId,
    Expression<String>? projectId,
    Expression<String>? rootUuid,
    Expression<String>? parentId,
    Expression<int>? version,
    Expression<bool>? isCurrent,
    Expression<String>? topic,
    Expression<bool>? isFinished,
    Expression<bool>? isArchived,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<int>? syncSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serverId != null) 'server_id': serverId,
      if (projectId != null) 'project_id': projectId,
      if (rootUuid != null) 'root_uuid': rootUuid,
      if (parentId != null) 'parent_id': parentId,
      if (version != null) 'version': version,
      if (isCurrent != null) 'is_current': isCurrent,
      if (topic != null) 'topic': topic,
      if (isFinished != null) 'is_finished': isFinished,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (syncSeq != null) 'sync_seq': syncSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalMinutesCompanion copyWith(
      {Value<String>? id,
      Value<String?>? serverId,
      Value<String>? projectId,
      Value<String?>? rootUuid,
      Value<String?>? parentId,
      Value<int>? version,
      Value<bool>? isCurrent,
      Value<String>? topic,
      Value<bool>? isFinished,
      Value<bool>? isArchived,
      Value<String?>? createdBy,
      Value<DateTime>? createdAt,
      Value<int?>? syncSeq,
      Value<int>? rowid}) {
    return LocalMinutesCompanion(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      projectId: projectId ?? this.projectId,
      rootUuid: rootUuid ?? this.rootUuid,
      parentId: parentId ?? this.parentId,
      version: version ?? this.version,
      isCurrent: isCurrent ?? this.isCurrent,
      topic: topic ?? this.topic,
      isFinished: isFinished ?? this.isFinished,
      isArchived: isArchived ?? this.isArchived,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      syncSeq: syncSeq ?? this.syncSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (rootUuid.present) {
      map['root_uuid'] = Variable<String>(rootUuid.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (isCurrent.present) {
      map['is_current'] = Variable<bool>(isCurrent.value);
    }
    if (topic.present) {
      map['topic'] = Variable<String>(topic.value);
    }
    if (isFinished.present) {
      map['is_finished'] = Variable<bool>(isFinished.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncSeq.present) {
      map['sync_seq'] = Variable<int>(syncSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalMinutesCompanion(')
          ..write('id: $id, ')
          ..write('serverId: $serverId, ')
          ..write('projectId: $projectId, ')
          ..write('rootUuid: $rootUuid, ')
          ..write('parentId: $parentId, ')
          ..write('version: $version, ')
          ..write('isCurrent: $isCurrent, ')
          ..write('topic: $topic, ')
          ..write('isFinished: $isFinished, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncSeq: $syncSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalMinutePointsTable extends LocalMinutePoints
    with TableInfo<$LocalMinutePointsTable, LocalMinutePoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalMinutePointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _minuteIdMeta =
      const VerificationMeta('minuteId');
  @override
  late final GeneratedColumn<String> minuteId = GeneratedColumn<String>(
      'minute_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _positionMeta =
      const VerificationMeta('position');
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
      'position', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _pointMeta = const VerificationMeta('point');
  @override
  late final GeneratedColumn<String> point = GeneratedColumn<String>(
      'point', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _conclusionMeta =
      const VerificationMeta('conclusion');
  @override
  late final GeneratedColumn<String> conclusion = GeneratedColumn<String>(
      'conclusion', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, minuteId, position, point, conclusion];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_minute_points';
  @override
  VerificationContext validateIntegrity(Insertable<LocalMinutePoint> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('minute_id')) {
      context.handle(_minuteIdMeta,
          minuteId.isAcceptableOrUnknown(data['minute_id']!, _minuteIdMeta));
    } else if (isInserting) {
      context.missing(_minuteIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(_positionMeta,
          position.isAcceptableOrUnknown(data['position']!, _positionMeta));
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('point')) {
      context.handle(
          _pointMeta, point.isAcceptableOrUnknown(data['point']!, _pointMeta));
    } else if (isInserting) {
      context.missing(_pointMeta);
    }
    if (data.containsKey('conclusion')) {
      context.handle(
          _conclusionMeta,
          conclusion.isAcceptableOrUnknown(
              data['conclusion']!, _conclusionMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalMinutePoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMinutePoint(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      minuteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}minute_id'])!,
      position: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}position'])!,
      point: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}point'])!,
      conclusion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}conclusion']),
    );
  }

  @override
  $LocalMinutePointsTable createAlias(String alias) {
    return $LocalMinutePointsTable(attachedDatabase, alias);
  }
}

class LocalMinutePoint extends DataClass
    implements Insertable<LocalMinutePoint> {
  final String id;
  final String minuteId;
  final int position;
  final String point;
  final String? conclusion;
  const LocalMinutePoint(
      {required this.id,
      required this.minuteId,
      required this.position,
      required this.point,
      this.conclusion});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['minute_id'] = Variable<String>(minuteId);
    map['position'] = Variable<int>(position);
    map['point'] = Variable<String>(point);
    if (!nullToAbsent || conclusion != null) {
      map['conclusion'] = Variable<String>(conclusion);
    }
    return map;
  }

  LocalMinutePointsCompanion toCompanion(bool nullToAbsent) {
    return LocalMinutePointsCompanion(
      id: Value(id),
      minuteId: Value(minuteId),
      position: Value(position),
      point: Value(point),
      conclusion: conclusion == null && nullToAbsent
          ? const Value.absent()
          : Value(conclusion),
    );
  }

  factory LocalMinutePoint.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMinutePoint(
      id: serializer.fromJson<String>(json['id']),
      minuteId: serializer.fromJson<String>(json['minuteId']),
      position: serializer.fromJson<int>(json['position']),
      point: serializer.fromJson<String>(json['point']),
      conclusion: serializer.fromJson<String?>(json['conclusion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'minuteId': serializer.toJson<String>(minuteId),
      'position': serializer.toJson<int>(position),
      'point': serializer.toJson<String>(point),
      'conclusion': serializer.toJson<String?>(conclusion),
    };
  }

  LocalMinutePoint copyWith(
          {String? id,
          String? minuteId,
          int? position,
          String? point,
          Value<String?> conclusion = const Value.absent()}) =>
      LocalMinutePoint(
        id: id ?? this.id,
        minuteId: minuteId ?? this.minuteId,
        position: position ?? this.position,
        point: point ?? this.point,
        conclusion: conclusion.present ? conclusion.value : this.conclusion,
      );
  LocalMinutePoint copyWithCompanion(LocalMinutePointsCompanion data) {
    return LocalMinutePoint(
      id: data.id.present ? data.id.value : this.id,
      minuteId: data.minuteId.present ? data.minuteId.value : this.minuteId,
      position: data.position.present ? data.position.value : this.position,
      point: data.point.present ? data.point.value : this.point,
      conclusion:
          data.conclusion.present ? data.conclusion.value : this.conclusion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMinutePoint(')
          ..write('id: $id, ')
          ..write('minuteId: $minuteId, ')
          ..write('position: $position, ')
          ..write('point: $point, ')
          ..write('conclusion: $conclusion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, minuteId, position, point, conclusion);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMinutePoint &&
          other.id == this.id &&
          other.minuteId == this.minuteId &&
          other.position == this.position &&
          other.point == this.point &&
          other.conclusion == this.conclusion);
}

class LocalMinutePointsCompanion extends UpdateCompanion<LocalMinutePoint> {
  final Value<String> id;
  final Value<String> minuteId;
  final Value<int> position;
  final Value<String> point;
  final Value<String?> conclusion;
  final Value<int> rowid;
  const LocalMinutePointsCompanion({
    this.id = const Value.absent(),
    this.minuteId = const Value.absent(),
    this.position = const Value.absent(),
    this.point = const Value.absent(),
    this.conclusion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalMinutePointsCompanion.insert({
    required String id,
    required String minuteId,
    required int position,
    required String point,
    this.conclusion = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        minuteId = Value(minuteId),
        position = Value(position),
        point = Value(point);
  static Insertable<LocalMinutePoint> custom({
    Expression<String>? id,
    Expression<String>? minuteId,
    Expression<int>? position,
    Expression<String>? point,
    Expression<String>? conclusion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (minuteId != null) 'minute_id': minuteId,
      if (position != null) 'position': position,
      if (point != null) 'point': point,
      if (conclusion != null) 'conclusion': conclusion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalMinutePointsCompanion copyWith(
      {Value<String>? id,
      Value<String>? minuteId,
      Value<int>? position,
      Value<String>? point,
      Value<String?>? conclusion,
      Value<int>? rowid}) {
    return LocalMinutePointsCompanion(
      id: id ?? this.id,
      minuteId: minuteId ?? this.minuteId,
      position: position ?? this.position,
      point: point ?? this.point,
      conclusion: conclusion ?? this.conclusion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (minuteId.present) {
      map['minute_id'] = Variable<String>(minuteId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (point.present) {
      map['point'] = Variable<String>(point.value);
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
    return (StringBuffer('LocalMinutePointsCompanion(')
          ..write('id: $id, ')
          ..write('minuteId: $minuteId, ')
          ..write('position: $position, ')
          ..write('point: $point, ')
          ..write('conclusion: $conclusion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalMinuteParticipantsTable extends LocalMinuteParticipants
    with TableInfo<$LocalMinuteParticipantsTable, LocalMinuteParticipant> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalMinuteParticipantsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _minuteIdMeta =
      const VerificationMeta('minuteId');
  @override
  late final GeneratedColumn<String> minuteId = GeneratedColumn<String>(
      'minute_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _organizationIdMeta =
      const VerificationMeta('organizationId');
  @override
  late final GeneratedColumn<String> organizationId = GeneratedColumn<String>(
      'organization_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userEmailMeta =
      const VerificationMeta('userEmail');
  @override
  late final GeneratedColumn<String> userEmail = GeneratedColumn<String>(
      'user_email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _userNameMeta =
      const VerificationMeta('userName');
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
      'user_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _signedMeta = const VerificationMeta('signed');
  @override
  late final GeneratedColumn<bool> signed = GeneratedColumn<bool>(
      'signed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("signed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _signedAtMeta =
      const VerificationMeta('signedAt');
  @override
  late final GeneratedColumn<DateTime> signedAt = GeneratedColumn<DateTime>(
      'signed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [minuteId, userId, organizationId, userEmail, userName, signed, signedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_minute_participants';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocalMinuteParticipant> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('minute_id')) {
      context.handle(_minuteIdMeta,
          minuteId.isAcceptableOrUnknown(data['minute_id']!, _minuteIdMeta));
    } else if (isInserting) {
      context.missing(_minuteIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('organization_id')) {
      context.handle(
          _organizationIdMeta,
          organizationId.isAcceptableOrUnknown(
              data['organization_id']!, _organizationIdMeta));
    } else if (isInserting) {
      context.missing(_organizationIdMeta);
    }
    if (data.containsKey('user_email')) {
      context.handle(_userEmailMeta,
          userEmail.isAcceptableOrUnknown(data['user_email']!, _userEmailMeta));
    }
    if (data.containsKey('user_name')) {
      context.handle(_userNameMeta,
          userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta));
    }
    if (data.containsKey('signed')) {
      context.handle(_signedMeta,
          signed.isAcceptableOrUnknown(data['signed']!, _signedMeta));
    }
    if (data.containsKey('signed_at')) {
      context.handle(_signedAtMeta,
          signedAt.isAcceptableOrUnknown(data['signed_at']!, _signedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {minuteId, userId};
  @override
  LocalMinuteParticipant map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMinuteParticipant(
      minuteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}minute_id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      organizationId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}organization_id'])!,
      userEmail: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_email']),
      userName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_name']),
      signed: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}signed'])!,
      signedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}signed_at']),
    );
  }

  @override
  $LocalMinuteParticipantsTable createAlias(String alias) {
    return $LocalMinuteParticipantsTable(attachedDatabase, alias);
  }
}

class LocalMinuteParticipant extends DataClass
    implements Insertable<LocalMinuteParticipant> {
  final String minuteId;
  final String userId;
  final String organizationId;
  final String? userEmail;
  final String? userName;
  final bool signed;
  final DateTime? signedAt;
  const LocalMinuteParticipant(
      {required this.minuteId,
      required this.userId,
      required this.organizationId,
      this.userEmail,
      this.userName,
      required this.signed,
      this.signedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['minute_id'] = Variable<String>(minuteId);
    map['user_id'] = Variable<String>(userId);
    map['organization_id'] = Variable<String>(organizationId);
    if (!nullToAbsent || userEmail != null) {
      map['user_email'] = Variable<String>(userEmail);
    }
    if (!nullToAbsent || userName != null) {
      map['user_name'] = Variable<String>(userName);
    }
    map['signed'] = Variable<bool>(signed);
    if (!nullToAbsent || signedAt != null) {
      map['signed_at'] = Variable<DateTime>(signedAt);
    }
    return map;
  }

  LocalMinuteParticipantsCompanion toCompanion(bool nullToAbsent) {
    return LocalMinuteParticipantsCompanion(
      minuteId: Value(minuteId),
      userId: Value(userId),
      organizationId: Value(organizationId),
      userEmail: userEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(userEmail),
      userName: userName == null && nullToAbsent
          ? const Value.absent()
          : Value(userName),
      signed: Value(signed),
      signedAt: signedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(signedAt),
    );
  }

  factory LocalMinuteParticipant.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMinuteParticipant(
      minuteId: serializer.fromJson<String>(json['minuteId']),
      userId: serializer.fromJson<String>(json['userId']),
      organizationId: serializer.fromJson<String>(json['organizationId']),
      userEmail: serializer.fromJson<String?>(json['userEmail']),
      userName: serializer.fromJson<String?>(json['userName']),
      signed: serializer.fromJson<bool>(json['signed']),
      signedAt: serializer.fromJson<DateTime?>(json['signedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'minuteId': serializer.toJson<String>(minuteId),
      'userId': serializer.toJson<String>(userId),
      'organizationId': serializer.toJson<String>(organizationId),
      'userEmail': serializer.toJson<String?>(userEmail),
      'userName': serializer.toJson<String?>(userName),
      'signed': serializer.toJson<bool>(signed),
      'signedAt': serializer.toJson<DateTime?>(signedAt),
    };
  }

  LocalMinuteParticipant copyWith(
          {String? minuteId,
          String? userId,
          String? organizationId,
          Value<String?> userEmail = const Value.absent(),
          Value<String?> userName = const Value.absent(),
          bool? signed,
          Value<DateTime?> signedAt = const Value.absent()}) =>
      LocalMinuteParticipant(
        minuteId: minuteId ?? this.minuteId,
        userId: userId ?? this.userId,
        organizationId: organizationId ?? this.organizationId,
        userEmail: userEmail.present ? userEmail.value : this.userEmail,
        userName: userName.present ? userName.value : this.userName,
        signed: signed ?? this.signed,
        signedAt: signedAt.present ? signedAt.value : this.signedAt,
      );
  LocalMinuteParticipant copyWithCompanion(
      LocalMinuteParticipantsCompanion data) {
    return LocalMinuteParticipant(
      minuteId: data.minuteId.present ? data.minuteId.value : this.minuteId,
      userId: data.userId.present ? data.userId.value : this.userId,
      organizationId: data.organizationId.present
          ? data.organizationId.value
          : this.organizationId,
      userEmail: data.userEmail.present ? data.userEmail.value : this.userEmail,
      userName: data.userName.present ? data.userName.value : this.userName,
      signed: data.signed.present ? data.signed.value : this.signed,
      signedAt: data.signedAt.present ? data.signedAt.value : this.signedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMinuteParticipant(')
          ..write('minuteId: $minuteId, ')
          ..write('userId: $userId, ')
          ..write('organizationId: $organizationId, ')
          ..write('userEmail: $userEmail, ')
          ..write('userName: $userName, ')
          ..write('signed: $signed, ')
          ..write('signedAt: $signedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      minuteId, userId, organizationId, userEmail, userName, signed, signedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMinuteParticipant &&
          other.minuteId == this.minuteId &&
          other.userId == this.userId &&
          other.organizationId == this.organizationId &&
          other.userEmail == this.userEmail &&
          other.userName == this.userName &&
          other.signed == this.signed &&
          other.signedAt == this.signedAt);
}

class LocalMinuteParticipantsCompanion
    extends UpdateCompanion<LocalMinuteParticipant> {
  final Value<String> minuteId;
  final Value<String> userId;
  final Value<String> organizationId;
  final Value<String?> userEmail;
  final Value<String?> userName;
  final Value<bool> signed;
  final Value<DateTime?> signedAt;
  final Value<int> rowid;
  const LocalMinuteParticipantsCompanion({
    this.minuteId = const Value.absent(),
    this.userId = const Value.absent(),
    this.organizationId = const Value.absent(),
    this.userEmail = const Value.absent(),
    this.userName = const Value.absent(),
    this.signed = const Value.absent(),
    this.signedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalMinuteParticipantsCompanion.insert({
    required String minuteId,
    required String userId,
    required String organizationId,
    this.userEmail = const Value.absent(),
    this.userName = const Value.absent(),
    this.signed = const Value.absent(),
    this.signedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : minuteId = Value(minuteId),
        userId = Value(userId),
        organizationId = Value(organizationId);
  static Insertable<LocalMinuteParticipant> custom({
    Expression<String>? minuteId,
    Expression<String>? userId,
    Expression<String>? organizationId,
    Expression<String>? userEmail,
    Expression<String>? userName,
    Expression<bool>? signed,
    Expression<DateTime>? signedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (minuteId != null) 'minute_id': minuteId,
      if (userId != null) 'user_id': userId,
      if (organizationId != null) 'organization_id': organizationId,
      if (userEmail != null) 'user_email': userEmail,
      if (userName != null) 'user_name': userName,
      if (signed != null) 'signed': signed,
      if (signedAt != null) 'signed_at': signedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalMinuteParticipantsCompanion copyWith(
      {Value<String>? minuteId,
      Value<String>? userId,
      Value<String>? organizationId,
      Value<String?>? userEmail,
      Value<String?>? userName,
      Value<bool>? signed,
      Value<DateTime?>? signedAt,
      Value<int>? rowid}) {
    return LocalMinuteParticipantsCompanion(
      minuteId: minuteId ?? this.minuteId,
      userId: userId ?? this.userId,
      organizationId: organizationId ?? this.organizationId,
      userEmail: userEmail ?? this.userEmail,
      userName: userName ?? this.userName,
      signed: signed ?? this.signed,
      signedAt: signedAt ?? this.signedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (minuteId.present) {
      map['minute_id'] = Variable<String>(minuteId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (organizationId.present) {
      map['organization_id'] = Variable<String>(organizationId.value);
    }
    if (userEmail.present) {
      map['user_email'] = Variable<String>(userEmail.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (signed.present) {
      map['signed'] = Variable<bool>(signed.value);
    }
    if (signedAt.present) {
      map['signed_at'] = Variable<DateTime>(signedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalMinuteParticipantsCompanion(')
          ..write('minuteId: $minuteId, ')
          ..write('userId: $userId, ')
          ..write('organizationId: $organizationId, ')
          ..write('userEmail: $userEmail, ')
          ..write('userName: $userName, ')
          ..write('signed: $signed, ')
          ..write('signedAt: $signedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalSyncMutationsTable extends LocalSyncMutations
    with TableInfo<$LocalSyncMutationsTable, LocalSyncMutation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalSyncMutationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _clientUuidMeta =
      const VerificationMeta('clientUuid');
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
      'client_uuid', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _idempotencyKeyMeta =
      const VerificationMeta('idempotencyKey');
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
      'idempotency_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _serverIdMeta =
      const VerificationMeta('serverId');
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
      'server_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _errorMessageMeta =
      const VerificationMeta('errorMessage');
  @override
  late final GeneratedColumn<String> errorMessage = GeneratedColumn<String>(
      'error_message', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _attemptCountMeta =
      const VerificationMeta('attemptCount');
  @override
  late final GeneratedColumn<int> attemptCount = GeneratedColumn<int>(
      'attempt_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clientUuid,
        entityType,
        idempotencyKey,
        payloadJson,
        status,
        serverId,
        errorMessage,
        attemptCount,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_sync_mutations';
  @override
  VerificationContext validateIntegrity(Insertable<LocalSyncMutation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_uuid')) {
      context.handle(
          _clientUuidMeta,
          clientUuid.isAcceptableOrUnknown(
              data['client_uuid']!, _clientUuidMeta));
    } else if (isInserting) {
      context.missing(_clientUuidMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
          _idempotencyKeyMeta,
          idempotencyKey.isAcceptableOrUnknown(
              data['idempotency_key']!, _idempotencyKeyMeta));
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('server_id')) {
      context.handle(_serverIdMeta,
          serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta));
    }
    if (data.containsKey('error_message')) {
      context.handle(
          _errorMessageMeta,
          errorMessage.isAcceptableOrUnknown(
              data['error_message']!, _errorMessageMeta));
    }
    if (data.containsKey('attempt_count')) {
      context.handle(
          _attemptCountMeta,
          attemptCount.isAcceptableOrUnknown(
              data['attempt_count']!, _attemptCountMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalSyncMutation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalSyncMutation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      clientUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}client_uuid'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      idempotencyKey: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}idempotency_key'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      serverId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}server_id']),
      errorMessage: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}error_message']),
      attemptCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempt_count'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $LocalSyncMutationsTable createAlias(String alias) {
    return $LocalSyncMutationsTable(attachedDatabase, alias);
  }
}

class LocalSyncMutation extends DataClass
    implements Insertable<LocalSyncMutation> {
  final int id;
  final String clientUuid;
  final String entityType;
  final String idempotencyKey;
  final String payloadJson;
  final String status;
  final String? serverId;
  final String? errorMessage;
  final int attemptCount;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalSyncMutation(
      {required this.id,
      required this.clientUuid,
      required this.entityType,
      required this.idempotencyKey,
      required this.payloadJson,
      required this.status,
      this.serverId,
      this.errorMessage,
      required this.attemptCount,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_uuid'] = Variable<String>(clientUuid);
    map['entity_type'] = Variable<String>(entityType);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['payload_json'] = Variable<String>(payloadJson);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
    if (!nullToAbsent || errorMessage != null) {
      map['error_message'] = Variable<String>(errorMessage);
    }
    map['attempt_count'] = Variable<int>(attemptCount);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalSyncMutationsCompanion toCompanion(bool nullToAbsent) {
    return LocalSyncMutationsCompanion(
      id: Value(id),
      clientUuid: Value(clientUuid),
      entityType: Value(entityType),
      idempotencyKey: Value(idempotencyKey),
      payloadJson: Value(payloadJson),
      status: Value(status),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      errorMessage: errorMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMessage),
      attemptCount: Value(attemptCount),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalSyncMutation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalSyncMutation(
      id: serializer.fromJson<int>(json['id']),
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      entityType: serializer.fromJson<String>(json['entityType']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      status: serializer.fromJson<String>(json['status']),
      serverId: serializer.fromJson<String?>(json['serverId']),
      errorMessage: serializer.fromJson<String?>(json['errorMessage']),
      attemptCount: serializer.fromJson<int>(json['attemptCount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientUuid': serializer.toJson<String>(clientUuid),
      'entityType': serializer.toJson<String>(entityType),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'status': serializer.toJson<String>(status),
      'serverId': serializer.toJson<String?>(serverId),
      'errorMessage': serializer.toJson<String?>(errorMessage),
      'attemptCount': serializer.toJson<int>(attemptCount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalSyncMutation copyWith(
          {int? id,
          String? clientUuid,
          String? entityType,
          String? idempotencyKey,
          String? payloadJson,
          String? status,
          Value<String?> serverId = const Value.absent(),
          Value<String?> errorMessage = const Value.absent(),
          int? attemptCount,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      LocalSyncMutation(
        id: id ?? this.id,
        clientUuid: clientUuid ?? this.clientUuid,
        entityType: entityType ?? this.entityType,
        idempotencyKey: idempotencyKey ?? this.idempotencyKey,
        payloadJson: payloadJson ?? this.payloadJson,
        status: status ?? this.status,
        serverId: serverId.present ? serverId.value : this.serverId,
        errorMessage:
            errorMessage.present ? errorMessage.value : this.errorMessage,
        attemptCount: attemptCount ?? this.attemptCount,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  LocalSyncMutation copyWithCompanion(LocalSyncMutationsCompanion data) {
    return LocalSyncMutation(
      id: data.id.present ? data.id.value : this.id,
      clientUuid:
          data.clientUuid.present ? data.clientUuid.value : this.clientUuid,
      entityType:
          data.entityType.present ? data.entityType.value : this.entityType,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      status: data.status.present ? data.status.value : this.status,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      errorMessage: data.errorMessage.present
          ? data.errorMessage.value
          : this.errorMessage,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalSyncMutation(')
          ..write('id: $id, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('entityType: $entityType, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status, ')
          ..write('serverId: $serverId, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      clientUuid,
      entityType,
      idempotencyKey,
      payloadJson,
      status,
      serverId,
      errorMessage,
      attemptCount,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalSyncMutation &&
          other.id == this.id &&
          other.clientUuid == this.clientUuid &&
          other.entityType == this.entityType &&
          other.idempotencyKey == this.idempotencyKey &&
          other.payloadJson == this.payloadJson &&
          other.status == this.status &&
          other.serverId == this.serverId &&
          other.errorMessage == this.errorMessage &&
          other.attemptCount == this.attemptCount &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalSyncMutationsCompanion extends UpdateCompanion<LocalSyncMutation> {
  final Value<int> id;
  final Value<String> clientUuid;
  final Value<String> entityType;
  final Value<String> idempotencyKey;
  final Value<String> payloadJson;
  final Value<String> status;
  final Value<String?> serverId;
  final Value<String?> errorMessage;
  final Value<int> attemptCount;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const LocalSyncMutationsCompanion({
    this.id = const Value.absent(),
    this.clientUuid = const Value.absent(),
    this.entityType = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.status = const Value.absent(),
    this.serverId = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  LocalSyncMutationsCompanion.insert({
    this.id = const Value.absent(),
    required String clientUuid,
    required String entityType,
    required String idempotencyKey,
    required String payloadJson,
    this.status = const Value.absent(),
    this.serverId = const Value.absent(),
    this.errorMessage = const Value.absent(),
    this.attemptCount = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  })  : clientUuid = Value(clientUuid),
        entityType = Value(entityType),
        idempotencyKey = Value(idempotencyKey),
        payloadJson = Value(payloadJson),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<LocalSyncMutation> custom({
    Expression<int>? id,
    Expression<String>? clientUuid,
    Expression<String>? entityType,
    Expression<String>? idempotencyKey,
    Expression<String>? payloadJson,
    Expression<String>? status,
    Expression<String>? serverId,
    Expression<String>? errorMessage,
    Expression<int>? attemptCount,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (entityType != null) 'entity_type': entityType,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (status != null) 'status': status,
      if (serverId != null) 'server_id': serverId,
      if (errorMessage != null) 'error_message': errorMessage,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  LocalSyncMutationsCompanion copyWith(
      {Value<int>? id,
      Value<String>? clientUuid,
      Value<String>? entityType,
      Value<String>? idempotencyKey,
      Value<String>? payloadJson,
      Value<String>? status,
      Value<String?>? serverId,
      Value<String?>? errorMessage,
      Value<int>? attemptCount,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return LocalSyncMutationsCompanion(
      id: id ?? this.id,
      clientUuid: clientUuid ?? this.clientUuid,
      entityType: entityType ?? this.entityType,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      payloadJson: payloadJson ?? this.payloadJson,
      status: status ?? this.status,
      serverId: serverId ?? this.serverId,
      errorMessage: errorMessage ?? this.errorMessage,
      attemptCount: attemptCount ?? this.attemptCount,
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
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
    }
    if (errorMessage.present) {
      map['error_message'] = Variable<String>(errorMessage.value);
    }
    if (attemptCount.present) {
      map['attempt_count'] = Variable<int>(attemptCount.value);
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
    return (StringBuffer('LocalSyncMutationsCompanion(')
          ..write('id: $id, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('entityType: $entityType, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status, ')
          ..write('serverId: $serverId, ')
          ..write('errorMessage: $errorMessage, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalProjectsTable localProjects = $LocalProjectsTable(this);
  late final $LocalProjectProgressSnapshotsTable localProjectProgressSnapshots =
      $LocalProjectProgressSnapshotsTable(this);
  late final $LocalObservationsTable localObservations =
      $LocalObservationsTable(this);
  late final $LocalDocumentsTable localDocuments = $LocalDocumentsTable(this);
  late final $LocalChecklistsTable localChecklists =
      $LocalChecklistsTable(this);
  late final $LocalChecklistItemsTable localChecklistItems =
      $LocalChecklistItemsTable(this);
  late final $LocalMinutesTable localMinutes = $LocalMinutesTable(this);
  late final $LocalMinutePointsTable localMinutePoints =
      $LocalMinutePointsTable(this);
  late final $LocalMinuteParticipantsTable localMinuteParticipants =
      $LocalMinuteParticipantsTable(this);
  late final $LocalSyncMutationsTable localSyncMutations =
      $LocalSyncMutationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        localProjects,
        localProjectProgressSnapshots,
        localObservations,
        localDocuments,
        localChecklists,
        localChecklistItems,
        localMinutes,
        localMinutePoints,
        localMinuteParticipants,
        localSyncMutations
      ];
}

typedef $$LocalProjectsTableCreateCompanionBuilder = LocalProjectsCompanion
    Function({
  required String id,
  Value<String?> serverId,
  required String organizationId,
  required String name,
  Value<String> addressJson,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<double?> investmentAmount,
  Value<double?> surfaceArea,
  Value<DateTime?> startedAt,
  Value<DateTime?> finishedAt,
  Value<bool> isFinished,
  Value<DateTime?> locationRecordedAt,
  Value<String?> locationRecordedBy,
  Value<String?> createdBy,
  required DateTime createdAt,
  Value<DateTime?> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});
typedef $$LocalProjectsTableUpdateCompanionBuilder = LocalProjectsCompanion
    Function({
  Value<String> id,
  Value<String?> serverId,
  Value<String> organizationId,
  Value<String> name,
  Value<String> addressJson,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<double?> investmentAmount,
  Value<double?> surfaceArea,
  Value<DateTime?> startedAt,
  Value<DateTime?> finishedAt,
  Value<bool> isFinished,
  Value<DateTime?> locationRecordedAt,
  Value<String?> locationRecordedBy,
  Value<String?> createdBy,
  Value<DateTime> createdAt,
  Value<DateTime?> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});

class $$LocalProjectsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalProjectsTable> {
  $$LocalProjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get organizationId => $composableBuilder(
      column: $table.organizationId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get addressJson => $composableBuilder(
      column: $table.addressJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get investmentAmount => $composableBuilder(
      column: $table.investmentAmount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get surfaceArea => $composableBuilder(
      column: $table.surfaceArea, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get finishedAt => $composableBuilder(
      column: $table.finishedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFinished => $composableBuilder(
      column: $table.isFinished, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get locationRecordedAt => $composableBuilder(
      column: $table.locationRecordedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get locationRecordedBy => $composableBuilder(
      column: $table.locationRecordedBy,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnFilters(column));
}

class $$LocalProjectsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalProjectsTable> {
  $$LocalProjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get organizationId => $composableBuilder(
      column: $table.organizationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get addressJson => $composableBuilder(
      column: $table.addressJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get investmentAmount => $composableBuilder(
      column: $table.investmentAmount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get surfaceArea => $composableBuilder(
      column: $table.surfaceArea, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get finishedAt => $composableBuilder(
      column: $table.finishedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFinished => $composableBuilder(
      column: $table.isFinished, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get locationRecordedAt => $composableBuilder(
      column: $table.locationRecordedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get locationRecordedBy => $composableBuilder(
      column: $table.locationRecordedBy,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
      column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnOrderings(column));
}

class $$LocalProjectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalProjectsTable> {
  $$LocalProjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get organizationId => $composableBuilder(
      column: $table.organizationId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get addressJson => $composableBuilder(
      column: $table.addressJson, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get investmentAmount => $composableBuilder(
      column: $table.investmentAmount, builder: (column) => column);

  GeneratedColumn<double> get surfaceArea => $composableBuilder(
      column: $table.surfaceArea, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get finishedAt => $composableBuilder(
      column: $table.finishedAt, builder: (column) => column);

  GeneratedColumn<bool> get isFinished => $composableBuilder(
      column: $table.isFinished, builder: (column) => column);

  GeneratedColumn<DateTime> get locationRecordedAt => $composableBuilder(
      column: $table.locationRecordedAt, builder: (column) => column);

  GeneratedColumn<String> get locationRecordedBy => $composableBuilder(
      column: $table.locationRecordedBy, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get syncSeq =>
      $composableBuilder(column: $table.syncSeq, builder: (column) => column);
}

class $$LocalProjectsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalProjectsTable,
    LocalProject,
    $$LocalProjectsTableFilterComposer,
    $$LocalProjectsTableOrderingComposer,
    $$LocalProjectsTableAnnotationComposer,
    $$LocalProjectsTableCreateCompanionBuilder,
    $$LocalProjectsTableUpdateCompanionBuilder,
    (
      LocalProject,
      BaseReferences<_$AppDatabase, $LocalProjectsTable, LocalProject>
    ),
    LocalProject,
    PrefetchHooks Function()> {
  $$LocalProjectsTableTableManager(_$AppDatabase db, $LocalProjectsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalProjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalProjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalProjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> serverId = const Value.absent(),
            Value<String> organizationId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> addressJson = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<double?> investmentAmount = const Value.absent(),
            Value<double?> surfaceArea = const Value.absent(),
            Value<DateTime?> startedAt = const Value.absent(),
            Value<DateTime?> finishedAt = const Value.absent(),
            Value<bool> isFinished = const Value.absent(),
            Value<DateTime?> locationRecordedAt = const Value.absent(),
            Value<String?> locationRecordedBy = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalProjectsCompanion(
            id: id,
            serverId: serverId,
            organizationId: organizationId,
            name: name,
            addressJson: addressJson,
            latitude: latitude,
            longitude: longitude,
            investmentAmount: investmentAmount,
            surfaceArea: surfaceArea,
            startedAt: startedAt,
            finishedAt: finishedAt,
            isFinished: isFinished,
            locationRecordedAt: locationRecordedAt,
            locationRecordedBy: locationRecordedBy,
            createdBy: createdBy,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> serverId = const Value.absent(),
            required String organizationId,
            required String name,
            Value<String> addressJson = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<double?> investmentAmount = const Value.absent(),
            Value<double?> surfaceArea = const Value.absent(),
            Value<DateTime?> startedAt = const Value.absent(),
            Value<DateTime?> finishedAt = const Value.absent(),
            Value<bool> isFinished = const Value.absent(),
            Value<DateTime?> locationRecordedAt = const Value.absent(),
            Value<String?> locationRecordedBy = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            required DateTime createdAt,
            Value<DateTime?> updatedAt = const Value.absent(),
            Value<DateTime?> deletedAt = const Value.absent(),
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalProjectsCompanion.insert(
            id: id,
            serverId: serverId,
            organizationId: organizationId,
            name: name,
            addressJson: addressJson,
            latitude: latitude,
            longitude: longitude,
            investmentAmount: investmentAmount,
            surfaceArea: surfaceArea,
            startedAt: startedAt,
            finishedAt: finishedAt,
            isFinished: isFinished,
            locationRecordedAt: locationRecordedAt,
            locationRecordedBy: locationRecordedBy,
            createdBy: createdBy,
            createdAt: createdAt,
            updatedAt: updatedAt,
            deletedAt: deletedAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalProjectsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalProjectsTable,
    LocalProject,
    $$LocalProjectsTableFilterComposer,
    $$LocalProjectsTableOrderingComposer,
    $$LocalProjectsTableAnnotationComposer,
    $$LocalProjectsTableCreateCompanionBuilder,
    $$LocalProjectsTableUpdateCompanionBuilder,
    (
      LocalProject,
      BaseReferences<_$AppDatabase, $LocalProjectsTable, LocalProject>
    ),
    LocalProject,
    PrefetchHooks Function()>;
typedef $$LocalProjectProgressSnapshotsTableCreateCompanionBuilder
    = LocalProjectProgressSnapshotsCompanion Function({
  required String id,
  Value<String?> serverId,
  required String projectId,
  required DateTime recordedOn,
  required int percent,
  Value<int?> syncSeq,
  Value<int> rowid,
});
typedef $$LocalProjectProgressSnapshotsTableUpdateCompanionBuilder
    = LocalProjectProgressSnapshotsCompanion Function({
  Value<String> id,
  Value<String?> serverId,
  Value<String> projectId,
  Value<DateTime> recordedOn,
  Value<int> percent,
  Value<int?> syncSeq,
  Value<int> rowid,
});

class $$LocalProjectProgressSnapshotsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalProjectProgressSnapshotsTable> {
  $$LocalProjectProgressSnapshotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get recordedOn => $composableBuilder(
      column: $table.recordedOn, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get percent => $composableBuilder(
      column: $table.percent, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnFilters(column));
}

class $$LocalProjectProgressSnapshotsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalProjectProgressSnapshotsTable> {
  $$LocalProjectProgressSnapshotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recordedOn => $composableBuilder(
      column: $table.recordedOn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get percent => $composableBuilder(
      column: $table.percent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnOrderings(column));
}

class $$LocalProjectProgressSnapshotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalProjectProgressSnapshotsTable> {
  $$LocalProjectProgressSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedOn => $composableBuilder(
      column: $table.recordedOn, builder: (column) => column);

  GeneratedColumn<int> get percent =>
      $composableBuilder(column: $table.percent, builder: (column) => column);

  GeneratedColumn<int> get syncSeq =>
      $composableBuilder(column: $table.syncSeq, builder: (column) => column);
}

class $$LocalProjectProgressSnapshotsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalProjectProgressSnapshotsTable,
    LocalProjectProgressSnapshot,
    $$LocalProjectProgressSnapshotsTableFilterComposer,
    $$LocalProjectProgressSnapshotsTableOrderingComposer,
    $$LocalProjectProgressSnapshotsTableAnnotationComposer,
    $$LocalProjectProgressSnapshotsTableCreateCompanionBuilder,
    $$LocalProjectProgressSnapshotsTableUpdateCompanionBuilder,
    (
      LocalProjectProgressSnapshot,
      BaseReferences<_$AppDatabase, $LocalProjectProgressSnapshotsTable,
          LocalProjectProgressSnapshot>
    ),
    LocalProjectProgressSnapshot,
    PrefetchHooks Function()> {
  $$LocalProjectProgressSnapshotsTableTableManager(
      _$AppDatabase db, $LocalProjectProgressSnapshotsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalProjectProgressSnapshotsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalProjectProgressSnapshotsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalProjectProgressSnapshotsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> serverId = const Value.absent(),
            Value<String> projectId = const Value.absent(),
            Value<DateTime> recordedOn = const Value.absent(),
            Value<int> percent = const Value.absent(),
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalProjectProgressSnapshotsCompanion(
            id: id,
            serverId: serverId,
            projectId: projectId,
            recordedOn: recordedOn,
            percent: percent,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> serverId = const Value.absent(),
            required String projectId,
            required DateTime recordedOn,
            required int percent,
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalProjectProgressSnapshotsCompanion.insert(
            id: id,
            serverId: serverId,
            projectId: projectId,
            recordedOn: recordedOn,
            percent: percent,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalProjectProgressSnapshotsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $LocalProjectProgressSnapshotsTable,
        LocalProjectProgressSnapshot,
        $$LocalProjectProgressSnapshotsTableFilterComposer,
        $$LocalProjectProgressSnapshotsTableOrderingComposer,
        $$LocalProjectProgressSnapshotsTableAnnotationComposer,
        $$LocalProjectProgressSnapshotsTableCreateCompanionBuilder,
        $$LocalProjectProgressSnapshotsTableUpdateCompanionBuilder,
        (
          LocalProjectProgressSnapshot,
          BaseReferences<_$AppDatabase, $LocalProjectProgressSnapshotsTable,
              LocalProjectProgressSnapshot>
        ),
        LocalProjectProgressSnapshot,
        PrefetchHooks Function()>;
typedef $$LocalObservationsTableCreateCompanionBuilder
    = LocalObservationsCompanion Function({
  required String id,
  Value<String?> serverId,
  required String projectId,
  Value<int?> sequenceNumber,
  Value<String> kind,
  Value<String?> comment,
  Value<int?> classification,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String> status,
  Value<bool> isHidden,
  Value<String?> createdBy,
  required DateTime createdAt,
  Value<DateTime?> updatedAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});
typedef $$LocalObservationsTableUpdateCompanionBuilder
    = LocalObservationsCompanion Function({
  Value<String> id,
  Value<String?> serverId,
  Value<String> projectId,
  Value<int?> sequenceNumber,
  Value<String> kind,
  Value<String?> comment,
  Value<int?> classification,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String> status,
  Value<bool> isHidden,
  Value<String?> createdBy,
  Value<DateTime> createdAt,
  Value<DateTime?> updatedAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});

class $$LocalObservationsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalObservationsTable> {
  $$LocalObservationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sequenceNumber => $composableBuilder(
      column: $table.sequenceNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get comment => $composableBuilder(
      column: $table.comment, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get classification => $composableBuilder(
      column: $table.classification,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isHidden => $composableBuilder(
      column: $table.isHidden, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnFilters(column));
}

class $$LocalObservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalObservationsTable> {
  $$LocalObservationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sequenceNumber => $composableBuilder(
      column: $table.sequenceNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get comment => $composableBuilder(
      column: $table.comment, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get classification => $composableBuilder(
      column: $table.classification,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isHidden => $composableBuilder(
      column: $table.isHidden, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnOrderings(column));
}

class $$LocalObservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalObservationsTable> {
  $$LocalObservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<int> get sequenceNumber => $composableBuilder(
      column: $table.sequenceNumber, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get comment =>
      $composableBuilder(column: $table.comment, builder: (column) => column);

  GeneratedColumn<int> get classification => $composableBuilder(
      column: $table.classification, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isHidden =>
      $composableBuilder(column: $table.isHidden, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncSeq =>
      $composableBuilder(column: $table.syncSeq, builder: (column) => column);
}

class $$LocalObservationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalObservationsTable,
    LocalObservation,
    $$LocalObservationsTableFilterComposer,
    $$LocalObservationsTableOrderingComposer,
    $$LocalObservationsTableAnnotationComposer,
    $$LocalObservationsTableCreateCompanionBuilder,
    $$LocalObservationsTableUpdateCompanionBuilder,
    (
      LocalObservation,
      BaseReferences<_$AppDatabase, $LocalObservationsTable, LocalObservation>
    ),
    LocalObservation,
    PrefetchHooks Function()> {
  $$LocalObservationsTableTableManager(
      _$AppDatabase db, $LocalObservationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalObservationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalObservationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalObservationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> serverId = const Value.absent(),
            Value<String> projectId = const Value.absent(),
            Value<int?> sequenceNumber = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String?> comment = const Value.absent(),
            Value<int?> classification = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<bool> isHidden = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime?> updatedAt = const Value.absent(),
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalObservationsCompanion(
            id: id,
            serverId: serverId,
            projectId: projectId,
            sequenceNumber: sequenceNumber,
            kind: kind,
            comment: comment,
            classification: classification,
            latitude: latitude,
            longitude: longitude,
            status: status,
            isHidden: isHidden,
            createdBy: createdBy,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> serverId = const Value.absent(),
            required String projectId,
            Value<int?> sequenceNumber = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String?> comment = const Value.absent(),
            Value<int?> classification = const Value.absent(),
            Value<double?> latitude = const Value.absent(),
            Value<double?> longitude = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<bool> isHidden = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            required DateTime createdAt,
            Value<DateTime?> updatedAt = const Value.absent(),
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalObservationsCompanion.insert(
            id: id,
            serverId: serverId,
            projectId: projectId,
            sequenceNumber: sequenceNumber,
            kind: kind,
            comment: comment,
            classification: classification,
            latitude: latitude,
            longitude: longitude,
            status: status,
            isHidden: isHidden,
            createdBy: createdBy,
            createdAt: createdAt,
            updatedAt: updatedAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalObservationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalObservationsTable,
    LocalObservation,
    $$LocalObservationsTableFilterComposer,
    $$LocalObservationsTableOrderingComposer,
    $$LocalObservationsTableAnnotationComposer,
    $$LocalObservationsTableCreateCompanionBuilder,
    $$LocalObservationsTableUpdateCompanionBuilder,
    (
      LocalObservation,
      BaseReferences<_$AppDatabase, $LocalObservationsTable, LocalObservation>
    ),
    LocalObservation,
    PrefetchHooks Function()>;
typedef $$LocalDocumentsTableCreateCompanionBuilder = LocalDocumentsCompanion
    Function({
  required String id,
  Value<String?> serverId,
  required String projectId,
  required String title,
  Value<String> category,
  Value<String?> mimeType,
  Value<int?> sizeBytes,
  Value<String?> mediaAssetId,
  Value<String?> localFilePath,
  Value<String?> createdBy,
  required DateTime createdAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});
typedef $$LocalDocumentsTableUpdateCompanionBuilder = LocalDocumentsCompanion
    Function({
  Value<String> id,
  Value<String?> serverId,
  Value<String> projectId,
  Value<String> title,
  Value<String> category,
  Value<String?> mimeType,
  Value<int?> sizeBytes,
  Value<String?> mediaAssetId,
  Value<String?> localFilePath,
  Value<String?> createdBy,
  Value<DateTime> createdAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});

class $$LocalDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalDocumentsTable> {
  $$LocalDocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mediaAssetId => $composableBuilder(
      column: $table.mediaAssetId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localFilePath => $composableBuilder(
      column: $table.localFilePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnFilters(column));
}

class $$LocalDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalDocumentsTable> {
  $$LocalDocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
      column: $table.sizeBytes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mediaAssetId => $composableBuilder(
      column: $table.mediaAssetId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localFilePath => $composableBuilder(
      column: $table.localFilePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnOrderings(column));
}

class $$LocalDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalDocumentsTable> {
  $$LocalDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<String> get mediaAssetId => $composableBuilder(
      column: $table.mediaAssetId, builder: (column) => column);

  GeneratedColumn<String> get localFilePath => $composableBuilder(
      column: $table.localFilePath, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get syncSeq =>
      $composableBuilder(column: $table.syncSeq, builder: (column) => column);
}

class $$LocalDocumentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalDocumentsTable,
    LocalDocument,
    $$LocalDocumentsTableFilterComposer,
    $$LocalDocumentsTableOrderingComposer,
    $$LocalDocumentsTableAnnotationComposer,
    $$LocalDocumentsTableCreateCompanionBuilder,
    $$LocalDocumentsTableUpdateCompanionBuilder,
    (
      LocalDocument,
      BaseReferences<_$AppDatabase, $LocalDocumentsTable, LocalDocument>
    ),
    LocalDocument,
    PrefetchHooks Function()> {
  $$LocalDocumentsTableTableManager(
      _$AppDatabase db, $LocalDocumentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> serverId = const Value.absent(),
            Value<String> projectId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String?> mimeType = const Value.absent(),
            Value<int?> sizeBytes = const Value.absent(),
            Value<String?> mediaAssetId = const Value.absent(),
            Value<String?> localFilePath = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalDocumentsCompanion(
            id: id,
            serverId: serverId,
            projectId: projectId,
            title: title,
            category: category,
            mimeType: mimeType,
            sizeBytes: sizeBytes,
            mediaAssetId: mediaAssetId,
            localFilePath: localFilePath,
            createdBy: createdBy,
            createdAt: createdAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> serverId = const Value.absent(),
            required String projectId,
            required String title,
            Value<String> category = const Value.absent(),
            Value<String?> mimeType = const Value.absent(),
            Value<int?> sizeBytes = const Value.absent(),
            Value<String?> mediaAssetId = const Value.absent(),
            Value<String?> localFilePath = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            required DateTime createdAt,
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalDocumentsCompanion.insert(
            id: id,
            serverId: serverId,
            projectId: projectId,
            title: title,
            category: category,
            mimeType: mimeType,
            sizeBytes: sizeBytes,
            mediaAssetId: mediaAssetId,
            localFilePath: localFilePath,
            createdBy: createdBy,
            createdAt: createdAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalDocumentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalDocumentsTable,
    LocalDocument,
    $$LocalDocumentsTableFilterComposer,
    $$LocalDocumentsTableOrderingComposer,
    $$LocalDocumentsTableAnnotationComposer,
    $$LocalDocumentsTableCreateCompanionBuilder,
    $$LocalDocumentsTableUpdateCompanionBuilder,
    (
      LocalDocument,
      BaseReferences<_$AppDatabase, $LocalDocumentsTable, LocalDocument>
    ),
    LocalDocument,
    PrefetchHooks Function()>;
typedef $$LocalChecklistsTableCreateCompanionBuilder = LocalChecklistsCompanion
    Function({
  required String id,
  Value<String?> serverId,
  required String projectId,
  required String checklistTemplateId,
  Value<String?> rootUuid,
  Value<String?> parentId,
  Value<int> version,
  Value<bool> isCurrent,
  Value<String?> location,
  Value<bool> isFinished,
  Value<bool> isArchived,
  Value<String?> createdBy,
  required DateTime createdAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});
typedef $$LocalChecklistsTableUpdateCompanionBuilder = LocalChecklistsCompanion
    Function({
  Value<String> id,
  Value<String?> serverId,
  Value<String> projectId,
  Value<String> checklistTemplateId,
  Value<String?> rootUuid,
  Value<String?> parentId,
  Value<int> version,
  Value<bool> isCurrent,
  Value<String?> location,
  Value<bool> isFinished,
  Value<bool> isArchived,
  Value<String?> createdBy,
  Value<DateTime> createdAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});

class $$LocalChecklistsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalChecklistsTable> {
  $$LocalChecklistsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get checklistTemplateId => $composableBuilder(
      column: $table.checklistTemplateId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rootUuid => $composableBuilder(
      column: $table.rootUuid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCurrent => $composableBuilder(
      column: $table.isCurrent, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get location => $composableBuilder(
      column: $table.location, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFinished => $composableBuilder(
      column: $table.isFinished, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnFilters(column));
}

class $$LocalChecklistsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalChecklistsTable> {
  $$LocalChecklistsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get checklistTemplateId => $composableBuilder(
      column: $table.checklistTemplateId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rootUuid => $composableBuilder(
      column: $table.rootUuid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCurrent => $composableBuilder(
      column: $table.isCurrent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get location => $composableBuilder(
      column: $table.location, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFinished => $composableBuilder(
      column: $table.isFinished, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnOrderings(column));
}

class $$LocalChecklistsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalChecklistsTable> {
  $$LocalChecklistsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<String> get checklistTemplateId => $composableBuilder(
      column: $table.checklistTemplateId, builder: (column) => column);

  GeneratedColumn<String> get rootUuid =>
      $composableBuilder(column: $table.rootUuid, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get isCurrent =>
      $composableBuilder(column: $table.isCurrent, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<bool> get isFinished => $composableBuilder(
      column: $table.isFinished, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get syncSeq =>
      $composableBuilder(column: $table.syncSeq, builder: (column) => column);
}

class $$LocalChecklistsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalChecklistsTable,
    LocalChecklist,
    $$LocalChecklistsTableFilterComposer,
    $$LocalChecklistsTableOrderingComposer,
    $$LocalChecklistsTableAnnotationComposer,
    $$LocalChecklistsTableCreateCompanionBuilder,
    $$LocalChecklistsTableUpdateCompanionBuilder,
    (
      LocalChecklist,
      BaseReferences<_$AppDatabase, $LocalChecklistsTable, LocalChecklist>
    ),
    LocalChecklist,
    PrefetchHooks Function()> {
  $$LocalChecklistsTableTableManager(
      _$AppDatabase db, $LocalChecklistsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalChecklistsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalChecklistsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalChecklistsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> serverId = const Value.absent(),
            Value<String> projectId = const Value.absent(),
            Value<String> checklistTemplateId = const Value.absent(),
            Value<String?> rootUuid = const Value.absent(),
            Value<String?> parentId = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<bool> isCurrent = const Value.absent(),
            Value<String?> location = const Value.absent(),
            Value<bool> isFinished = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalChecklistsCompanion(
            id: id,
            serverId: serverId,
            projectId: projectId,
            checklistTemplateId: checklistTemplateId,
            rootUuid: rootUuid,
            parentId: parentId,
            version: version,
            isCurrent: isCurrent,
            location: location,
            isFinished: isFinished,
            isArchived: isArchived,
            createdBy: createdBy,
            createdAt: createdAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> serverId = const Value.absent(),
            required String projectId,
            required String checklistTemplateId,
            Value<String?> rootUuid = const Value.absent(),
            Value<String?> parentId = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<bool> isCurrent = const Value.absent(),
            Value<String?> location = const Value.absent(),
            Value<bool> isFinished = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            required DateTime createdAt,
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalChecklistsCompanion.insert(
            id: id,
            serverId: serverId,
            projectId: projectId,
            checklistTemplateId: checklistTemplateId,
            rootUuid: rootUuid,
            parentId: parentId,
            version: version,
            isCurrent: isCurrent,
            location: location,
            isFinished: isFinished,
            isArchived: isArchived,
            createdBy: createdBy,
            createdAt: createdAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalChecklistsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalChecklistsTable,
    LocalChecklist,
    $$LocalChecklistsTableFilterComposer,
    $$LocalChecklistsTableOrderingComposer,
    $$LocalChecklistsTableAnnotationComposer,
    $$LocalChecklistsTableCreateCompanionBuilder,
    $$LocalChecklistsTableUpdateCompanionBuilder,
    (
      LocalChecklist,
      BaseReferences<_$AppDatabase, $LocalChecklistsTable, LocalChecklist>
    ),
    LocalChecklist,
    PrefetchHooks Function()>;
typedef $$LocalChecklistItemsTableCreateCompanionBuilder
    = LocalChecklistItemsCompanion Function({
  required String id,
  required String checklistId,
  Value<String?> checklistTemplateItemId,
  required String concept,
  Value<bool?> passes,
  Value<String?> comment,
  Value<int> rowid,
});
typedef $$LocalChecklistItemsTableUpdateCompanionBuilder
    = LocalChecklistItemsCompanion Function({
  Value<String> id,
  Value<String> checklistId,
  Value<String?> checklistTemplateItemId,
  Value<String> concept,
  Value<bool?> passes,
  Value<String?> comment,
  Value<int> rowid,
});

class $$LocalChecklistItemsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalChecklistItemsTable> {
  $$LocalChecklistItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get checklistId => $composableBuilder(
      column: $table.checklistId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get checklistTemplateItemId => $composableBuilder(
      column: $table.checklistTemplateItemId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get concept => $composableBuilder(
      column: $table.concept, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get passes => $composableBuilder(
      column: $table.passes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get comment => $composableBuilder(
      column: $table.comment, builder: (column) => ColumnFilters(column));
}

class $$LocalChecklistItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalChecklistItemsTable> {
  $$LocalChecklistItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get checklistId => $composableBuilder(
      column: $table.checklistId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get checklistTemplateItemId => $composableBuilder(
      column: $table.checklistTemplateItemId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get concept => $composableBuilder(
      column: $table.concept, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get passes => $composableBuilder(
      column: $table.passes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get comment => $composableBuilder(
      column: $table.comment, builder: (column) => ColumnOrderings(column));
}

class $$LocalChecklistItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalChecklistItemsTable> {
  $$LocalChecklistItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get checklistId => $composableBuilder(
      column: $table.checklistId, builder: (column) => column);

  GeneratedColumn<String> get checklistTemplateItemId => $composableBuilder(
      column: $table.checklistTemplateItemId, builder: (column) => column);

  GeneratedColumn<String> get concept =>
      $composableBuilder(column: $table.concept, builder: (column) => column);

  GeneratedColumn<bool> get passes =>
      $composableBuilder(column: $table.passes, builder: (column) => column);

  GeneratedColumn<String> get comment =>
      $composableBuilder(column: $table.comment, builder: (column) => column);
}

class $$LocalChecklistItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalChecklistItemsTable,
    LocalChecklistItem,
    $$LocalChecklistItemsTableFilterComposer,
    $$LocalChecklistItemsTableOrderingComposer,
    $$LocalChecklistItemsTableAnnotationComposer,
    $$LocalChecklistItemsTableCreateCompanionBuilder,
    $$LocalChecklistItemsTableUpdateCompanionBuilder,
    (
      LocalChecklistItem,
      BaseReferences<_$AppDatabase, $LocalChecklistItemsTable,
          LocalChecklistItem>
    ),
    LocalChecklistItem,
    PrefetchHooks Function()> {
  $$LocalChecklistItemsTableTableManager(
      _$AppDatabase db, $LocalChecklistItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalChecklistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalChecklistItemsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalChecklistItemsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> checklistId = const Value.absent(),
            Value<String?> checklistTemplateItemId = const Value.absent(),
            Value<String> concept = const Value.absent(),
            Value<bool?> passes = const Value.absent(),
            Value<String?> comment = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalChecklistItemsCompanion(
            id: id,
            checklistId: checklistId,
            checklistTemplateItemId: checklistTemplateItemId,
            concept: concept,
            passes: passes,
            comment: comment,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String checklistId,
            Value<String?> checklistTemplateItemId = const Value.absent(),
            required String concept,
            Value<bool?> passes = const Value.absent(),
            Value<String?> comment = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalChecklistItemsCompanion.insert(
            id: id,
            checklistId: checklistId,
            checklistTemplateItemId: checklistTemplateItemId,
            concept: concept,
            passes: passes,
            comment: comment,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalChecklistItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalChecklistItemsTable,
    LocalChecklistItem,
    $$LocalChecklistItemsTableFilterComposer,
    $$LocalChecklistItemsTableOrderingComposer,
    $$LocalChecklistItemsTableAnnotationComposer,
    $$LocalChecklistItemsTableCreateCompanionBuilder,
    $$LocalChecklistItemsTableUpdateCompanionBuilder,
    (
      LocalChecklistItem,
      BaseReferences<_$AppDatabase, $LocalChecklistItemsTable,
          LocalChecklistItem>
    ),
    LocalChecklistItem,
    PrefetchHooks Function()>;
typedef $$LocalMinutesTableCreateCompanionBuilder = LocalMinutesCompanion
    Function({
  required String id,
  Value<String?> serverId,
  required String projectId,
  Value<String?> rootUuid,
  Value<String?> parentId,
  Value<int> version,
  Value<bool> isCurrent,
  required String topic,
  Value<bool> isFinished,
  Value<bool> isArchived,
  Value<String?> createdBy,
  required DateTime createdAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});
typedef $$LocalMinutesTableUpdateCompanionBuilder = LocalMinutesCompanion
    Function({
  Value<String> id,
  Value<String?> serverId,
  Value<String> projectId,
  Value<String?> rootUuid,
  Value<String?> parentId,
  Value<int> version,
  Value<bool> isCurrent,
  Value<String> topic,
  Value<bool> isFinished,
  Value<bool> isArchived,
  Value<String?> createdBy,
  Value<DateTime> createdAt,
  Value<int?> syncSeq,
  Value<int> rowid,
});

class $$LocalMinutesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalMinutesTable> {
  $$LocalMinutesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rootUuid => $composableBuilder(
      column: $table.rootUuid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCurrent => $composableBuilder(
      column: $table.isCurrent, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get topic => $composableBuilder(
      column: $table.topic, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFinished => $composableBuilder(
      column: $table.isFinished, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnFilters(column));
}

class $$LocalMinutesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalMinutesTable> {
  $$LocalMinutesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get projectId => $composableBuilder(
      column: $table.projectId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rootUuid => $composableBuilder(
      column: $table.rootUuid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get parentId => $composableBuilder(
      column: $table.parentId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCurrent => $composableBuilder(
      column: $table.isCurrent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get topic => $composableBuilder(
      column: $table.topic, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFinished => $composableBuilder(
      column: $table.isFinished, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get syncSeq => $composableBuilder(
      column: $table.syncSeq, builder: (column) => ColumnOrderings(column));
}

class $$LocalMinutesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalMinutesTable> {
  $$LocalMinutesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get projectId =>
      $composableBuilder(column: $table.projectId, builder: (column) => column);

  GeneratedColumn<String> get rootUuid =>
      $composableBuilder(column: $table.rootUuid, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get isCurrent =>
      $composableBuilder(column: $table.isCurrent, builder: (column) => column);

  GeneratedColumn<String> get topic =>
      $composableBuilder(column: $table.topic, builder: (column) => column);

  GeneratedColumn<bool> get isFinished => $composableBuilder(
      column: $table.isFinished, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get syncSeq =>
      $composableBuilder(column: $table.syncSeq, builder: (column) => column);
}

class $$LocalMinutesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalMinutesTable,
    LocalMinute,
    $$LocalMinutesTableFilterComposer,
    $$LocalMinutesTableOrderingComposer,
    $$LocalMinutesTableAnnotationComposer,
    $$LocalMinutesTableCreateCompanionBuilder,
    $$LocalMinutesTableUpdateCompanionBuilder,
    (
      LocalMinute,
      BaseReferences<_$AppDatabase, $LocalMinutesTable, LocalMinute>
    ),
    LocalMinute,
    PrefetchHooks Function()> {
  $$LocalMinutesTableTableManager(_$AppDatabase db, $LocalMinutesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalMinutesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalMinutesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalMinutesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> serverId = const Value.absent(),
            Value<String> projectId = const Value.absent(),
            Value<String?> rootUuid = const Value.absent(),
            Value<String?> parentId = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<bool> isCurrent = const Value.absent(),
            Value<String> topic = const Value.absent(),
            Value<bool> isFinished = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMinutesCompanion(
            id: id,
            serverId: serverId,
            projectId: projectId,
            rootUuid: rootUuid,
            parentId: parentId,
            version: version,
            isCurrent: isCurrent,
            topic: topic,
            isFinished: isFinished,
            isArchived: isArchived,
            createdBy: createdBy,
            createdAt: createdAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> serverId = const Value.absent(),
            required String projectId,
            Value<String?> rootUuid = const Value.absent(),
            Value<String?> parentId = const Value.absent(),
            Value<int> version = const Value.absent(),
            Value<bool> isCurrent = const Value.absent(),
            required String topic,
            Value<bool> isFinished = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<String?> createdBy = const Value.absent(),
            required DateTime createdAt,
            Value<int?> syncSeq = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMinutesCompanion.insert(
            id: id,
            serverId: serverId,
            projectId: projectId,
            rootUuid: rootUuid,
            parentId: parentId,
            version: version,
            isCurrent: isCurrent,
            topic: topic,
            isFinished: isFinished,
            isArchived: isArchived,
            createdBy: createdBy,
            createdAt: createdAt,
            syncSeq: syncSeq,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalMinutesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalMinutesTable,
    LocalMinute,
    $$LocalMinutesTableFilterComposer,
    $$LocalMinutesTableOrderingComposer,
    $$LocalMinutesTableAnnotationComposer,
    $$LocalMinutesTableCreateCompanionBuilder,
    $$LocalMinutesTableUpdateCompanionBuilder,
    (
      LocalMinute,
      BaseReferences<_$AppDatabase, $LocalMinutesTable, LocalMinute>
    ),
    LocalMinute,
    PrefetchHooks Function()>;
typedef $$LocalMinutePointsTableCreateCompanionBuilder
    = LocalMinutePointsCompanion Function({
  required String id,
  required String minuteId,
  required int position,
  required String point,
  Value<String?> conclusion,
  Value<int> rowid,
});
typedef $$LocalMinutePointsTableUpdateCompanionBuilder
    = LocalMinutePointsCompanion Function({
  Value<String> id,
  Value<String> minuteId,
  Value<int> position,
  Value<String> point,
  Value<String?> conclusion,
  Value<int> rowid,
});

class $$LocalMinutePointsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalMinutePointsTable> {
  $$LocalMinutePointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get minuteId => $composableBuilder(
      column: $table.minuteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get point => $composableBuilder(
      column: $table.point, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get conclusion => $composableBuilder(
      column: $table.conclusion, builder: (column) => ColumnFilters(column));
}

class $$LocalMinutePointsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalMinutePointsTable> {
  $$LocalMinutePointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get minuteId => $composableBuilder(
      column: $table.minuteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get position => $composableBuilder(
      column: $table.position, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get point => $composableBuilder(
      column: $table.point, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get conclusion => $composableBuilder(
      column: $table.conclusion, builder: (column) => ColumnOrderings(column));
}

class $$LocalMinutePointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalMinutePointsTable> {
  $$LocalMinutePointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get minuteId =>
      $composableBuilder(column: $table.minuteId, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get point =>
      $composableBuilder(column: $table.point, builder: (column) => column);

  GeneratedColumn<String> get conclusion => $composableBuilder(
      column: $table.conclusion, builder: (column) => column);
}

class $$LocalMinutePointsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalMinutePointsTable,
    LocalMinutePoint,
    $$LocalMinutePointsTableFilterComposer,
    $$LocalMinutePointsTableOrderingComposer,
    $$LocalMinutePointsTableAnnotationComposer,
    $$LocalMinutePointsTableCreateCompanionBuilder,
    $$LocalMinutePointsTableUpdateCompanionBuilder,
    (
      LocalMinutePoint,
      BaseReferences<_$AppDatabase, $LocalMinutePointsTable, LocalMinutePoint>
    ),
    LocalMinutePoint,
    PrefetchHooks Function()> {
  $$LocalMinutePointsTableTableManager(
      _$AppDatabase db, $LocalMinutePointsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalMinutePointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalMinutePointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalMinutePointsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> minuteId = const Value.absent(),
            Value<int> position = const Value.absent(),
            Value<String> point = const Value.absent(),
            Value<String?> conclusion = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMinutePointsCompanion(
            id: id,
            minuteId: minuteId,
            position: position,
            point: point,
            conclusion: conclusion,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String minuteId,
            required int position,
            required String point,
            Value<String?> conclusion = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMinutePointsCompanion.insert(
            id: id,
            minuteId: minuteId,
            position: position,
            point: point,
            conclusion: conclusion,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalMinutePointsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalMinutePointsTable,
    LocalMinutePoint,
    $$LocalMinutePointsTableFilterComposer,
    $$LocalMinutePointsTableOrderingComposer,
    $$LocalMinutePointsTableAnnotationComposer,
    $$LocalMinutePointsTableCreateCompanionBuilder,
    $$LocalMinutePointsTableUpdateCompanionBuilder,
    (
      LocalMinutePoint,
      BaseReferences<_$AppDatabase, $LocalMinutePointsTable, LocalMinutePoint>
    ),
    LocalMinutePoint,
    PrefetchHooks Function()>;
typedef $$LocalMinuteParticipantsTableCreateCompanionBuilder
    = LocalMinuteParticipantsCompanion Function({
  required String minuteId,
  required String userId,
  required String organizationId,
  Value<String?> userEmail,
  Value<String?> userName,
  Value<bool> signed,
  Value<DateTime?> signedAt,
  Value<int> rowid,
});
typedef $$LocalMinuteParticipantsTableUpdateCompanionBuilder
    = LocalMinuteParticipantsCompanion Function({
  Value<String> minuteId,
  Value<String> userId,
  Value<String> organizationId,
  Value<String?> userEmail,
  Value<String?> userName,
  Value<bool> signed,
  Value<DateTime?> signedAt,
  Value<int> rowid,
});

class $$LocalMinuteParticipantsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalMinuteParticipantsTable> {
  $$LocalMinuteParticipantsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get minuteId => $composableBuilder(
      column: $table.minuteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get organizationId => $composableBuilder(
      column: $table.organizationId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userEmail => $composableBuilder(
      column: $table.userEmail, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userName => $composableBuilder(
      column: $table.userName, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get signed => $composableBuilder(
      column: $table.signed, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get signedAt => $composableBuilder(
      column: $table.signedAt, builder: (column) => ColumnFilters(column));
}

class $$LocalMinuteParticipantsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalMinuteParticipantsTable> {
  $$LocalMinuteParticipantsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get minuteId => $composableBuilder(
      column: $table.minuteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId => $composableBuilder(
      column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get organizationId => $composableBuilder(
      column: $table.organizationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userEmail => $composableBuilder(
      column: $table.userEmail, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userName => $composableBuilder(
      column: $table.userName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get signed => $composableBuilder(
      column: $table.signed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get signedAt => $composableBuilder(
      column: $table.signedAt, builder: (column) => ColumnOrderings(column));
}

class $$LocalMinuteParticipantsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalMinuteParticipantsTable> {
  $$LocalMinuteParticipantsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get minuteId =>
      $composableBuilder(column: $table.minuteId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get organizationId => $composableBuilder(
      column: $table.organizationId, builder: (column) => column);

  GeneratedColumn<String> get userEmail =>
      $composableBuilder(column: $table.userEmail, builder: (column) => column);

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<bool> get signed =>
      $composableBuilder(column: $table.signed, builder: (column) => column);

  GeneratedColumn<DateTime> get signedAt =>
      $composableBuilder(column: $table.signedAt, builder: (column) => column);
}

class $$LocalMinuteParticipantsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalMinuteParticipantsTable,
    LocalMinuteParticipant,
    $$LocalMinuteParticipantsTableFilterComposer,
    $$LocalMinuteParticipantsTableOrderingComposer,
    $$LocalMinuteParticipantsTableAnnotationComposer,
    $$LocalMinuteParticipantsTableCreateCompanionBuilder,
    $$LocalMinuteParticipantsTableUpdateCompanionBuilder,
    (
      LocalMinuteParticipant,
      BaseReferences<_$AppDatabase, $LocalMinuteParticipantsTable,
          LocalMinuteParticipant>
    ),
    LocalMinuteParticipant,
    PrefetchHooks Function()> {
  $$LocalMinuteParticipantsTableTableManager(
      _$AppDatabase db, $LocalMinuteParticipantsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalMinuteParticipantsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalMinuteParticipantsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalMinuteParticipantsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> minuteId = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> organizationId = const Value.absent(),
            Value<String?> userEmail = const Value.absent(),
            Value<String?> userName = const Value.absent(),
            Value<bool> signed = const Value.absent(),
            Value<DateTime?> signedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMinuteParticipantsCompanion(
            minuteId: minuteId,
            userId: userId,
            organizationId: organizationId,
            userEmail: userEmail,
            userName: userName,
            signed: signed,
            signedAt: signedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String minuteId,
            required String userId,
            required String organizationId,
            Value<String?> userEmail = const Value.absent(),
            Value<String?> userName = const Value.absent(),
            Value<bool> signed = const Value.absent(),
            Value<DateTime?> signedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMinuteParticipantsCompanion.insert(
            minuteId: minuteId,
            userId: userId,
            organizationId: organizationId,
            userEmail: userEmail,
            userName: userName,
            signed: signed,
            signedAt: signedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalMinuteParticipantsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $LocalMinuteParticipantsTable,
        LocalMinuteParticipant,
        $$LocalMinuteParticipantsTableFilterComposer,
        $$LocalMinuteParticipantsTableOrderingComposer,
        $$LocalMinuteParticipantsTableAnnotationComposer,
        $$LocalMinuteParticipantsTableCreateCompanionBuilder,
        $$LocalMinuteParticipantsTableUpdateCompanionBuilder,
        (
          LocalMinuteParticipant,
          BaseReferences<_$AppDatabase, $LocalMinuteParticipantsTable,
              LocalMinuteParticipant>
        ),
        LocalMinuteParticipant,
        PrefetchHooks Function()>;
typedef $$LocalSyncMutationsTableCreateCompanionBuilder
    = LocalSyncMutationsCompanion Function({
  Value<int> id,
  required String clientUuid,
  required String entityType,
  required String idempotencyKey,
  required String payloadJson,
  Value<String> status,
  Value<String?> serverId,
  Value<String?> errorMessage,
  Value<int> attemptCount,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$LocalSyncMutationsTableUpdateCompanionBuilder
    = LocalSyncMutationsCompanion Function({
  Value<int> id,
  Value<String> clientUuid,
  Value<String> entityType,
  Value<String> idempotencyKey,
  Value<String> payloadJson,
  Value<String> status,
  Value<String?> serverId,
  Value<String?> errorMessage,
  Value<int> attemptCount,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$LocalSyncMutationsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalSyncMutationsTable> {
  $$LocalSyncMutationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clientUuid => $composableBuilder(
      column: $table.clientUuid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get errorMessage => $composableBuilder(
      column: $table.errorMessage, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attemptCount => $composableBuilder(
      column: $table.attemptCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$LocalSyncMutationsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalSyncMutationsTable> {
  $$LocalSyncMutationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clientUuid => $composableBuilder(
      column: $table.clientUuid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serverId => $composableBuilder(
      column: $table.serverId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get errorMessage => $composableBuilder(
      column: $table.errorMessage,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attemptCount => $composableBuilder(
      column: $table.attemptCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$LocalSyncMutationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalSyncMutationsTable> {
  $$LocalSyncMutationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clientUuid => $composableBuilder(
      column: $table.clientUuid, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
      column: $table.idempotencyKey, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get errorMessage => $composableBuilder(
      column: $table.errorMessage, builder: (column) => column);

  GeneratedColumn<int> get attemptCount => $composableBuilder(
      column: $table.attemptCount, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalSyncMutationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocalSyncMutationsTable,
    LocalSyncMutation,
    $$LocalSyncMutationsTableFilterComposer,
    $$LocalSyncMutationsTableOrderingComposer,
    $$LocalSyncMutationsTableAnnotationComposer,
    $$LocalSyncMutationsTableCreateCompanionBuilder,
    $$LocalSyncMutationsTableUpdateCompanionBuilder,
    (
      LocalSyncMutation,
      BaseReferences<_$AppDatabase, $LocalSyncMutationsTable, LocalSyncMutation>
    ),
    LocalSyncMutation,
    PrefetchHooks Function()> {
  $$LocalSyncMutationsTableTableManager(
      _$AppDatabase db, $LocalSyncMutationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalSyncMutationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalSyncMutationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalSyncMutationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> clientUuid = const Value.absent(),
            Value<String> entityType = const Value.absent(),
            Value<String> idempotencyKey = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> serverId = const Value.absent(),
            Value<String?> errorMessage = const Value.absent(),
            Value<int> attemptCount = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              LocalSyncMutationsCompanion(
            id: id,
            clientUuid: clientUuid,
            entityType: entityType,
            idempotencyKey: idempotencyKey,
            payloadJson: payloadJson,
            status: status,
            serverId: serverId,
            errorMessage: errorMessage,
            attemptCount: attemptCount,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String clientUuid,
            required String entityType,
            required String idempotencyKey,
            required String payloadJson,
            Value<String> status = const Value.absent(),
            Value<String?> serverId = const Value.absent(),
            Value<String?> errorMessage = const Value.absent(),
            Value<int> attemptCount = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
          }) =>
              LocalSyncMutationsCompanion.insert(
            id: id,
            clientUuid: clientUuid,
            entityType: entityType,
            idempotencyKey: idempotencyKey,
            payloadJson: payloadJson,
            status: status,
            serverId: serverId,
            errorMessage: errorMessage,
            attemptCount: attemptCount,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalSyncMutationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LocalSyncMutationsTable,
    LocalSyncMutation,
    $$LocalSyncMutationsTableFilterComposer,
    $$LocalSyncMutationsTableOrderingComposer,
    $$LocalSyncMutationsTableAnnotationComposer,
    $$LocalSyncMutationsTableCreateCompanionBuilder,
    $$LocalSyncMutationsTableUpdateCompanionBuilder,
    (
      LocalSyncMutation,
      BaseReferences<_$AppDatabase, $LocalSyncMutationsTable, LocalSyncMutation>
    ),
    LocalSyncMutation,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalProjectsTableTableManager get localProjects =>
      $$LocalProjectsTableTableManager(_db, _db.localProjects);
  $$LocalProjectProgressSnapshotsTableTableManager
      get localProjectProgressSnapshots =>
          $$LocalProjectProgressSnapshotsTableTableManager(
              _db, _db.localProjectProgressSnapshots);
  $$LocalObservationsTableTableManager get localObservations =>
      $$LocalObservationsTableTableManager(_db, _db.localObservations);
  $$LocalDocumentsTableTableManager get localDocuments =>
      $$LocalDocumentsTableTableManager(_db, _db.localDocuments);
  $$LocalChecklistsTableTableManager get localChecklists =>
      $$LocalChecklistsTableTableManager(_db, _db.localChecklists);
  $$LocalChecklistItemsTableTableManager get localChecklistItems =>
      $$LocalChecklistItemsTableTableManager(_db, _db.localChecklistItems);
  $$LocalMinutesTableTableManager get localMinutes =>
      $$LocalMinutesTableTableManager(_db, _db.localMinutes);
  $$LocalMinutePointsTableTableManager get localMinutePoints =>
      $$LocalMinutePointsTableTableManager(_db, _db.localMinutePoints);
  $$LocalMinuteParticipantsTableTableManager get localMinuteParticipants =>
      $$LocalMinuteParticipantsTableTableManager(
          _db, _db.localMinuteParticipants);
  $$LocalSyncMutationsTableTableManager get localSyncMutations =>
      $$LocalSyncMutationsTableTableManager(_db, _db.localSyncMutations);
}
