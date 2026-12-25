// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/kaal_setu_theme.dart';
import 'heritage_art_banner.dart';

/// Displays real modern and archival historical photos of an Indian heritage
/// landmark with a sleek "Today" vs. "Past Era" toggle and graceful fallback
/// to [HeritageArtBanner] when offline or unavailable.
class HeritagePhotoViewer extends StatefulWidget {
  final String category;
  final String? era;
  final String? modernImageUrl;
  final String? historicalImageUrl;
  final String? historicalImageCaption;
  final String? historicalImageSource;
  final double height;
  final BorderRadius? borderRadius;

  const HeritagePhotoViewer({
    super.key,
    required this.category,
    this.era,
    this.modernImageUrl,
    this.historicalImageUrl,
    this.historicalImageCaption,
    this.historicalImageSource,
    this.height = 210,
    this.borderRadius,
  });

  @override
  State<HeritagePhotoViewer> createState() => _HeritagePhotoViewerState();
}

class _HeritagePhotoViewerState extends State<HeritagePhotoViewer> {
  bool _showHistorical = false;

  @override
  Widget build(BuildContext context) {
    final hasHistorical =
        widget.historicalImageUrl != null &&
        widget.historicalImageUrl!.trim().isNotEmpty;
    final activeUrl = _showHistorical && hasHistorical
        ? widget.historicalImageUrl
        : widget.modernImageUrl;
    final radius = widget.borderRadius ?? BorderRadius.circular(20);

    final fallback = HeritageArtBanner(
      category: widget.category,
      era: widget.era,
      height: widget.height,
      borderRadius: radius,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: radius,
          child: SizedBox(
            height: widget.height,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (activeUrl != null && activeUrl.trim().isNotEmpty)
                  Image.network(
                    activeUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          fallback,
                          const Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: KaalSetuColors.goldLight,
                            ),
                          ),
                        ],
                      );
                    },
                    errorBuilder: (_, _, _) => fallback,
                  )
                else
                  fallback,
                // Subtle warm archival sepia glaze when viewing historical photo
                if (_showHistorical && hasHistorical)
                  IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: const Color(0xFF704214).withValues(alpha: 0.16),
                        border: Border.all(
                          color: KaalSetuColors.goldLight.withValues(
                            alpha: 0.55,
                          ),
                          width: 2,
                        ),
                        borderRadius: radius,
                      ),
                    ),
                  ),
                // Bottom gradient scrim for legible pill overlays
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 70,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            KaalSetuColors.midnight.withValues(alpha: 0.78),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                // Top-left era/photo mode badge
                Positioned(
                  left: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: KaalSetuColors.midnight.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: KaalSetuColors.gold.withValues(alpha: 0.55),
                      ),
                    ),
                    child: Text(
                      _showHistorical && hasHistorical
                          ? 'ARCHIVAL PHOTO'
                          : 'TODAY',
                      style: const TextStyle(
                        color: KaalSetuColors.goldLight,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                      ),
                    ),
                  ),
                ),
                // Today vs Past Era Switcher
                if (hasHistorical)
                  Positioned(
                    right: 10,
                    bottom: 10,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: KaalSetuColors.midnight.withValues(alpha: 0.88),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: KaalSetuColors.gold.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _EraToggle(
                            label: 'Today',
                            active: !_showHistorical,
                            onTap: () =>
                                setState(() => _showHistorical = false),
                          ),
                          _EraToggle(
                            label: 'Past Era',
                            active: _showHistorical,
                            onTap: () => setState(() => _showHistorical = true),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (_showHistorical &&
            hasHistorical &&
            widget.historicalImageCaption != null) ...[
          const SizedBox(height: 6),
          Text(
            widget.historicalImageCaption!,
            style: const TextStyle(
              color: KaalSetuColors.goldLight,
              fontSize: 11.8,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (widget.historicalImageSource != null)
            Text(
              widget.historicalImageSource!,
              style: TextStyle(
                color: KaalSetuColors.inkLightMuted.withValues(alpha: 0.8),
                fontSize: 10.6,
              ),
            ),
        ],
      ],
    );
  }
}

class _EraToggle extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _EraToggle({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: active ? KaalSetuColors.gold : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10.8,
            fontWeight: FontWeight.w800,
            color: active ? KaalSetuColors.midnight : KaalSetuColors.parchment,
          ),
        ),
      ),
    );
  }
}
