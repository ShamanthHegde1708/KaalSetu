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

abstract class UserCollection
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserCollection._({
    this.id,
    required this.userId,
    required this.artifactId,
    required this.heritagePlaceId,
    DateTime? collectedAt,
  }) : collectedAt = collectedAt ?? DateTime.now();

  factory UserCollection({
    int? id,
    required _isc.UuidValue userId,
    required int artifactId,
    required int heritagePlaceId,
    DateTime? collectedAt,
  }) = _UserCollectionImpl;

  factory UserCollection.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserCollection(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      artifactId: jsonSerialization['artifactId'] as int,
      heritagePlaceId: jsonSerialization['heritagePlaceId'] as int,
      collectedAt: jsonSerialization['collectedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['collectedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  int artifactId;

  int heritagePlaceId;

  DateTime collectedAt;

  /// Returns a shallow copy of this [UserCollection]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserCollection copyWith({
    int? id,
    _isc.UuidValue? userId,
    int? artifactId,
    int? heritagePlaceId,
    DateTime? collectedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserCollection',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'artifactId': artifactId,
      'heritagePlaceId': heritagePlaceId,
      'collectedAt': collectedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserCollection',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'artifactId': artifactId,
      'heritagePlaceId': heritagePlaceId,
      'collectedAt': collectedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserCollectionImpl extends UserCollection {
  _UserCollectionImpl({
    int? id,
    required _isc.UuidValue userId,
    required int artifactId,
    required int heritagePlaceId,
    DateTime? collectedAt,
  }) : super._(
         id: id,
         userId: userId,
         artifactId: artifactId,
         heritagePlaceId: heritagePlaceId,
         collectedAt: collectedAt,
       );

  /// Returns a shallow copy of this [UserCollection]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserCollection copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    int? artifactId,
    int? heritagePlaceId,
    DateTime? collectedAt,
  }) {
    return UserCollection(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      artifactId: artifactId ?? this.artifactId,
      heritagePlaceId: heritagePlaceId ?? this.heritagePlaceId,
      collectedAt: collectedAt ?? this.collectedAt,
    );
  }
}
