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

/// Safe 2FA status DTO (never exposes secrets or recovery hashes).
abstract class TwoFactorStatus
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TwoFactorStatus._({
    required this.isEnabled,
    this.enabledAt,
    required this.remainingRecoveryCodes,
    required this.isLocked,
    this.lockedUntil,
  });

  factory TwoFactorStatus({
    required bool isEnabled,
    DateTime? enabledAt,
    required int remainingRecoveryCodes,
    required bool isLocked,
    DateTime? lockedUntil,
  }) = _TwoFactorStatusImpl;

  factory TwoFactorStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return TwoFactorStatus(
      isEnabled: _is.BoolJsonExtension.fromJson(jsonSerialization['isEnabled']),
      enabledAt: jsonSerialization['enabledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['enabledAt']),
      remainingRecoveryCodes:
          jsonSerialization['remainingRecoveryCodes'] as int,
      isLocked: _is.BoolJsonExtension.fromJson(jsonSerialization['isLocked']),
      lockedUntil: jsonSerialization['lockedUntil'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lockedUntil'],
            ),
    );
  }

  bool isEnabled;

  DateTime? enabledAt;

  int remainingRecoveryCodes;

  bool isLocked;

  DateTime? lockedUntil;

  /// Returns a shallow copy of this [TwoFactorStatus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TwoFactorStatus copyWith({
    bool? isEnabled,
    DateTime? enabledAt = const _is.$UndefinedDateTime(),
    int? remainingRecoveryCodes,
    bool? isLocked,
    DateTime? lockedUntil = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TwoFactorStatus',
      'isEnabled': isEnabled,
      if (enabledAt != null) 'enabledAt': enabledAt?.toJson(),
      'remainingRecoveryCodes': remainingRecoveryCodes,
      'isLocked': isLocked,
      if (lockedUntil != null) 'lockedUntil': lockedUntil?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TwoFactorStatus',
      'isEnabled': isEnabled,
      if (enabledAt != null) 'enabledAt': enabledAt?.toJson(),
      'remainingRecoveryCodes': remainingRecoveryCodes,
      'isLocked': isLocked,
      if (lockedUntil != null) 'lockedUntil': lockedUntil?.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _TwoFactorStatusImpl extends TwoFactorStatus {
  _TwoFactorStatusImpl({
    required bool isEnabled,
    DateTime? enabledAt,
    required int remainingRecoveryCodes,
    required bool isLocked,
    DateTime? lockedUntil,
  }) : super._(
         isEnabled: isEnabled,
         enabledAt: enabledAt,
         remainingRecoveryCodes: remainingRecoveryCodes,
         isLocked: isLocked,
         lockedUntil: lockedUntil,
       );

  /// Returns a shallow copy of this [TwoFactorStatus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TwoFactorStatus copyWith({
    bool? isEnabled,
    DateTime? enabledAt = const _is.$UndefinedDateTime(),
    int? remainingRecoveryCodes,
    bool? isLocked,
    DateTime? lockedUntil = const _is.$UndefinedDateTime(),
  }) {
    return TwoFactorStatus(
      isEnabled: isEnabled ?? this.isEnabled,
      enabledAt: enabledAt is _is.UndefinedSentinel
          ? this.enabledAt
          : enabledAt,
      remainingRecoveryCodes:
          remainingRecoveryCodes ?? this.remainingRecoveryCodes,
      isLocked: isLocked ?? this.isLocked,
      lockedUntil: lockedUntil is _is.UndefinedSentinel
          ? this.lockedUntil
          : lockedUntil,
    );
  }
}
