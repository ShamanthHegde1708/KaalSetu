// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/kaal_setu_theme.dart';
import '../providers/heritage_providers.dart';
import 'avatar_badge.dart';
import 'overworld_radar_painter.dart';

/// Overworld 3D-style standing player avatar that counter-rotates against the
/// tilted map plane so the explorer stands upright with a shadow and pulsing
/// ground radar ring.
class OverworldPlayer3d extends StatelessWidget {
  final String avatarKey;
  final String frameKey;
  final String markerKey;
  final bool isDemo;
  final bool is3d;
  final bool lowPower;
  final double tiltAngle;

  const OverworldPlayer3d({
    super.key,
    required this.avatarKey,
    required this.frameKey,
    required this.markerKey,
    required this.isDemo,
    required this.is3d,
    required this.lowPower,
    this.tiltAngle = 0.88,
  });

  @override
  Widget build(BuildContext context) {
    final accent = isDemo ? const Color(0xFF4FB3E8) : markerKeyColor(markerKey);

    final standingAvatar = Transform(
      alignment: Alignment.bottomCenter,
      // Counter-rotate against the map's X-tilt so the explorer stands upright.
      transform: is3d
          ? (Matrix4.identity()..rotateX(tiltAngle))
          : Matrix4.identity(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: isDemo ? const Color(0xFF0E3A54) : KaalSetuColors.midnight,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: accent, width: 1.4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Text(
              isDemo ? 'DEMO' : 'YOU',
              style: TextStyle(
                color: accent,
                fontSize: 9.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.9,
              ),
            ),
          ),
          const SizedBox(height: 3),
          // Stylized upright explorer figure (head/emblem + cloak torso)
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              // Cloak / body pedestal
              Container(
                width: is3d ? 26 : 0,
                height: is3d ? 24 : 0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      accent.withValues(alpha: 0.95),
                      KaalSetuColors.midnight,
                    ],
                  ),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(14),
                    bottom: Radius.circular(6),
                  ),
                  border: Border.all(color: accent, width: 1.5),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: is3d ? 18 : 0),
                child: AvatarBadge(
                  avatarKey: avatarKey,
                  frameKey: isDemo ? 'brass' : frameKey,
                  size: is3d ? 36 : 38,
                  showGlow: !lowPower,
                ),
              ),
            ],
          ),
        ],
      ),
    );

    return Semantics(
      label: isDemo
          ? 'Demo simulated explorer marker'
          : 'Your live explorer position on the map',
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Pulsing ground radar ring flat on the map plane
          OverworldRadarRing(
            color: accent,
            size: is3d ? 124 : 88,
            animate: !lowPower,
          ),
          // Soft contact shadow directly under the avatar
          Positioned(
            bottom: is3d ? 46 : 30,
            child: Container(
              width: is3d ? 32 : 22,
              height: is3d ? 14 : 10,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.42),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Positioned(
            bottom: is3d ? 50 : 28,
            child: standingAvatar,
          ),
        ],
      ),
    );
  }
}

/// Overworld 3D-style heritage landmark pedestal rising upright out of the
/// tilted map plane with a luminous beacon pillar and ground ring.
class OverworldLandmarkBeacon extends StatelessWidget {
  final String title;
  final String category;
  final LandmarkState state;
  final bool isSelected;
  final bool lowPower;
  final double tiltAngle;
  final VoidCallback onTap;

  const OverworldLandmarkBeacon({
    super.key,
    required this.title,
    required this.category,
    required this.state,
    required this.isSelected,
    required this.lowPower,
    this.tiltAngle = 0.88,
    required this.onTap,
  });

  Color _accent() {
    switch (state) {
      case LandmarkState.discovered:
        return KaalSetuColors.discoveredEmerald;
      case LandmarkState.browsed:
        return KaalSetuColors.sandstone;
      case LandmarkState.locked:
        return KaalSetuColors.gold;
    }
  }

  IconData _icon() {
    final lower = category.toLowerCase();
    if (lower.contains('temple')) return Icons.temple_hindu_rounded;
    if (lower.contains('cave')) return Icons.landscape_rounded;
    if (lower.contains('observatory')) return Icons.public_rounded;
    if (lower.contains('stepwell')) return Icons.layers_rounded;
    if (lower.contains('ruin')) return Icons.account_balance_rounded;
    if (lower.contains('monument')) return Icons.location_city_rounded;
    return Icons.mosque_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final accent = _accent();

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Ground ring flat on map plane
          Container(
            width: isSelected ? 64 : 46,
            height: isSelected ? 64 : 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withValues(alpha: 0.2),
              border: Border.all(
                color: accent.withValues(alpha: 0.78),
                width: isSelected ? 2.4 : 1.6,
              ),
            ),
          ),
          // Counter-rotated standing monument tower & floating crystal disc
          Positioned(
            bottom: 18,
            child: Transform(
              alignment: Alignment.bottomCenter,
              transform: Matrix4.identity()..rotateX(tiltAngle),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    constraints: const BoxConstraints(maxWidth: 132),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: KaalSetuColors.midnight.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: accent.withValues(alpha: 0.8),
                        width: 1.2,
                      ),
                    ),
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: KaalSetuColors.parchment,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: isSelected ? 48 : 40,
                    height: isSelected ? 48 : 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: KaalSetuColors.midnight,
                      border: Border.all(
                        color: accent,
                        width: isSelected ? 3.0 : 2.2,
                      ),
                      boxShadow: lowPower
                          ? null
                          : [
                              BoxShadow(
                                color: accent.withValues(alpha: 0.58),
                                blurRadius: 16,
                                spreadRadius: 1,
                              ),
                            ],
                    ),
                    child: Icon(
                      _icon(),
                      size: isSelected ? 24 : 20,
                      color: accent,
                    ),
                  ),
                  // Glowing vertical pedestal beam connecting monument to ground
                  Container(
                    width: 6,
                    height: isSelected ? 30 : 22,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          accent,
                          accent.withValues(alpha: 0.15),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
