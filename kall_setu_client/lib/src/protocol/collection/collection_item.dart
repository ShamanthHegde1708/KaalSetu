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

/// Gallery item combining artifact metadata with caller ownership status.
abstract class CollectionItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CollectionItem._({
    required this.artifact,
    required this.placeTitle,
    required this.placeRegion,
    required this.isCollected,
    this.collectedAt,
  });

  factory CollectionItem({
    required _iyqq07vl.Artifact artifact,
    required String placeTitle,
    required String placeRegion,
    required bool isCollected,
    DateTime? collectedAt,
  }) = _CollectionItemImpl;

  factory CollectionItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return CollectionItem(
      artifact: _ivnhng30.Protocol().deserialize<_iyqq07vl.Artifact>(
        jsonSerialization['artifact'],
      ),
      placeTitle: jsonSerialization['placeTitle'] as String,
      placeRegion: jsonSerialization['placeRegion'] as String,
      isCollected: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCollected'],
      ),
      collectedAt: jsonSerialization['collectedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['collectedAt'],
            ),
    );
  }

  _iyqq07vl.Artifact artifact;

  String placeTitle;

  String placeRegion;

  bool isCollected;

  DateTime? collectedAt;

  /// Returns a shallow copy of this [CollectionItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CollectionItem copyWith({
    _iyqq07vl.Artifact? artifact,
    String? placeTitle,
    String? placeRegion,
    bool? isCollected,
    DateTime? collectedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollectionItem',
      'artifact': artifact.toJson(),
      'placeTitle': placeTitle,
      'placeRegion': placeRegion,
      'isCollected': isCollected,
      if (collectedAt != null) 'collectedAt': collectedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollectionItem',
      'artifact': artifact.toJsonForProtocol(),
      'placeTitle': placeTitle,
      'placeRegion': placeRegion,
      'isCollected': isCollected,
      if (collectedAt != null) 'collectedAt': collectedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CollectionItemImpl extends CollectionItem {
  _CollectionItemImpl({
    required _iyqq07vl.Artifact artifact,
    required String placeTitle,
    required String placeRegion,
    required bool isCollected,
    DateTime? collectedAt,
  }) : super._(
         artifact: artifact,
         placeTitle: placeTitle,
         placeRegion: placeRegion,
         isCollected: isCollected,
         collectedAt: collectedAt,
       );

  /// Returns a shallow copy of this [CollectionItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CollectionItem copyWith({
    _iyqq07vl.Artifact? artifact,
    String? placeTitle,
    String? placeRegion,
    bool? isCollected,
    DateTime? collectedAt = const _isc.$UndefinedDateTime(),
  }) {
    return CollectionItem(
      artifact: artifact ?? this.artifact.copyWith(),
      placeTitle: placeTitle ?? this.placeTitle,
      placeRegion: placeRegion ?? this.placeRegion,
      isCollected: isCollected ?? this.isCollected,
      collectedAt: collectedAt is _isc.UndefinedSentinel
          ? this.collectedAt
          : collectedAt,
    );
  }
}
