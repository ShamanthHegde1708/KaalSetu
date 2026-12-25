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

abstract class UserDiscovery
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserDiscovery._({
    this.id,
    required this.userId,
    required this.heritagePlaceId,
    DateTime? discoveredAt,
    required this.discoveryMethod,
    required this.awardedPoints,
    this.artifactId,
  }) : discoveredAt = discoveredAt ?? DateTime.now();

  factory UserDiscovery({
    int? id,
    required _isc.UuidValue userId,
    required int heritagePlaceId,
    DateTime? discoveredAt,
    required String discoveryMethod,
    required int awardedPoints,
    int? artifactId,
  }) = _UserDiscoveryImpl;

  factory UserDiscovery.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserDiscovery(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      heritagePlaceId: jsonSerialization['heritagePlaceId'] as int,
      discoveredAt: jsonSerialization['discoveredAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['discoveredAt'],
            ),
      discoveryMethod: jsonSerialization['discoveryMethod'] as String,
      awardedPoints: jsonSerialization['awardedPoints'] as int,
      artifactId: jsonSerialization['artifactId'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  int heritagePlaceId;

  DateTime discoveredAt;

  String discoveryMethod;

  int awardedPoints;

  int? artifactId;

  /// Returns a shallow copy of this [UserDiscovery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserDiscovery copyWith({
    int? id,
    _isc.UuidValue? userId,
    int? heritagePlaceId,
    DateTime? discoveredAt,
    String? discoveryMethod,
    int? awardedPoints,
    int? artifactId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserDiscovery',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'heritagePlaceId': heritagePlaceId,
      'discoveredAt': discoveredAt.toJson(),
      'discoveryMethod': discoveryMethod,
      'awardedPoints': awardedPoints,
      if (artifactId != null) 'artifactId': artifactId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserDiscovery',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'heritagePlaceId': heritagePlaceId,
      'discoveredAt': discoveredAt.toJson(),
      'discoveryMethod': discoveryMethod,
      'awardedPoints': awardedPoints,
      if (artifactId != null) 'artifactId': artifactId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserDiscoveryImpl extends UserDiscovery {
  _UserDiscoveryImpl({
    int? id,
    required _isc.UuidValue userId,
    required int heritagePlaceId,
    DateTime? discoveredAt,
    required String discoveryMethod,
    required int awardedPoints,
    int? artifactId,
  }) : super._(
         id: id,
         userId: userId,
         heritagePlaceId: heritagePlaceId,
         discoveredAt: discoveredAt,
         discoveryMethod: discoveryMethod,
         awardedPoints: awardedPoints,
         artifactId: artifactId,
       );

  /// Returns a shallow copy of this [UserDiscovery]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserDiscovery copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    int? heritagePlaceId,
    DateTime? discoveredAt,
    String? discoveryMethod,
    int? awardedPoints,
    Object? artifactId = _Undefined,
  }) {
    return UserDiscovery(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      heritagePlaceId: heritagePlaceId ?? this.heritagePlaceId,
      discoveredAt: discoveredAt ?? this.discoveredAt,
      discoveryMethod: discoveryMethod ?? this.discoveryMethod,
      awardedPoints: awardedPoints ?? this.awardedPoints,
      artifactId: artifactId is int? ? artifactId : this.artifactId,
    );
  }
}
