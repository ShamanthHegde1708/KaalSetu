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

abstract class UserCollection
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserCollection._({
    this.id,
    required this.userId,
    required this.artifactId,
    required this.heritagePlaceId,
    DateTime? collectedAt,
  }) : collectedAt = collectedAt ?? DateTime.now();

  factory UserCollection({
    int? id,
    required _is.UuidValue userId,
    required int artifactId,
    required int heritagePlaceId,
    DateTime? collectedAt,
  }) = _UserCollectionImpl;

  factory UserCollection.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserCollection(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      artifactId: jsonSerialization['artifactId'] as int,
      heritagePlaceId: jsonSerialization['heritagePlaceId'] as int,
      collectedAt: jsonSerialization['collectedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['collectedAt'],
            ),
    );
  }

  static final t = UserCollectionTable();

  static const db = UserCollectionRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  int artifactId;

  int heritagePlaceId;

  DateTime collectedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserCollection]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserCollection copyWith({
    int? id,
    _is.UuidValue? userId,
    int? artifactId,
    int? heritagePlaceId,
    DateTime? collectedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserCollection',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'artifactId': artifactId,
      'heritagePlaceId': heritagePlaceId,
      'collectedAt': collectedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserCollection',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'artifactId': artifactId,
      'heritagePlaceId': heritagePlaceId,
      'collectedAt': collectedAt.toJson(),
    };
  }

  static UserCollectionInclude include() {
    return UserCollectionInclude._();
  }

  static UserCollectionIncludeList includeList({
    _is.WhereExpressionBuilder<UserCollectionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCollectionTable>? orderBy,
    _is.OrderByListBuilder<UserCollectionTable>? orderByList,
    UserCollectionInclude? include,
  }) {
    return UserCollectionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserCollection.t),
      orderByList: orderByList?.call(UserCollection.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserCollectionImpl extends UserCollection {
  _UserCollectionImpl({
    int? id,
    required _is.UuidValue userId,
    required int artifactId,
    required int heritagePlaceId,
    DateTime? collectedAt,
  }) : super._(
         id: id,
         userId: userId,
         artifactId: artifactId,
         heritagePlaceId: heritagePlaceId,
         collectedAt: collectedAt,
       );

  /// Returns a shallow copy of this [UserCollection]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserCollection copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    int? artifactId,
    int? heritagePlaceId,
    DateTime? collectedAt,
  }) {
    return UserCollection(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      artifactId: artifactId ?? this.artifactId,
      heritagePlaceId: heritagePlaceId ?? this.heritagePlaceId,
      collectedAt: collectedAt ?? this.collectedAt,
    );
  }
}

class UserCollectionUpdateTable extends _is.UpdateTable<UserCollectionTable> {
  UserCollectionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<int, int> artifactId(int value) => _is.ColumnValue(
    table.artifactId,
    value,
  );

  _is.ColumnValue<int, int> heritagePlaceId(int value) => _is.ColumnValue(
    table.heritagePlaceId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> collectedAt(DateTime value) =>
      _is.ColumnValue(
        table.collectedAt,
        value,
      );
}

class UserCollectionTable extends _is.Table<int?> {
  UserCollectionTable({super.tableRelation})
    : super(tableName: 'user_collection') {
    updateTable = UserCollectionUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    artifactId = _is.ColumnInt(
      'artifactId',
      this,
    );
    heritagePlaceId = _is.ColumnInt(
      'heritagePlaceId',
      this,
    );
    collectedAt = _is.ColumnDateTime(
      'collectedAt',
      this,
      hasDefault: true,
    );
  }

  late final UserCollectionUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnInt artifactId;

  late final _is.ColumnInt heritagePlaceId;

  late final _is.ColumnDateTime collectedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    artifactId,
    heritagePlaceId,
    collectedAt,
  ];
}

class UserCollectionInclude extends _is.IncludeObject {
  UserCollectionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserCollection.t;
}

class UserCollectionIncludeList extends _is.IncludeList {
  UserCollectionIncludeList._({
    _is.WhereExpressionBuilder<UserCollectionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserCollection.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserCollection.t;
}

class UserCollectionRepository {
  const UserCollectionRepository._();

  /// Returns a list of [UserCollection]s matching the given query parameters.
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
  Future<List<UserCollection>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCollectionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCollectionTable>? orderBy,
    _is.OrderByListBuilder<UserCollectionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserCollection>(
      where: where?.call(UserCollection.t),
      orderBy: orderBy?.call(UserCollection.t),
      orderByList: orderByList?.call(UserCollection.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserCollection]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserCollection.t`.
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
  _ida.Stream<List<UserCollection>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCollectionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCollectionTable>? orderBy,
    _is.OrderByListBuilder<UserCollectionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserCollection>(
      where: where?.call(UserCollection.t),
      orderBy: orderBy?.call(UserCollection.t),
      orderByList: orderByList?.call(UserCollection.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserCollection] matching the given query parameters.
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
  Future<UserCollection?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCollectionTable>? where,
    int? offset,
    _is.OrderByBuilder<UserCollectionTable>? orderBy,
    _is.OrderByListBuilder<UserCollectionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserCollection>(
      where: where?.call(UserCollection.t),
      orderBy: orderBy?.call(UserCollection.t),
      orderByList: orderByList?.call(UserCollection.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserCollection] by its [id] or null if no such row exists.
  Future<UserCollection?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserCollection>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserCollection]s in the list and returns the inserted rows.
  ///
  /// The returned [UserCollection]s will have their `id` fields set.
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
  Future<List<UserCollection>> insert(
    _is.DatabaseSession session,
    List<UserCollection> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserCollection>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserCollection] and returns the inserted row.
  ///
  /// The returned [UserCollection] will have its `id` field set.
  Future<UserCollection> insertRow(
    _is.DatabaseSession session,
    UserCollection row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserCollection>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserCollection]s in the list and returns the resulting rows.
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
  /// The returned [UserCollection]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserCollection>> upsert(
    _is.DatabaseSession session,
    List<UserCollection> rows, {
    required _is.ColumnSelections<UserCollectionTable> conflictColumns,
    _is.ColumnSelections<UserCollectionTable>? updateColumns,
    _is.WhereExpressionBuilder<UserCollectionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserCollection>(
      rows,
      conflictColumns: conflictColumns(UserCollection.t),
      updateColumns: updateColumns?.call(UserCollection.t),
      updateWhere: updateWhere?.call(UserCollection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserCollection] and returns the resulting row.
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
  /// The returned [UserCollection] will have its `id` field set.
  Future<UserCollection?> upsertRow(
    _is.DatabaseSession session,
    UserCollection row, {
    required _is.ColumnSelections<UserCollectionTable> conflictColumns,
    _is.ColumnSelections<UserCollectionTable>? updateColumns,
    _is.WhereExpressionBuilder<UserCollectionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserCollection>(
      row,
      conflictColumns: conflictColumns(UserCollection.t),
      updateColumns: updateColumns?.call(UserCollection.t),
      updateWhere: updateWhere?.call(UserCollection.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserCollection]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserCollection>> update(
    _is.DatabaseSession session,
    List<UserCollection> rows, {
    _is.ColumnSelections<UserCollectionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserCollection>(
      rows,
      columns: columns?.call(UserCollection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserCollection]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserCollection> updateRow(
    _is.DatabaseSession session,
    UserCollection row, {
    _is.ColumnSelections<UserCollectionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserCollection>(
      row,
      columns: columns?.call(UserCollection.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserCollection] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserCollection?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserCollectionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserCollection>(
      id,
      columnValues: columnValues(UserCollection.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserCollection]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserCollection>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserCollectionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserCollectionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCollectionTable>? orderBy,
    _is.OrderByListBuilder<UserCollectionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserCollection>(
      columnValues: columnValues(UserCollection.t.updateTable),
      where: where(UserCollection.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserCollection.t),
      orderByList: orderByList?.call(UserCollection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserCollection]s in the list and returns the deleted rows.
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
  Future<List<UserCollection>> delete(
    _is.DatabaseSession session,
    List<UserCollection> rows, {
    _is.OrderByBuilder<UserCollectionTable>? orderBy,
    _is.OrderByListBuilder<UserCollectionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserCollection>(
      rows,
      orderBy: orderBy?.call(UserCollection.t),
      orderByList: orderByList?.call(UserCollection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserCollection].
  Future<UserCollection> deleteRow(
    _is.DatabaseSession session,
    UserCollection row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserCollection>(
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
  Future<List<UserCollection>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserCollectionTable> where,
    _is.OrderByBuilder<UserCollectionTable>? orderBy,
    _is.OrderByListBuilder<UserCollectionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserCollection>(
      where: where(UserCollection.t),
      orderBy: orderBy?.call(UserCollection.t),
      orderByList: orderByList?.call(UserCollection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCollectionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserCollection>(
      where: where?.call(UserCollection.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserCollection] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserCollectionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserCollection>(
      where: where(UserCollection.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
