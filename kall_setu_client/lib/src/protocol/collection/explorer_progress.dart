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

/// Server-computed exploration progress summary for the signed-in user.
abstract class ExplorerProgress
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExplorerProgress._({
    required this.totalPlaces,
    required this.discoveredPlaces,
    required this.totalArtifacts,
    required this.collectedArtifacts,
    required this.discoveryPoints,
    required this.artifactPoints,
    required this.challengePoints,
    required this.totalPoints,
    required this.explorerRank,
  });

  factory ExplorerProgress({
    required int totalPlaces,
    required int discoveredPlaces,
    required int totalArtifacts,
    required int collectedArtifacts,
    required int discoveryPoints,
    required int artifactPoints,
    required int challengePoints,
    required int totalPoints,
    required String explorerRank,
  }) = _ExplorerProgressImpl;

  factory ExplorerProgress.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExplorerProgress(
      totalPlaces: jsonSerialization['totalPlaces'] as int,
      discoveredPlaces: jsonSerialization['discoveredPlaces'] as int,
      totalArtifacts: jsonSerialization['totalArtifacts'] as int,
      collectedArtifacts: jsonSerialization['collectedArtifacts'] as int,
      discoveryPoints: jsonSerialization['discoveryPoints'] as int,
      artifactPoints: jsonSerialization['artifactPoints'] as int,
      challengePoints: jsonSerialization['challengePoints'] as int,
      totalPoints: jsonSerialization['totalPoints'] as int,
      explorerRank: jsonSerialization['explorerRank'] as String,
    );
  }

  int totalPlaces;

  int discoveredPlaces;

  int totalArtifacts;

  int collectedArtifacts;

  int discoveryPoints;

  int artifactPoints;

  int challengePoints;

  int totalPoints;

  String explorerRank;

  /// Returns a shallow copy of this [ExplorerProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExplorerProgress copyWith({
    int? totalPlaces,
    int? discoveredPlaces,
    int? totalArtifacts,
    int? collectedArtifacts,
    int? discoveryPoints,
    int? artifactPoints,
    int? challengePoints,
    int? totalPoints,
    String? explorerRank,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExplorerProgress',
      'totalPlaces': totalPlaces,
      'discoveredPlaces': discoveredPlaces,
      'totalArtifacts': totalArtifacts,
      'collectedArtifacts': collectedArtifacts,
      'discoveryPoints': discoveryPoints,
      'artifactPoints': artifactPoints,
      'challengePoints': challengePoints,
      'totalPoints': totalPoints,
      'explorerRank': explorerRank,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExplorerProgress',
      'totalPlaces': totalPlaces,
      'discoveredPlaces': discoveredPlaces,
      'totalArtifacts': totalArtifacts,
      'collectedArtifacts': collectedArtifacts,
      'discoveryPoints': discoveryPoints,
      'artifactPoints': artifactPoints,
      'challengePoints': challengePoints,
      'totalPoints': totalPoints,
      'explorerRank': explorerRank,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ExplorerProgressImpl extends ExplorerProgress {
  _ExplorerProgressImpl({
    required int totalPlaces,
    required int discoveredPlaces,
    required int totalArtifacts,
    required int collectedArtifacts,
    required int discoveryPoints,
    required int artifactPoints,
    required int challengePoints,
    required int totalPoints,
    required String explorerRank,
  }) : super._(
         totalPlaces: totalPlaces,
         discoveredPlaces: discoveredPlaces,
         totalArtifacts: totalArtifacts,
         collectedArtifacts: collectedArtifacts,
         discoveryPoints: discoveryPoints,
         artifactPoints: artifactPoints,
         challengePoints: challengePoints,
         totalPoints: totalPoints,
         explorerRank: explorerRank,
       );

  /// Returns a shallow copy of this [ExplorerProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExplorerProgress copyWith({
    int? totalPlaces,
    int? discoveredPlaces,
    int? totalArtifacts,
    int? collectedArtifacts,
    int? discoveryPoints,
    int? artifactPoints,
    int? challengePoints,
    int? totalPoints,
    String? explorerRank,
  }) {
    return ExplorerProgress(
      totalPlaces: totalPlaces ?? this.totalPlaces,
      discoveredPlaces: discoveredPlaces ?? this.discoveredPlaces,
      totalArtifacts: totalArtifacts ?? this.totalArtifacts,
      collectedArtifacts: collectedArtifacts ?? this.collectedArtifacts,
      discoveryPoints: discoveryPoints ?? this.discoveryPoints,
      artifactPoints: artifactPoints ?? this.artifactPoints,
      challengePoints: challengePoints ?? this.challengePoints,
      totalPoints: totalPoints ?? this.totalPoints,
      explorerRank: explorerRank ?? this.explorerRank,
    );
  }
}
