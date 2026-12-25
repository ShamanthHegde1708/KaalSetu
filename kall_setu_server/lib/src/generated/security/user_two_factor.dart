/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:kall_setu_server/src/generated/protocol.dart' as _izj41rkc;
import 'package:serverpod/serverpod.dart' as _is;

abstract class UserTwoFactor
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserTwoFactor._({
    this.id,
    required this.userId,
    this.encryptedSecret,
    this.pendingEncryptedSecret,
    this.recoveryCodeHashes,
    bool? isEnabled,
    this.enabledAt,
    int? failedAttempts,
    this.lockedUntil,
    this.lastUsedTimeStep,
  }) : isEnabled = isEnabled ?? false,
       failedAttempts = failedAttempts ?? 0;

  factory UserTwoFactor({
    int? id,
    required _is.UuidValue userId,
    String? encryptedSecret,
    String? pendingEncryptedSecret,
    List<String>? recoveryCodeHashes,
    bool? isEnabled,
    DateTime? enabledAt,
    int? failedAttempts,
    DateTime? lockedUntil,
    int? lastUsedTimeStep,
  }) = _UserTwoFactorImpl;

  factory UserTwoFactor.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserTwoFactor(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      encryptedSecret: jsonSerialization['encryptedSecret'] as String?,
      pendingEncryptedSecret:
          jsonSerialization['pendingEncryptedSecret'] as String?,
      recoveryCodeHashes: jsonSerialization['recoveryCodeHashes'] == null
          ? null
          : _izj41rkc.Protocol().deserialize<List<String>>(
              jsonSerialization['recoveryCodeHashes'],
            ),
      isEnabled: jsonSerialization['isEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isEnabled']),
      enabledAt: jsonSerialization['enabledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['enabledAt']),
      failedAttempts: jsonSerialization['failedAttempts'] as int?,
      lockedUntil: jsonSerialization['lockedUntil'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lockedUntil'],
            ),
      lastUsedTimeStep: jsonSerialization['lastUsedTimeStep'] as int?,
    );
  }

  static final t = UserTwoFactorTable();

  static const db = UserTwoFactorRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  String? encryptedSecret;

  String? pendingEncryptedSecret;

  List<String>? recoveryCodeHashes;

  bool isEnabled;

  DateTime? enabledAt;

  int failedAttempts;

  DateTime? lockedUntil;

  int? lastUsedTimeStep;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserTwoFactor]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserTwoFactor copyWith({
    int? id,
    _is.UuidValue? userId,
    String? encryptedSecret,
    String? pendingEncryptedSecret,
    List<String>? recoveryCodeHashes = const _is.$UndefinedList<String>(),
    bool? isEnabled,
    DateTime? enabledAt = const _is.$UndefinedDateTime(),
    int? failedAttempts,
    DateTime? lockedUntil = const _is.$UndefinedDateTime(),
    int? lastUsedTimeStep,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserTwoFactor',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      if (encryptedSecret != null) 'encryptedSecret': encryptedSecret,
      if (pendingEncryptedSecret != null)
        'pendingEncryptedSecret': pendingEncryptedSecret,
      if (recoveryCodeHashes != null)
        'recoveryCodeHashes': recoveryCodeHashes?.toJson(),
      'isEnabled': isEnabled,
      if (enabledAt != null) 'enabledAt': enabledAt?.toJson(),
      'failedAttempts': failedAttempts,
      if (lockedUntil != null) 'lockedUntil': lockedUntil?.toJson(),
      if (lastUsedTimeStep != null) 'lastUsedTimeStep': lastUsedTimeStep,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserTwoFactor',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'isEnabled': isEnabled,
      if (enabledAt != null) 'enabledAt': enabledAt?.toJson(),
      'failedAttempts': failedAttempts,
      if (lockedUntil != null) 'lockedUntil': lockedUntil?.toJson(),
      if (lastUsedTimeStep != null) 'lastUsedTimeStep': lastUsedTimeStep,
    };
  }

  static UserTwoFactorInclude include() {
    return UserTwoFactorInclude._();
  }

  static UserTwoFactorIncludeList includeList({
    _is.WhereExpressionBuilder<UserTwoFactorTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserTwoFactorTable>? orderBy,
    _is.OrderByListBuilder<UserTwoFactorTable>? orderByList,
    UserTwoFactorInclude? include,
  }) {
    return UserTwoFactorIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserTwoFactor.t),
      orderByList: orderByList?.call(UserTwoFactor.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserTwoFactorImpl extends UserTwoFactor {
  _UserTwoFactorImpl({
    int? id,
    required _is.UuidValue userId,
    String? encryptedSecret,
    String? pendingEncryptedSecret,
    List<String>? recoveryCodeHashes,
    bool? isEnabled,
    DateTime? enabledAt,
    int? failedAttempts,
    DateTime? lockedUntil,
    int? lastUsedTimeStep,
  }) : super._(
         id: id,
         userId: userId,
         encryptedSecret: encryptedSecret,
         pendingEncryptedSecret: pendingEncryptedSecret,
         recoveryCodeHashes: recoveryCodeHashes,
         isEnabled: isEnabled,
         enabledAt: enabledAt,
         failedAttempts: failedAttempts,
         lockedUntil: lockedUntil,
         lastUsedTimeStep: lastUsedTimeStep,
       );

  /// Returns a shallow copy of this [UserTwoFactor]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserTwoFactor copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    Object? encryptedSecret = _Undefined,
    Object? pendingEncryptedSecret = _Undefined,
    List<String>? recoveryCodeHashes = const _is.$UndefinedList<String>(),
    bool? isEnabled,
    DateTime? enabledAt = const _is.$UndefinedDateTime(),
    int? failedAttempts,
    DateTime? lockedUntil = const _is.$UndefinedDateTime(),
    Object? lastUsedTimeStep = _Undefined,
  }) {
    return UserTwoFactor(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      encryptedSecret: encryptedSecret is String?
          ? encryptedSecret
          : this.encryptedSecret,
      pendingEncryptedSecret: pendingEncryptedSecret is String?
          ? pendingEncryptedSecret
          : this.pendingEncryptedSecret,
      recoveryCodeHashes: recoveryCodeHashes is _is.UndefinedSentinel
          ? this.recoveryCodeHashes?.map((e0) => e0).toList()
          : recoveryCodeHashes,
      isEnabled: isEnabled ?? this.isEnabled,
      enabledAt: enabledAt is _is.UndefinedSentinel
          ? this.enabledAt
          : enabledAt,
      failedAttempts: failedAttempts ?? this.failedAttempts,
      lockedUntil: lockedUntil is _is.UndefinedSentinel
          ? this.lockedUntil
          : lockedUntil,
      lastUsedTimeStep: lastUsedTimeStep is int?
          ? lastUsedTimeStep
          : this.lastUsedTimeStep,
    );
  }
}

class UserTwoFactorUpdateTable extends _is.UpdateTable<UserTwoFactorTable> {
  UserTwoFactorUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> encryptedSecret(String? value) =>
      _is.ColumnValue(
        table.encryptedSecret,
        value,
      );

  _is.ColumnValue<String, String> pendingEncryptedSecret(String? value) =>
      _is.ColumnValue(
        table.pendingEncryptedSecret,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> recoveryCodeHashes(
    List<String>? value,
  ) => _is.ColumnValue(
    table.recoveryCodeHashes,
    value,
  );

  _is.ColumnValue<bool, bool> isEnabled(bool value) => _is.ColumnValue(
    table.isEnabled,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> enabledAt(DateTime? value) =>
      _is.ColumnValue(
        table.enabledAt,
        value,
      );

  _is.ColumnValue<int, int> failedAttempts(int value) => _is.ColumnValue(
    table.failedAttempts,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> lockedUntil(DateTime? value) =>
      _is.ColumnValue(
        table.lockedUntil,
        value,
      );

  _is.ColumnValue<int, int> lastUsedTimeStep(int? value) => _is.ColumnValue(
    table.lastUsedTimeStep,
    value,
  );
}

class UserTwoFactorTable extends _is.Table<int?> {
  UserTwoFactorTable({super.tableRelation})
    : super(tableName: 'user_two_factor') {
    updateTable = UserTwoFactorUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    encryptedSecret = _is.ColumnString(
      'encryptedSecret',
      this,
    );
    pendingEncryptedSecret = _is.ColumnString(
      'pendingEncryptedSecret',
      this,
    );
    recoveryCodeHashes = _is.ColumnSerializable<List<String>>(
      'recoveryCodeHashes',
      this,
    );
    isEnabled = _is.ColumnBool(
      'isEnabled',
      this,
      hasDefault: true,
    );
    enabledAt = _is.ColumnDateTime(
      'enabledAt',
      this,
    );
    failedAttempts = _is.ColumnInt(
      'failedAttempts',
      this,
      hasDefault: true,
    );
    lockedUntil = _is.ColumnDateTime(
      'lockedUntil',
      this,
    );
    lastUsedTimeStep = _is.ColumnInt(
      'lastUsedTimeStep',
      this,
    );
  }

  late final UserTwoFactorUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString encryptedSecret;

  late final _is.ColumnString pendingEncryptedSecret;

  late final _is.ColumnSerializable<List<String>> recoveryCodeHashes;

  late final _is.ColumnBool isEnabled;

  late final _is.ColumnDateTime enabledAt;

  late final _is.ColumnInt failedAttempts;

  late final _is.ColumnDateTime lockedUntil;

  late final _is.ColumnInt lastUsedTimeStep;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    encryptedSecret,
    pendingEncryptedSecret,
    recoveryCodeHashes,
    isEnabled,
    enabledAt,
    failedAttempts,
    lockedUntil,
    lastUsedTimeStep,
  ];
}

class UserTwoFactorInclude extends _is.IncludeObject {
  UserTwoFactorInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserTwoFactor.t;
}

class UserTwoFactorIncludeList extends _is.IncludeList {
  UserTwoFactorIncludeList._({
    _is.WhereExpressionBuilder<UserTwoFactorTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserTwoFactor.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserTwoFactor.t;
}

class UserTwoFactorRepository {
  const UserTwoFactorRepository._();

  /// Returns a list of [UserTwoFactor]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<UserTwoFactor>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserTwoFactorTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserTwoFactorTable>? orderBy,
    _is.OrderByListBuilder<UserTwoFactorTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserTwoFactor>(
      where: where?.call(UserTwoFactor.t),
      orderBy: orderBy?.call(UserTwoFactor.t),
      orderByList: orderByList?.call(UserTwoFactor.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserTwoFactor]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `UserTwoFactor.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<UserTwoFactor>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserTwoFactorTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserTwoFactorTable>? orderBy,
    _is.OrderByListBuilder<UserTwoFactorTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserTwoFactor>(
      where: where?.call(UserTwoFactor.t),
      orderBy: orderBy?.call(UserTwoFactor.t),
      orderByList: orderByList?.call(UserTwoFactor.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserTwoFactor] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<UserTwoFactor?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserTwoFactorTable>? where,
    int? offset,
    _is.OrderByBuilder<UserTwoFactorTable>? orderBy,
    _is.OrderByListBuilder<UserTwoFactorTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserTwoFactor>(
      where: where?.call(UserTwoFactor.t),
      orderBy: orderBy?.call(UserTwoFactor.t),
      orderByList: orderByList?.call(UserTwoFactor.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserTwoFactor] by its [id] or null if no such row exists.
  Future<UserTwoFactor?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserTwoFactor>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserTwoFactor]s in the list and returns the inserted rows.
  ///
  /// The returned [UserTwoFactor]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserTwoFactor>> insert(
    _is.DatabaseSession session,
    List<UserTwoFactor> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserTwoFactor>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserTwoFactor] and returns the inserted row.
  ///
  /// The returned [UserTwoFactor] will have its `id` field set.
  Future<UserTwoFactor> insertRow(
    _is.DatabaseSession session,
    UserTwoFactor row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserTwoFactor>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserTwoFactor]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [UserTwoFactor]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserTwoFactor>> upsert(
    _is.DatabaseSession session,
    List<UserTwoFactor> rows, {
    required _is.ColumnSelections<UserTwoFactorTable> conflictColumns,
    _is.ColumnSelections<UserTwoFactorTable>? updateColumns,
    _is.WhereExpressionBuilder<UserTwoFactorTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserTwoFactor>(
      rows,
      conflictColumns: conflictColumns(UserTwoFactor.t),
      updateColumns: updateColumns?.call(UserTwoFactor.t),
      updateWhere: updateWhere?.call(UserTwoFactor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserTwoFactor] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [UserTwoFactor] will have its `id` field set.
  Future<UserTwoFactor?> upsertRow(
    _is.DatabaseSession session,
    UserTwoFactor row, {
    required _is.ColumnSelections<UserTwoFactorTable> conflictColumns,
    _is.ColumnSelections<UserTwoFactorTable>? updateColumns,
    _is.WhereExpressionBuilder<UserTwoFactorTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserTwoFactor>(
      row,
      conflictColumns: conflictColumns(UserTwoFactor.t),
      updateColumns: updateColumns?.call(UserTwoFactor.t),
      updateWhere: updateWhere?.call(UserTwoFactor.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserTwoFactor]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserTwoFactor>> update(
    _is.DatabaseSession session,
    List<UserTwoFactor> rows, {
    _is.ColumnSelections<UserTwoFactorTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserTwoFactor>(
      rows,
      columns: columns?.call(UserTwoFactor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserTwoFactor]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserTwoFactor> updateRow(
    _is.DatabaseSession session,
    UserTwoFactor row, {
    _is.ColumnSelections<UserTwoFactorTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserTwoFactor>(
      row,
      columns: columns?.call(UserTwoFactor.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserTwoFactor] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserTwoFactor?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserTwoFactorUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserTwoFactor>(
      id,
      columnValues: columnValues(UserTwoFactor.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserTwoFactor]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserTwoFactor>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserTwoFactorUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserTwoFactorTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserTwoFactorTable>? orderBy,
    _is.OrderByListBuilder<UserTwoFactorTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserTwoFactor>(
      columnValues: columnValues(UserTwoFactor.t.updateTable),
      where: where(UserTwoFactor.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserTwoFactor.t),
      orderByList: orderByList?.call(UserTwoFactor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserTwoFactor]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserTwoFactor>> delete(
    _is.DatabaseSession session,
    List<UserTwoFactor> rows, {
    _is.OrderByBuilder<UserTwoFactorTable>? orderBy,
    _is.OrderByListBuilder<UserTwoFactorTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserTwoFactor>(
      rows,
      orderBy: orderBy?.call(UserTwoFactor.t),
      orderByList: orderByList?.call(UserTwoFactor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserTwoFactor].
  Future<UserTwoFactor> deleteRow(
    _is.DatabaseSession session,
    UserTwoFactor row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserTwoFactor>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserTwoFactor>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserTwoFactorTable> where,
    _is.OrderByBuilder<UserTwoFactorTable>? orderBy,
    _is.OrderByListBuilder<UserTwoFactorTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserTwoFactor>(
      where: where(UserTwoFactor.t),
      orderBy: orderBy?.call(UserTwoFactor.t),
      orderByList: orderByList?.call(UserTwoFactor.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserTwoFactorTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserTwoFactor>(
      where: where?.call(UserTwoFactor.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserTwoFactor] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserTwoFactorTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserTwoFactor>(
      where: where(UserTwoFactor.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
