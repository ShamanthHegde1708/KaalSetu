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

abstract class CosmeticItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CosmeticItem._({
    this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.type,
    required this.costPoints,
    required this.rarity,
    required this.visualKey,
    bool? isActive,
  }) : isActive = isActive ?? true;

  factory CosmeticItem({
    int? id,
    required String slug,
    required String name,
    required String description,
    required String type,
    required int costPoints,
    required String rarity,
    required String visualKey,
    bool? isActive,
  }) = _CosmeticItemImpl;

  factory CosmeticItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return CosmeticItem(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      type: jsonSerialization['type'] as String,
      costPoints: jsonSerialization['costPoints'] as int,
      rarity: jsonSerialization['rarity'] as String,
      visualKey: jsonSerialization['visualKey'] as String,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String name;

  String description;

  String type;

  int costPoints;

  String rarity;

  String visualKey;

  bool isActive;

  /// Returns a shallow copy of this [CosmeticItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CosmeticItem copyWith({
    int? id,
    String? slug,
    String? name,
    String? description,
    String? type,
    int? costPoints,
    String? rarity,
    String? visualKey,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CosmeticItem',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'type': type,
      'costPoints': costPoints,
      'rarity': rarity,
      'visualKey': visualKey,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CosmeticItem',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'type': type,
      'costPoints': costPoints,
      'rarity': rarity,
      'visualKey': visualKey,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CosmeticItemImpl extends CosmeticItem {
  _CosmeticItemImpl({
    int? id,
    required String slug,
    required String name,
    required String description,
    required String type,
    required int costPoints,
    required String rarity,
    required String visualKey,
    bool? isActive,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         description: description,
         type: type,
         costPoints: costPoints,
         rarity: rarity,
         visualKey: visualKey,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [CosmeticItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CosmeticItem copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? description,
    String? type,
    int? costPoints,
    String? rarity,
    String? visualKey,
    bool? isActive,
  }) {
    return CosmeticItem(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      type: type ?? this.type,
      costPoints: costPoints ?? this.costPoints,
      rarity: rarity ?? this.rarity,
      visualKey: visualKey ?? this.visualKey,
      isActive: isActive ?? this.isActive,
    );
  }
}
