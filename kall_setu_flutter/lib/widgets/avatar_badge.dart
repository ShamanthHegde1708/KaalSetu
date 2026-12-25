// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/kaal_setu_theme.dart';

/// Maps cosmetic `avatarKey` values to original heritage iconography.
IconData avatarKeyIcon(String key) {
  switch (key) {
    case 'surya':
      return Icons.wb_sunny_rounded;
    case 'peacock':
      return Icons.auto_awesome_rounded;
    default:
      return Icons.explore_rounded;
  }
}

/// Maps cosmetic `frameKey` values to ring accent colors.
Color frameKeyColor(String key) {
  switch (key) {
    case 'sandstone':
      return KaalSetuColors.sandstone;
    case 'gilded':
      return const Color(0xFFFFD166);
    default:
      return KaalSetuColors.gold;
  }
}

/// Maps cosmetic `markerKey` values to live map player marker colors.
Color markerKeyColor(String key) {
  switch (key) {
    case 'emerald_lotus':
      return const Color(0xFF39B58C);
    case 'saffron_star':
      return const Color(0xFFF2994A);
    default:
      return KaalSetuColors.goldLight;
  }
}

/// Reusable customizable explorer avatar emblem with decorative frame ring.
class AvatarBadge extends StatelessWidget {
  final String avatarKey;
  final String frameKey;
  final double size;
  final bool showGlow;

  const AvatarBadge({
    super.key,
    required this.avatarKey,
    required this.frameKey,
    this.size = 56,
    this.showGlow = true,
  });

  @override
  Widget build(BuildContext context) {
    final ring = frameKeyColor(frameKey);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: KaalSetuColors.midnight,
        border: Border.all(
          color: ring,
          width: frameKey == 'gilded' ? 3.2 : 2.2,
        ),
        boxShadow: showGlow
            ? [
                BoxShadow(
                  color: ring.withValues(alpha: 0.45),
                  blurRadius: size * 0.24,
                  spreadRadius: frameKey == 'gilded' ? 1.5 : 0.4,
                ),
              ]
            : null,
      ),
      child: Center(
        child: Icon(
          avatarKeyIcon(avatarKey),
          size: size * 0.5,
          color: ring,
        ),
      ),
    );
  }
}

/// Distinct live player marker rendered on the India map (real GPS or DEMO).
class LivePlayerMarker extends StatelessWidget {
  final String avatarKey;
  final String frameKey;
  final String markerKey;
  final bool isDemo;
  final bool is3d;
  final bool lowPower;

  const LivePlayerMarker({
    super.key,
    required this.avatarKey,
    required this.frameKey,
    required this.markerKey,
    this.isDemo = false,
    this.is3d = false,
    this.lowPower = false,
  });

  @override
  Widget build(BuildContext context) {
    final accent = isDemo ? const Color(0xFF4FB3E8) : markerKeyColor(markerKey);

    return Semantics(
      label: isDemo
          ? 'Demo simulated explorer position'
          : 'Your live location on the map',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: isDemo ? const Color(0xFF0E3A54) : KaalSetuColors.midnight,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: accent, width: 1.2),
            ),
            child: Text(
              isDemo ? 'DEMO' : 'YOU',
              style: TextStyle(
                color: accent,
                fontSize: 9.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 3),
          Transform(
            alignment: Alignment.center,
            transform: is3d
                ? (Matrix4.identity()..translateByDouble(0, -4, 0, 1))
                : Matrix4.identity(),
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (!lowPower)
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent.withValues(alpha: 0.22),
                      border: Border.all(
                        color: accent.withValues(alpha: 0.55),
                        width: 1.2,
                      ),
                    ),
                  ),
                AvatarBadge(
                  avatarKey: avatarKey,
                  frameKey: isDemo ? 'brass' : frameKey,
                  size: 34,
                  showGlow: !lowPower,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
