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
import 'package:kall_setu_server/src/generated/protocol.dart' as _izj41rkc;
import 'package:serverpod/serverpod.dart' as _is;
import '../shop/user_appearance.dart' as _ic2hi8ba;

/// Server-authoritative point balance and equipped avatar appearance.
abstract class WalletSummary
    implements _is.SerializableModel, _is.ProtocolSerialization {
  WalletSummary._({
    required this.totalEarnedPoints,
    required this.spentPoints,
    required this.availablePoints,
    required this.appearance,
  });

  factory WalletSummary({
    required int totalEarnedPoints,
    required int spentPoints,
    required int availablePoints,
    required _ic2hi8ba.UserAppearance appearance,
  }) = _WalletSummaryImpl;

  factory WalletSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return WalletSummary(
      totalEarnedPoints: jsonSerialization['totalEarnedPoints'] as int,
      spentPoints: jsonSerialization['spentPoints'] as int,
      availablePoints: jsonSerialization['availablePoints'] as int,
      appearance: _izj41rkc.Protocol().deserialize<_ic2hi8ba.UserAppearance>(
        jsonSerialization['appearance'],
      ),
    );
  }

  int totalEarnedPoints;

  int spentPoints;

  int availablePoints;

  _ic2hi8ba.UserAppearance appearance;

  /// Returns a shallow copy of this [WalletSummary]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WalletSummary copyWith({
    int? totalEarnedPoints,
    int? spentPoints,
    int? availablePoints,
    _ic2hi8ba.UserAppearance? appearance,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WalletSummary',
      'totalEarnedPoints': totalEarnedPoints,
      'spentPoints': spentPoints,
      'availablePoints': availablePoints,
      'appearance': appearance.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WalletSummary',
      'totalEarnedPoints': totalEarnedPoints,
      'spentPoints': spentPoints,
      'availablePoints': availablePoints,
      'appearance': appearance.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _WalletSummaryImpl extends WalletSummary {
  _WalletSummaryImpl({
    required int totalEarnedPoints,
    required int spentPoints,
    required int availablePoints,
    required _ic2hi8ba.UserAppearance appearance,
  }) : super._(
         totalEarnedPoints: totalEarnedPoints,
         spentPoints: spentPoints,
         availablePoints: availablePoints,
         appearance: appearance,
       );

  /// Returns a shallow copy of this [WalletSummary]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WalletSummary copyWith({
    int? totalEarnedPoints,
    int? spentPoints,
    int? availablePoints,
    _ic2hi8ba.UserAppearance? appearance,
  }) {
    return WalletSummary(
      totalEarnedPoints: totalEarnedPoints ?? this.totalEarnedPoints,
      spentPoints: spentPoints ?? this.spentPoints,
      availablePoints: availablePoints ?? this.availablePoints,
      appearance: appearance ?? this.appearance.copyWith(),
    );
  }
}
