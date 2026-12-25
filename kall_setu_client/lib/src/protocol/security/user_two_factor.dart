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

abstract class UserTwoFactor
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserTwoFactor._({
    this.id,
    required this.userId,
    bool? isEnabled,
    this.enabledAt,
    int? failedAttempts,
    this.lockedUntil,
    this.lastUsedTimeStep,
  }) : isEnabled = isEnabled ?? false,
       failedAttempts = failedAttempts ?? 0;

  factory UserTwoFactor({
    int? id,
    required _isc.UuidValue userId,
    bool? isEnabled,
    DateTime? enabledAt,
    int? failedAttempts,
    DateTime? lockedUntil,
    int? lastUsedTimeStep,
  }) = _UserTwoFactorImpl;

  factory UserTwoFactor.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserTwoFactor(
      id: jsonSerialization['id'] as int?,
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      isEnabled: jsonSerialization['isEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isEnabled']),
      enabledAt: jsonSerialization['enabledAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['enabledAt']),
      failedAttempts: jsonSerialization['failedAttempts'] as int?,
      lockedUntil: jsonSerialization['lockedUntil'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lockedUntil'],
            ),
      lastUsedTimeStep: jsonSerialization['lastUsedTimeStep'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue userId;

  bool isEnabled;

  DateTime? enabledAt;

  int failedAttempts;

  DateTime? lockedUntil;

  int? lastUsedTimeStep;

  /// Returns a shallow copy of this [UserTwoFactor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserTwoFactor copyWith({
    int? id,
    _isc.UuidValue? userId,
    bool? isEnabled,
    DateTime? enabledAt = const _isc.$UndefinedDateTime(),
    int? failedAttempts,
    DateTime? lockedUntil = const _isc.$UndefinedDateTime(),
    int? lastUsedTimeStep,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserTwoFactor',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'isEnabled': isEnabled,
      if (enabledAt != null) 'enabledAt': enabledAt?.toJson(),
      'failedAttempts': failedAttempts,
      if (lockedUntil != null) 'lockedUntil': lockedUntil?.toJson(),
      if (lastUsedTimeStep != null) 'lastUsedTimeStep': lastUsedTimeStep,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserTwoFactor',
      if (id != null) 'id': id,
      'userId': userId.toJson(),
      'isEnabled': isEnabled,
      if (enabledAt != null) 'enabledAt': enabledAt?.toJson(),
      'failedAttempts': failedAttempts,
      if (lockedUntil != null) 'lockedUntil': lockedUntil?.toJson(),
      if (lastUsedTimeStep != null) 'lastUsedTimeStep': lastUsedTimeStep,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserTwoFactorImpl extends UserTwoFactor {
  _UserTwoFactorImpl({
    int? id,
    required _isc.UuidValue userId,
    bool? isEnabled,
    DateTime? enabledAt,
    int? failedAttempts,
    DateTime? lockedUntil,
    int? lastUsedTimeStep,
  }) : super._(
         id: id,
         userId: userId,
         isEnabled: isEnabled,
         enabledAt: enabledAt,
         failedAttempts: failedAttempts,
         lockedUntil: lockedUntil,
         lastUsedTimeStep: lastUsedTimeStep,
       );

  /// Returns a shallow copy of this [UserTwoFactor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserTwoFactor copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? userId,
    bool? isEnabled,
    DateTime? enabledAt = const _isc.$UndefinedDateTime(),
    int? failedAttempts,
    DateTime? lockedUntil = const _isc.$UndefinedDateTime(),
    Object? lastUsedTimeStep = _Undefined,
  }) {
    return UserTwoFactor(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      isEnabled: isEnabled ?? this.isEnabled,
      enabledAt: enabledAt is _isc.UndefinedSentinel
          ? this.enabledAt
          : enabledAt,
      failedAttempts: failedAttempts ?? this.failedAttempts,
      lockedUntil: lockedUntil is _isc.UndefinedSentinel
          ? this.lockedUntil
          : lockedUntil,
      lastUsedTimeStep: lastUsedTimeStep is int?
          ? lastUsedTimeStep
          : this.lastUsedTimeStep,
    );
  }
}
