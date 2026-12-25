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

/// Outcome of verifying, enabling, or disabling two-factor authentication.
abstract class TwoFactorVerifyResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TwoFactorVerifyResult._({
    required this.success,
    required this.message,
    this.recoveryCodes,
  });

  factory TwoFactorVerifyResult({
    required bool success,
    required String message,
    List<String>? recoveryCodes,
  }) = _TwoFactorVerifyResultImpl;

  factory TwoFactorVerifyResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TwoFactorVerifyResult(
      success: _isc.BoolJsonExtension.fromJson(jsonSerialization['success']),
      message: jsonSerialization['message'] as String,
      recoveryCodes: jsonSerialization['recoveryCodes'] == null
          ? null
          : _ivnhng30.Protocol().deserialize<List<String>>(
              jsonSerialization['recoveryCodes'],
            ),
    );
  }

  bool success;

  String message;

  List<String>? recoveryCodes;

  /// Returns a shallow copy of this [TwoFactorVerifyResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TwoFactorVerifyResult copyWith({
    bool? success,
    String? message,
    List<String>? recoveryCodes = const _isc.$UndefinedList<String>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TwoFactorVerifyResult',
      'success': success,
      'message': message,
      if (recoveryCodes != null) 'recoveryCodes': recoveryCodes?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TwoFactorVerifyResult',
      'success': success,
      'message': message,
      if (recoveryCodes != null) 'recoveryCodes': recoveryCodes?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TwoFactorVerifyResultImpl extends TwoFactorVerifyResult {
  _TwoFactorVerifyResultImpl({
    required bool success,
    required String message,
    List<String>? recoveryCodes,
  }) : super._(
         success: success,
         message: message,
         recoveryCodes: recoveryCodes,
       );

  /// Returns a shallow copy of this [TwoFactorVerifyResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TwoFactorVerifyResult copyWith({
    bool? success,
    String? message,
    List<String>? recoveryCodes = const _isc.$UndefinedList<String>(),
  }) {
    return TwoFactorVerifyResult(
      success: success ?? this.success,
      message: message ?? this.message,
      recoveryCodes: recoveryCodes is _isc.UndefinedSentinel
          ? this.recoveryCodes?.map((e0) => e0).toList()
          : recoveryCodes,
    );
  }
}
