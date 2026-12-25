// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/kaal_setu_theme.dart';

/// Color styling tokens mapped from server-assigned artifact rarity tiers.
Color artifactRarityColor(String rarity) {
  switch (rarity.toLowerCase()) {
    case 'legendary':
      return const Color(0xFFE7B84F);
    case 'epic':
      return const Color(0xFFD9784E);
    case 'rare':
      return const Color(0xFF4CA89A);
    default:
      return const Color(0xFF8FA3BA);
  }
}

/// Human-readable rarity label.
String artifactRarityLabel(String rarity) {
  if (rarity.isEmpty) return 'COMMON';
  return rarity.toUpperCase();
}

/// Star rating count (1–4) corresponding to each artifact rarity tier.
int artifactRarityStars(String rarity) {
  switch (rarity.toLowerCase()) {
    case 'legendary':
      return 4;
    case 'epic':
      return 3;
    case 'rare':
      return 2;
    default:
      return 1;
  }
}

/// Maps server `symbolKey` identifiers to curated architectural emblems.
IconData artifactSymbolIcon(String symbolKey) {
  switch (symbolKey) {
    case 'lotus_dome':
      return Icons.mosque_rounded;
    case 'tower_pillar':
      return Icons.location_city_rounded;
    case 'garden_arch':
      return Icons.park_rounded;
    case 'astrolabe':
      return Icons.public_rounded;
    case 'stepwell':
      return Icons.layers_rounded;
    case 'monolith_cave':
      return Icons.landscape_rounded;
    case 'chariot_ruin':
      return Icons.account_balance_rounded;
    case 'sun_wheel':
      return Icons.wb_sunny_rounded;
    case 'temple_spire':
      return Icons.temple_hindu_rounded;
    default:
      return Icons.auto_awesome_rounded;
  }
}

/// Rarity-styled circular medallion representing a collectible heritage artifact.
class ArtifactMedallion extends StatelessWidget {
  final String symbolKey;
  final String rarity;
  final bool isCollected;
  final double size;

  const ArtifactMedallion({
    super.key,
    required this.symbolKey,
    required this.rarity,
    required this.isCollected,
    this.size = 76,
  });

  @override
  Widget build(BuildContext context) {
    final accent = isCollected
        ? artifactRarityColor(rarity)
        : KaalSetuColors.inkLightMuted.withValues(alpha: 0.42);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: isCollected
              ? [
                  accent.withValues(alpha: 0.36),
                  KaalSetuColors.midnightSurface,
                  KaalSetuColors.midnight,
                ]
              : [
                  KaalSetuColors.midnightElevated,
                  KaalSetuColors.midnight,
                ],
        ),
        border: Border.all(
          color: accent,
          width: isCollected ? 2.4 : 1.4,
        ),
        boxShadow: isCollected
            ? [
                BoxShadow(
                  color: accent.withValues(alpha: 0.42),
                  blurRadius: size * 0.24,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Center(
        child: Container(
          width: size * 0.78,
          height: size * 0.78,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: accent.withValues(alpha: isCollected ? 0.55 : 0.22),
              width: 1.0,
            ),
          ),
          child: Icon(
            isCollected ? artifactSymbolIcon(symbolKey) : Icons.lock_rounded,
            size: size * 0.4,
            color: accent,
          ),
        ),
      ),
    );
  }
}
