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

abstract class ChallengeCompletion
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ChallengeCompletion._({
    this.id,
    required this.userId,
    required this.challengeId,
    DateTime? completedAt,
    required this.awardedPoints,
  }) : completedAt = completedAt ?? DateTime.now();

  factory ChallengeCompletion({
    int? id,
    required _is.UuidValue userId,
    required int challengeId,
    DateTime? completedAt,
    required int awardedPoints,
  }) = _ChallengeCompletionImpl;

  factory ChallengeCompletion.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChallengeCompletion(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      challengeId: jsonSerialization['challengeId'] as int,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      awardedPoints: jsonSerialization['awardedPoints'] as int,
    );
  }

  static final t = ChallengeCompletionTable();

  static const db = ChallengeCompletionRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  int challengeId;

  DateTime completedAt;

  int awardedPoints;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ChallengeCompletion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ChallengeCompletion copyWith({
    int? id,
    _is.UuidValue? userId,
    int? challengeId,
    DateTime? completedAt,
    int? awardedPoints,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChallengeCompletion',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'challengeId': challengeId,
      'completedAt': completedAt.toJson(),
      'awardedPoints': awardedPoints,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChallengeCompletion',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'challengeId': challengeId,
      'completedAt': completedAt.toJson(),
      'awardedPoints': awardedPoints,
    };
  }

  static ChallengeCompletionInclude include() {
    return ChallengeCompletionInclude._();
  }

  static ChallengeCompletionIncludeList includeList({
    _is.WhereExpressionBuilder<ChallengeCompletionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeCompletionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCompletionTable>? orderByList,
    ChallengeCompletionInclude? include,
  }) {
    return ChallengeCompletionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChallengeCompletion.t),
      orderByList: orderByList?.call(ChallengeCompletion.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChallengeCompletionImpl extends ChallengeCompletion {
  _ChallengeCompletionImpl({
    int? id,
    required _is.UuidValue userId,
    required int challengeId,
    DateTime? completedAt,
    required int awardedPoints,
  }) : super._(
         id: id,
         userId: userId,
         challengeId: challengeId,
         completedAt: completedAt,
         awardedPoints: awardedPoints,
       );

  /// Returns a shallow copy of this [ChallengeCompletion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ChallengeCompletion copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    int? challengeId,
    DateTime? completedAt,
    int? awardedPoints,
  }) {
    return ChallengeCompletion(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      challengeId: challengeId ?? this.challengeId,
      completedAt: completedAt ?? this.completedAt,
      awardedPoints: awardedPoints ?? this.awardedPoints,
    );
  }
}

class ChallengeCompletionUpdateTable
    extends _is.UpdateTable<ChallengeCompletionTable> {
  ChallengeCompletionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<int, int> challengeId(int value) => _is.ColumnValue(
    table.challengeId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );

  _is.ColumnValue<int, int> awardedPoints(int value) => _is.ColumnValue(
    table.awardedPoints,
    value,
  );
}

class ChallengeCompletionTable extends _is.Table<int?> {
  ChallengeCompletionTable({super.tableRelation})
    : super(tableName: 'challenge_completion') {
    updateTable = ChallengeCompletionUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    challengeId = _is.ColumnInt(
      'challengeId',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
      hasDefault: true,
    );
    awardedPoints = _is.ColumnInt(
      'awardedPoints',
      this,
    );
  }

  late final ChallengeCompletionUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnInt challengeId;

  late final _is.ColumnDateTime completedAt;

  late final _is.ColumnInt awardedPoints;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    challengeId,
    completedAt,
    awardedPoints,
  ];
}

class ChallengeCompletionInclude extends _is.IncludeObject {
  ChallengeCompletionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ChallengeCompletion.t;
}

class ChallengeCompletionIncludeList extends _is.IncludeList {
  ChallengeCompletionIncludeList._({
    _is.WhereExpressionBuilder<ChallengeCompletionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ChallengeCompletion.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ChallengeCompletion.t;
}

class ChallengeCompletionRepository {
  const ChallengeCompletionRepository._();

  /// Returns a list of [ChallengeCompletion]s matching the given query parameters.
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
  Future<List<ChallengeCompletion>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeCompletionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeCompletionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCompletionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ChallengeCompletion>(
      where: where?.call(ChallengeCompletion.t),
      orderBy: orderBy?.call(ChallengeCompletion.t),
      orderByList: orderByList?.call(ChallengeCompletion.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ChallengeCompletion]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ChallengeCompletion.t`.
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
  _ida.Stream<List<ChallengeCompletion>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeCompletionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeCompletionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCompletionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ChallengeCompletion>(
      where: where?.call(ChallengeCompletion.t),
      orderBy: orderBy?.call(ChallengeCompletion.t),
      orderByList: orderByList?.call(ChallengeCompletion.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ChallengeCompletion] matching the given query parameters.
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
  Future<ChallengeCompletion?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeCompletionTable>? where,
    int? offset,
    _is.OrderByBuilder<ChallengeCompletionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCompletionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ChallengeCompletion>(
      where: where?.call(ChallengeCompletion.t),
      orderBy: orderBy?.call(ChallengeCompletion.t),
      orderByList: orderByList?.call(ChallengeCompletion.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ChallengeCompletion] by its [id] or null if no such row exists.
  Future<ChallengeCompletion?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ChallengeCompletion>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ChallengeCompletion]s in the list and returns the inserted rows.
  ///
  /// The returned [ChallengeCompletion]s will have their `id` fields set.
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
  Future<List<ChallengeCompletion>> insert(
    _is.DatabaseSession session,
    List<ChallengeCompletion> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ChallengeCompletion>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ChallengeCompletion] and returns the inserted row.
  ///
  /// The returned [ChallengeCompletion] will have its `id` field set.
  Future<ChallengeCompletion> insertRow(
    _is.DatabaseSession session,
    ChallengeCompletion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ChallengeCompletion>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ChallengeCompletion]s in the list and returns the resulting rows.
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
  /// The returned [ChallengeCompletion]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChallengeCompletion>> upsert(
    _is.DatabaseSession session,
    List<ChallengeCompletion> rows, {
    required _is.ColumnSelections<ChallengeCompletionTable> conflictColumns,
    _is.ColumnSelections<ChallengeCompletionTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeCompletionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ChallengeCompletion>(
      rows,
      conflictColumns: conflictColumns(ChallengeCompletion.t),
      updateColumns: updateColumns?.call(ChallengeCompletion.t),
      updateWhere: updateWhere?.call(ChallengeCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ChallengeCompletion] and returns the resulting row.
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
  /// The returned [ChallengeCompletion] will have its `id` field set.
  Future<ChallengeCompletion?> upsertRow(
    _is.DatabaseSession session,
    ChallengeCompletion row, {
    required _is.ColumnSelections<ChallengeCompletionTable> conflictColumns,
    _is.ColumnSelections<ChallengeCompletionTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeCompletionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ChallengeCompletion>(
      row,
      conflictColumns: conflictColumns(ChallengeCompletion.t),
      updateColumns: updateColumns?.call(ChallengeCompletion.t),
      updateWhere: updateWhere?.call(ChallengeCompletion.t),
      transaction: transaction,
    );
  }

  /// Updates all [ChallengeCompletion]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChallengeCompletion>> update(
    _is.DatabaseSession session,
    List<ChallengeCompletion> rows, {
    _is.ColumnSelections<ChallengeCompletionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ChallengeCompletion>(
      rows,
      columns: columns?.call(ChallengeCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ChallengeCompletion]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ChallengeCompletion> updateRow(
    _is.DatabaseSession session,
    ChallengeCompletion row, {
    _is.ColumnSelections<ChallengeCompletionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ChallengeCompletion>(
      row,
      columns: columns?.call(ChallengeCompletion.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ChallengeCompletion] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ChallengeCompletion?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ChallengeCompletionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ChallengeCompletion>(
      id,
      columnValues: columnValues(ChallengeCompletion.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ChallengeCompletion]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChallengeCompletion>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ChallengeCompletionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ChallengeCompletionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeCompletionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCompletionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ChallengeCompletion>(
      columnValues: columnValues(ChallengeCompletion.t.updateTable),
      where: where(ChallengeCompletion.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChallengeCompletion.t),
      orderByList: orderByList?.call(ChallengeCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ChallengeCompletion]s in the list and returns the deleted rows.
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
  Future<List<ChallengeCompletion>> delete(
    _is.DatabaseSession session,
    List<ChallengeCompletion> rows, {
    _is.OrderByBuilder<ChallengeCompletionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCompletionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ChallengeCompletion>(
      rows,
      orderBy: orderBy?.call(ChallengeCompletion.t),
      orderByList: orderByList?.call(ChallengeCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ChallengeCompletion].
  Future<ChallengeCompletion> deleteRow(
    _is.DatabaseSession session,
    ChallengeCompletion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ChallengeCompletion>(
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
  Future<List<ChallengeCompletion>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeCompletionTable> where,
    _is.OrderByBuilder<ChallengeCompletionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCompletionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ChallengeCompletion>(
      where: where(ChallengeCompletion.t),
      orderBy: orderBy?.call(ChallengeCompletion.t),
      orderByList: orderByList?.call(ChallengeCompletion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeCompletionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ChallengeCompletion>(
      where: where?.call(ChallengeCompletion.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ChallengeCompletion] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeCompletionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ChallengeCompletion>(
      where: where(ChallengeCompletion.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
