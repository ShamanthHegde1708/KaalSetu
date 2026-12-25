import 'dart:ui';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/kaal_setu_theme.dart';

/// Reusable translucent frosted-glass container matching KaalSetu's warm
/// heritage palette. Disables backdrop blur when [lowPower] is true so
/// weaker devices stay responsive.
class GlassSurface extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final BorderRadius borderRadius;
  final double blurSigma;
  final double? opacity;
  final Color? borderColor;
  final bool lowPower;
  final List<BoxShadow>? boxShadow;

  const GlassSurface({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = const BorderRadius.all(Radius.circular(22)),
    this.blurSigma = 14,
    this.opacity,
    this.borderColor,
    this.lowPower = false,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fillAlpha = opacity ?? (isDark ? 0.72 : 0.78);
    final baseColor = isDark
        ? KaalSetuColors.midnight
        : KaalSetuColors.parchmentCard;
    final edgeColor =
        borderColor ??
        KaalSetuColors.gold.withValues(alpha: isDark ? 0.34 : 0.48);

    final inner = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: baseColor.withValues(alpha: fillAlpha),
        borderRadius: borderRadius,
        border: Border.all(color: edgeColor, width: 1.15),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            (isDark ? const Color(0xFF223654) : Colors.white).withValues(
              alpha: isDark ? 0.42 : 0.52,
            ),
            baseColor.withValues(alpha: fillAlpha),
          ],
        ),
        boxShadow:
            boxShadow ??
            [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.1),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
      ),
      child: child,
    );

    if (lowPower || blurSigma <= 0) {
      return ClipRRect(borderRadius: borderRadius, child: inner);
    }

    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: inner,
      ),
    );
  }
}
