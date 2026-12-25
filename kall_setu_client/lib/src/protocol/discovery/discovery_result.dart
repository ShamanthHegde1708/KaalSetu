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
import '../collection/artifact.dart' as _iyqq07vl;
import '../discovery/user_discovery.dart' as _iqyt9040;
import '../heritage/heritage_story.dart' as _ijykoyds;

/// Server-validated outcome returned when discovering a heritage landmark.
abstract class DiscoveryResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DiscoveryResult._({
    required this.alreadyDiscovered,
    required this.discovery,
    required this.story,
    this.earnedArtifact,
    required this.distanceMeters,
    required this.message,
  });

  factory DiscoveryResult({
    required bool alreadyDiscovered,
    required _iqyt9040.UserDiscovery discovery,
    required _ijykoyds.HeritageStory story,
    _iyqq07vl.Artifact? earnedArtifact,
    required double distanceMeters,
    required String message,
  }) = _DiscoveryResultImpl;

  factory DiscoveryResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return DiscoveryResult(
      alreadyDiscovered: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['alreadyDiscovered'],
      ),
      discovery: _ivnhng30.Protocol().deserialize<_iqyt9040.UserDiscovery>(
        jsonSerialization['discovery'],
      ),
      story: _ivnhng30.Protocol().deserialize<_ijykoyds.HeritageStory>(
        jsonSerialization['story'],
      ),
      earnedArtifact: jsonSerialization['earnedArtifact'] == null
          ? null
          : _ivnhng30.Protocol().deserialize<_iyqq07vl.Artifact>(
              jsonSerialization['earnedArtifact'],
            ),
      distanceMeters: (jsonSerialization['distanceMeters'] as num).toDouble(),
      message: jsonSerialization['message'] as String,
    );
  }

  bool alreadyDiscovered;

  _iqyt9040.UserDiscovery discovery;

  _ijykoyds.HeritageStory story;

  _iyqq07vl.Artifact? earnedArtifact;

  double distanceMeters;

  String message;

  /// Returns a shallow copy of this [DiscoveryResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DiscoveryResult copyWith({
    bool? alreadyDiscovered,
    _iqyt9040.UserDiscovery? discovery,
    _ijykoyds.HeritageStory? story,
    _iyqq07vl.Artifact? earnedArtifact =
        const _UndefinedDiscoveryResult$earnedArtifact(),
    double? distanceMeters,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DiscoveryResult',
      'alreadyDiscovered': alreadyDiscovered,
      'discovery': discovery.toJson(),
      'story': story.toJson(),
      if (earnedArtifact != null) 'earnedArtifact': earnedArtifact?.toJson(),
      'distanceMeters': distanceMeters,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DiscoveryResult',
      'alreadyDiscovered': alreadyDiscovered,
      'discovery': discovery.toJsonForProtocol(),
      'story': story.toJsonForProtocol(),
      if (earnedArtifact != null)
        'earnedArtifact': earnedArtifact?.toJsonForProtocol(),
      'distanceMeters': distanceMeters,
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedDiscoveryResult$earnedArtifact extends _isc.UndefinedSentinel
    implements _iyqq07vl.Artifact {
  const _UndefinedDiscoveryResult$earnedArtifact();
}

class _DiscoveryResultImpl extends DiscoveryResult {
  _DiscoveryResultImpl({
    required bool alreadyDiscovered,
    required _iqyt9040.UserDiscovery discovery,
    required _ijykoyds.HeritageStory story,
    _iyqq07vl.Artifact? earnedArtifact,
    required double distanceMeters,
    required String message,
  }) : super._(
         alreadyDiscovered: alreadyDiscovered,
         discovery: discovery,
         story: story,
         earnedArtifact: earnedArtifact,
         distanceMeters: distanceMeters,
         message: message,
       );

  /// Returns a shallow copy of this [DiscoveryResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DiscoveryResult copyWith({
    bool? alreadyDiscovered,
    _iqyt9040.UserDiscovery? discovery,
    _ijykoyds.HeritageStory? story,
    _iyqq07vl.Artifact? earnedArtifact =
        const _UndefinedDiscoveryResult$earnedArtifact(),
    double? distanceMeters,
    String? message,
  }) {
    return DiscoveryResult(
      alreadyDiscovered: alreadyDiscovered ?? this.alreadyDiscovered,
      discovery: discovery ?? this.discovery.copyWith(),
      story: story ?? this.story.copyWith(),
      earnedArtifact: earnedArtifact is _isc.UndefinedSentinel
          ? this.earnedArtifact?.copyWith()
          : earnedArtifact,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      message: message ?? this.message,
    );
  }
}
