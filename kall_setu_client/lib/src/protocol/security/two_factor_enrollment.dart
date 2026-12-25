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

/// One-time TOTP enrollment payload returned only when starting 2FA setup.
abstract class TwoFactorEnrollment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TwoFactorEnrollment._({
    required this.base32Secret,
    required this.otpauthUri,
    required this.issuer,
  });

  factory TwoFactorEnrollment({
    required String base32Secret,
    required String otpauthUri,
    required String issuer,
  }) = _TwoFactorEnrollmentImpl;

  factory TwoFactorEnrollment.fromJson(Map<String, dynamic> jsonSerialization) {
    return TwoFactorEnrollment(
      base32Secret: jsonSerialization['base32Secret'] as String,
      otpauthUri: jsonSerialization['otpauthUri'] as String,
      issuer: jsonSerialization['issuer'] as String,
    );
  }

  String base32Secret;

  String otpauthUri;

  String issuer;

  /// Returns a shallow copy of this [TwoFactorEnrollment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TwoFactorEnrollment copyWith({
    String? base32Secret,
    String? otpauthUri,
    String? issuer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TwoFactorEnrollment',
      'base32Secret': base32Secret,
      'otpauthUri': otpauthUri,
      'issuer': issuer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TwoFactorEnrollment',
      'base32Secret': base32Secret,
      'otpauthUri': otpauthUri,
      'issuer': issuer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TwoFactorEnrollmentImpl extends TwoFactorEnrollment {
  _TwoFactorEnrollmentImpl({
    required String base32Secret,
    required String otpauthUri,
    required String issuer,
  }) : super._(
         base32Secret: base32Secret,
         otpauthUri: otpauthUri,
         issuer: issuer,
       );

  /// Returns a shallow copy of this [TwoFactorEnrollment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TwoFactorEnrollment copyWith({
    String? base32Secret,
    String? otpauthUri,
    String? issuer,
  }) {
    return TwoFactorEnrollment(
      base32Secret: base32Secret ?? this.base32Secret,
      otpauthUri: otpauthUri ?? this.otpauthUri,
      issuer: issuer ?? this.issuer,
    );
  }
}
