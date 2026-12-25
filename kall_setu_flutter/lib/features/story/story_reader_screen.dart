// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../core/utils/formatters.dart';
import '../../widgets/heritage_photo_viewer.dart';
import '../../widgets/jali_pattern_painter.dart';

/// Displays an unlocked historical story with animated reveal, discovery
/// metadata, and clickable verified source citation.
class StoryReaderScreen extends StatefulWidget {
  final HeritageStory story;
  final int? awardedPoints;
  final String? discoveryMethod;
  final bool justUnlocked;
  final bool alreadyDiscovered;

  const StoryReaderScreen({
    super.key,
    required this.story,
    this.awardedPoints,
    this.discoveryMethod,
    this.justUnlocked = false,
    this.alreadyDiscovered = false,
  });

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 680),
    );
    _scaleAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _fadeAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _formatDate(DateTime? dt) {
    if (dt == null) return 'Unlocked';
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
  Widget build(BuildContext context) {
    final isDemo = widget.discoveryMethod == 'dev_demo';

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
                  Color(0xFF1A293E),
                  Color(0xFF281E1A),
                ],
              ),
            ),
          ),
          CustomPaint(
            painter: JaliPatternPainter(
              color: KaalSetuColors.gold.withValues(alpha: 0.06),
              cellSize: 42,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                // Top bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Back to Explore',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: KaalSetuColors.parchment,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'HERITAGE CHRONICLE',
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                color: KaalSetuColors.goldLight,
                                letterSpacing: 1.8,
                                fontSize: 12,
                              ),
                        ),
                      ),
                      if (widget.awardedPoints != null && widget.justUnlocked)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.discoveredEmerald.withValues(
                              alpha: 0.25,
                            ),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: KaalSetuColors.discoveredEmerald,
                            ),
                          ),
                          child: Text(
                            '+${widget.awardedPoints} PTS',
                            style: const TextStyle(
                              color: KaalSetuColors.parchment,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // Scrollable editorial content
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 32),
                      children: [
                        if (widget.justUnlocked) ...[
                          ScaleTransition(
                            scale: _scaleAnim,
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 16),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: KaalSetuColors.discoveredEmerald
                                    .withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: KaalSetuColors.discoveredEmerald
                                      .withValues(alpha: 0.75),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.verified_rounded,
                                    color: Color(0xFF7BE0BF),
                                    size: 28,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          isDemo
                                              ? 'Story Unlocked (Dev Demo Mode)'
                                              : 'Seal Broken — Story Unlocked!',
                                          style: const TextStyle(
                                            color: KaalSetuColors.parchment,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14.5,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          isDemo
                                              ? 'Simulated dev-only arrival verified on Serverpod.'
                                              : 'Your discovery is saved to your explorer record.',
                                          style: const TextStyle(
                                            color: KaalSetuColors.inkLightMuted,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        HeritagePhotoViewer(
                          category: widget.story.category,
                          era: widget.story.era,
                          modernImageUrl: widget.story.imageUrl,
                          historicalImageUrl: widget.story.historicalImageUrl,
                          historicalImageCaption:
                              widget.story.historicalImageCaption,
                          historicalImageSource:
                              widget.story.historicalImageSource,
                          height: 210,
                        ),
                        const SizedBox(height: 18),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _StoryPill(
                              icon: Icons.verified_rounded,
                              label: isDemo
                                  ? 'Discovered (Dev Demo)'
                                  : 'Discovered ${_formatDate(widget.story.discoveredAt)}',
                              color: isDemo
                                  ? KaalSetuColors.sandstone
                                  : KaalSetuColors.discoveredEmerald,
                            ),
                            _StoryPill(
                              icon: Icons.place_outlined,
                              label: widget.story.region,
                              color: KaalSetuColors.goldLight,
                            ),
                            if (widget.alreadyDiscovered)
                              const _StoryPill(
                                icon: Icons.replay_rounded,
                                label: 'Already Claimed • No Extra Pts',
                                color: KaalSetuColors.gold,
                              ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          widget.story.title,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        const SizedBox(height: 18),
                        // Parchment editorial card for comfortable reading
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.parchment,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: KaalSetuColors.gold.withValues(
                                alpha: 0.55,
                              ),
                              width: 1.4,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.auto_stories_rounded,
                                    size: 17,
                                    color: KaalSetuColors.sandstoneDeep,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'HISTORICAL CONTEXT',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.3,
                                      color: KaalSetuColors.sandstoneDeep,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                widget.story.historicalStory,
                                style: GoogleFonts.cormorantGaramond(
                                  fontSize: 20,
                                  height: 1.55,
                                  fontWeight: FontWeight.w600,
                                  color: KaalSetuColors.inkDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        // Verified citation card
                        InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () async {
                            final ok = await openVerifiedSourceUrl(
                              widget.story.sourceUrl,
                            );
                            if (!ok && context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Could not open source link.'),
                                ),
                              );
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: KaalSetuColors.midnightSurface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: KaalSetuColors.gold.withValues(
                                  alpha: 0.35,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.menu_book_rounded,
                                  color: KaalSetuColors.goldLight,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'VERIFIED CITATION',
                                        style: TextStyle(
                                          color: KaalSetuColors.gold,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.0,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        widget.story.sourceTitle,
                                        style: const TextStyle(
                                          color: KaalSetuColors.parchment,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.open_in_new_rounded,
                                  color: KaalSetuColors.goldLight,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.midnight.withValues(
                              alpha: 0.65,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: KaalSetuColors.gold.withValues(alpha: 0.2),
                            ),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.workspace_premium_rounded,
                                color: KaalSetuColors.gold,
                                size: 22,
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Your signature cultural artifact is in the '
                                  'Artifacts tab, and a heritage quiz awaits '
                                  'in the Challenges tab!',
                                  style: TextStyle(
                                    color: KaalSetuColors.inkLightMuted,
                                    fontSize: 12.2,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _StoryPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
