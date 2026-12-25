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

abstract class HeritagePlace
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HeritagePlace._({
    this.id,
    required this.slug,
    required this.title,
    required this.description,
    required this.historicalStory,
    required this.latitude,
    required this.longitude,
    required this.discoveryRadiusMeters,
    this.imageUrl,
    this.historicalImageUrl,
    this.historicalImageCaption,
    this.historicalImageSource,
    required this.category,
    required this.region,
    this.era,
    required this.sourceTitle,
    required this.sourceUrl,
    bool? isPublished,
    bool? isCommunitySubmitted,
    this.submittedByUserId,
    DateTime? createdAt,
  }) : isPublished = isPublished ?? true,
       isCommunitySubmitted = isCommunitySubmitted ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory HeritagePlace({
    int? id,
    required String slug,
    required String title,
    required String description,
    required String historicalStory,
    required double latitude,
    required double longitude,
    required double discoveryRadiusMeters,
    String? imageUrl,
    String? historicalImageUrl,
    String? historicalImageCaption,
    String? historicalImageSource,
    required String category,
    required String region,
    String? era,
    required String sourceTitle,
    required String sourceUrl,
    bool? isPublished,
    bool? isCommunitySubmitted,
    _is.UuidValue? submittedByUserId,
    DateTime? createdAt,
  }) = _HeritagePlaceImpl;

  factory HeritagePlace.fromJson(Map<String, dynamic> jsonSerialization) {
    return HeritagePlace(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      historicalStory: jsonSerialization['historicalStory'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      discoveryRadiusMeters: (jsonSerialization['discoveryRadiusMeters'] as num)
          .toDouble(),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      historicalImageUrl: jsonSerialization['historicalImageUrl'] as String?,
      historicalImageCaption:
          jsonSerialization['historicalImageCaption'] as String?,
      historicalImageSource:
          jsonSerialization['historicalImageSource'] as String?,
      category: jsonSerialization['category'] as String,
      region: jsonSerialization['region'] as String,
      era: jsonSerialization['era'] as String?,
      sourceTitle: jsonSerialization['sourceTitle'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      isPublished: jsonSerialization['isPublished'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPublished']),
      isCommunitySubmitted: jsonSerialization['isCommunitySubmitted'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isCommunitySubmitted'],
            ),
      submittedByUserId: jsonSerialization['submittedByUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['submittedByUserId'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = HeritagePlaceTable();

  static const db = HeritagePlaceRepository._();

  @override
  int? id;

  String slug;

  String title;

  String description;

  String historicalStory;

  double latitude;

  double longitude;

  double discoveryRadiusMeters;

  String? imageUrl;

  String? historicalImageUrl;

  String? historicalImageCaption;

  String? historicalImageSource;

  String category;

  String region;

  String? era;

  String sourceTitle;

  String sourceUrl;

  bool isPublished;

  bool isCommunitySubmitted;

  _is.UuidValue? submittedByUserId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HeritagePlace]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HeritagePlace copyWith({
    int? id,
    String? slug,
    String? title,
    String? description,
    String? historicalStory,
    double? latitude,
    double? longitude,
    double? discoveryRadiusMeters,
    String? imageUrl,
    String? historicalImageUrl,
    String? historicalImageCaption,
    String? historicalImageSource,
    String? category,
    String? region,
    String? era,
    String? sourceTitle,
    String? sourceUrl,
    bool? isPublished,
    bool? isCommunitySubmitted,
    _is.UuidValue? submittedByUserId = const _is.$UndefinedUuidValue(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritagePlace',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'description': description,
      'historicalStory': historicalStory,
      'latitude': latitude,
      'longitude': longitude,
      'discoveryRadiusMeters': discoveryRadiusMeters,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (historicalImageUrl != null) 'historicalImageUrl': historicalImageUrl,
      if (historicalImageCaption != null)
        'historicalImageCaption': historicalImageCaption,
      if (historicalImageSource != null)
        'historicalImageSource': historicalImageSource,
      'category': category,
      'region': region,
      if (era != null) 'era': era,
      'sourceTitle': sourceTitle,
      'sourceUrl': sourceUrl,
      'isPublished': isPublished,
      'isCommunitySubmitted': isCommunitySubmitted,
      if (submittedByUserId != null)
        'submittedByUserId': submittedByUserId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritagePlace',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'description': description,
      'historicalStory': historicalStory,
      'latitude': latitude,
      'longitude': longitude,
      'discoveryRadiusMeters': discoveryRadiusMeters,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (historicalImageUrl != null) 'historicalImageUrl': historicalImageUrl,
      if (historicalImageCaption != null)
        'historicalImageCaption': historicalImageCaption,
      if (historicalImageSource != null)
        'historicalImageSource': historicalImageSource,
      'category': category,
      'region': region,
      if (era != null) 'era': era,
      'sourceTitle': sourceTitle,
      'sourceUrl': sourceUrl,
      'isPublished': isPublished,
      'isCommunitySubmitted': isCommunitySubmitted,
      if (submittedByUserId != null)
        'submittedByUserId': submittedByUserId?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static HeritagePlaceInclude include() {
    return HeritagePlaceInclude._();
  }

  static HeritagePlaceIncludeList includeList({
    _is.WhereExpressionBuilder<HeritagePlaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritagePlaceTable>? orderBy,
    _is.OrderByListBuilder<HeritagePlaceTable>? orderByList,
    HeritagePlaceInclude? include,
  }) {
    return HeritagePlaceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HeritagePlace.t),
      orderByList: orderByList?.call(HeritagePlace.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HeritagePlaceImpl extends HeritagePlace {
  _HeritagePlaceImpl({
    int? id,
    required String slug,
    required String title,
    required String description,
    required String historicalStory,
    required double latitude,
    required double longitude,
    required double discoveryRadiusMeters,
    String? imageUrl,
    String? historicalImageUrl,
    String? historicalImageCaption,
    String? historicalImageSource,
    required String category,
    required String region,
    String? era,
    required String sourceTitle,
    required String sourceUrl,
    bool? isPublished,
    bool? isCommunitySubmitted,
    _is.UuidValue? submittedByUserId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         slug: slug,
         title: title,
         description: description,
         historicalStory: historicalStory,
         latitude: latitude,
         longitude: longitude,
         discoveryRadiusMeters: discoveryRadiusMeters,
         imageUrl: imageUrl,
         historicalImageUrl: historicalImageUrl,
         historicalImageCaption: historicalImageCaption,
         historicalImageSource: historicalImageSource,
         category: category,
         region: region,
         era: era,
         sourceTitle: sourceTitle,
         sourceUrl: sourceUrl,
         isPublished: isPublished,
         isCommunitySubmitted: isCommunitySubmitted,
         submittedByUserId: submittedByUserId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HeritagePlace]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HeritagePlace copyWith({
    Object? id = _Undefined,
    String? slug,
    String? title,
    String? description,
    String? historicalStory,
    double? latitude,
    double? longitude,
    double? discoveryRadiusMeters,
    Object? imageUrl = _Undefined,
    Object? historicalImageUrl = _Undefined,
    Object? historicalImageCaption = _Undefined,
    Object? historicalImageSource = _Undefined,
    String? category,
    String? region,
    Object? era = _Undefined,
    String? sourceTitle,
    String? sourceUrl,
    bool? isPublished,
    bool? isCommunitySubmitted,
    _is.UuidValue? submittedByUserId = const _is.$UndefinedUuidValue(),
    DateTime? createdAt,
  }) {
    return HeritagePlace(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      title: title ?? this.title,
      description: description ?? this.description,
      historicalStory: historicalStory ?? this.historicalStory,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      discoveryRadiusMeters:
          discoveryRadiusMeters ?? this.discoveryRadiusMeters,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      historicalImageUrl: historicalImageUrl is String?
          ? historicalImageUrl
          : this.historicalImageUrl,
      historicalImageCaption: historicalImageCaption is String?
          ? historicalImageCaption
          : this.historicalImageCaption,
      historicalImageSource: historicalImageSource is String?
          ? historicalImageSource
          : this.historicalImageSource,
      category: category ?? this.category,
      region: region ?? this.region,
      era: era is String? ? era : this.era,
      sourceTitle: sourceTitle ?? this.sourceTitle,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      isPublished: isPublished ?? this.isPublished,
      isCommunitySubmitted: isCommunitySubmitted ?? this.isCommunitySubmitted,
      submittedByUserId: submittedByUserId is _is.UndefinedSentinel
          ? this.submittedByUserId
          : submittedByUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class HeritagePlaceUpdateTable extends _is.UpdateTable<HeritagePlaceTable> {
  HeritagePlaceUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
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

  _is.ColumnValue<String, String> historicalStory(String value) =>
      _is.ColumnValue(
        table.historicalStory,
        value,
      );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<double, double> discoveryRadiusMeters(double value) =>
      _is.ColumnValue(
        table.discoveryRadiusMeters,
        value,
      );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<String, String> historicalImageUrl(String? value) =>
      _is.ColumnValue(
        table.historicalImageUrl,
        value,
      );

  _is.ColumnValue<String, String> historicalImageCaption(String? value) =>
      _is.ColumnValue(
        table.historicalImageCaption,
        value,
      );

  _is.ColumnValue<String, String> historicalImageSource(String? value) =>
      _is.ColumnValue(
        table.historicalImageSource,
        value,
      );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> region(String value) => _is.ColumnValue(
    table.region,
    value,
  );

  _is.ColumnValue<String, String> era(String? value) => _is.ColumnValue(
    table.era,
    value,
  );

  _is.ColumnValue<String, String> sourceTitle(String value) => _is.ColumnValue(
    table.sourceTitle,
    value,
  );

  _is.ColumnValue<String, String> sourceUrl(String value) => _is.ColumnValue(
    table.sourceUrl,
    value,
  );

  _is.ColumnValue<bool, bool> isPublished(bool value) => _is.ColumnValue(
    table.isPublished,
    value,
  );

  _is.ColumnValue<bool, bool> isCommunitySubmitted(bool value) =>
      _is.ColumnValue(
        table.isCommunitySubmitted,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> submittedByUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.submittedByUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class HeritagePlaceTable extends _is.Table<int?> {
  HeritagePlaceTable({super.tableRelation})
    : super(tableName: 'heritage_place') {
    updateTable = HeritagePlaceUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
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
    historicalStory = _is.ColumnString(
      'historicalStory',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    discoveryRadiusMeters = _is.ColumnDouble(
      'discoveryRadiusMeters',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    historicalImageUrl = _is.ColumnString(
      'historicalImageUrl',
      this,
    );
    historicalImageCaption = _is.ColumnString(
      'historicalImageCaption',
      this,
    );
    historicalImageSource = _is.ColumnString(
      'historicalImageSource',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    region = _is.ColumnString(
      'region',
      this,
    );
    era = _is.ColumnString(
      'era',
      this,
    );
    sourceTitle = _is.ColumnString(
      'sourceTitle',
      this,
    );
    sourceUrl = _is.ColumnString(
      'sourceUrl',
      this,
    );
    isPublished = _is.ColumnBool(
      'isPublished',
      this,
      hasDefault: true,
    );
    isCommunitySubmitted = _is.ColumnBool(
      'isCommunitySubmitted',
      this,
      hasDefault: true,
    );
    submittedByUserId = _is.ColumnUuid(
      'submittedByUserId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final HeritagePlaceUpdateTable updateTable;

  late final _is.ColumnString slug;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString historicalStory;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDouble discoveryRadiusMeters;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnString historicalImageUrl;

  late final _is.ColumnString historicalImageCaption;

  late final _is.ColumnString historicalImageSource;

  late final _is.ColumnString category;

  late final _is.ColumnString region;

  late final _is.ColumnString era;

  late final _is.ColumnString sourceTitle;

  late final _is.ColumnString sourceUrl;

  late final _is.ColumnBool isPublished;

  late final _is.ColumnBool isCommunitySubmitted;

  late final _is.ColumnUuid submittedByUserId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    title,
    description,
    historicalStory,
    latitude,
    longitude,
    discoveryRadiusMeters,
    imageUrl,
    historicalImageUrl,
    historicalImageCaption,
    historicalImageSource,
    category,
    region,
    era,
    sourceTitle,
    sourceUrl,
    isPublished,
    isCommunitySubmitted,
    submittedByUserId,
    createdAt,
  ];
}

class HeritagePlaceInclude extends _is.IncludeObject {
  HeritagePlaceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HeritagePlace.t;
}

class HeritagePlaceIncludeList extends _is.IncludeList {
  HeritagePlaceIncludeList._({
    _is.WhereExpressionBuilder<HeritagePlaceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HeritagePlace.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HeritagePlace.t;
}

class HeritagePlaceRepository {
  const HeritagePlaceRepository._();

  /// Returns a list of [HeritagePlace]s matching the given query parameters.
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
  Future<List<HeritagePlace>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritagePlaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritagePlaceTable>? orderBy,
    _is.OrderByListBuilder<HeritagePlaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HeritagePlace>(
      where: where?.call(HeritagePlace.t),
      orderBy: orderBy?.call(HeritagePlace.t),
      orderByList: orderByList?.call(HeritagePlace.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HeritagePlace]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HeritagePlace.t`.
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
  _ida.Stream<List<HeritagePlace>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritagePlaceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritagePlaceTable>? orderBy,
    _is.OrderByListBuilder<HeritagePlaceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HeritagePlace>(
      where: where?.call(HeritagePlace.t),
      orderBy: orderBy?.call(HeritagePlace.t),
      orderByList: orderByList?.call(HeritagePlace.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HeritagePlace] matching the given query parameters.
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
  Future<HeritagePlace?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritagePlaceTable>? where,
    int? offset,
    _is.OrderByBuilder<HeritagePlaceTable>? orderBy,
    _is.OrderByListBuilder<HeritagePlaceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HeritagePlace>(
      where: where?.call(HeritagePlace.t),
      orderBy: orderBy?.call(HeritagePlace.t),
      orderByList: orderByList?.call(HeritagePlace.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HeritagePlace] by its [id] or null if no such row exists.
  Future<HeritagePlace?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HeritagePlace>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HeritagePlace]s in the list and returns the inserted rows.
  ///
  /// The returned [HeritagePlace]s will have their `id` fields set.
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
  Future<List<HeritagePlace>> insert(
    _is.DatabaseSession session,
    List<HeritagePlace> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HeritagePlace>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HeritagePlace] and returns the inserted row.
  ///
  /// The returned [HeritagePlace] will have its `id` field set.
  Future<HeritagePlace> insertRow(
    _is.DatabaseSession session,
    HeritagePlace row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HeritagePlace>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HeritagePlace]s in the list and returns the resulting rows.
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
  /// The returned [HeritagePlace]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritagePlace>> upsert(
    _is.DatabaseSession session,
    List<HeritagePlace> rows, {
    required _is.ColumnSelections<HeritagePlaceTable> conflictColumns,
    _is.ColumnSelections<HeritagePlaceTable>? updateColumns,
    _is.WhereExpressionBuilder<HeritagePlaceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HeritagePlace>(
      rows,
      conflictColumns: conflictColumns(HeritagePlace.t),
      updateColumns: updateColumns?.call(HeritagePlace.t),
      updateWhere: updateWhere?.call(HeritagePlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HeritagePlace] and returns the resulting row.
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
  /// The returned [HeritagePlace] will have its `id` field set.
  Future<HeritagePlace?> upsertRow(
    _is.DatabaseSession session,
    HeritagePlace row, {
    required _is.ColumnSelections<HeritagePlaceTable> conflictColumns,
    _is.ColumnSelections<HeritagePlaceTable>? updateColumns,
    _is.WhereExpressionBuilder<HeritagePlaceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HeritagePlace>(
      row,
      conflictColumns: conflictColumns(HeritagePlace.t),
      updateColumns: updateColumns?.call(HeritagePlace.t),
      updateWhere: updateWhere?.call(HeritagePlace.t),
      transaction: transaction,
    );
  }

  /// Updates all [HeritagePlace]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritagePlace>> update(
    _is.DatabaseSession session,
    List<HeritagePlace> rows, {
    _is.ColumnSelections<HeritagePlaceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HeritagePlace>(
      rows,
      columns: columns?.call(HeritagePlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HeritagePlace]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HeritagePlace> updateRow(
    _is.DatabaseSession session,
    HeritagePlace row, {
    _is.ColumnSelections<HeritagePlaceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HeritagePlace>(
      row,
      columns: columns?.call(HeritagePlace.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HeritagePlace] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HeritagePlace?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HeritagePlaceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HeritagePlace>(
      id,
      columnValues: columnValues(HeritagePlace.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HeritagePlace]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritagePlace>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HeritagePlaceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HeritagePlaceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritagePlaceTable>? orderBy,
    _is.OrderByListBuilder<HeritagePlaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HeritagePlace>(
      columnValues: columnValues(HeritagePlace.t.updateTable),
      where: where(HeritagePlace.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HeritagePlace.t),
      orderByList: orderByList?.call(HeritagePlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HeritagePlace]s in the list and returns the deleted rows.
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
  Future<List<HeritagePlace>> delete(
    _is.DatabaseSession session,
    List<HeritagePlace> rows, {
    _is.OrderByBuilder<HeritagePlaceTable>? orderBy,
    _is.OrderByListBuilder<HeritagePlaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HeritagePlace>(
      rows,
      orderBy: orderBy?.call(HeritagePlace.t),
      orderByList: orderByList?.call(HeritagePlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HeritagePlace].
  Future<HeritagePlace> deleteRow(
    _is.DatabaseSession session,
    HeritagePlace row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HeritagePlace>(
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
  Future<List<HeritagePlace>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HeritagePlaceTable> where,
    _is.OrderByBuilder<HeritagePlaceTable>? orderBy,
    _is.OrderByListBuilder<HeritagePlaceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HeritagePlace>(
      where: where(HeritagePlace.t),
      orderBy: orderBy?.call(HeritagePlace.t),
      orderByList: orderByList?.call(HeritagePlace.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritagePlaceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HeritagePlace>(
      where: where?.call(HeritagePlace.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HeritagePlace] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HeritagePlaceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HeritagePlace>(
      where: where(HeritagePlace.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
