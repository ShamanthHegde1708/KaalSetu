// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../providers/auth_providers.dart';
import '../../providers/collection_providers.dart';
import '../../providers/discovery_providers.dart';
import '../../widgets/artifact_medallion.dart';
import '../../widgets/jali_pattern_painter.dart';
import '../../widgets/state_views.dart';
import '../auth/auth_sheet.dart';

/// Displays the user's cultural artifact gallery and server-computed progress.
class CollectionScreen extends ConsumerWidget {
  const CollectionScreen({super.key});

  String _filterLabel(ArtifactGalleryFilter filter) {
    switch (filter) {
      case ArtifactGalleryFilter.all:
        return 'All';
      case ArtifactGalleryFilter.collected:
        return 'Collected';
      case ArtifactGalleryFilter.locked:
        return 'Locked';
      case ArtifactGalleryFilter.legendary:
        return 'Legendary';
      case ArtifactGalleryFilter.epic:
        return 'Epic';
      case ArtifactGalleryFilter.rare:
        return 'Rare';
      case ArtifactGalleryFilter.common:
        return 'Common';
    }
  }

  void _showArtifactSheet(BuildContext context, CollectionItem item) {
    final rarityColor = artifactRarityColor(item.artifact.rarity);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
        decoration: BoxDecoration(
          color: KaalSetuColors.midnight,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          border: Border.all(color: rarityColor.withValues(alpha: 0.45)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: KaalSetuColors.gold.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 22),
            ArtifactMedallion(
              symbolKey: item.artifact.symbolKey,
              rarity: item.artifact.rarity,
              isCollected: item.isCollected,
              size: 102,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: rarityColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: rarityColor.withValues(alpha: 0.5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (
                    var i = 0;
                    i < artifactRarityStars(item.artifact.rarity);
                    i++
                  )
                    Icon(Icons.star_rounded, size: 12, color: rarityColor),
                  const SizedBox(width: 5),
                  Text(
                    '${artifactRarityLabel(item.artifact.rarity)} • '
                    '+${item.artifact.pointsReward} PTS',
                    style: TextStyle(
                      color: rarityColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.7,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              item.artifact.name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: KaalSetuColors.parchment,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${item.placeTitle} • ${item.placeRegion}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: KaalSetuColors.goldLight,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              item.isCollected
                  ? item.artifact.description
                  : 'Visit ${item.placeTitle} and verify your location to break '
                        'the seal and add this artifact to your collection.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.5,
              ),
            ),
            if (item.isCollected && item.collectedAt != null) ...[
              const SizedBox(height: 14),
              Text(
                'Collected ${_formatDate(item.collectedAt!)}',
                style: const TextStyle(
                  color: Color(0xFF7BE0BF),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    final local = dt.toLocal();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${local.day} ${months[local.month - 1]} ${local.year}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSignedIn = ref.watch(isSignedInProvider);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  KaalSetuColors.midnight,
                  Color(0xFF16253A),
                  KaalSetuColors.midnight,
                ],
              ),
            ),
          ),
          CustomPaint(
            painter: JaliPatternPainter(
              color: KaalSetuColors.gold.withValues(alpha: 0.05),
              cellSize: 44,
            ),
          ),
          SafeArea(
            child: isSignedIn
                ? _buildAuthenticatedGallery(context, ref)
                : _buildSignedOutPrompt(context, ref),
          ),
        ],
      ),
    );
  }

  Widget _buildSignedOutPrompt(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: KaalSetuColors.midnightSurface.withValues(alpha: 0.94),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: KaalSetuColors.gold.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const ArtifactMedallion(
                symbolKey: 'sun_wheel',
                rarity: 'legendary',
                isCollected: true,
                size: 86,
              ),
              const SizedBox(height: 18),
              Text(
                'Artifact Vault',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: KaalSetuColors.goldLight,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in to collect unique architectural artifacts when you '
                'discover Indian heritage sites and track your exploration rank.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final ok = await showKaalSetuAuthSheet(
                      context,
                      reason:
                          'Sign in to open your personal cultural artifact gallery.',
                    );
                    if (ok) {
                      ref.invalidate(myDiscoveriesProvider);
                      ref.invalidate(myCollectionProvider);
                      ref.invalidate(myProgressProvider);
                    }
                  },
                  icon: const Icon(Icons.login_rounded),
                  label: const Text('Sign In to View Vault'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAuthenticatedGallery(BuildContext context, WidgetRef ref) {
    final collectionAsync = ref.watch(myCollectionProvider);
    final progressAsync = ref.watch(myProgressProvider);
    final selectedFilter = ref.watch(artifactGalleryFilterProvider);
    final filteredItems = ref.watch(filteredCollectionProvider);

    return collectionAsync.when(
      loading: () => const KaalSetuLoadingView(
        message: 'Opening your cultural artifact vault…',
      ),
      error: (_, _) => KaalSetuErrorView(
        title: 'Could not load artifacts',
        message: 'Check your connection and try again.',
        onRetry: () {
          ref.invalidate(myCollectionProvider);
          ref.invalidate(myProgressProvider);
        },
      ),
      data: (allItems) {
        final progress = progressAsync.asData?.value;
        return RefreshIndicator(
          color: KaalSetuColors.gold,
          backgroundColor: KaalSetuColors.midnightSurface,
          onRefresh: () async {
            ref.invalidate(myCollectionProvider);
            ref.invalidate(myProgressProvider);
            await ref.read(myCollectionProvider.future);
          },
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ARTIFACT VAULT',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: KaalSetuColors.gold,
                          letterSpacing: 2.0,
                          fontSize: 11.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Cultural Collection',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      if (progress != null) ...[
                        const SizedBox(height: 16),
                        _ProgressSummaryCard(progress: progress),
                      ],
                      if (allItems.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        _RarityBreakdownBar(items: allItems),
                      ],
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 36,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: ArtifactGalleryFilter.values.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final f = ArtifactGalleryFilter.values[index];
                            final active = selectedFilter == f;
                            return GestureDetector(
                              onTap: () => ref
                                  .read(artifactGalleryFilterProvider.notifier)
                                  .setFilter(f),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 160),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? KaalSetuColors.gold
                                      : KaalSetuColors.midnightSurface,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: active
                                        ? KaalSetuColors.goldLight
                                        : KaalSetuColors.gold.withValues(
                                            alpha: 0.28,
                                          ),
                                  ),
                                ),
                                child: Text(
                                  _filterLabel(f),
                                  style: TextStyle(
                                    fontSize: 11.8,
                                    fontWeight: FontWeight.w700,
                                    color: active
                                        ? KaalSetuColors.midnight
                                        : KaalSetuColors.parchment,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (filteredItems.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: KaalSetuEmptyView(
                    title: 'No artifacts here yet',
                    description:
                        selectedFilter == ArtifactGalleryFilter.collected
                        ? 'Discover a heritage landmark on the Explore map to '
                              'earn your first cultural artifact!'
                        : 'Try switching filters to view all artifacts.',
                    actionLabel: selectedFilter != ArtifactGalleryFilter.all
                        ? 'Show All'
                        : null,
                    onAction: selectedFilter != ArtifactGalleryFilter.all
                        ? () => ref
                              .read(artifactGalleryFilterProvider.notifier)
                              .setFilter(ArtifactGalleryFilter.all)
                        : null,
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 220,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          childAspectRatio: 0.80,
                        ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = filteredItems[index];
                        return _ArtifactGalleryCard(
                          item: item,
                          onTap: () => _showArtifactSheet(context, item),
                        );
                      },
                      childCount: filteredItems.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _ProgressSummaryCard extends StatelessWidget {
  final ExplorerProgress progress;

  const _ProgressSummaryCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    final discoveryRatio = progress.totalPlaces > 0
        ? (progress.discoveredPlaces / progress.totalPlaces).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            KaalSetuColors.midnightElevated,
            Color(0xFF282019),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: KaalSetuColors.gold.withValues(alpha: 0.42),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'EXPLORER RANK',
                      style: TextStyle(
                        color: KaalSetuColors.gold,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      progress.explorerRank,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: KaalSetuColors.parchment),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: KaalSetuColors.gold.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: KaalSetuColors.gold.withValues(alpha: 0.55),
                  ),
                ),
                child: Text(
                  '${progress.totalPoints} PTS',
                  style: const TextStyle(
                    color: KaalSetuColors.goldLight,
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: discoveryRatio,
              minHeight: 8,
              backgroundColor: KaalSetuColors.midnight.withValues(alpha: 0.8),
              valueColor: const AlwaysStoppedAnimation(KaalSetuColors.gold),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _StatChip(
                label: 'Sites',
                value: '${progress.discoveredPlaces}/${progress.totalPlaces}',
              ),
              const SizedBox(width: 10),
              _StatChip(
                label: 'Artifacts',
                value:
                    '${progress.collectedArtifacts}/${progress.totalArtifacts}',
              ),
              const SizedBox(width: 10),
              _StatChip(
                label: 'Bonus',
                value: '+${progress.artifactPoints} pts',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;

  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: KaalSetuColors.midnight.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: KaalSetuColors.gold.withValues(alpha: 0.16),
          ),
        ),
        child: Column(
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: KaalSetuColors.parchment,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: KaalSetuColors.inkLightMuted,
                fontSize: 10.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArtifactGalleryCard extends StatelessWidget {
  final CollectionItem item;
  final VoidCallback onTap;

  const _ArtifactGalleryCard({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = item.isCollected
        ? artifactRarityColor(item.artifact.rarity)
        : KaalSetuColors.inkLightMuted.withValues(alpha: 0.25);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: item.isCollected
              ? KaalSetuColors.midnightSurface
              : KaalSetuColors.midnight.withValues(alpha: 0.78),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: accent.withValues(alpha: item.isCollected ? 0.55 : 0.35),
            width: item.isCollected ? 1.4 : 1.0,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ArtifactMedallion(
              symbolKey: item.artifact.symbolKey,
              rarity: item.artifact.rarity,
              isCollected: item.isCollected,
              size: 72,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (
                  var i = 0;
                  i < artifactRarityStars(item.artifact.rarity);
                  i++
                )
                  Icon(
                    Icons.star_rounded,
                    size: 11,
                    color: item.isCollected
                        ? artifactRarityColor(item.artifact.rarity)
                        : KaalSetuColors.inkLightMuted.withValues(alpha: 0.45),
                  ),
                const SizedBox(width: 4),
                Text(
                  artifactRarityLabel(item.artifact.rarity),
                  style: TextStyle(
                    color: item.isCollected
                        ? artifactRarityColor(item.artifact.rarity)
                        : KaalSetuColors.inkLightMuted.withValues(alpha: 0.65),
                    fontSize: 9.8,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              item.artifact.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: item.isCollected
                    ? KaalSetuColors.parchment
                    : KaalSetuColors.inkLightMuted,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.isCollected
                  ? '+${item.artifact.pointsReward} pts'
                  : item.placeTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: item.isCollected
                    ? KaalSetuColors.goldLight
                    : KaalSetuColors.inkLightMuted.withValues(alpha: 0.7),
                fontSize: 11.2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RarityBreakdownBar extends StatelessWidget {
  final List<CollectionItem> items;

  const _RarityBreakdownBar({required this.items});

  @override
  Widget build(BuildContext context) {
    const tiers = ['common', 'rare', 'epic', 'legendary'];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: KaalSetuColors.midnightSurface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: KaalSetuColors.gold.withValues(alpha: 0.24),
        ),
      ),
      child: Row(
        children: [
          for (var i = 0; i < tiers.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
              child: _TierCountTile(
                rarity: tiers[i],
                collected: items
                    .where(
                      (item) =>
                          item.isCollected &&
                          item.artifact.rarity.toLowerCase() == tiers[i],
                    )
                    .length,
                total: items
                    .where(
                      (item) => item.artifact.rarity.toLowerCase() == tiers[i],
                    )
                    .length,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TierCountTile extends StatelessWidget {
  final String rarity;
  final int collected;
  final int total;

  const _TierCountTile({
    required this.rarity,
    required this.collected,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final color = artifactRarityColor(rarity);
    final label = rarity[0].toUpperCase() + rarity.substring(1);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 4),
              Text(
                '$collected/$total',
                style: TextStyle(
                  color: color,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: KaalSetuColors.inkLightMuted,
              fontSize: 9.8,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
