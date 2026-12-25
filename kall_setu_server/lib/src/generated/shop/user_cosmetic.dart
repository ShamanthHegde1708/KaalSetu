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

abstract class UserCosmetic
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserCosmetic._({
    this.id,
    required this.userId,
    required this.cosmeticItemId,
    required this.pricePaid,
    DateTime? purchasedAt,
  }) : purchasedAt = purchasedAt ?? DateTime.now();

  factory UserCosmetic({
    int? id,
    required _is.UuidValue userId,
    required int cosmeticItemId,
    required int pricePaid,
    DateTime? purchasedAt,
  }) = _UserCosmeticImpl;

  factory UserCosmetic.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserCosmetic(
      id: jsonSerialization['id'] as int?,
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      cosmeticItemId: jsonSerialization['cosmeticItemId'] as int,
      pricePaid: jsonSerialization['pricePaid'] as int,
      purchasedAt: jsonSerialization['purchasedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['purchasedAt'],
            ),
    );
  }

  static final t = UserCosmeticTable();

  static const db = UserCosmeticRepository._();

  @override
  int? id;

  _is.UuidValue userId;

  int cosmeticItemId;

  int pricePaid;

  DateTime purchasedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserCosmetic]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserCosmetic copyWith({
    int? id,
    _is.UuidValue? userId,
    int? cosmeticItemId,
    int? pricePaid,
    DateTime? purchasedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserCosmetic',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'cosmeticItemId': cosmeticItemId,
      'pricePaid': pricePaid,
      'purchasedAt': purchasedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserCosmetic',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'cosmeticItemId': cosmeticItemId,
      'pricePaid': pricePaid,
      'purchasedAt': purchasedAt.toJson(),
    };
  }

  static UserCosmeticInclude include() {
    return UserCosmeticInclude._();
  }

  static UserCosmeticIncludeList includeList({
    _is.WhereExpressionBuilder<UserCosmeticTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCosmeticTable>? orderBy,
    _is.OrderByListBuilder<UserCosmeticTable>? orderByList,
    UserCosmeticInclude? include,
  }) {
    return UserCosmeticIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserCosmetic.t),
      orderByList: orderByList?.call(UserCosmetic.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserCosmeticImpl extends UserCosmetic {
  _UserCosmeticImpl({
    int? id,
    required _is.UuidValue userId,
    required int cosmeticItemId,
    required int pricePaid,
    DateTime? purchasedAt,
  }) : super._(
         id: id,
         userId: userId,
         cosmeticItemId: cosmeticItemId,
         pricePaid: pricePaid,
         purchasedAt: purchasedAt,
       );

  /// Returns a shallow copy of this [UserCosmetic]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserCosmetic copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId,
    int? cosmeticItemId,
    int? pricePaid,
    DateTime? purchasedAt,
  }) {
    return UserCosmetic(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      cosmeticItemId: cosmeticItemId ?? this.cosmeticItemId,
      pricePaid: pricePaid ?? this.pricePaid,
      purchasedAt: purchasedAt ?? this.purchasedAt,
    );
  }
}

class UserCosmeticUpdateTable extends _is.UpdateTable<UserCosmeticTable> {
  UserCosmeticUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<int, int> cosmeticItemId(int value) => _is.ColumnValue(
    table.cosmeticItemId,
    value,
  );

  _is.ColumnValue<int, int> pricePaid(int value) => _is.ColumnValue(
    table.pricePaid,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> purchasedAt(DateTime value) =>
      _is.ColumnValue(
        table.purchasedAt,
        value,
      );
}

class UserCosmeticTable extends _is.Table<int?> {
  UserCosmeticTable({super.tableRelation}) : super(tableName: 'user_cosmetic') {
    updateTable = UserCosmeticUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    cosmeticItemId = _is.ColumnInt(
      'cosmeticItemId',
      this,
    );
    pricePaid = _is.ColumnInt(
      'pricePaid',
      this,
    );
    purchasedAt = _is.ColumnDateTime(
      'purchasedAt',
      this,
      hasDefault: true,
    );
  }

  late final UserCosmeticUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnInt cosmeticItemId;

  late final _is.ColumnInt pricePaid;

  late final _is.ColumnDateTime purchasedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    cosmeticItemId,
    pricePaid,
    purchasedAt,
  ];
}

class UserCosmeticInclude extends _is.IncludeObject {
  UserCosmeticInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserCosmetic.t;
}

class UserCosmeticIncludeList extends _is.IncludeList {
  UserCosmeticIncludeList._({
    _is.WhereExpressionBuilder<UserCosmeticTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserCosmetic.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserCosmetic.t;
}

class UserCosmeticRepository {
  const UserCosmeticRepository._();

  /// Returns a list of [UserCosmetic]s matching the given query parameters.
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
  Future<List<UserCosmetic>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCosmeticTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCosmeticTable>? orderBy,
    _is.OrderByListBuilder<UserCosmeticTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserCosmetic>(
      where: where?.call(UserCosmetic.t),
      orderBy: orderBy?.call(UserCosmetic.t),
      orderByList: orderByList?.call(UserCosmetic.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserCosmetic]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserCosmetic.t`.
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
  _ida.Stream<List<UserCosmetic>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCosmeticTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCosmeticTable>? orderBy,
    _is.OrderByListBuilder<UserCosmeticTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserCosmetic>(
      where: where?.call(UserCosmetic.t),
      orderBy: orderBy?.call(UserCosmetic.t),
      orderByList: orderByList?.call(UserCosmetic.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserCosmetic] matching the given query parameters.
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
  Future<UserCosmetic?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCosmeticTable>? where,
    int? offset,
    _is.OrderByBuilder<UserCosmeticTable>? orderBy,
    _is.OrderByListBuilder<UserCosmeticTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserCosmetic>(
      where: where?.call(UserCosmetic.t),
      orderBy: orderBy?.call(UserCosmetic.t),
      orderByList: orderByList?.call(UserCosmetic.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserCosmetic] by its [id] or null if no such row exists.
  Future<UserCosmetic?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserCosmetic>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserCosmetic]s in the list and returns the inserted rows.
  ///
  /// The returned [UserCosmetic]s will have their `id` fields set.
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
  Future<List<UserCosmetic>> insert(
    _is.DatabaseSession session,
    List<UserCosmetic> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserCosmetic>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserCosmetic] and returns the inserted row.
  ///
  /// The returned [UserCosmetic] will have its `id` field set.
  Future<UserCosmetic> insertRow(
    _is.DatabaseSession session,
    UserCosmetic row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserCosmetic>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserCosmetic]s in the list and returns the resulting rows.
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
  /// The returned [UserCosmetic]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserCosmetic>> upsert(
    _is.DatabaseSession session,
    List<UserCosmetic> rows, {
    required _is.ColumnSelections<UserCosmeticTable> conflictColumns,
    _is.ColumnSelections<UserCosmeticTable>? updateColumns,
    _is.WhereExpressionBuilder<UserCosmeticTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserCosmetic>(
      rows,
      conflictColumns: conflictColumns(UserCosmetic.t),
      updateColumns: updateColumns?.call(UserCosmetic.t),
      updateWhere: updateWhere?.call(UserCosmetic.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserCosmetic] and returns the resulting row.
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
  /// The returned [UserCosmetic] will have its `id` field set.
  Future<UserCosmetic?> upsertRow(
    _is.DatabaseSession session,
    UserCosmetic row, {
    required _is.ColumnSelections<UserCosmeticTable> conflictColumns,
    _is.ColumnSelections<UserCosmeticTable>? updateColumns,
    _is.WhereExpressionBuilder<UserCosmeticTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserCosmetic>(
      row,
      conflictColumns: conflictColumns(UserCosmetic.t),
      updateColumns: updateColumns?.call(UserCosmetic.t),
      updateWhere: updateWhere?.call(UserCosmetic.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserCosmetic]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserCosmetic>> update(
    _is.DatabaseSession session,
    List<UserCosmetic> rows, {
    _is.ColumnSelections<UserCosmeticTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserCosmetic>(
      rows,
      columns: columns?.call(UserCosmetic.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserCosmetic]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserCosmetic> updateRow(
    _is.DatabaseSession session,
    UserCosmetic row, {
    _is.ColumnSelections<UserCosmeticTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserCosmetic>(
      row,
      columns: columns?.call(UserCosmetic.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserCosmetic] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserCosmetic?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserCosmeticUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserCosmetic>(
      id,
      columnValues: columnValues(UserCosmetic.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserCosmetic]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserCosmetic>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserCosmeticUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserCosmeticTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserCosmeticTable>? orderBy,
    _is.OrderByListBuilder<UserCosmeticTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserCosmetic>(
      columnValues: columnValues(UserCosmetic.t.updateTable),
      where: where(UserCosmetic.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserCosmetic.t),
      orderByList: orderByList?.call(UserCosmetic.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserCosmetic]s in the list and returns the deleted rows.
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
  Future<List<UserCosmetic>> delete(
    _is.DatabaseSession session,
    List<UserCosmetic> rows, {
    _is.OrderByBuilder<UserCosmeticTable>? orderBy,
    _is.OrderByListBuilder<UserCosmeticTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserCosmetic>(
      rows,
      orderBy: orderBy?.call(UserCosmetic.t),
      orderByList: orderByList?.call(UserCosmetic.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserCosmetic].
  Future<UserCosmetic> deleteRow(
    _is.DatabaseSession session,
    UserCosmetic row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserCosmetic>(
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
  Future<List<UserCosmetic>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserCosmeticTable> where,
    _is.OrderByBuilder<UserCosmeticTable>? orderBy,
    _is.OrderByListBuilder<UserCosmeticTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserCosmetic>(
      where: where(UserCosmetic.t),
      orderBy: orderBy?.call(UserCosmetic.t),
      orderByList: orderByList?.call(UserCosmetic.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserCosmeticTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserCosmetic>(
      where: where?.call(UserCosmetic.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserCosmetic] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserCosmeticTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserCosmetic>(
      where: where(UserCosmetic.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
