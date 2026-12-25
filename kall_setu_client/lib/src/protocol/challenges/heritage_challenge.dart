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

abstract class HeritageChallenge
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HeritageChallenge._({
    this.id,
    required this.slug,
    required this.heritagePlaceId,
    required this.title,
    required this.description,
    required this.question,
    required this.options,
    required this.pointsReward,
    bool? isActive,
  }) : isActive = isActive ?? true;

  factory HeritageChallenge({
    int? id,
    required String slug,
    required int heritagePlaceId,
    required String title,
    required String description,
    required String question,
    required List<String> options,
    required int pointsReward,
    bool? isActive,
  }) = _HeritageChallengeImpl;

  factory HeritageChallenge.fromJson(Map<String, dynamic> jsonSerialization) {
    return HeritageChallenge(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      heritagePlaceId: jsonSerialization['heritagePlaceId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      question: jsonSerialization['question'] as String,
      options: _ivnhng30.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
      pointsReward: jsonSerialization['pointsReward'] as int,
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

  int heritagePlaceId;

  String title;

  String description;

  String question;

  List<String> options;

  int pointsReward;

  bool isActive;

  /// Returns a shallow copy of this [HeritageChallenge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritageChallenge copyWith({
    int? id,
    String? slug,
    int? heritagePlaceId,
    String? title,
    String? description,
    String? question,
    List<String>? options,
    int? pointsReward,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageChallenge',
      if (id != null) 'id': id,
      'slug': slug,
      'heritagePlaceId': heritagePlaceId,
      'title': title,
      'description': description,
      'question': question,
      'options': options.toJson(),
      'pointsReward': pointsReward,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageChallenge',
      if (id != null) 'id': id,
      'slug': slug,
      'heritagePlaceId': heritagePlaceId,
      'title': title,
      'description': description,
      'question': question,
      'options': options.toJson(),
      'pointsReward': pointsReward,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HeritageChallengeImpl extends HeritageChallenge {
  _HeritageChallengeImpl({
    int? id,
    required String slug,
    required int heritagePlaceId,
    required String title,
    required String description,
    required String question,
    required List<String> options,
    required int pointsReward,
    bool? isActive,
  }) : super._(
         id: id,
         slug: slug,
         heritagePlaceId: heritagePlaceId,
         title: title,
         description: description,
         question: question,
         options: options,
         pointsReward: pointsReward,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [HeritageChallenge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritageChallenge copyWith({
    Object? id = _Undefined,
    String? slug,
    int? heritagePlaceId,
    String? title,
    String? description,
    String? question,
    List<String>? options,
    int? pointsReward,
    bool? isActive,
  }) {
    return HeritageChallenge(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      heritagePlaceId: heritagePlaceId ?? this.heritagePlaceId,
      title: title ?? this.title,
      description: description ?? this.description,
      question: question ?? this.question,
      options: options ?? this.options.map((e0) => e0).toList(),
      pointsReward: pointsReward ?? this.pointsReward,
      isActive: isActive ?? this.isActive,
    );
  }
}
