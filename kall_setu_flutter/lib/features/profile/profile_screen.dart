// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../core/theme/kaal_setu_transitions.dart';
import '../../providers/auth_providers.dart';
import '../../providers/challenge_providers.dart';
import '../../providers/client_provider.dart';
import '../../providers/collection_providers.dart';
import '../../providers/discovery_providers.dart';
import '../../providers/heritage_providers.dart';
import '../../providers/preferences_providers.dart';
import '../../providers/shop_leaderboard_providers.dart';
import '../../widgets/avatar_badge.dart';
import '../../widgets/glass_surface.dart';
import '../../widgets/jali_pattern_painter.dart';
import '../../widgets/state_views.dart';
import '../auth/auth_sheet.dart';
import '../leaderboard/leaderboard_screen.dart';
import '../security/two_factor_sheet.dart';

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

  Future<void> _editDisplayName(
    BuildContext context,
    WidgetRef ref,
    String currentName,
  ) async {
    final ctrl = TextEditingController(text: currentName);
    String? error;
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: KaalSetuColors.midnightSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: BorderSide(color: KaalSetuColors.gold.withValues(alpha: 0.4)),
          ),
          title: const Text(
            'Edit Explorer Name',
            style: TextStyle(color: KaalSetuColors.goldLight),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ctrl,
                maxLength: 24,
                autofocus: true,
                style: const TextStyle(color: KaalSetuColors.parchment),
                decoration: InputDecoration(
                  hintText: 'e.g., Rohan Explorer',
                  errorText: error,
                ),
              ),
              const Text(
                '3–24 characters. Letters, numbers, spaces, dots, hyphens, or underscores.',
                style: TextStyle(
                  color: KaalSetuColors.inkLightMuted,
                  fontSize: 11.2,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final text = ctrl.text.trim();
                try {
                  final client = ref.read(serverpodClientProvider);
                  await client.shop.updateDisplayName(text);
                  ref.invalidate(walletSummaryProvider);
                  ref.invalidate(leaderboardProvider);
                  if (dialogCtx.mounted) Navigator.of(dialogCtx).pop(true);
                } catch (e) {
                  setDialogState(() {
                    error = 'Use 3–24 letters, numbers, spaces, _ . or -.';
                  });
                }
              },
              child: const Text('Save Name'),
            ),
          ],
        ),
      ),
    );
    ctrl.dispose();
    if (saved == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Explorer name updated!')),
      );
    }
  }

  Future<void> _showAvatarPicker(
    BuildContext context,
    WidgetRef ref,
    String activeFrame,
    bool lowPower,
  ) async {
    final items = ref.read(shopCatalogProvider).asData?.value ?? [];
    final avatars = items
        .where((s) => s.item.type == 'avatar' && s.isOwned)
        .toList();
    if (avatars.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Open the Shop tab to unlock and equip avatars.'),
          ),
        );
      }
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetCtx) => GlassSurface(
        lowPower: lowPower,
        blurSigma: 18,
        opacity: 0.9,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: KaalSetuColors.gold.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Choose Your Avatar',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              'Tap any unlocked avatar to equip it across the map and leaderboard.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 12.2,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final entry in avatars)
                  GestureDetector(
                    onTap: () async {
                      try {
                        final client = ref.read(serverpodClientProvider);
                        await client.shop.equipItem(entry.item.id!);
                        ref.invalidate(walletSummaryProvider);
                        ref.invalidate(shopCatalogProvider);
                        ref.invalidate(leaderboardProvider);
                        if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                      } catch (_) {
                        // Ignore gracefully
                      }
                    },
                    child: Container(
                      width: 96,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: entry.isEquipped
                            ? KaalSetuColors.gold.withValues(alpha: 0.2)
                            : KaalSetuColors.midnightSurface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: entry.isEquipped
                              ? KaalSetuColors.goldLight
                              : KaalSetuColors.gold.withValues(alpha: 0.25),
                          width: entry.isEquipped ? 1.8 : 1.0,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AvatarBadge(
                            avatarKey: entry.item.visualKey,
                            frameKey: activeFrame,
                            size: 46,
                            showGlow: !lowPower,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            entry.item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: KaalSetuColors.parchment,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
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
    final wallet = ref.watch(walletSummaryProvider).asData?.value;
    final appearance = wallet?.appearance;
    final themeMode = ref.watch(themeModeProvider);
    final lowPower = ref.watch(lowPowerModeProvider);
    final twoFactor = ref.watch(twoFactorStatusProvider).asData?.value;

    return progressAsync.when(
      loading: () =>
          const KaalSetuLoadingView(message: 'Loading explorer profile…'),
      error: (_, _) => KaalSetuErrorView(
        title: 'Could not load profile',
        message: 'Check your connection and try again.',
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
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 110),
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
              // Hero Rank Card (Translucent Glassmorphic Surface)
              GlassSurface(
                lowPower: lowPower,
                blurSigma: 14,
                opacity: 0.72,
                borderRadius: BorderRadius.circular(24),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () => _showAvatarPicker(
                        context,
                        ref,
                        appearance?.frameKey ?? 'brass',
                        lowPower,
                      ),
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          AvatarBadge(
                            avatarKey: appearance?.avatarKey ?? 'compass',
                            frameKey: appearance?.frameKey ?? 'brass',
                            size: 74,
                            showGlow: !lowPower,
                          ),
                          Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: KaalSetuColors.gold,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: KaalSetuColors.midnight,
                                width: 1.8,
                              ),
                            ),
                            child: const Icon(
                              Icons.edit_rounded,
                              size: 13,
                              color: KaalSetuColors.midnight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            appearance?.displayName ?? progress.explorerRank,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(color: KaalSetuColors.parchment),
                          ),
                        ),
                        const SizedBox(width: 6),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          tooltip: 'Edit display name',
                          onPressed: () => _editDisplayName(
                            context,
                            ref,
                            appearance?.displayName ?? progress.explorerRank,
                          ),
                          icon: const Icon(
                            Icons.edit_outlined,
                            size: 18,
                            color: KaalSetuColors.goldLight,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${appearance?.titleKey ?? progress.explorerRank} • '
                      '${progress.explorerRank}',
                      style: const TextStyle(
                        color: KaalSetuColors.inkLightMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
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
              const SizedBox(height: 18),
              // Controls, Leaderboard & Security
              Material(
                color: Theme.of(context).colorScheme.surface,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: KaalSetuColors.gold.withValues(alpha: 0.28),
                  ),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.face_retouching_natural_rounded,
                        color: KaalSetuColors.goldLight,
                      ),
                      title: const Text('Change Avatar'),
                      subtitle: const Text(
                        'Pick from 10 heritage avatars (4 free starters)',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _showAvatarPicker(
                        context,
                        ref,
                        appearance?.frameKey ?? 'brass',
                        lowPower,
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.badge_outlined,
                        color: KaalSetuColors.gold,
                      ),
                      title: const Text('Edit Display Name'),
                      subtitle: Text(
                        appearance?.displayName ?? progress.explorerRank,
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => _editDisplayName(
                        context,
                        ref,
                        appearance?.displayName ?? progress.explorerRank,
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.leaderboard_rounded,
                        color: KaalSetuColors.gold,
                      ),
                      title: const Text('Explorer Leaderboard'),
                      subtitle: const Text(
                        'Verified online rankings (demo excluded)',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.of(context).push(
                        kaalSetuRoute<void>(const LeaderboardScreen()),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.security_rounded,
                        color: KaalSetuColors.discoveredEmerald,
                      ),
                      title: const Text('Two-Factor Security (TOTP)'),
                      subtitle: Text(
                        (twoFactor?.isEnabled ?? false)
                            ? 'Enabled • ${twoFactor?.remainingRecoveryCodes ?? 0} recovery codes left'
                            : 'Protect your account with an authenticator app',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => showTwoFactorSheet(context),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: Icon(
                        themeMode == ThemeMode.dark
                            ? Icons.dark_mode_rounded
                            : Icons.light_mode_rounded,
                        color: KaalSetuColors.gold,
                      ),
                      title: const Text('Dark Mode'),
                      subtitle: const Text(
                        'Switch between midnight & sunlit parchment themes',
                      ),
                      value: themeMode == ThemeMode.dark,
                      onChanged: (_) =>
                          ref.read(themeModeProvider.notifier).toggle(),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(
                        Icons.battery_saver_rounded,
                        color: KaalSetuColors.sandstone,
                      ),
                      title: const Text('Low-Power Mode'),
                      subtitle: const Text(
                        'Disables 3D tilt, map tints & reduces sensor sampling',
                      ),
                      value: lowPower,
                      onChanged: (v) =>
                          ref.read(lowPowerModeProvider.notifier).setEnabled(v),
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
