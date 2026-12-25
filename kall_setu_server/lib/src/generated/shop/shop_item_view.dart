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
import '../shop/cosmetic_item.dart' as _iy0pfsnn;

/// Safe shop catalog view combining item metadata with caller ownership.
abstract class ShopItemView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ShopItemView._({
    required this.item,
    required this.isOwned,
    required this.isEquipped,
  });

  factory ShopItemView({
    required _iy0pfsnn.CosmeticItem item,
    required bool isOwned,
    required bool isEquipped,
  }) = _ShopItemViewImpl;

  factory ShopItemView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ShopItemView(
      item: _izj41rkc.Protocol().deserialize<_iy0pfsnn.CosmeticItem>(
        jsonSerialization['item'],
      ),
      isOwned: _is.BoolJsonExtension.fromJson(jsonSerialization['isOwned']),
      isEquipped: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isEquipped'],
      ),
    );
  }

  _iy0pfsnn.CosmeticItem item;

  bool isOwned;

  bool isEquipped;

  /// Returns a shallow copy of this [ShopItemView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ShopItemView copyWith({
    _iy0pfsnn.CosmeticItem? item,
    bool? isOwned,
    bool? isEquipped,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ShopItemView',
      'item': item.toJson(),
      'isOwned': isOwned,
      'isEquipped': isEquipped,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ShopItemView',
      'item': item.toJsonForProtocol(),
      'isOwned': isOwned,
      'isEquipped': isEquipped,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _ShopItemViewImpl extends ShopItemView {
  _ShopItemViewImpl({
    required _iy0pfsnn.CosmeticItem item,
    required bool isOwned,
    required bool isEquipped,
  }) : super._(
         item: item,
         isOwned: isOwned,
         isEquipped: isEquipped,
       );

  /// Returns a shallow copy of this [ShopItemView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ShopItemView copyWith({
    _iy0pfsnn.CosmeticItem? item,
    bool? isOwned,
    bool? isEquipped,
  }) {
    return ShopItemView(
      item: item ?? this.item.copyWith(),
      isOwned: isOwned ?? this.isOwned,
      isEquipped: isEquipped ?? this.isEquipped,
    );
  }
}
