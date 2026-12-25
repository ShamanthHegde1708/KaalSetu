// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../providers/shop_leaderboard_providers.dart';
import '../../widgets/avatar_badge.dart';
import '../../widgets/state_views.dart';

/// Public-safe online leaderboard displaying only display names, avatars,
/// titles, and server-verified scores (demo movement is excluded).
class LeaderboardScreen extends ConsumerWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesAsync = ref.watch(leaderboardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorer Leaderboard'),
        actions: [
          IconButton(
            tooltip: 'Refresh leaderboard',
            onPressed: () => ref.invalidate(leaderboardProvider),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: entriesAsync.when(
        loading: () =>
            const KaalSetuLoadingView(message: 'Loading leaderboard…'),
        error: (_, _) => KaalSetuErrorView(
          title: 'Leaderboard unavailable',
          message: 'Check your connection and try again.',
          onRetry: () => ref.invalidate(leaderboardProvider),
        ),
        data: (entries) {
          if (entries.isEmpty) {
            return const KaalSetuEmptyView(
              title: 'No ranked explorers yet',
              description:
                  'Discover real Indian heritage sites or complete quizzes to '
                  'appear on the leaderboard. Demo mode never earns points.',
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(leaderboardProvider);
              await ref.read(leaderboardProvider.future);
            },
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              itemCount: entries.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: KaalSetuColors.gold.withValues(alpha: 0.25),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          size: 18,
                          color: KaalSetuColors.gold,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Verified online points only. Demo joystick '
                            'movement never counts. Emails & locations stay private.',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final e = entries[index - 1];
                return Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: e.isCurrentUser
                          ? KaalSetuColors.discoveredEmerald
                          : KaalSetuColors.gold.withValues(alpha: 0.22),
                      width: e.isCurrentUser ? 1.8 : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 30,
                        child: Text(
                          '#${e.rank}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            color: e.rank <= 3
                                ? KaalSetuColors.gold
                                : Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      AvatarBadge(
                        avatarKey: e.avatarKey,
                        frameKey: e.frameKey,
                        size: 42,
                        showGlow: e.rank <= 3,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              e.isCurrentUser
                                  ? '${e.displayName} (You)'
                                  : e.displayName,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              '${e.titleLabel ?? 'Explorer'} • '
                              '${e.discoveredCount} sites • '
                              '${e.challengeCount} quizzes',
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.copyWith(fontSize: 11.5),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${e.totalPoints} pts',
                        style: const TextStyle(
                          color: KaalSetuColors.gold,
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
