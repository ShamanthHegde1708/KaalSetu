// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../providers/auth_providers.dart';
import '../../providers/client_provider.dart';
import '../../providers/shop_leaderboard_providers.dart';
import '../../widgets/avatar_badge.dart';
import '../../widgets/jali_pattern_painter.dart';
import '../../widgets/state_views.dart';
import '../auth/auth_sheet.dart';

/// Server-authoritative Cosmetic Shop & customizable Avatar Studio.
class ShopScreen extends ConsumerStatefulWidget {
  const ShopScreen({super.key});

  @override
  ConsumerState<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends ConsumerState<ShopScreen> {
  String _selectedType = 'avatar';
  int? _busyItemId;

  static const _tabs = [
    ('avatar', 'Avatars', Icons.face_rounded),
    ('frame', 'Frames', Icons.filter_tilt_shift_rounded),
    ('title', 'Titles', Icons.badge_outlined),
    ('marker', 'Markers', Icons.location_on_rounded),
  ];

  Future<void> _purchase(ShopItemView view) async {
    if (_busyItemId != null) return;
    setState(() => _busyItemId = view.item.id);
    try {
      final client = ref.read(serverpodClientProvider);
      await client.shop.purchaseItem(view.item.id!);
      ref.invalidate(walletSummaryProvider);
      ref.invalidate(shopCatalogProvider);
      ref.invalidate(leaderboardProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Purchased & equipped ${view.item.name}!'),
            backgroundColor: KaalSetuColors.discoveredEmerald,
          ),
        );
      }
    } on HeritageAccessException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.message),
            backgroundColor: KaalSetuColors.errorCrimson,
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Purchase failed. Please check your connection.'),
            backgroundColor: KaalSetuColors.errorCrimson,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busyItemId = null);
    }
  }

  Future<void> _equip(ShopItemView view) async {
    if (_busyItemId != null) return;
    setState(() => _busyItemId = view.item.id);
    try {
      final client = ref.read(serverpodClientProvider);
      await client.shop.equipItem(view.item.id!);
      ref.invalidate(walletSummaryProvider);
      ref.invalidate(shopCatalogProvider);
      ref.invalidate(leaderboardProvider);
    } on HeritageAccessException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not equip item right now.')),
        );
      }
    } finally {
      if (mounted) setState(() => _busyItemId = null);
    }
  }

  Future<void> _editDisplayName(String currentName) async {
    final controller = TextEditingController(text: currentName);
    final saved = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Explorer Name'),
        content: TextField(
          controller: controller,
          maxLength: 24,
          decoration: const InputDecoration(
            hintText: 'Letters, numbers, spaces (3–24 chars)',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (saved == null || saved.trim().isEmpty) return;

    try {
      final client = ref.read(serverpodClientProvider);
      await client.shop.updateDisplayName(saved);
      ref.invalidate(walletSummaryProvider);
      ref.invalidate(leaderboardProvider);
    } on HeritageAccessException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not update display name.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSignedIn = ref.watch(isSignedInProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (isDark)
            CustomPaint(
              painter: JaliPatternPainter(
                color: KaalSetuColors.gold.withValues(alpha: 0.05),
                cellSize: 44,
              ),
            ),
          SafeArea(
            child: isSignedIn ? _buildShop(context) : _buildSignedOut(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSignedOut(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: KaalSetuColors.gold.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AvatarBadge(
                avatarKey: 'peacock',
                frameKey: 'gilded',
                size: 76,
              ),
              const SizedBox(height: 16),
              Text(
                'Heritage Boutique',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in to spend real earned exploration points on original '
                'avatars, frames, titles, and live map markers.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final ok = await showKaalSetuAuthSheet(context);
                    if (ok) {
                      ref.invalidate(walletSummaryProvider);
                      ref.invalidate(shopCatalogProvider);
                    }
                  },
                  icon: const Icon(Icons.login_rounded),
                  label: const Text('Sign In to Shop'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShop(BuildContext context) {
    final walletAsync = ref.watch(walletSummaryProvider);
    final catalogAsync = ref.watch(shopCatalogProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return catalogAsync.when(
      loading: () => const KaalSetuLoadingView(message: 'Loading cosmetics…'),
      error: (_, _) => KaalSetuErrorView(
        title: 'Could not load shop',
        message: 'Check your connection and try again.',
        onRetry: () {
          ref.invalidate(walletSummaryProvider);
          ref.invalidate(shopCatalogProvider);
        },
      ),
      data: (catalog) {
        final wallet = walletAsync.asData?.value;
        final appearance = wallet?.appearance;
        final filtered = catalog
            .where((c) => c.item.type == _selectedType)
            .toList();

        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(walletSummaryProvider);
            ref.invalidate(shopCatalogProvider);
            await ref.read(shopCatalogProvider.future);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
            children: [
              Text(
                'COSMETIC SHOP',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: isDark
                      ? KaalSetuColors.gold
                      : KaalSetuColors.sandstoneDeep,
                  letterSpacing: 2.0,
                  fontSize: 11.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Avatar Studio',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 14),
              if (wallet != null && appearance != null)
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: KaalSetuColors.gold.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    children: [
                      AvatarBadge(
                        avatarKey: appearance.avatarKey,
                        frameKey: appearance.frameKey,
                        size: 64,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    appearance.displayName,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ),
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  tooltip: 'Edit display name',
                                  onPressed: () =>
                                      _editDisplayName(appearance.displayName),
                                  icon: const Icon(
                                    Icons.edit_rounded,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              appearance.titleKey,
                              style: TextStyle(
                                color: isDark
                                    ? KaalSetuColors.goldLight
                                    : KaalSetuColors.sandstoneDeep,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Available: ${wallet.availablePoints} pts  '
                              '(Spent: ${wallet.spentPoints})',
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _tabs.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final tab = _tabs[index];
                    final active = _selectedType == tab.$1;
                    return ChoiceChip(
                      selected: active,
                      avatar: Icon(tab.$3, size: 16),
                      label: Text(tab.$2),
                      onSelected: (_) => setState(() => _selectedType = tab.$1),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              for (final view in filtered) ...[
                _ShopItemCard(
                  view: view,
                  busy: _busyItemId == view.item.id,
                  availablePoints: wallet?.availablePoints ?? 0,
                  onBuy: () => _purchase(view),
                  onEquip: () => _equip(view),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _ShopItemCard extends StatelessWidget {
  final ShopItemView view;
  final bool busy;
  final int availablePoints;
  final VoidCallback onBuy;
  final VoidCallback onEquip;

  const _ShopItemCard({
    required this.view,
    required this.busy,
    required this.availablePoints,
    required this.onBuy,
    required this.onEquip,
  });

  Widget _buildPreview() {
    final item = view.item;
    switch (item.type) {
      case 'avatar':
        return AvatarBadge(
          avatarKey: item.visualKey,
          frameKey: 'brass',
          size: 48,
        );
      case 'frame':
        return AvatarBadge(
          avatarKey: 'compass',
          frameKey: item.visualKey,
          size: 48,
        );
      case 'marker':
        return CircleAvatar(
          radius: 24,
          backgroundColor: markerKeyColor(
            item.visualKey,
          ).withValues(alpha: 0.2),
          child: Icon(
            Icons.location_on_rounded,
            color: markerKeyColor(item.visualKey),
            size: 26,
          ),
        );
      default:
        return CircleAvatar(
          radius: 24,
          backgroundColor: KaalSetuColors.gold.withValues(alpha: 0.18),
          child: const Icon(
            Icons.badge_rounded,
            color: KaalSetuColors.gold,
            size: 24,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = view.item;
    final canAfford = availablePoints >= item.costPoints;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: view.isEquipped
              ? KaalSetuColors.discoveredEmerald
              : KaalSetuColors.gold.withValues(alpha: 0.28),
          width: view.isEquipped ? 1.8 : 1.0,
        ),
      ),
      child: Row(
        children: [
          _buildPreview(),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  item.description,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  '${item.rarity.toUpperCase()} • '
                  '${item.costPoints == 0 ? 'Starter' : '${item.costPoints} pts'}',
                  style: const TextStyle(
                    color: KaalSetuColors.gold,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (view.isEquipped)
            const Chip(
              label: Text('Equipped', style: TextStyle(fontSize: 11)),
            )
          else if (view.isOwned)
            ElevatedButton(
              onPressed: busy ? null : onEquip,
              child: const Text('Equip'),
            )
          else
            ElevatedButton(
              onPressed: (busy || !canAfford) ? null : onBuy,
              child: busy
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text('${item.costPoints}'),
            ),
        ],
      ),
    );
  }
}
