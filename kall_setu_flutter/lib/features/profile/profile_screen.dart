// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../providers/auth_providers.dart';
import '../../providers/challenge_providers.dart';
import '../../providers/collection_providers.dart';
import '../../providers/discovery_providers.dart';
import '../../providers/heritage_providers.dart';
import '../../widgets/jali_pattern_painter.dart';
import '../../widgets/state_views.dart';
import '../auth/auth_sheet.dart';

/// Explorer Profile & Progress screen displaying points breakdown, rank,
/// discovery history, and challenge completions from PostgreSQL.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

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
                  Color(0xFF162439),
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
                ? _buildProfile(context, ref)
                : _buildSignedOut(context, ref),
          ),
        ],
      ),
    );
  }

  Widget _buildSignedOut(BuildContext context, WidgetRef ref) {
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
              const Icon(
                Icons.person_outline_rounded,
                color: KaalSetuColors.goldLight,
                size: 48,
              ),
              const SizedBox(height: 14),
              Text(
                'Explorer Profile',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: KaalSetuColors.goldLight,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in to save your discovered landmarks, cultural artifacts, '
                'quiz completions, and total score across devices.',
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
                      ref.invalidate(myDiscoveriesProvider);
                      ref.invalidate(myCollectionProvider);
                      ref.invalidate(myProgressProvider);
                      ref.invalidate(myAvailableChallengesProvider);
                      ref.invalidate(myChallengeCompletionsProvider);
                    }
                  },
                  icon: const Icon(Icons.login_rounded),
                  label: const Text('Sign In'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfile(BuildContext context, WidgetRef ref) {
    final progressAsync = ref.watch(myProgressProvider);
    final discoveries = ref.watch(myDiscoveriesProvider).asData?.value ?? [];
    final completions =
        ref.watch(myChallengeCompletionsProvider).asData?.value ?? [];
    final allPlaces = ref.watch(allHeritagePlacesProvider).asData?.value ?? [];
    final placeTitleById = {for (final p in allPlaces) p.id: p.title};
    final availableChallenges =
        ref.watch(myAvailableChallengesProvider).asData?.value ?? [];
    final challengeTitleById = {
      for (final ch in availableChallenges) ch.id: ch.title,
    };

    return progressAsync.when(
      loading: () =>
          const KaalSetuLoadingView(message: 'Loading explorer profile…'),
      error: (error, _) => KaalSetuErrorView(
        title: 'Could not load profile',
        message: 'Check your Serverpod connection and retry.\n($error)',
        onRetry: () {
          ref.invalidate(myProgressProvider);
          ref.invalidate(myDiscoveriesProvider);
          ref.invalidate(myChallengeCompletionsProvider);
        },
      ),
      data: (progress) {
        if (progress == null) return _buildSignedOut(context, ref);
        final ratio = progress.totalPlaces > 0
            ? (progress.discoveredPlaces / progress.totalPlaces).clamp(0.0, 1.0)
            : 0.0;

        return RefreshIndicator(
          color: KaalSetuColors.gold,
          backgroundColor: KaalSetuColors.midnightSurface,
          onRefresh: () async {
            ref.invalidate(myProgressProvider);
            ref.invalidate(myDiscoveriesProvider);
            ref.invalidate(myChallengeCompletionsProvider);
            await ref.read(myProgressProvider.future);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 32),
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'EXPLORER RECORD',
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                color: KaalSetuColors.gold,
                                letterSpacing: 2.0,
                                fontSize: 11.5,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Profile & Progress',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Sign Out',
                    onPressed: () async {
                      await ref.read(isSignedInProvider.notifier).signOut();
                      ref.invalidate(myDiscoveriesProvider);
                      ref.invalidate(myCollectionProvider);
                      ref.invalidate(myProgressProvider);
                      ref.invalidate(myAvailableChallengesProvider);
                      ref.invalidate(myChallengeCompletionsProvider);
                    },
                    icon: const Icon(
                      Icons.logout_rounded,
                      color: KaalSetuColors.sandstone,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Hero Rank Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      KaalSetuColors.midnightElevated,
                      Color(0xFF2B2019),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: KaalSetuColors.gold.withValues(alpha: 0.45),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: KaalSetuColors.gold.withValues(alpha: 0.16),
                        border: Border.all(
                          color: KaalSetuColors.gold,
                          width: 2.0,
                        ),
                      ),
                      child: const Icon(
                        Icons.temple_hindu_rounded,
                        color: KaalSetuColors.goldLight,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      progress.explorerRank,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: KaalSetuColors.parchment),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${progress.totalPoints} Total Points',
                      style: const TextStyle(
                        color: KaalSetuColors.goldLight,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: ratio,
                        minHeight: 8,
                        backgroundColor: KaalSetuColors.midnight,
                        valueColor: const AlwaysStoppedAnimation(
                          KaalSetuColors.gold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _BreakdownTile(
                          label: 'Discoveries',
                          value:
                              '${progress.discoveredPlaces}/${progress.totalPlaces}',
                          sub: '${progress.discoveryPoints} pts',
                        ),
                        const SizedBox(width: 8),
                        _BreakdownTile(
                          label: 'Artifacts',
                          value:
                              '${progress.collectedArtifacts}/${progress.totalArtifacts}',
                          sub: '${progress.artifactPoints} pts',
                        ),
                        const SizedBox(width: 8),
                        _BreakdownTile(
                          label: 'Challenges',
                          value: '${completions.length}',
                          sub: '${progress.challengePoints} pts',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'Discovery History',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              if (discoveries.isEmpty)
                const _SimpleEmptyTile(
                  text: 'No discoveries recorded yet. Explore India to begin!',
                )
              else
                for (final d in discoveries) ...[
                  _HistoryTile(
                    icon: Icons.verified_rounded,
                    color: KaalSetuColors.discoveredEmerald,
                    title:
                        placeTitleById[d.heritagePlaceId] ??
                        'Heritage Landmark #${d.heritagePlaceId}',
                    subtitle:
                        '${d.discoveryMethod == 'dev_demo' ? 'Dev Demo' : 'GPS Verified'} • '
                        '${_formatDate(d.discoveredAt)}',
                    points: '+${d.awardedPoints}',
                  ),
                  const SizedBox(height: 8),
                ],
              const SizedBox(height: 18),
              Text(
                'Challenge Completions',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              if (completions.isEmpty)
                const _SimpleEmptyTile(
                  text: 'Complete a quiz in the Challenges tab to see it here.',
                )
              else
                for (final c in completions) ...[
                  _HistoryTile(
                    icon: Icons.emoji_events_rounded,
                    color: KaalSetuColors.gold,
                    title:
                        challengeTitleById[c.challengeId] ??
                        'Challenge #${c.challengeId} Completed',
                    subtitle: _formatDate(c.completedAt),
                    points: '+${c.awardedPoints}',
                  ),
                  const SizedBox(height: 8),
                ],
            ],
          ),
        );
      },
    );
  }
}

class _BreakdownTile extends StatelessWidget {
  final String label;
  final String value;
  final String sub;

  const _BreakdownTile({
    required this.label,
    required this.value,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: KaalSetuColors.midnight.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: KaalSetuColors.gold.withValues(alpha: 0.16),
          ),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: KaalSetuColors.parchment,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: KaalSetuColors.inkLightMuted,
                fontSize: 10.5,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              sub,
              style: const TextStyle(
                color: KaalSetuColors.goldLight,
                fontSize: 10.2,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String points;

  const _HistoryTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: KaalSetuColors.midnightSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: KaalSetuColors.parchment,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: KaalSetuColors.inkLightMuted,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$points pts',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _SimpleEmptyTile extends StatelessWidget {
  final String text;

  const _SimpleEmptyTile({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: KaalSetuColors.midnightSurface.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: KaalSetuColors.gold.withValues(alpha: 0.16)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: KaalSetuColors.inkLightMuted,
          fontSize: 13,
        ),
      ),
    );
  }
}
