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

abstract class UserCosmetic
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserCosmetic._({
    this.id,
    required this.userId,
    required this.cosmeticItemId,
    required this.pricePaid,
    DateTime? purchasedAt,
  }) : purchasedAt = purchasedAt ?? DateTime.now();

  factory UserCosmetic({
    int? id,
    required _isc.UuidValue userId,
    required int cosmeticItemId,
    required int pricePaid,
    DateTime? purchasedAt,
  }) = _UserCosmeticImpl;

  factory UserCosmetic.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserCosmetic(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      cosmeticItemId: jsonSerialization['cosmeticItemId'] as int,
      pricePaid: jsonSerialization['pricePaid'] as int,
      purchasedAt: jsonSerialization['purchasedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['purchasedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  int cosmeticItemId;

  int pricePaid;

  DateTime purchasedAt;

  /// Returns a shallow copy of this [UserCosmetic]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserCosmetic copyWith({
    int? id,
    _isc.UuidValue? userId,
    int? cosmeticItemId,
    int? pricePaid,
    DateTime? purchasedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserCosmetic',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'cosmeticItemId': cosmeticItemId,
      'pricePaid': pricePaid,
      'purchasedAt': purchasedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserCosmetic',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'cosmeticItemId': cosmeticItemId,
      'pricePaid': pricePaid,
      'purchasedAt': purchasedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserCosmeticImpl extends UserCosmetic {
  _UserCosmeticImpl({
    int? id,
    required _isc.UuidValue userId,
    required int cosmeticItemId,
    required int pricePaid,
    DateTime? purchasedAt,
  }) : super._(
         id: id,
         userId: userId,
         cosmeticItemId: cosmeticItemId,
         pricePaid: pricePaid,
         purchasedAt: purchasedAt,
       );

  /// Returns a shallow copy of this [UserCosmetic]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserCosmetic copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    int? cosmeticItemId,
    int? pricePaid,
    DateTime? purchasedAt,
  }) {
    return UserCosmetic(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      cosmeticItemId: cosmeticItemId ?? this.cosmeticItemId,
      pricePaid: pricePaid ?? this.pricePaid,
      purchasedAt: purchasedAt ?? this.purchasedAt,
    );
  }
}
