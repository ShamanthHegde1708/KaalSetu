import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import 'auth_providers.dart';
import 'client_provider.dart';

/// Fetches all active cosmetic shop items with caller ownership/equip state.
final shopCatalogProvider = FutureProvider<List<ShopItemView>>((ref) async {
  final isSignedIn = ref.watch(isSignedInProvider);
  if (!isSignedIn) return const <ShopItemView>[];

  final client = ref.watch(serverpodClientProvider);
  return client.shop.getShopCatalog();
});

/// Fetches server-authoritative wallet balance and equipped appearance.
final walletSummaryProvider = FutureProvider<WalletSummary?>((ref) async {
  final isSignedIn = ref.watch(isSignedInProvider);
  if (!isSignedIn) return null;

  final client = ref.watch(serverpodClientProvider);
  return client.shop.getWalletAndAppearance();
});

/// Fetches the public-safe online leaderboard (demo activity excluded server-side).
final leaderboardProvider = FutureProvider<List<LeaderboardEntry>>((ref) async {
  final client = ref.watch(serverpodClientProvider);
  return client.leaderboard.getTopExplorers(limit: 25);
});

/// Fetches non-sensitive two-factor authentication status for the caller.
final twoFactorStatusProvider = FutureProvider<TwoFactorStatus?>((ref) async {
  final isSignedIn = ref.watch(isSignedInProvider);
  if (!isSignedIn) return null;

  final client = ref.watch(serverpodClientProvider);
  return client.twoFactor.getStatus();
});
