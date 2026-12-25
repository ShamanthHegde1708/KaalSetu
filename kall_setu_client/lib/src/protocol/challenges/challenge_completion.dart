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

abstract class ChallengeCompletion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChallengeCompletion._({
    this.id,
    required this.userId,
    required this.challengeId,
    DateTime? completedAt,
    required this.awardedPoints,
  }) : completedAt = completedAt ?? DateTime.now();

  factory ChallengeCompletion({
    int? id,
    required _isc.UuidValue userId,
    required int challengeId,
    DateTime? completedAt,
    required int awardedPoints,
  }) = _ChallengeCompletionImpl;

  factory ChallengeCompletion.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChallengeCompletion(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      challengeId: jsonSerialization['challengeId'] as int,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      awardedPoints: jsonSerialization['awardedPoints'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  int challengeId;

  DateTime completedAt;

  int awardedPoints;

  /// Returns a shallow copy of this [ChallengeCompletion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChallengeCompletion copyWith({
    int? id,
    _isc.UuidValue? userId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChallengeCompletionImpl extends ChallengeCompletion {
  _ChallengeCompletionImpl({
    int? id,
    required _isc.UuidValue userId,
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
  @_isc.useResult
  @override
  ChallengeCompletion copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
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
