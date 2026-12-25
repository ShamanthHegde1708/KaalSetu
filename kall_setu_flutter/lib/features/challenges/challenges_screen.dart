// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../providers/auth_providers.dart';
import '../../providers/challenge_providers.dart';
import '../../providers/client_provider.dart';
import '../../providers/collection_providers.dart';
import '../../providers/discovery_providers.dart';
import '../../widgets/jali_pattern_painter.dart';
import '../../widgets/state_views.dart';
import '../auth/auth_sheet.dart';

/// Displays interactive heritage quiz challenges for discovered landmarks.
class ChallengesScreen extends ConsumerWidget {
  const ChallengesScreen({super.key});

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
                  Color(0xFF192638),
                  Color(0xFF281D1A),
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
                ? _buildChallengeFeed(context, ref)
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
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: KaalSetuColors.sandstone.withValues(alpha: 0.2),
                  border: Border.all(
                    color: KaalSetuColors.gold,
                    width: 1.8,
                  ),
                ),
                child: const Icon(
                  Icons.quiz_rounded,
                  color: KaalSetuColors.goldLight,
                  size: 34,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Heritage Challenges',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: KaalSetuColors.goldLight,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in and discover landmarks to unlock history quizzes and '
                'earn bonus points verified on Serverpod.',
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
                          'Sign in to answer heritage challenges and save rewards.',
                    );
                    if (ok) {
                      ref.invalidate(myDiscoveriesProvider);
                      ref.invalidate(myCollectionProvider);
                      ref.invalidate(myProgressProvider);
                      ref.invalidate(myAvailableChallengesProvider);
                      ref.invalidate(myChallengeCompletionsProvider);
                    }
                  },
                  icon: const Icon(Icons.login_rounded),
                  label: const Text('Sign In to Play'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChallengeFeed(BuildContext context, WidgetRef ref) {
    final challengesAsync = ref.watch(myAvailableChallengesProvider);
    final progress = ref.watch(myProgressProvider).asData?.value;

    return challengesAsync.when(
      loading: () => const KaalSetuLoadingView(
        message: 'Loading heritage challenges…',
      ),
      error: (error, _) => KaalSetuErrorView(
        title: 'Could not load challenges',
        message: 'Check your Serverpod connection and try again.\n($error)',
        onRetry: () {
          ref.invalidate(myAvailableChallengesProvider);
          ref.invalidate(myChallengeCompletionsProvider);
        },
      ),
      data: (challenges) {
        final completedCount = challenges.where((c) => c.isCompleted).length;
        return RefreshIndicator(
          color: KaalSetuColors.gold,
          backgroundColor: KaalSetuColors.midnightSurface,
          onRefresh: () async {
            ref.invalidate(myAvailableChallengesProvider);
            ref.invalidate(myChallengeCompletionsProvider);
            ref.invalidate(myProgressProvider);
            await ref.read(myAvailableChallengesProvider.future);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 32),
            children: [
              Text(
                'HERITAGE QUIZZES',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: KaalSetuColors.gold,
                  letterSpacing: 2.0,
                  fontSize: 11.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Challenges',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: KaalSetuColors.midnightSurface.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: KaalSetuColors.gold.withValues(alpha: 0.32),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.emoji_events_rounded,
                      color: KaalSetuColors.goldLight,
                      size: 30,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$completedCount / ${challenges.length} Completed',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: KaalSetuColors.parchment),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Answers are verified server-side. Repeat claims never '
                            'grant duplicate points.',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: KaalSetuColors.gold.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '+${progress?.challengePoints ?? 0} PTS',
                        style: const TextStyle(
                          color: KaalSetuColors.goldLight,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              if (challenges.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 28),
                  child: KaalSetuEmptyView(
                    title: 'No challenges unlocked yet',
                    description:
                        'Discover a heritage landmark on the Explore map to '
                        'unlock its story and historical quiz challenge!',
                  ),
                )
              else
                for (final challenge in challenges) ...[
                  _ChallengeCard(challenge: challenge),
                  const SizedBox(height: 14),
                ],
            ],
          ),
        );
      },
    );
  }
}

class _ChallengeCard extends ConsumerStatefulWidget {
  final HeritageChallengePublic challenge;

  const _ChallengeCard({required this.challenge});

  @override
  ConsumerState<_ChallengeCard> createState() => _ChallengeCardState();
}

class _ChallengeCardState extends ConsumerState<_ChallengeCard> {
  String? _selectedOption;
  bool _submitting = false;
  ChallengeSubmissionResult? _lastResult;
  String? _errorMessage;

  Future<void> _submit() async {
    final answer = _selectedOption;
    if (answer == null || _submitting) return;

    setState(() {
      _submitting = true;
      _errorMessage = null;
    });

    try {
      final client = ref.read(serverpodClientProvider);
      final result = await client.challenge.submitChallengeAnswer(
        widget.challenge.id,
        answer,
      );
      if (!mounted) return;
      setState(() {
        _lastResult = result;
      });
      if (result.isCorrect) {
        ref.invalidate(myAvailableChallengesProvider);
        ref.invalidate(myChallengeCompletionsProvider);
        ref.invalidate(myProgressProvider);
      }
    } on HeritageAccessException catch (e) {
      if (mounted) {
        setState(() => _errorMessage = e.message);
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => _errorMessage = 'Could not verify your answer. Try again.',
        );
      }
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ch = widget.challenge;
    final completed = ch.isCompleted || (_lastResult?.isCorrect ?? false);
    final accent = completed
        ? KaalSetuColors.discoveredEmerald
        : KaalSetuColors.gold;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: KaalSetuColors.midnightSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: accent.withValues(alpha: completed ? 0.65 : 0.34),
          width: completed ? 1.5 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  ch.placeTitle.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: KaalSetuColors.goldLight,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: accent.withValues(alpha: 0.5)),
                ),
                child: Text(
                  completed
                      ? 'COMPLETED • +${ch.awardedPoints ?? ch.pointsReward} PTS'
                      : '+${ch.pointsReward} PTS',
                  style: TextStyle(
                    color: completed ? const Color(0xFF7BE0BF) : accent,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            ch.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontSize: 18,
              color: KaalSetuColors.parchment,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            ch.question,
            style: const TextStyle(
              color: KaalSetuColors.parchment,
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          if (!completed) ...[
            for (final option in ch.options) ...[
              InkWell(
                onTap: _submitting
                    ? null
                    : () => setState(() => _selectedOption = option),
                borderRadius: BorderRadius.circular(14),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: _selectedOption == option
                        ? KaalSetuColors.gold.withValues(alpha: 0.2)
                        : KaalSetuColors.midnight.withValues(alpha: 0.72),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _selectedOption == option
                          ? KaalSetuColors.gold
                          : KaalSetuColors.gold.withValues(alpha: 0.22),
                      width: _selectedOption == option ? 1.6 : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _selectedOption == option
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_unchecked_rounded,
                        size: 18,
                        color: _selectedOption == option
                            ? KaalSetuColors.goldLight
                            : KaalSetuColors.inkLightMuted,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          option,
                          style: TextStyle(
                            color: _selectedOption == option
                                ? KaalSetuColors.parchment
                                : KaalSetuColors.inkLightMuted,
                            fontSize: 13.5,
                            fontWeight: _selectedOption == option
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
            const SizedBox(height: 6),
          ],
          if (_lastResult != null) ...[
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _lastResult!.isCorrect
                    ? KaalSetuColors.discoveredEmerald.withValues(alpha: 0.2)
                    : KaalSetuColors.errorCrimson.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: _lastResult!.isCorrect
                      ? KaalSetuColors.discoveredEmerald
                      : KaalSetuColors.errorCrimson,
                ),
              ),
              child: Text(
                _lastResult!.feedback,
                style: TextStyle(
                  color: _lastResult!.isCorrect
                      ? const Color(0xFF8BEAC9)
                      : const Color(0xFFFFBBB6),
                  fontSize: 12.8,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          if (_errorMessage != null) ...[
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: KaalSetuColors.errorCrimson.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                _errorMessage!,
                style: const TextStyle(
                  color: Color(0xFFFFBBB6),
                  fontSize: 12.5,
                ),
              ),
            ),
          ],
          if (!completed)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: (_selectedOption == null || _submitting)
                    ? null
                    : _submit,
                icon: _submitting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: KaalSetuColors.midnight,
                        ),
                      )
                    : const Icon(Icons.verified_rounded, size: 18),
                label: const Text('Submit Answer'),
              ),
            )
          else
            Row(
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: Color(0xFF7BE0BF),
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  'Reward claimed — saved to your profile.',
                  style: TextStyle(
                    color: KaalSetuColors.inkLightMuted.withValues(alpha: 0.9),
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
