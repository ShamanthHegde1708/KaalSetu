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

/// Public landmark summary without locked historical story text.
abstract class HeritagePlaceSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HeritagePlaceSummary._({
    required this.id,
    required this.slug,
    required this.title,
    required this.description,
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
    this.distanceMeters,
    bool? isCommunitySubmitted,
    bool? submittedByMe,
    required this.createdAt,
  }) : isCommunitySubmitted = isCommunitySubmitted ?? false,
       submittedByMe = submittedByMe ?? false;

  factory HeritagePlaceSummary({
    required int id,
    required String slug,
    required String title,
    required String description,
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
    double? distanceMeters,
    bool? isCommunitySubmitted,
    bool? submittedByMe,
    required DateTime createdAt,
  }) = _HeritagePlaceSummaryImpl;

  factory HeritagePlaceSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return HeritagePlaceSummary(
      id: jsonSerialization['id'] as int,
      slug: jsonSerialization['slug'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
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
      distanceMeters: (jsonSerialization['distanceMeters'] as num?)?.toDouble(),
      isCommunitySubmitted: jsonSerialization['isCommunitySubmitted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isCommunitySubmitted'],
            ),
      submittedByMe: jsonSerialization['submittedByMe'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['submittedByMe']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  String slug;

  String title;

  String description;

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

  double? distanceMeters;

  bool isCommunitySubmitted;

  bool submittedByMe;

  DateTime createdAt;

  /// Returns a shallow copy of this [HeritagePlaceSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritagePlaceSummary copyWith({
    int? id,
    String? slug,
    String? title,
    String? description,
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
    double? distanceMeters,
    bool? isCommunitySubmitted,
    bool? submittedByMe,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritagePlaceSummary',
      'id': id,
      'slug': slug,
      'title': title,
      'description': description,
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
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'isCommunitySubmitted': isCommunitySubmitted,
      'submittedByMe': submittedByMe,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritagePlaceSummary',
      'id': id,
      'slug': slug,
      'title': title,
      'description': description,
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
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'isCommunitySubmitted': isCommunitySubmitted,
      'submittedByMe': submittedByMe,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HeritagePlaceSummaryImpl extends HeritagePlaceSummary {
  _HeritagePlaceSummaryImpl({
    required int id,
    required String slug,
    required String title,
    required String description,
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
    double? distanceMeters,
    bool? isCommunitySubmitted,
    bool? submittedByMe,
    required DateTime createdAt,
  }) : super._(
         id: id,
         slug: slug,
         title: title,
         description: description,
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
         distanceMeters: distanceMeters,
         isCommunitySubmitted: isCommunitySubmitted,
         submittedByMe: submittedByMe,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HeritagePlaceSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritagePlaceSummary copyWith({
    int? id,
    String? slug,
    String? title,
    String? description,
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
    Object? distanceMeters = _Undefined,
    bool? isCommunitySubmitted,
    bool? submittedByMe,
    DateTime? createdAt,
  }) {
    return HeritagePlaceSummary(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      title: title ?? this.title,
      description: description ?? this.description,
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
      distanceMeters: distanceMeters is double?
          ? distanceMeters
          : this.distanceMeters,
      isCommunitySubmitted: isCommunitySubmitted ?? this.isCommunitySubmitted,
      submittedByMe: submittedByMe ?? this.submittedByMe,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
