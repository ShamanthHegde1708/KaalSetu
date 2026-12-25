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

/// Server-verified outcome of submitting an answer to a heritage challenge.
abstract class ChallengeSubmissionResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChallengeSubmissionResult._({
    required this.challengeId,
    required this.isCorrect,
    required this.alreadyCompleted,
    required this.awardedPoints,
    required this.feedback,
  });

  factory ChallengeSubmissionResult({
    required int challengeId,
    required bool isCorrect,
    required bool alreadyCompleted,
    required int awardedPoints,
    required String feedback,
  }) = _ChallengeSubmissionResultImpl;

  factory ChallengeSubmissionResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ChallengeSubmissionResult(
      challengeId: jsonSerialization['challengeId'] as int,
      isCorrect: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCorrect'],
      ),
      alreadyCompleted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['alreadyCompleted'],
      ),
      awardedPoints: jsonSerialization['awardedPoints'] as int,
      feedback: jsonSerialization['feedback'] as String,
    );
  }

  int challengeId;

  bool isCorrect;

  bool alreadyCompleted;

  int awardedPoints;

  String feedback;

  /// Returns a shallow copy of this [ChallengeSubmissionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChallengeSubmissionResult copyWith({
    int? challengeId,
    bool? isCorrect,
    bool? alreadyCompleted,
    int? awardedPoints,
    String? feedback,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChallengeSubmissionResult',
      'challengeId': challengeId,
      'isCorrect': isCorrect,
      'alreadyCompleted': alreadyCompleted,
      'awardedPoints': awardedPoints,
      'feedback': feedback,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChallengeSubmissionResult',
      'challengeId': challengeId,
      'isCorrect': isCorrect,
      'alreadyCompleted': alreadyCompleted,
      'awardedPoints': awardedPoints,
      'feedback': feedback,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ChallengeSubmissionResultImpl extends ChallengeSubmissionResult {
  _ChallengeSubmissionResultImpl({
    required int challengeId,
    required bool isCorrect,
    required bool alreadyCompleted,
    required int awardedPoints,
    required String feedback,
  }) : super._(
         challengeId: challengeId,
         isCorrect: isCorrect,
         alreadyCompleted: alreadyCompleted,
         awardedPoints: awardedPoints,
         feedback: feedback,
       );

  /// Returns a shallow copy of this [ChallengeSubmissionResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChallengeSubmissionResult copyWith({
    int? challengeId,
    bool? isCorrect,
    bool? alreadyCompleted,
    int? awardedPoints,
    String? feedback,
  }) {
    return ChallengeSubmissionResult(
      challengeId: challengeId ?? this.challengeId,
      isCorrect: isCorrect ?? this.isCorrect,
      alreadyCompleted: alreadyCompleted ?? this.alreadyCompleted,
      awardedPoints: awardedPoints ?? this.awardedPoints,
      feedback: feedback ?? this.feedback,
    );
  }
}
