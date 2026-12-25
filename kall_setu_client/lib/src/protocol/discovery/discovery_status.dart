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

/// Discovery state of a single heritage landmark for the signed-in user.
abstract class DiscoveryStatus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      isDiscovered: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isDiscovered'],
      ),
      discoveredAt: jsonSerialization['discoveredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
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
  @_isc.useResult
  DiscoveryStatus copyWith({
    int? placeId,
    bool? isDiscovered,
    DateTime? discoveredAt = const _isc.$UndefinedDateTime(),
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
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
  @override
  DiscoveryStatus copyWith({
    int? placeId,
    bool? isDiscovered,
    DateTime? discoveredAt = const _isc.$UndefinedDateTime(),
    Object? discoveryMethod = _Undefined,
    Object? awardedPoints = _Undefined,
  }) {
    return DiscoveryStatus(
      placeId: placeId ?? this.placeId,
      isDiscovered: isDiscovered ?? this.isDiscovered,
      discoveredAt: discoveredAt is _isc.UndefinedSentinel
          ? this.discoveredAt
          : discoveredAt,
      discoveryMethod: discoveryMethod is String?
          ? discoveryMethod
          : this.discoveryMethod,
      awardedPoints: awardedPoints is int? ? awardedPoints : this.awardedPoints,
    );
  }
}
