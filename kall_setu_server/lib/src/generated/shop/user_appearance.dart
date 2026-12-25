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
import 'package:serverpod/serverpod.dart' as _is;

abstract class UserAppearance
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserAppearance._({
    this.id,
    required this.userId,
    required this.displayName,
    required this.avatarKey,
    required this.frameKey,
    required this.titleKey,
    required this.markerKey,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  factory UserAppearance({
    int? id,
    required _is.UuidValue userId,
    required String displayName,
    required String avatarKey,
    required String frameKey,
    required String titleKey,
    required String markerKey,
    DateTime? updatedAt,
  }) = _UserAppearanceImpl;

  factory UserAppearance.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserAppearance(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      displayName: jsonSerialization['displayName'] as String,
      avatarKey: jsonSerialization['avatarKey'] as String,
      frameKey: jsonSerialization['frameKey'] as String,
      titleKey: jsonSerialization['titleKey'] as String,
      markerKey: jsonSerialization['markerKey'] as String,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = UserAppearanceTable();

  static const db = UserAppearanceRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  String displayName;

  String avatarKey;

  String frameKey;

  String titleKey;

  String markerKey;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserAppearance]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserAppearance copyWith({
    int? id,
    _is.UuidValue? userId,
    String? displayName,
    String? avatarKey,
    String? frameKey,
    String? titleKey,
    String? markerKey,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserAppearance',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'displayName': displayName,
      'avatarKey': avatarKey,
      'frameKey': frameKey,
      'titleKey': titleKey,
      'markerKey': markerKey,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserAppearance',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'displayName': displayName,
      'avatarKey': avatarKey,
      'frameKey': frameKey,
      'titleKey': titleKey,
      'markerKey': markerKey,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static UserAppearanceInclude include() {
    return UserAppearanceInclude._();
  }

  static UserAppearanceIncludeList includeList({
    _is.WhereExpressionBuilder<UserAppearanceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAppearanceTable>? orderBy,
    _is.OrderByListBuilder<UserAppearanceTable>? orderByList,
    UserAppearanceInclude? include,
  }) {
    return UserAppearanceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserAppearance.t),
      orderByList: orderByList?.call(UserAppearance.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserAppearanceImpl extends UserAppearance {
  _UserAppearanceImpl({
    int? id,
    required _is.UuidValue userId,
    required String displayName,
    required String avatarKey,
    required String frameKey,
    required String titleKey,
    required String markerKey,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         displayName: displayName,
         avatarKey: avatarKey,
         frameKey: frameKey,
         titleKey: titleKey,
         markerKey: markerKey,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserAppearance]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserAppearance copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    String? displayName,
    String? avatarKey,
    String? frameKey,
    String? titleKey,
    String? markerKey,
    DateTime? updatedAt,
  }) {
    return UserAppearance(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      avatarKey: avatarKey ?? this.avatarKey,
      frameKey: frameKey ?? this.frameKey,
      titleKey: titleKey ?? this.titleKey,
      markerKey: markerKey ?? this.markerKey,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class UserAppearanceUpdateTable extends _is.UpdateTable<UserAppearanceTable> {
  UserAppearanceUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<String, String> avatarKey(String value) => _is.ColumnValue(
    table.avatarKey,
    value,
  );

  _is.ColumnValue<String, String> frameKey(String value) => _is.ColumnValue(
    table.frameKey,
    value,
  );

  _is.ColumnValue<String, String> titleKey(String value) => _is.ColumnValue(
    table.titleKey,
    value,
  );

  _is.ColumnValue<String, String> markerKey(String value) => _is.ColumnValue(
    table.markerKey,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class UserAppearanceTable extends _is.Table<int?> {
  UserAppearanceTable({super.tableRelation})
    : super(tableName: 'user_appearance') {
    updateTable = UserAppearanceUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    avatarKey = _is.ColumnString(
      'avatarKey',
      this,
    );
    frameKey = _is.ColumnString(
      'frameKey',
      this,
    );
    titleKey = _is.ColumnString(
      'titleKey',
      this,
    );
    markerKey = _is.ColumnString(
      'markerKey',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final UserAppearanceUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString displayName;

  late final _is.ColumnString avatarKey;

  late final _is.ColumnString frameKey;

  late final _is.ColumnString titleKey;

  late final _is.ColumnString markerKey;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    displayName,
    avatarKey,
    frameKey,
    titleKey,
    markerKey,
    updatedAt,
  ];
}

class UserAppearanceInclude extends _is.IncludeObject {
  UserAppearanceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserAppearance.t;
}

class UserAppearanceIncludeList extends _is.IncludeList {
  UserAppearanceIncludeList._({
    _is.WhereExpressionBuilder<UserAppearanceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserAppearance.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserAppearance.t;
}

class UserAppearanceRepository {
  const UserAppearanceRepository._();

  /// Returns a list of [UserAppearance]s matching the given query parameters.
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
  Future<List<UserAppearance>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAppearanceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAppearanceTable>? orderBy,
    _is.OrderByListBuilder<UserAppearanceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserAppearance>(
      where: where?.call(UserAppearance.t),
      orderBy: orderBy?.call(UserAppearance.t),
      orderByList: orderByList?.call(UserAppearance.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserAppearance]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserAppearance.t`.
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
  _ida.Stream<List<UserAppearance>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAppearanceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAppearanceTable>? orderBy,
    _is.OrderByListBuilder<UserAppearanceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserAppearance>(
      where: where?.call(UserAppearance.t),
      orderBy: orderBy?.call(UserAppearance.t),
      orderByList: orderByList?.call(UserAppearance.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserAppearance] matching the given query parameters.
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
  Future<UserAppearance?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAppearanceTable>? where,
    int? offset,
    _is.OrderByBuilder<UserAppearanceTable>? orderBy,
    _is.OrderByListBuilder<UserAppearanceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserAppearance>(
      where: where?.call(UserAppearance.t),
      orderBy: orderBy?.call(UserAppearance.t),
      orderByList: orderByList?.call(UserAppearance.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserAppearance] by its [id] or null if no such row exists.
  Future<UserAppearance?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserAppearance>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserAppearance]s in the list and returns the inserted rows.
  ///
  /// The returned [UserAppearance]s will have their `id` fields set.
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
  Future<List<UserAppearance>> insert(
    _is.DatabaseSession session,
    List<UserAppearance> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserAppearance>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserAppearance] and returns the inserted row.
  ///
  /// The returned [UserAppearance] will have its `id` field set.
  Future<UserAppearance> insertRow(
    _is.DatabaseSession session,
    UserAppearance row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserAppearance>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserAppearance]s in the list and returns the resulting rows.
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
  /// The returned [UserAppearance]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAppearance>> upsert(
    _is.DatabaseSession session,
    List<UserAppearance> rows, {
    required _is.ColumnSelections<UserAppearanceTable> conflictColumns,
    _is.ColumnSelections<UserAppearanceTable>? updateColumns,
    _is.WhereExpressionBuilder<UserAppearanceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserAppearance>(
      rows,
      conflictColumns: conflictColumns(UserAppearance.t),
      updateColumns: updateColumns?.call(UserAppearance.t),
      updateWhere: updateWhere?.call(UserAppearance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserAppearance] and returns the resulting row.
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
  /// The returned [UserAppearance] will have its `id` field set.
  Future<UserAppearance?> upsertRow(
    _is.DatabaseSession session,
    UserAppearance row, {
    required _is.ColumnSelections<UserAppearanceTable> conflictColumns,
    _is.ColumnSelections<UserAppearanceTable>? updateColumns,
    _is.WhereExpressionBuilder<UserAppearanceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserAppearance>(
      row,
      conflictColumns: conflictColumns(UserAppearance.t),
      updateColumns: updateColumns?.call(UserAppearance.t),
      updateWhere: updateWhere?.call(UserAppearance.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserAppearance]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAppearance>> update(
    _is.DatabaseSession session,
    List<UserAppearance> rows, {
    _is.ColumnSelections<UserAppearanceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserAppearance>(
      rows,
      columns: columns?.call(UserAppearance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserAppearance]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserAppearance> updateRow(
    _is.DatabaseSession session,
    UserAppearance row, {
    _is.ColumnSelections<UserAppearanceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserAppearance>(
      row,
      columns: columns?.call(UserAppearance.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserAppearance] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserAppearance?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserAppearanceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserAppearance>(
      id,
      columnValues: columnValues(UserAppearance.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserAppearance]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAppearance>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserAppearanceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserAppearanceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAppearanceTable>? orderBy,
    _is.OrderByListBuilder<UserAppearanceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserAppearance>(
      columnValues: columnValues(UserAppearance.t.updateTable),
      where: where(UserAppearance.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserAppearance.t),
      orderByList: orderByList?.call(UserAppearance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserAppearance]s in the list and returns the deleted rows.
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
  Future<List<UserAppearance>> delete(
    _is.DatabaseSession session,
    List<UserAppearance> rows, {
    _is.OrderByBuilder<UserAppearanceTable>? orderBy,
    _is.OrderByListBuilder<UserAppearanceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserAppearance>(
      rows,
      orderBy: orderBy?.call(UserAppearance.t),
      orderByList: orderByList?.call(UserAppearance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserAppearance].
  Future<UserAppearance> deleteRow(
    _is.DatabaseSession session,
    UserAppearance row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserAppearance>(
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
  Future<List<UserAppearance>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserAppearanceTable> where,
    _is.OrderByBuilder<UserAppearanceTable>? orderBy,
    _is.OrderByListBuilder<UserAppearanceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserAppearance>(
      where: where(UserAppearance.t),
      orderBy: orderBy?.call(UserAppearance.t),
      orderByList: orderByList?.call(UserAppearance.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAppearanceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserAppearance>(
      where: where?.call(UserAppearance.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserAppearance] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserAppearanceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserAppearance>(
      where: where(UserAppearance.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
