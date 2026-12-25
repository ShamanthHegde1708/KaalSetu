// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../widgets/jali_pattern_painter.dart';

/// Atmospheric first-launch screen introducing KaalSetu without forcing GPS
/// permissions or sign-in before exploring the map.
class OnboardingScreen extends StatelessWidget {
  final VoidCallback onBeginExploration;

  const OnboardingScreen({
    super.key,
    required this.onBeginExploration,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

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
                  Color(0xFF0B1524),
                  KaalSetuColors.midnightSurface,
                  Color(0xFF332119),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: CustomPaint(
              painter: JaliPatternPainter(
                color: KaalSetuColors.gold.withValues(alpha: 0.08),
                cellSize: 44,
              ),
            ),
          ),
          // Radiant sandstone sun glow
          Positioned(
            top: -80,
            left: -60,
            right: -60,
            child: Container(
              height: 360,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    KaalSetuColors.gold.withValues(alpha: 0.22),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 28,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Emblem badge
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: KaalSetuColors.midnight.withValues(
                            alpha: 0.78,
                          ),
                          border: Border.all(
                            color: KaalSetuColors.gold,
                            width: 1.8,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: KaalSetuColors.gold.withValues(
                                alpha: 0.28,
                              ),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.temple_hindu_rounded,
                          color: KaalSetuColors.goldLight,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 22),
                      Text(
                        'HIDDEN IN PLAIN SIGHT',
                        style: textTheme.labelLarge?.copyWith(
                          color: KaalSetuColors.gold,
                          letterSpacing: 2.2,
                          fontSize: 11.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'KAALSETU',
                        style: textTheme.displayLarge?.copyWith(
                          fontSize: 40,
                          letterSpacing: 2.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Explore the Past. Unlock the Story.',
                        style: textTheme.headlineSmall?.copyWith(
                          color: KaalSetuColors.parchment,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Every monument holds centuries of forgotten stories. '
                        'Chart real Indian heritage sites, visit them in person '
                        'to break the seal, and collect cultural artifacts along '
                        'the way.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: KaalSetuColors.inkLightMuted,
                          fontSize: 15,
                          height: 1.55,
                        ),
                      ),
                      const SizedBox(height: 28),
                      const _JourneyStepRow(
                        icon: Icons.map_rounded,
                        title: 'Explore India',
                        subtitle:
                            'Browse UNESCO heritage landmarks freely—no GPS required to start.',
                      ),
                      const SizedBox(height: 14),
                      const _JourneyStepRow(
                        icon: Icons.my_location_rounded,
                        title: 'Visit & Unlock Stories',
                        subtitle:
                            'Step within a landmark’s discovery radius to unlock verified history.',
                      ),
                      const SizedBox(height: 14),
                      const _JourneyStepRow(
                        icon: Icons.auto_awesome_rounded,
                        title: 'Collect Artifacts & Challenges',
                        subtitle:
                            'Earn cultural collectibles and test your knowledge for rewards.',
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: onBeginExploration,
                          icon: const Icon(Icons.explore_rounded),
                          label: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 2),
                            child: Text('Begin Exploration'),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Center(
                        child: Text(
                          'Powered by Serverpod 4 & PostgreSQL • Team duo syntax',
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium?.copyWith(
                            fontSize: 11.5,
                            color: KaalSetuColors.inkLightMuted.withValues(
                              alpha: 0.7,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JourneyStepRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _JourneyStepRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: KaalSetuColors.midnight.withValues(alpha: 0.62),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: KaalSetuColors.gold.withValues(alpha: 0.22),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: KaalSetuColors.sandstone.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: KaalSetuColors.goldLight),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: KaalSetuColors.parchment,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: KaalSetuColors.inkLightMuted,
                    fontSize: 12.8,
                    height: 1.4,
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
