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

/// Unlocked historical story payload with verified source citations.
abstract class HeritageStory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HeritageStory._({
    required this.placeId,
    required this.title,
    required this.historicalStory,
    required this.category,
    required this.region,
    this.era,
    this.imageUrl,
    this.historicalImageUrl,
    this.historicalImageCaption,
    this.historicalImageSource,
    required this.sourceTitle,
    required this.sourceUrl,
    this.discoveredAt,
  });

  factory HeritageStory({
    required int placeId,
    required String title,
    required String historicalStory,
    required String category,
    required String region,
    String? era,
    String? imageUrl,
    String? historicalImageUrl,
    String? historicalImageCaption,
    String? historicalImageSource,
    required String sourceTitle,
    required String sourceUrl,
    DateTime? discoveredAt,
  }) = _HeritageStoryImpl;

  factory HeritageStory.fromJson(Map<String, dynamic> jsonSerialization) {
    return HeritageStory(
      placeId: jsonSerialization['placeId'] as int,
      title: jsonSerialization['title'] as String,
      historicalStory: jsonSerialization['historicalStory'] as String,
      category: jsonSerialization['category'] as String,
      region: jsonSerialization['region'] as String,
      era: jsonSerialization['era'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      historicalImageUrl: jsonSerialization['historicalImageUrl'] as String?,
      historicalImageCaption:
          jsonSerialization['historicalImageCaption'] as String?,
      historicalImageSource:
          jsonSerialization['historicalImageSource'] as String?,
      sourceTitle: jsonSerialization['sourceTitle'] as String,
      sourceUrl: jsonSerialization['sourceUrl'] as String,
      discoveredAt: jsonSerialization['discoveredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['discoveredAt'],
            ),
    );
  }

  int placeId;

  String title;

  String historicalStory;

  String category;

  String region;

  String? era;

  String? imageUrl;

  String? historicalImageUrl;

  String? historicalImageCaption;

  String? historicalImageSource;

  String sourceTitle;

  String sourceUrl;

  DateTime? discoveredAt;

  /// Returns a shallow copy of this [HeritageStory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritageStory copyWith({
    int? placeId,
    String? title,
    String? historicalStory,
    String? category,
    String? region,
    String? era,
    String? imageUrl,
    String? historicalImageUrl,
    String? historicalImageCaption,
    String? historicalImageSource,
    String? sourceTitle,
    String? sourceUrl,
    DateTime? discoveredAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageStory',
      'placeId': placeId,
      'title': title,
      'historicalStory': historicalStory,
      'category': category,
      'region': region,
      if (era != null) 'era': era,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (historicalImageUrl != null) 'historicalImageUrl': historicalImageUrl,
      if (historicalImageCaption != null)
        'historicalImageCaption': historicalImageCaption,
      if (historicalImageSource != null)
        'historicalImageSource': historicalImageSource,
      'sourceTitle': sourceTitle,
      'sourceUrl': sourceUrl,
      if (discoveredAt != null) 'discoveredAt': discoveredAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageStory',
      'placeId': placeId,
      'title': title,
      'historicalStory': historicalStory,
      'category': category,
      'region': region,
      if (era != null) 'era': era,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (historicalImageUrl != null) 'historicalImageUrl': historicalImageUrl,
      if (historicalImageCaption != null)
        'historicalImageCaption': historicalImageCaption,
      if (historicalImageSource != null)
        'historicalImageSource': historicalImageSource,
      'sourceTitle': sourceTitle,
      'sourceUrl': sourceUrl,
      if (discoveredAt != null) 'discoveredAt': discoveredAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HeritageStoryImpl extends HeritageStory {
  _HeritageStoryImpl({
    required int placeId,
    required String title,
    required String historicalStory,
    required String category,
    required String region,
    String? era,
    String? imageUrl,
    String? historicalImageUrl,
    String? historicalImageCaption,
    String? historicalImageSource,
    required String sourceTitle,
    required String sourceUrl,
    DateTime? discoveredAt,
  }) : super._(
         placeId: placeId,
         title: title,
         historicalStory: historicalStory,
         category: category,
         region: region,
         era: era,
         imageUrl: imageUrl,
         historicalImageUrl: historicalImageUrl,
         historicalImageCaption: historicalImageCaption,
         historicalImageSource: historicalImageSource,
         sourceTitle: sourceTitle,
         sourceUrl: sourceUrl,
         discoveredAt: discoveredAt,
       );

  /// Returns a shallow copy of this [HeritageStory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritageStory copyWith({
    int? placeId,
    String? title,
    String? historicalStory,
    String? category,
    String? region,
    Object? era = _Undefined,
    Object? imageUrl = _Undefined,
    Object? historicalImageUrl = _Undefined,
    Object? historicalImageCaption = _Undefined,
    Object? historicalImageSource = _Undefined,
    String? sourceTitle,
    String? sourceUrl,
    DateTime? discoveredAt = const _isc.$UndefinedDateTime(),
  }) {
    return HeritageStory(
      placeId: placeId ?? this.placeId,
      title: title ?? this.title,
      historicalStory: historicalStory ?? this.historicalStory,
      category: category ?? this.category,
      region: region ?? this.region,
      era: era is String? ? era : this.era,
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
      sourceTitle: sourceTitle ?? this.sourceTitle,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      discoveredAt: discoveredAt is _isc.UndefinedSentinel
          ? this.discoveredAt
          : discoveredAt,
    );
  }
}
