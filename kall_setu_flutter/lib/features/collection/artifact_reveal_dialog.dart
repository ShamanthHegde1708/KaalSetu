// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../widgets/artifact_medallion.dart';
import '../../widgets/jali_pattern_painter.dart';

/// Shows an animated celebratory reveal when a user earns a cultural artifact.
Future<void> showArtifactRevealDialog({
  required BuildContext context,
  required Artifact artifact,
  required String placeTitle,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (context) => ArtifactRevealDialog(
      artifact: artifact,
      placeTitle: placeTitle,
    ),
  );
}

class ArtifactRevealDialog extends StatefulWidget {
  final Artifact artifact;
  final String placeTitle;

  const ArtifactRevealDialog({
    super.key,
    required this.artifact,
    required this.placeTitle,
  });

  @override
  State<ArtifactRevealDialog> createState() => _ArtifactRevealDialogState();
}

class _ArtifactRevealDialogState extends State<ArtifactRevealDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 780),
    );
    _scale = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    _fade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rarityColor = artifactRarityColor(widget.artifact.rarity);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF1A293F),
                  KaalSetuColors.midnight,
                ],
              ),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: rarityColor.withValues(alpha: 0.7),
                width: 1.8,
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: JaliPatternPainter(
                      color: rarityColor.withValues(alpha: 0.08),
                      cellSize: 32,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                  child: FadeTransition(
                    opacity: _fade,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'ARTIFACT DISCOVERED',
                          style: TextStyle(
                            color: rarityColor,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2.0,
                          ),
                        ),
                        const SizedBox(height: 18),
                        ScaleTransition(
                          scale: _scale,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 138,
                                height: 138,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      rarityColor.withValues(alpha: 0.35),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                              ArtifactMedallion(
                                symbolKey: widget.artifact.symbolKey,
                                rarity: widget.artifact.rarity,
                                isCollected: true,
                                size: 104,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: rarityColor.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: rarityColor.withValues(alpha: 0.55),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (
                                var i = 0;
                                i < artifactRarityStars(widget.artifact.rarity);
                                i++
                              )
                                Icon(
                                  Icons.star_rounded,
                                  size: 12,
                                  color: rarityColor,
                                ),
                              const SizedBox(width: 5),
                              Text(
                                '${artifactRarityLabel(widget.artifact.rarity)} • '
                                '+${widget.artifact.pointsReward} PTS',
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
                          widget.artifact.name,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(color: KaalSetuColors.parchment),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          widget.placeTitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: KaalSetuColors.goldLight,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          widget.artifact.description,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                height: 1.48,
                              ),
                        ),
                        const SizedBox(height: 22),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.auto_stories_rounded),
                            label: const Text('Claim & Read Story'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
