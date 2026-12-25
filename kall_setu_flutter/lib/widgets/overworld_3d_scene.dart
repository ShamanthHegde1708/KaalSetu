import 'dart:math' as math;

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:kall_setu_client/kall_setu_client.dart';
import 'package:latlong2/latlong.dart' hide Path;

import '../core/theme/kaal_setu_theme.dart';
import '../core/utils/formatters.dart';
import '../providers/heritage_providers.dart';
import 'avatar_badge.dart';
import 'overworld_radar_painter.dart';

/// Genuine perspective-projected 3D Overworld scene inspired by
/// location-based exploration games — runs at 60 fps on Web, Android, iOS,
/// and low-end devices without WebGL or broken CSS/CanvasKit map transforms.
class Overworld3dScene extends StatefulWidget {
  final List<HeritagePlaceSummary> places;
  final Set<int> discoveredIds;
  final Set<int> browsedIds;
  final LatLng playerPosition;
  final bool isDemo;
  final bool isDark;
  final bool lowPower;
  final String avatarKey;
  final String frameKey;
  final String markerKey;
  final ValueChanged<HeritagePlaceSummary> onPlaceTap;
  final VoidCallback onExit3d;

  const Overworld3dScene({
    super.key,
    required this.places,
    required this.discoveredIds,
    required this.browsedIds,
    required this.playerPosition,
    required this.isDemo,
    required this.isDark,
    required this.lowPower,
    required this.avatarKey,
    required this.frameKey,
    required this.markerKey,
    required this.onPlaceTap,
    required this.onExit3d,
  });

  @override
  State<Overworld3dScene> createState() => _Overworld3dSceneState();
}

class _ProjectedLandmark {
  final HeritagePlaceSummary place;
  final Offset screenPos;
  final double scale;
  final double distanceMeters;
  final LandmarkState state;

  const _ProjectedLandmark({
    required this.place,
    required this.screenPos,
    required this.scale,
    required this.distanceMeters,
    required this.state,
  });
}

class _Overworld3dSceneState extends State<Overworld3dScene> {
  double _yawRadians = 0.0;

  LandmarkState _stateOf(int placeId) {
    if (widget.discoveredIds.contains(placeId)) return LandmarkState.discovered;
    if (widget.browsedIds.contains(placeId)) return LandmarkState.browsed;
    return LandmarkState.locked;
  }

  double _haversineMeters(LatLng a, LatLng b) {
    const distance = Distance();
    return distance.as(LengthUnit.Meter, a, b);
  }

  List<_ProjectedLandmark> _projectPlaces(Size size) {
    final horizonY = size.height * 0.34;
    final playerScreenY = size.height * 0.72;
    final cx = size.width * 0.5;
    final focal = size.width * 0.85;
    final cosY = math.cos(_yawRadians);
    final sinY = math.sin(_yawRadians);

    final projected = <_ProjectedLandmark>[];
    for (final place in widget.places) {
      final placePos = LatLng(place.latitude, place.longitude);
      final distM = _haversineMeters(widget.playerPosition, placePos);

      // Convert geo delta into compressed overworld meters so nearby and
      // regional Indian monuments remain visible in one dramatic scene.
      final rawEast =
          (place.longitude - widget.playerPosition.longitude) * 111000 * 0.88;
      final rawNorth =
          (place.latitude - widget.playerPosition.latitude) * 111000;

      // Compress scale logarithmically for far monuments (>2 km) so distant
      // landmarks appear along the horizon instead of vanishing off-world.
      final rawDist = math.sqrt(rawEast * rawEast + rawNorth * rawNorth);
      final displayDist = rawDist <= 1200
          ? rawDist * 0.28
          : 336 + math.log(1 + rawDist / 1200) * 175;
      final scaleVec = rawDist > 0.001 ? displayDist / rawDist : 0.0;
      final localX = rawEast * scaleVec;
      final localZ = rawNorth * scaleVec;

      // Rotate by camera yaw so user can spin the 3D overworld smoothly.
      final rx = localX * cosY - localZ * sinY;
      final rz = localX * sinY + localZ * cosY;

      // Push camera slightly behind the avatar so monuments in front scale cleanly.
      final depth = rz + 190;
      if (depth < 25) continue;

      final invDepth = 160 / depth;
      final sx = cx + rx * (focal / (depth + 120));
      final sy = horizonY + (playerScreenY - horizonY) * invDepth;

      if (sx < -80 || sx > size.width + 80 || sy < horizonY - 20) continue;

      projected.add(
        _ProjectedLandmark(
          place: place,
          screenPos: Offset(sx, sy),
          scale: invDepth.clamp(0.42, 1.35),
          distanceMeters: distM,
          state: _stateOf(place.id),
        ),
      );
    }

    // Painter's algorithm: draw farthest first so closer monuments overlap properly.
    projected.sort((a, b) => a.screenPos.dy.compareTo(b.screenPos.dy));
    return projected;
  }

  Color _stateColor(LandmarkState state) {
    switch (state) {
      case LandmarkState.discovered:
        return KaalSetuColors.discoveredEmerald;
      case LandmarkState.browsed:
        return KaalSetuColors.sandstone;
      case LandmarkState.locked:
        return KaalSetuColors.gold;
    }
  }

  IconData _categoryIcon(String category) {
    final lower = category.toLowerCase();
    if (lower.contains('temple')) return Icons.temple_hindu_rounded;
    if (lower.contains('cave')) return Icons.landscape_rounded;
    if (lower.contains('observatory')) return Icons.public_rounded;
    if (lower.contains('stepwell')) return Icons.layers_rounded;
    if (lower.contains('ruin')) return Icons.account_balance_rounded;
    if (lower.contains('fort')) return Icons.fort_rounded;
    if (lower.contains('monument')) return Icons.location_city_rounded;
    return Icons.mosque_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        setState(() {
          _yawRadians += details.delta.dx * 0.008;
        });
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight);
          final horizonY = size.height * 0.34;
          final playerCenter = Offset(size.width * 0.5, size.height * 0.72);
          final projected = _projectPlaces(size);
          final playerAccent = widget.isDemo
              ? const Color(0xFF4FB3E8)
              : markerKeyColor(widget.markerKey);

          final nearest = projected.isEmpty
              ? null
              : projected.reduce(
                  (a, b) => a.distanceMeters < b.distanceMeters ? a : b,
                );

          return Stack(
            fit: StackFit.expand,
            children: [
              // Painted 3D sky, horizon, sun/moon, ground grid & winding road
              CustomPaint(
                size: size,
                painter: _OverworldTerrainPainter(
                  isDark: widget.isDark,
                  yawRadians: _yawRadians,
                  playerPos: widget.playerPosition,
                  horizonY: horizonY,
                ),
              ),

              // Projected 3D monument pedestals & clickable floating beacons
              for (final item in projected)
                Positioned(
                  left: item.screenPos.dx - (68 * item.scale),
                  top: item.screenPos.dy - (96 * item.scale),
                  width: 136 * item.scale,
                  child: GestureDetector(
                    onTap: () => widget.onPlaceTap(item.place),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 7 * item.scale,
                            vertical: 2.5 * item.scale,
                          ),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.midnight.withValues(
                              alpha: 0.9,
                            ),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: _stateColor(item.state).withValues(
                                alpha: 0.85,
                              ),
                              width: 1.1,
                            ),
                          ),
                          child: Text(
                            item.place.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: KaalSetuColors.parchment,
                              fontSize: (10.5 * item.scale).clamp(8.0, 12.0),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        SizedBox(height: 3 * item.scale),
                        Container(
                          width: 44 * item.scale,
                          height: 44 * item.scale,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: KaalSetuColors.midnight,
                            border: Border.all(
                              color: _stateColor(item.state),
                              width: 2.4 * item.scale,
                            ),
                            boxShadow: widget.lowPower
                                ? null
                                : [
                                    BoxShadow(
                                      color: _stateColor(item.state).withValues(
                                        alpha: 0.55,
                                      ),
                                      blurRadius: 16 * item.scale,
                                    ),
                                  ],
                          ),
                          child: Icon(
                            _categoryIcon(item.place.category),
                            color: _stateColor(item.state),
                            size: 22 * item.scale,
                          ),
                        ),
                        // Tall vertical pedestal column anchored to ground ellipse
                        Container(
                          width: 6 * item.scale,
                          height: 28 * item.scale,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                _stateColor(item.state),
                                _stateColor(item.state).withValues(alpha: 0.12),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          width: 38 * item.scale,
                          height: 11 * item.scale,
                          decoration: BoxDecoration(
                            color: _stateColor(item.state).withValues(
                              alpha: 0.25,
                            ),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: _stateColor(item.state).withValues(
                                alpha: 0.72,
                              ),
                              width: 1.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Standing Explorer Avatar + ground radar ring in foreground
              Positioned(
                left: playerCenter.dx - 66,
                top: playerCenter.dy - 66,
                child: IgnorePointer(
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.diagonal3Values(1.0, 0.42, 1.0),
                    child: OverworldRadarRing(
                      color: playerAccent,
                      size: 132,
                      animate: !widget.lowPower,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: playerCenter.dx - 19,
                top: playerCenter.dy - 8,
                child: IgnorePointer(
                  child: Container(
                    width: 38,
                    height: 13,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: playerCenter.dx - 28,
                top: playerCenter.dy - 86,
                child: IgnorePointer(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: widget.isDemo
                              ? const Color(0xFF0E3A54)
                              : KaalSetuColors.midnight,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: playerAccent, width: 1.3),
                        ),
                        child: Text(
                          widget.isDemo ? 'DEMO' : 'YOU',
                          style: TextStyle(
                            color: playerAccent,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 3),
                      AvatarBadge(
                        avatarKey: widget.avatarKey,
                        frameKey: widget.isDemo ? 'brass' : widget.frameKey,
                        size: 40,
                        showGlow: !widget.lowPower,
                      ),
                      // Stylized explorer cloak body
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              playerAccent,
                              KaalSetuColors.midnight,
                            ],
                          ),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(10),
                            bottom: Radius.circular(14),
                          ),
                          border: Border.all(color: playerAccent, width: 1.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Compact 3D Overworld status badge (drag hint + nearest monument)
              Positioned(
                left: 14,
                bottom: 70,
                child: SafeArea(
                  top: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (nearest != null)
                        Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.midnight.withValues(
                              alpha: 0.88,
                            ),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: KaalSetuColors.gold.withValues(alpha: 0.5),
                            ),
                          ),
                          child: Text(
                            'Nearest: ${nearest.place.title} • '
                            '${formatDistanceMeters(nearest.distanceMeters)}',
                            style: const TextStyle(
                              color: KaalSetuColors.goldLight,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: KaalSetuColors.midnight.withValues(
                            alpha: 0.78,
                          ),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          '3D Overworld • Swipe left/right to rotate camera',
                          style: TextStyle(
                            color: KaalSetuColors.inkLightMuted,
                            fontSize: 10.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _OverworldTerrainPainter extends CustomPainter {
  final bool isDark;
  final double yawRadians;
  final LatLng playerPos;
  final double horizonY;

  const _OverworldTerrainPainter({
    required this.isDark,
    required this.yawRadians,
    required this.playerPos,
    required this.horizonY,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Atmospheric Sky Gradient
    final skyRect = Rect.fromLTWH(0, 0, size.width, horizonY + 12);
    final skyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: isDark
            ? const [Color(0xFF060E1B), Color(0xFF152B4A), Color(0xFF332639)]
            : const [Color(0xFF5D9AD0), Color(0xFF9EC7E5), Color(0xFFF3E2C1)],
      ).createShader(skyRect);
    canvas.drawRect(skyRect, skyPaint);

    // 2. Celestial body (Moon in Dark Mode, Warm Sun in Light Mode)
    final sunX = size.width * (0.72 + math.sin(yawRadians) * 0.14);
    final sunY = horizonY * 0.56;
    final haloPaint = Paint()
      ..shader = RadialGradient(
        colors: isDark
            ? [
                const Color(0x88EDD28D),
                const Color(0x00EDD28D),
              ]
            : [
                const Color(0xAAFFF3CC),
                const Color(0x00FFF3CC),
              ],
      ).createShader(Rect.fromCircle(center: Offset(sunX, sunY), radius: 74));
    canvas.drawCircle(Offset(sunX, sunY), 74, haloPaint);
    canvas.drawCircle(
      Offset(sunX, sunY),
      20,
      Paint()
        ..color = isDark ? const Color(0xFFF3E4B5) : const Color(0xFFFFF4C8),
    );

    // 3. Distant layered hill silhouettes along horizon
    final ridgePaint = Paint()
      ..color = isDark ? const Color(0xFF1B2B44) : const Color(0xFFD2BC95);
    final ridge = Path()..moveTo(0, horizonY + 8);
    for (var x = 0.0; x <= size.width + 20; x += 24) {
      final h =
          12 +
          math.sin((x * 0.015) + yawRadians * 2.2) * 11 +
          math.cos((x * 0.032) - yawRadians * 1.4) * 6;
      ridge.lineTo(x, horizonY - h);
    }
    ridge
      ..lineTo(size.width, horizonY + 8)
      ..close();
    canvas.drawPath(ridge, ridgePaint);

    // 4. Ground plane gradient
    final groundRect = Rect.fromLTWH(
      0,
      horizonY,
      size.width,
      size.height - horizonY,
    );
    final groundPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: isDark
            ? const [Color(0xFF1E2D44), Color(0xFF122136), Color(0xFF0B1523)]
            : const [Color(0xFFDCC9A5), Color(0xFFCBB187), Color(0xFFB59A6E)],
      ).createShader(groundRect);
    canvas.drawRect(groundRect, groundPaint);

    // 5. Perspective scrolling grid lines (giving crisp 3D depth & movement feel)
    final gridColor = isDark
        ? const Color(0xFF42638E).withValues(alpha: 0.34)
        : const Color(0xFF7D633A).withValues(alpha: 0.25);
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1.1;

    final vanishX = size.width * 0.5;
    final groundH = size.height - horizonY;
    final offsetX = ((playerPos.longitude * 80) % 1.0) - 0.5;
    final offsetZ = (playerPos.latitude * 80) % 1.0;

    // Converging longitude rails
    for (var i = -10; i <= 10; i++) {
      final spread = (i + offsetX * 0.6) * 0.14;
      canvas.drawLine(
        Offset(vanishX + spread * size.width * 0.12, horizonY),
        Offset(vanishX + spread * size.width * 1.45, size.height),
        gridPaint,
      );
    }

    // Perspective latitude rings accelerating toward viewer
    for (var i = 0; i < 12; i++) {
      final t = (i + offsetZ) / 12.0;
      final curved = t * t;
      final y = horizonY + groundH * curved;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint..color = gridColor.withValues(alpha: 0.1 + curved * 0.35),
      );
    }

    // 6. Central warm sandstone heritage walkway guiding toward horizon
    final roadPaint = Paint()
      ..color = isDark
          ? const Color(0xFF2F3E56).withValues(alpha: 0.72)
          : const Color(0xFFF3E4C6).withValues(alpha: 0.8);
    final road = Path()
      ..moveTo(vanishX - 10, horizonY)
      ..lineTo(vanishX + 10, horizonY)
      ..lineTo(vanishX + 95, size.height)
      ..lineTo(vanishX - 95, size.height)
      ..close();
    canvas.drawPath(road, roadPaint);

    // 7. Horizon mist line blending ground & sky smoothly
    final mistRect = Rect.fromLTWH(0, horizonY - 26, size.width, 52);
    final mistPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          (isDark ? const Color(0xFF273852) : const Color(0xFFEDE0C4))
              .withValues(alpha: 0.78),
          Colors.transparent,
        ],
      ).createShader(mistRect);
    canvas.drawRect(mistRect, mistPaint);
  }

  @override
  bool shouldRepaint(covariant _OverworldTerrainPainter oldDelegate) {
    return oldDelegate.isDark != isDark ||
        oldDelegate.yawRadians != yawRadians ||
        oldDelegate.playerPos != playerPos ||
        oldDelegate.horizonY != horizonY;
  }
}
