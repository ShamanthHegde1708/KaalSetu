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
import 'package:kall_setu_client/src/protocol/protocol.dart' as _ivnhng30;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Safe client DTO for heritage challenges (omits server-only correctAnswer).
abstract class HeritageChallengePublic
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HeritageChallengePublic._({
    required this.id,
    required this.heritagePlaceId,
    required this.placeTitle,
    required this.title,
    required this.description,
    required this.question,
    required this.options,
    required this.pointsReward,
    required this.isCompleted,
    this.completedAt,
    this.awardedPoints,
  });

  factory HeritageChallengePublic({
    required int id,
    required int heritagePlaceId,
    required String placeTitle,
    required String title,
    required String description,
    required String question,
    required List<String> options,
    required int pointsReward,
    required bool isCompleted,
    DateTime? completedAt,
    int? awardedPoints,
  }) = _HeritageChallengePublicImpl;

  factory HeritageChallengePublic.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return HeritageChallengePublic(
      id: jsonSerialization['id'] as int,
      heritagePlaceId: jsonSerialization['heritagePlaceId'] as int,
      placeTitle: jsonSerialization['placeTitle'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      question: jsonSerialization['question'] as String,
      options: _ivnhng30.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
      pointsReward: jsonSerialization['pointsReward'] as int,
      isCompleted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCompleted'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      awardedPoints: jsonSerialization['awardedPoints'] as int?,
    );
  }

  int id;

  int heritagePlaceId;

  String placeTitle;

  String title;

  String description;

  String question;

  List<String> options;

  int pointsReward;

  bool isCompleted;

  DateTime? completedAt;

  int? awardedPoints;

  /// Returns a shallow copy of this [HeritageChallengePublic]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritageChallengePublic copyWith({
    int? id,
    int? heritagePlaceId,
    String? placeTitle,
    String? title,
    String? description,
    String? question,
    List<String>? options,
    int? pointsReward,
    bool? isCompleted,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    int? awardedPoints,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageChallengePublic',
      'id': id,
      'heritagePlaceId': heritagePlaceId,
      'placeTitle': placeTitle,
      'title': title,
      'description': description,
      'question': question,
      'options': options.toJson(),
      'pointsReward': pointsReward,
      'isCompleted': isCompleted,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (awardedPoints != null) 'awardedPoints': awardedPoints,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageChallengePublic',
      'id': id,
      'heritagePlaceId': heritagePlaceId,
      'placeTitle': placeTitle,
      'title': title,
      'description': description,
      'question': question,
      'options': options.toJson(),
      'pointsReward': pointsReward,
      'isCompleted': isCompleted,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      if (awardedPoints != null) 'awardedPoints': awardedPoints,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HeritageChallengePublicImpl extends HeritageChallengePublic {
  _HeritageChallengePublicImpl({
    required int id,
    required int heritagePlaceId,
    required String placeTitle,
    required String title,
    required String description,
    required String question,
    required List<String> options,
    required int pointsReward,
    required bool isCompleted,
    DateTime? completedAt,
    int? awardedPoints,
  }) : super._(
         id: id,
         heritagePlaceId: heritagePlaceId,
         placeTitle: placeTitle,
         title: title,
         description: description,
         question: question,
         options: options,
         pointsReward: pointsReward,
         isCompleted: isCompleted,
         completedAt: completedAt,
         awardedPoints: awardedPoints,
       );

  /// Returns a shallow copy of this [HeritageChallengePublic]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritageChallengePublic copyWith({
    int? id,
    int? heritagePlaceId,
    String? placeTitle,
    String? title,
    String? description,
    String? question,
    List<String>? options,
    int? pointsReward,
    bool? isCompleted,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
    Object? awardedPoints = _Undefined,
  }) {
    return HeritageChallengePublic(
      id: id ?? this.id,
      heritagePlaceId: heritagePlaceId ?? this.heritagePlaceId,
      placeTitle: placeTitle ?? this.placeTitle,
      title: title ?? this.title,
      description: description ?? this.description,
      question: question ?? this.question,
      options: options ?? this.options.map((e0) => e0).toList(),
      pointsReward: pointsReward ?? this.pointsReward,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      awardedPoints: awardedPoints is int? ? awardedPoints : this.awardedPoints,
    );
  }
}
