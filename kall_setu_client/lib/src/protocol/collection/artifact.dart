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

abstract class Artifact
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Artifact._({
    this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.heritagePlaceId,
    required this.rarity,
    required this.pointsReward,
    required this.symbolKey,
    this.imageUrl,
    bool? isActive,
  }) : isActive = isActive ?? true;

  factory Artifact({
    int? id,
    required String slug,
    required String name,
    required String description,
    required int heritagePlaceId,
    required String rarity,
    required int pointsReward,
    required String symbolKey,
    String? imageUrl,
    bool? isActive,
  }) = _ArtifactImpl;

  factory Artifact.fromJson(Map<String, dynamic> jsonSerialization) {
    return Artifact(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      heritagePlaceId: jsonSerialization['heritagePlaceId'] as int,
      rarity: jsonSerialization['rarity'] as String,
      pointsReward: jsonSerialization['pointsReward'] as int,
      symbolKey: jsonSerialization['symbolKey'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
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

  int heritagePlaceId;

  String rarity;

  int pointsReward;

  String symbolKey;

  String? imageUrl;

  bool isActive;

  /// Returns a shallow copy of this [Artifact]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Artifact copyWith({
    int? id,
    String? slug,
    String? name,
    String? description,
    int? heritagePlaceId,
    String? rarity,
    int? pointsReward,
    String? symbolKey,
    String? imageUrl,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Artifact',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'heritagePlaceId': heritagePlaceId,
      'rarity': rarity,
      'pointsReward': pointsReward,
      'symbolKey': symbolKey,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Artifact',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'heritagePlaceId': heritagePlaceId,
      'rarity': rarity,
      'pointsReward': pointsReward,
      'symbolKey': symbolKey,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ArtifactImpl extends Artifact {
  _ArtifactImpl({
    int? id,
    required String slug,
    required String name,
    required String description,
    required int heritagePlaceId,
    required String rarity,
    required int pointsReward,
    required String symbolKey,
    String? imageUrl,
    bool? isActive,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         description: description,
         heritagePlaceId: heritagePlaceId,
         rarity: rarity,
         pointsReward: pointsReward,
         symbolKey: symbolKey,
         imageUrl: imageUrl,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [Artifact]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Artifact copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? description,
    int? heritagePlaceId,
    String? rarity,
    int? pointsReward,
    String? symbolKey,
    Object? imageUrl = _Undefined,
    bool? isActive,
  }) {
    return Artifact(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      heritagePlaceId: heritagePlaceId ?? this.heritagePlaceId,
      rarity: rarity ?? this.rarity,
      pointsReward: pointsReward ?? this.pointsReward,
      symbolKey: symbolKey ?? this.symbolKey,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      isActive: isActive ?? this.isActive,
    );
  }
}
