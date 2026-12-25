// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/kaal_setu_theme.dart';
import 'jali_pattern_painter.dart';

/// Renders a layered sandstone, midnight, and antique-gold architectural
/// illustration tailored to each heritage category, avoiding broken remote
/// hotlinks while keeping the app culturally distinctive.
class HeritageArtBanner extends StatelessWidget {
  final String category;
  final String? era;
  final double height;
  final BorderRadius? borderRadius;

  const HeritageArtBanner({
    super.key,
    required this.category,
    this.era,
    this.height = 170,
    this.borderRadius,
  });

  IconData _categoryIcon() {
    final lower = category.toLowerCase();
    if (lower.contains('temple')) return Icons.temple_hindu_rounded;
    if (lower.contains('cave')) return Icons.landscape_rounded;
    if (lower.contains('observatory')) return Icons.public_rounded;
    if (lower.contains('stepwell')) return Icons.layers_rounded;
    if (lower.contains('ruin')) return Icons.account_balance_rounded;
    if (lower.contains('monument')) return Icons.location_city_rounded;
    return Icons.mosque_rounded;
  }

  List<Color> _palette() {
    final lower = category.toLowerCase();
    if (lower.contains('temple')) {
      return const [Color(0xFF422116), Color(0xFF8C3F23), Color(0xFFC46A3B)];
    }
    if (lower.contains('observatory')) {
      return const [Color(0xFF10253B), Color(0xFF1D4361), Color(0xFF537894)];
    }
    if (lower.contains('stepwell')) {
      return const [Color(0xFF182A3A), Color(0xFF285161), Color(0xFF4A7B7D)];
    }
    if (lower.contains('cave')) {
      return const [Color(0xFF2C1E1B), Color(0xFF5A3B31), Color(0xFF9C694C)];
    }
    if (lower.contains('ruin')) {
      return const [Color(0xFF2E2216), Color(0xFF6B4727), Color(0xFFB57C44)];
    }
    return const [Color(0xFF1A2538), Color(0xFF4E352B), Color(0xFFB56E42)];
  }

  @override
  Widget build(BuildContext context) {
    final colors = _palette();
    final radius = borderRadius ?? BorderRadius.circular(20);

    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: colors,
                ),
              ),
            ),
            CustomPaint(
              painter: JaliPatternPainter(
                color: KaalSetuColors.goldLight.withValues(alpha: 0.11),
                cellSize: 34,
              ),
            ),
            // Warm sun/moon halo behind the monument emblem
            Positioned(
              right: -28,
              top: -26,
              child: Container(
                width: height * 1.05,
                height: height * 1.05,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      KaalSetuColors.goldLight.withValues(alpha: 0.34),
                      KaalSetuColors.gold.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            // Architectural silhouette overlay
            Positioned(
              right: 16,
              bottom: -14,
              child: CustomPaint(
                size: Size(height * 0.9, height * 0.85),
                painter: _MonumentSilhouettePainter(
                  category: category,
                  color: KaalSetuColors.midnight.withValues(alpha: 0.42),
                  accent: KaalSetuColors.goldLight.withValues(alpha: 0.35),
                ),
              ),
            ),
            // Subtle bottom vignette for crisp foreground pills
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      KaalSetuColors.midnight.withValues(alpha: 0.62),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 16,
              top: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: KaalSetuColors.midnight.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: KaalSetuColors.gold.withValues(alpha: 0.45),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _categoryIcon(),
                      size: 14,
                      color: KaalSetuColors.goldLight,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      category.toUpperCase(),
                      style: const TextStyle(
                        color: KaalSetuColors.goldLight,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (era != null && era!.trim().isNotEmpty)
              Positioned(
                left: 16,
                bottom: 14,
                child: Text(
                  era!,
                  style: const TextStyle(
                    color: KaalSetuColors.parchment,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _MonumentSilhouettePainter extends CustomPainter {
  final String category;
  final Color color;
  final Color accent;

  const _MonumentSilhouettePainter({
    required this.category,
    required this.color,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = color;
    final stroke = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final w = size.width;
    final h = size.height;
    final lower = category.toLowerCase();

    if (lower.contains('temple')) {
      // Stepped vimana / shikhara spire
      final path = Path()
        ..moveTo(w * 0.1, h)
        ..lineTo(w * 0.18, h * 0.65)
        ..lineTo(w * 0.25, h * 0.65)
        ..lineTo(w * 0.30, h * 0.45)
        ..lineTo(w * 0.36, h * 0.45)
        ..lineTo(w * 0.42, h * 0.24)
        ..lineTo(w * 0.5, h * 0.08)
        ..lineTo(w * 0.58, h * 0.24)
        ..lineTo(w * 0.64, h * 0.45)
        ..lineTo(w * 0.70, h * 0.45)
        ..lineTo(w * 0.75, h * 0.65)
        ..lineTo(w * 0.82, h * 0.65)
        ..lineTo(w * 0.9, h)
        ..close();
      canvas.drawPath(path, fill);
      canvas.drawPath(path, stroke);
    } else if (lower.contains('stepwell')) {
      // Geometric inverted stepped terraces
      for (var i = 0; i < 4; i++) {
        final inset = i * w * 0.1;
        final top = h * (0.28 + i * 0.17);
        final rect = Rect.fromLTRB(inset, top, w - inset, h);
        canvas.drawRect(rect, fill);
        canvas.drawRect(rect, stroke);
      }
    } else if (lower.contains('observatory')) {
      // Samrat Yantra inspired triangular gnomon & quadrant arcs
      final path = Path()
        ..moveTo(w * 0.12, h)
        ..lineTo(w * 0.55, h * 0.18)
        ..lineTo(w * 0.78, h)
        ..close();
      canvas.drawPath(path, fill);
      canvas.drawPath(path, stroke);
      canvas.drawCircle(Offset(w * 0.52, h * 0.68), w * 0.3, stroke);
    } else if (lower.contains('monument')) {
      // Soaring minaret tower silhouette
      final path = Path()
        ..moveTo(w * 0.34, h)
        ..lineTo(w * 0.43, h * 0.12)
        ..lineTo(w * 0.57, h * 0.12)
        ..lineTo(w * 0.66, h)
        ..close();
      canvas.drawPath(path, fill);
      canvas.drawPath(path, stroke);
      for (final level in [0.35, 0.55, 0.75]) {
        canvas.drawLine(
          Offset(w * 0.34, h * level),
          Offset(w * 0.66, h * level),
          stroke,
        );
      }
    } else {
      // Classic arched dome & twin flanking minarets
      final dome = Path()
        ..moveTo(w * 0.14, h)
        ..lineTo(w * 0.14, h * 0.58)
        ..lineTo(w * 0.24, h * 0.58)
        ..quadraticBezierTo(w * 0.5, h * 0.02, w * 0.76, h * 0.58)
        ..lineTo(w * 0.86, h * 0.58)
        ..lineTo(w * 0.86, h)
        ..close();
      canvas.drawPath(dome, fill);
      canvas.drawPath(dome, stroke);

      // Central pointed arch cutout glow
      final arch = Path()
        ..moveTo(w * 0.38, h)
        ..lineTo(w * 0.38, h * 0.74)
        ..quadraticBezierTo(w * 0.5, h * 0.54, w * 0.62, h * 0.74)
        ..lineTo(w * 0.62, h);
      canvas.drawPath(arch, stroke);
    }
  }

  @override
  bool shouldRepaint(covariant _MonumentSilhouettePainter oldDelegate) {
    return oldDelegate.category != category ||
        oldDelegate.color != color ||
        oldDelegate.accent != accent;
  }
}
