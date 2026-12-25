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

abstract class CosmeticItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CosmeticItem._({
    this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.type,
    required this.costPoints,
    required this.rarity,
    required this.visualKey,
    bool? isActive,
  }) : isActive = isActive ?? true;

  factory CosmeticItem({
    int? id,
    required String slug,
    required String name,
    required String description,
    required String type,
    required int costPoints,
    required String rarity,
    required String visualKey,
    bool? isActive,
  }) = _CosmeticItemImpl;

  factory CosmeticItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return CosmeticItem(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      type: jsonSerialization['type'] as String,
      costPoints: jsonSerialization['costPoints'] as int,
      rarity: jsonSerialization['rarity'] as String,
      visualKey: jsonSerialization['visualKey'] as String,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  static final t = CosmeticItemTable();

  static const db = CosmeticItemRepository._();

  @override
  int? id;

  String slug;

  String name;

  String description;

  String type;

  int costPoints;

  String rarity;

  String visualKey;

  bool isActive;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CosmeticItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CosmeticItem copyWith({
    int? id,
    String? slug,
    String? name,
    String? description,
    String? type,
    int? costPoints,
    String? rarity,
    String? visualKey,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CosmeticItem',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'type': type,
      'costPoints': costPoints,
      'rarity': rarity,
      'visualKey': visualKey,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CosmeticItem',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'type': type,
      'costPoints': costPoints,
      'rarity': rarity,
      'visualKey': visualKey,
      'isActive': isActive,
    };
  }

  static CosmeticItemInclude include() {
    return CosmeticItemInclude._();
  }

  static CosmeticItemIncludeList includeList({
    _is.WhereExpressionBuilder<CosmeticItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CosmeticItemTable>? orderBy,
    _is.OrderByListBuilder<CosmeticItemTable>? orderByList,
    CosmeticItemInclude? include,
  }) {
    return CosmeticItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CosmeticItem.t),
      orderByList: orderByList?.call(CosmeticItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CosmeticItemImpl extends CosmeticItem {
  _CosmeticItemImpl({
    int? id,
    required String slug,
    required String name,
    required String description,
    required String type,
    required int costPoints,
    required String rarity,
    required String visualKey,
    bool? isActive,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         description: description,
         type: type,
         costPoints: costPoints,
         rarity: rarity,
         visualKey: visualKey,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [CosmeticItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CosmeticItem copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? description,
    String? type,
    int? costPoints,
    String? rarity,
    String? visualKey,
    bool? isActive,
  }) {
    return CosmeticItem(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      type: type ?? this.type,
      costPoints: costPoints ?? this.costPoints,
      rarity: rarity ?? this.rarity,
      visualKey: visualKey ?? this.visualKey,
      isActive: isActive ?? this.isActive,
    );
  }
}

class CosmeticItemUpdateTable extends _is.UpdateTable<CosmeticItemTable> {
  CosmeticItemUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> type(String value) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<int, int> costPoints(int value) => _is.ColumnValue(
    table.costPoints,
    value,
  );

  _is.ColumnValue<String, String> rarity(String value) => _is.ColumnValue(
    table.rarity,
    value,
  );

  _is.ColumnValue<String, String> visualKey(String value) => _is.ColumnValue(
    table.visualKey,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );
}

class CosmeticItemTable extends _is.Table<int?> {
  CosmeticItemTable({super.tableRelation}) : super(tableName: 'cosmetic_item') {
    updateTable = CosmeticItemUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    type = _is.ColumnString(
      'type',
      this,
    );
    costPoints = _is.ColumnInt(
      'costPoints',
      this,
    );
    rarity = _is.ColumnString(
      'rarity',
      this,
    );
    visualKey = _is.ColumnString(
      'visualKey',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
  }

  late final CosmeticItemUpdateTable updateTable;

  late final _is.ColumnString slug;

  late final _is.ColumnString name;

  late final _is.ColumnString description;

  late final _is.ColumnString type;

  late final _is.ColumnInt costPoints;

  late final _is.ColumnString rarity;

  late final _is.ColumnString visualKey;

  late final _is.ColumnBool isActive;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    name,
    description,
    type,
    costPoints,
    rarity,
    visualKey,
    isActive,
  ];
}

class CosmeticItemInclude extends _is.IncludeObject {
  CosmeticItemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CosmeticItem.t;
}

class CosmeticItemIncludeList extends _is.IncludeList {
  CosmeticItemIncludeList._({
    _is.WhereExpressionBuilder<CosmeticItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CosmeticItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CosmeticItem.t;
}

class CosmeticItemRepository {
  const CosmeticItemRepository._();

  /// Returns a list of [CosmeticItem]s matching the given query parameters.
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
  Future<List<CosmeticItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CosmeticItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CosmeticItemTable>? orderBy,
    _is.OrderByListBuilder<CosmeticItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CosmeticItem>(
      where: where?.call(CosmeticItem.t),
      orderBy: orderBy?.call(CosmeticItem.t),
      orderByList: orderByList?.call(CosmeticItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CosmeticItem]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CosmeticItem.t`.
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
  _ida.Stream<List<CosmeticItem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CosmeticItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CosmeticItemTable>? orderBy,
    _is.OrderByListBuilder<CosmeticItemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CosmeticItem>(
      where: where?.call(CosmeticItem.t),
      orderBy: orderBy?.call(CosmeticItem.t),
      orderByList: orderByList?.call(CosmeticItem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CosmeticItem] matching the given query parameters.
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
  Future<CosmeticItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CosmeticItemTable>? where,
    int? offset,
    _is.OrderByBuilder<CosmeticItemTable>? orderBy,
    _is.OrderByListBuilder<CosmeticItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CosmeticItem>(
      where: where?.call(CosmeticItem.t),
      orderBy: orderBy?.call(CosmeticItem.t),
      orderByList: orderByList?.call(CosmeticItem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CosmeticItem] by its [id] or null if no such row exists.
  Future<CosmeticItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CosmeticItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CosmeticItem]s in the list and returns the inserted rows.
  ///
  /// The returned [CosmeticItem]s will have their `id` fields set.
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
  Future<List<CosmeticItem>> insert(
    _is.DatabaseSession session,
    List<CosmeticItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CosmeticItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CosmeticItem] and returns the inserted row.
  ///
  /// The returned [CosmeticItem] will have its `id` field set.
  Future<CosmeticItem> insertRow(
    _is.DatabaseSession session,
    CosmeticItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CosmeticItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CosmeticItem]s in the list and returns the resulting rows.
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
  /// The returned [CosmeticItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CosmeticItem>> upsert(
    _is.DatabaseSession session,
    List<CosmeticItem> rows, {
    required _is.ColumnSelections<CosmeticItemTable> conflictColumns,
    _is.ColumnSelections<CosmeticItemTable>? updateColumns,
    _is.WhereExpressionBuilder<CosmeticItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CosmeticItem>(
      rows,
      conflictColumns: conflictColumns(CosmeticItem.t),
      updateColumns: updateColumns?.call(CosmeticItem.t),
      updateWhere: updateWhere?.call(CosmeticItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CosmeticItem] and returns the resulting row.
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
  /// The returned [CosmeticItem] will have its `id` field set.
  Future<CosmeticItem?> upsertRow(
    _is.DatabaseSession session,
    CosmeticItem row, {
    required _is.ColumnSelections<CosmeticItemTable> conflictColumns,
    _is.ColumnSelections<CosmeticItemTable>? updateColumns,
    _is.WhereExpressionBuilder<CosmeticItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CosmeticItem>(
      row,
      conflictColumns: conflictColumns(CosmeticItem.t),
      updateColumns: updateColumns?.call(CosmeticItem.t),
      updateWhere: updateWhere?.call(CosmeticItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [CosmeticItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CosmeticItem>> update(
    _is.DatabaseSession session,
    List<CosmeticItem> rows, {
    _is.ColumnSelections<CosmeticItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CosmeticItem>(
      rows,
      columns: columns?.call(CosmeticItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CosmeticItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CosmeticItem> updateRow(
    _is.DatabaseSession session,
    CosmeticItem row, {
    _is.ColumnSelections<CosmeticItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CosmeticItem>(
      row,
      columns: columns?.call(CosmeticItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CosmeticItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CosmeticItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CosmeticItemUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CosmeticItem>(
      id,
      columnValues: columnValues(CosmeticItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CosmeticItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CosmeticItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CosmeticItemUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CosmeticItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CosmeticItemTable>? orderBy,
    _is.OrderByListBuilder<CosmeticItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CosmeticItem>(
      columnValues: columnValues(CosmeticItem.t.updateTable),
      where: where(CosmeticItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CosmeticItem.t),
      orderByList: orderByList?.call(CosmeticItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CosmeticItem]s in the list and returns the deleted rows.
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
  Future<List<CosmeticItem>> delete(
    _is.DatabaseSession session,
    List<CosmeticItem> rows, {
    _is.OrderByBuilder<CosmeticItemTable>? orderBy,
    _is.OrderByListBuilder<CosmeticItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CosmeticItem>(
      rows,
      orderBy: orderBy?.call(CosmeticItem.t),
      orderByList: orderByList?.call(CosmeticItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CosmeticItem].
  Future<CosmeticItem> deleteRow(
    _is.DatabaseSession session,
    CosmeticItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CosmeticItem>(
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
  Future<List<CosmeticItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CosmeticItemTable> where,
    _is.OrderByBuilder<CosmeticItemTable>? orderBy,
    _is.OrderByListBuilder<CosmeticItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CosmeticItem>(
      where: where(CosmeticItem.t),
      orderBy: orderBy?.call(CosmeticItem.t),
      orderByList: orderByList?.call(CosmeticItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CosmeticItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CosmeticItem>(
      where: where?.call(CosmeticItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CosmeticItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CosmeticItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CosmeticItem>(
      where: where(CosmeticItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
