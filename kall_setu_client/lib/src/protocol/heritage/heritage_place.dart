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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class HeritagePlace
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    _isc.UuidValue? submittedByUserId,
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPublished']),
      isCommunitySubmitted: jsonSerialization['isCommunitySubmitted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isCommunitySubmitted'],
            ),
      submittedByUserId: jsonSerialization['submittedByUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['submittedByUserId'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  _isc.UuidValue? submittedByUserId;

  DateTime createdAt;

  /// Returns a shallow copy of this [HeritagePlace]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    _isc.UuidValue? submittedByUserId = const _isc.$UndefinedUuidValue(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
    _isc.UuidValue? submittedByUserId,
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
  @_isc.useResult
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
    _isc.UuidValue? submittedByUserId = const _isc.$UndefinedUuidValue(),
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
      submittedByUserId: submittedByUserId is _isc.UndefinedSentinel
          ? this.submittedByUserId
          : submittedByUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
