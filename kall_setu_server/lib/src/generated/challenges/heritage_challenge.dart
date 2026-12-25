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

abstract class HeritageChallenge
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HeritageChallenge._({
    this.id,
    required this.slug,
    required this.heritagePlaceId,
    required this.title,
    required this.description,
    required this.question,
    required this.options,
    this.correctAnswer,
    required this.pointsReward,
    bool? isActive,
  }) : isActive = isActive ?? true;

  factory HeritageChallenge({
    int? id,
    required String slug,
    required int heritagePlaceId,
    required String title,
    required String description,
    required String question,
    required List<String> options,
    String? correctAnswer,
    required int pointsReward,
    bool? isActive,
  }) = _HeritageChallengeImpl;

  factory HeritageChallenge.fromJson(Map<String, dynamic> jsonSerialization) {
    return HeritageChallenge(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      heritagePlaceId: jsonSerialization['heritagePlaceId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      question: jsonSerialization['question'] as String,
      options: _izj41rkc.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
      correctAnswer: jsonSerialization['correctAnswer'] as String?,
      pointsReward: jsonSerialization['pointsReward'] as int,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  static final t = HeritageChallengeTable();

  static const db = HeritageChallengeRepository._();

  @override
  int? id;

  String slug;

  int heritagePlaceId;

  String title;

  String description;

  String question;

  List<String> options;

  String? correctAnswer;

  int pointsReward;

  bool isActive;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HeritageChallenge]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HeritageChallenge copyWith({
    int? id,
    String? slug,
    int? heritagePlaceId,
    String? title,
    String? description,
    String? question,
    List<String>? options,
    String? correctAnswer,
    int? pointsReward,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageChallenge',
      if (id != null) 'id': id,
      'slug': slug,
      'heritagePlaceId': heritagePlaceId,
      'title': title,
      'description': description,
      'question': question,
      'options': options.toJson(),
      if (correctAnswer != null) 'correctAnswer': correctAnswer,
      'pointsReward': pointsReward,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageChallenge',
      if (id != null) 'id': id,
      'slug': slug,
      'heritagePlaceId': heritagePlaceId,
      'title': title,
      'description': description,
      'question': question,
      'options': options.toJson(),
      'pointsReward': pointsReward,
      'isActive': isActive,
    };
  }

  static HeritageChallengeInclude include() {
    return HeritageChallengeInclude._();
  }

  static HeritageChallengeIncludeList includeList({
    _is.WhereExpressionBuilder<HeritageChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageChallengeTable>? orderBy,
    _is.OrderByListBuilder<HeritageChallengeTable>? orderByList,
    HeritageChallengeInclude? include,
  }) {
    return HeritageChallengeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HeritageChallenge.t),
      orderByList: orderByList?.call(HeritageChallenge.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HeritageChallengeImpl extends HeritageChallenge {
  _HeritageChallengeImpl({
    int? id,
    required String slug,
    required int heritagePlaceId,
    required String title,
    required String description,
    required String question,
    required List<String> options,
    String? correctAnswer,
    required int pointsReward,
    bool? isActive,
  }) : super._(
         id: id,
         slug: slug,
         heritagePlaceId: heritagePlaceId,
         title: title,
         description: description,
         question: question,
         options: options,
         correctAnswer: correctAnswer,
         pointsReward: pointsReward,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [HeritageChallenge]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HeritageChallenge copyWith({
    Object? id = _Undefined,
    String? slug,
    int? heritagePlaceId,
    String? title,
    String? description,
    String? question,
    List<String>? options,
    Object? correctAnswer = _Undefined,
    int? pointsReward,
    bool? isActive,
  }) {
    return HeritageChallenge(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      heritagePlaceId: heritagePlaceId ?? this.heritagePlaceId,
      title: title ?? this.title,
      description: description ?? this.description,
      question: question ?? this.question,
      options: options ?? this.options.map((e0) => e0).toList(),
      correctAnswer: correctAnswer is String?
          ? correctAnswer
          : this.correctAnswer,
      pointsReward: pointsReward ?? this.pointsReward,
      isActive: isActive ?? this.isActive,
    );
  }
}

class HeritageChallengeUpdateTable
    extends _is.UpdateTable<HeritageChallengeTable> {
  HeritageChallengeUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<int, int> heritagePlaceId(int value) => _is.ColumnValue(
    table.heritagePlaceId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> question(String value) => _is.ColumnValue(
    table.question,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> options(List<String> value) =>
      _is.ColumnValue(
        table.options,
        value,
      );

  _is.ColumnValue<String, String> correctAnswer(String? value) =>
      _is.ColumnValue(
        table.correctAnswer,
        value,
      );

  _is.ColumnValue<int, int> pointsReward(int value) => _is.ColumnValue(
    table.pointsReward,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );
}

class HeritageChallengeTable extends _is.Table<int?> {
  HeritageChallengeTable({super.tableRelation})
    : super(tableName: 'heritage_challenge') {
    updateTable = HeritageChallengeUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
    heritagePlaceId = _is.ColumnInt(
      'heritagePlaceId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    question = _is.ColumnString(
      'question',
      this,
    );
    options = _is.ColumnSerializable<List<String>>(
      'options',
      this,
    );
    correctAnswer = _is.ColumnString(
      'correctAnswer',
      this,
    );
    pointsReward = _is.ColumnInt(
      'pointsReward',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
  }

  late final HeritageChallengeUpdateTable updateTable;

  late final _is.ColumnString slug;

  late final _is.ColumnInt heritagePlaceId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString question;

  late final _is.ColumnSerializable<List<String>> options;

  late final _is.ColumnString correctAnswer;

  late final _is.ColumnInt pointsReward;

  late final _is.ColumnBool isActive;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    heritagePlaceId,
    title,
    description,
    question,
    options,
    correctAnswer,
    pointsReward,
    isActive,
  ];
}

class HeritageChallengeInclude extends _is.IncludeObject {
  HeritageChallengeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HeritageChallenge.t;
}

class HeritageChallengeIncludeList extends _is.IncludeList {
  HeritageChallengeIncludeList._({
    _is.WhereExpressionBuilder<HeritageChallengeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HeritageChallenge.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HeritageChallenge.t;
}

class HeritageChallengeRepository {
  const HeritageChallengeRepository._();

  /// Returns a list of [HeritageChallenge]s matching the given query parameters.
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
  Future<List<HeritageChallenge>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageChallengeTable>? orderBy,
    _is.OrderByListBuilder<HeritageChallengeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HeritageChallenge>(
      where: where?.call(HeritageChallenge.t),
      orderBy: orderBy?.call(HeritageChallenge.t),
      orderByList: orderByList?.call(HeritageChallenge.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HeritageChallenge]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HeritageChallenge.t`.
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
  _ida.Stream<List<HeritageChallenge>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageChallengeTable>? orderBy,
    _is.OrderByListBuilder<HeritageChallengeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HeritageChallenge>(
      where: where?.call(HeritageChallenge.t),
      orderBy: orderBy?.call(HeritageChallenge.t),
      orderByList: orderByList?.call(HeritageChallenge.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HeritageChallenge] matching the given query parameters.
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
  Future<HeritageChallenge?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageChallengeTable>? where,
    int? offset,
    _is.OrderByBuilder<HeritageChallengeTable>? orderBy,
    _is.OrderByListBuilder<HeritageChallengeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HeritageChallenge>(
      where: where?.call(HeritageChallenge.t),
      orderBy: orderBy?.call(HeritageChallenge.t),
      orderByList: orderByList?.call(HeritageChallenge.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HeritageChallenge] by its [id] or null if no such row exists.
  Future<HeritageChallenge?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HeritageChallenge>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HeritageChallenge]s in the list and returns the inserted rows.
  ///
  /// The returned [HeritageChallenge]s will have their `id` fields set.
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
  Future<List<HeritageChallenge>> insert(
    _is.DatabaseSession session,
    List<HeritageChallenge> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HeritageChallenge>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HeritageChallenge] and returns the inserted row.
  ///
  /// The returned [HeritageChallenge] will have its `id` field set.
  Future<HeritageChallenge> insertRow(
    _is.DatabaseSession session,
    HeritageChallenge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HeritageChallenge>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HeritageChallenge]s in the list and returns the resulting rows.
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
  /// The returned [HeritageChallenge]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageChallenge>> upsert(
    _is.DatabaseSession session,
    List<HeritageChallenge> rows, {
    required _is.ColumnSelections<HeritageChallengeTable> conflictColumns,
    _is.ColumnSelections<HeritageChallengeTable>? updateColumns,
    _is.WhereExpressionBuilder<HeritageChallengeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HeritageChallenge>(
      rows,
      conflictColumns: conflictColumns(HeritageChallenge.t),
      updateColumns: updateColumns?.call(HeritageChallenge.t),
      updateWhere: updateWhere?.call(HeritageChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HeritageChallenge] and returns the resulting row.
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
  /// The returned [HeritageChallenge] will have its `id` field set.
  Future<HeritageChallenge?> upsertRow(
    _is.DatabaseSession session,
    HeritageChallenge row, {
    required _is.ColumnSelections<HeritageChallengeTable> conflictColumns,
    _is.ColumnSelections<HeritageChallengeTable>? updateColumns,
    _is.WhereExpressionBuilder<HeritageChallengeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HeritageChallenge>(
      row,
      conflictColumns: conflictColumns(HeritageChallenge.t),
      updateColumns: updateColumns?.call(HeritageChallenge.t),
      updateWhere: updateWhere?.call(HeritageChallenge.t),
      transaction: transaction,
    );
  }

  /// Updates all [HeritageChallenge]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageChallenge>> update(
    _is.DatabaseSession session,
    List<HeritageChallenge> rows, {
    _is.ColumnSelections<HeritageChallengeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HeritageChallenge>(
      rows,
      columns: columns?.call(HeritageChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HeritageChallenge]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HeritageChallenge> updateRow(
    _is.DatabaseSession session,
    HeritageChallenge row, {
    _is.ColumnSelections<HeritageChallengeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HeritageChallenge>(
      row,
      columns: columns?.call(HeritageChallenge.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HeritageChallenge] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HeritageChallenge?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HeritageChallengeUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HeritageChallenge>(
      id,
      columnValues: columnValues(HeritageChallenge.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HeritageChallenge]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageChallenge>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HeritageChallengeUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<HeritageChallengeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageChallengeTable>? orderBy,
    _is.OrderByListBuilder<HeritageChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HeritageChallenge>(
      columnValues: columnValues(HeritageChallenge.t.updateTable),
      where: where(HeritageChallenge.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HeritageChallenge.t),
      orderByList: orderByList?.call(HeritageChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HeritageChallenge]s in the list and returns the deleted rows.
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
  Future<List<HeritageChallenge>> delete(
    _is.DatabaseSession session,
    List<HeritageChallenge> rows, {
    _is.OrderByBuilder<HeritageChallengeTable>? orderBy,
    _is.OrderByListBuilder<HeritageChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HeritageChallenge>(
      rows,
      orderBy: orderBy?.call(HeritageChallenge.t),
      orderByList: orderByList?.call(HeritageChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HeritageChallenge].
  Future<HeritageChallenge> deleteRow(
    _is.DatabaseSession session,
    HeritageChallenge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HeritageChallenge>(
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
  Future<List<HeritageChallenge>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HeritageChallengeTable> where,
    _is.OrderByBuilder<HeritageChallengeTable>? orderBy,
    _is.OrderByListBuilder<HeritageChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HeritageChallenge>(
      where: where(HeritageChallenge.t),
      orderBy: orderBy?.call(HeritageChallenge.t),
      orderByList: orderByList?.call(HeritageChallenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageChallengeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HeritageChallenge>(
      where: where?.call(HeritageChallenge.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HeritageChallenge] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HeritageChallengeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HeritageChallenge>(
      where: where(HeritageChallenge.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
