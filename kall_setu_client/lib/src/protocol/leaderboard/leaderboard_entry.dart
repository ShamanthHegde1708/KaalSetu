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

/// Public-safe leaderboard row (omits emails, UUIDs, and exact locations).
abstract class LeaderboardEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LeaderboardEntry._({
    required this.rank,
    required this.displayName,
    required this.totalPoints,
    required this.discoveredCount,
    required this.artifactCount,
    required this.challengeCount,
    required this.avatarKey,
    required this.frameKey,
    this.titleLabel,
    required this.isCurrentUser,
  });

  factory LeaderboardEntry({
    required int rank,
    required String displayName,
    required int totalPoints,
    required int discoveredCount,
    required int artifactCount,
    required int challengeCount,
    required String avatarKey,
    required String frameKey,
    String? titleLabel,
    required bool isCurrentUser,
  }) = _LeaderboardEntryImpl;

  factory LeaderboardEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return LeaderboardEntry(
      rank: jsonSerialization['rank'] as int,
      displayName: jsonSerialization['displayName'] as String,
      totalPoints: jsonSerialization['totalPoints'] as int,
      discoveredCount: jsonSerialization['discoveredCount'] as int,
      artifactCount: jsonSerialization['artifactCount'] as int,
      challengeCount: jsonSerialization['challengeCount'] as int,
      avatarKey: jsonSerialization['avatarKey'] as String,
      frameKey: jsonSerialization['frameKey'] as String,
      titleLabel: jsonSerialization['titleLabel'] as String?,
      isCurrentUser: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCurrentUser'],
      ),
    );
  }

  int rank;

  String displayName;

  int totalPoints;

  int discoveredCount;

  int artifactCount;

  int challengeCount;

  String avatarKey;

  String frameKey;

  String? titleLabel;

  bool isCurrentUser;

  /// Returns a shallow copy of this [LeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LeaderboardEntry copyWith({
    int? rank,
    String? displayName,
    int? totalPoints,
    int? discoveredCount,
    int? artifactCount,
    int? challengeCount,
    String? avatarKey,
    String? frameKey,
    String? titleLabel,
    bool? isCurrentUser,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LeaderboardEntry',
      'rank': rank,
      'displayName': displayName,
      'totalPoints': totalPoints,
      'discoveredCount': discoveredCount,
      'artifactCount': artifactCount,
      'challengeCount': challengeCount,
      'avatarKey': avatarKey,
      'frameKey': frameKey,
      if (titleLabel != null) 'titleLabel': titleLabel,
      'isCurrentUser': isCurrentUser,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LeaderboardEntry',
      'rank': rank,
      'displayName': displayName,
      'totalPoints': totalPoints,
      'discoveredCount': discoveredCount,
      'artifactCount': artifactCount,
      'challengeCount': challengeCount,
      'avatarKey': avatarKey,
      'frameKey': frameKey,
      if (titleLabel != null) 'titleLabel': titleLabel,
      'isCurrentUser': isCurrentUser,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LeaderboardEntryImpl extends LeaderboardEntry {
  _LeaderboardEntryImpl({
    required int rank,
    required String displayName,
    required int totalPoints,
    required int discoveredCount,
    required int artifactCount,
    required int challengeCount,
    required String avatarKey,
    required String frameKey,
    String? titleLabel,
    required bool isCurrentUser,
  }) : super._(
         rank: rank,
         displayName: displayName,
         totalPoints: totalPoints,
         discoveredCount: discoveredCount,
         artifactCount: artifactCount,
         challengeCount: challengeCount,
         avatarKey: avatarKey,
         frameKey: frameKey,
         titleLabel: titleLabel,
         isCurrentUser: isCurrentUser,
       );

  /// Returns a shallow copy of this [LeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LeaderboardEntry copyWith({
    int? rank,
    String? displayName,
    int? totalPoints,
    int? discoveredCount,
    int? artifactCount,
    int? challengeCount,
    String? avatarKey,
    String? frameKey,
    Object? titleLabel = _Undefined,
    bool? isCurrentUser,
  }) {
    return LeaderboardEntry(
      rank: rank ?? this.rank,
      displayName: displayName ?? this.displayName,
      totalPoints: totalPoints ?? this.totalPoints,
      discoveredCount: discoveredCount ?? this.discoveredCount,
      artifactCount: artifactCount ?? this.artifactCount,
      challengeCount: challengeCount ?? this.challengeCount,
      avatarKey: avatarKey ?? this.avatarKey,
      frameKey: frameKey ?? this.frameKey,
      titleLabel: titleLabel is String? ? titleLabel : this.titleLabel,
      isCurrentUser: isCurrentUser ?? this.isCurrentUser,
    );
  }
}
