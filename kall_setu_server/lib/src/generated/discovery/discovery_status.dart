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
import 'package:serverpod/serverpod.dart' as _is;

/// Discovery state of a single heritage landmark for the signed-in user.
abstract class DiscoveryStatus
    implements _is.SerializableModel, _is.ProtocolSerialization {
  DiscoveryStatus._({
    required this.placeId,
    required this.isDiscovered,
    this.discoveredAt,
    this.discoveryMethod,
    this.awardedPoints,
  });

  factory DiscoveryStatus({
    required int placeId,
    required bool isDiscovered,
    DateTime? discoveredAt,
    String? discoveryMethod,
    int? awardedPoints,
  }) = _DiscoveryStatusImpl;

  factory DiscoveryStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return DiscoveryStatus(
      placeId: jsonSerialization['placeId'] as int,
      isDiscovered: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isDiscovered'],
      ),
      discoveredAt: jsonSerialization['discoveredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['discoveredAt'],
            ),
      discoveryMethod: jsonSerialization['discoveryMethod'] as String?,
      awardedPoints: jsonSerialization['awardedPoints'] as int?,
    );
  }

  int placeId;

  bool isDiscovered;

  DateTime? discoveredAt;

  String? discoveryMethod;

  int? awardedPoints;

  /// Returns a shallow copy of this [DiscoveryStatus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DiscoveryStatus copyWith({
    int? placeId,
    bool? isDiscovered,
    DateTime? discoveredAt = const _is.$UndefinedDateTime(),
    String? discoveryMethod,
    int? awardedPoints,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DiscoveryStatus',
      'placeId': placeId,
      'isDiscovered': isDiscovered,
      if (discoveredAt != null) 'discoveredAt': discoveredAt?.toJson(),
      if (discoveryMethod != null) 'discoveryMethod': discoveryMethod,
      if (awardedPoints != null) 'awardedPoints': awardedPoints,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DiscoveryStatus',
      'placeId': placeId,
      'isDiscovered': isDiscovered,
      if (discoveredAt != null) 'discoveredAt': discoveredAt?.toJson(),
      if (discoveryMethod != null) 'discoveryMethod': discoveryMethod,
      if (awardedPoints != null) 'awardedPoints': awardedPoints,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DiscoveryStatusImpl extends DiscoveryStatus {
  _DiscoveryStatusImpl({
    required int placeId,
    required bool isDiscovered,
    DateTime? discoveredAt,
    String? discoveryMethod,
    int? awardedPoints,
  }) : super._(
         placeId: placeId,
         isDiscovered: isDiscovered,
         discoveredAt: discoveredAt,
         discoveryMethod: discoveryMethod,
         awardedPoints: awardedPoints,
       );

  /// Returns a shallow copy of this [DiscoveryStatus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DiscoveryStatus copyWith({
    int? placeId,
    bool? isDiscovered,
    DateTime? discoveredAt = const _is.$UndefinedDateTime(),
    Object? discoveryMethod = _Undefined,
    Object? awardedPoints = _Undefined,
  }) {
    return DiscoveryStatus(
      placeId: placeId ?? this.placeId,
      isDiscovered: isDiscovered ?? this.isDiscovered,
      discoveredAt: discoveredAt is _is.UndefinedSentinel
          ? this.discoveredAt
          : discoveredAt,
      discoveryMethod: discoveryMethod is String?
          ? discoveryMethod
          : this.discoveryMethod,
      awardedPoints: awardedPoints is int? ? awardedPoints : this.awardedPoints,
    );
  }
}
