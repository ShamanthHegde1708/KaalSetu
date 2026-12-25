// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Animated ground sonar / radar ring radiating around the player's feet,
/// inspired by location-based exploration overworlds.
class OverworldRadarRing extends StatefulWidget {
  final Color color;
  final double size;
  final bool animate;

  const OverworldRadarRing({
    super.key,
    required this.color,
    this.size = 110,
    this.animate = true,
  });

  @override
  State<OverworldRadarRing> createState() => _OverworldRadarRingState();
}

class _OverworldRadarRingState extends State<OverworldRadarRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    if (widget.animate) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant OverworldRadarRing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
      _controller.value = 0.35;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _RadarPainter(
              color: widget.color,
              progress: widget.animate ? _controller.value : 0.35,
              showSecondWave: widget.animate,
            ),
          );
        },
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  final Color color;
  final double progress;
  final bool showSecondWave;

  const _RadarPainter({
    required this.color,
    required this.progress,
    required this.showSecondWave,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;

    // Soft base ground disc
    final basePaint = Paint()
      ..color = color.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, maxRadius * 0.56, basePaint);

    // Static crisp inner ring
    final innerStroke = Paint()
      ..color = color.withValues(alpha: 0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    canvas.drawCircle(center, maxRadius * 0.34, innerStroke);

    void drawWave(double t) {
      final radius = maxRadius * (0.24 + 0.76 * t);
      final alpha = (1.0 - t).clamp(0.0, 1.0) * 0.72;
      final paint = Paint()
        ..color = color.withValues(alpha: alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0 * (1.0 - t * 0.5);
      canvas.drawCircle(center, radius, paint);
    }

    drawWave(progress);
    if (showSecondWave) {
      drawWave((progress + 0.5) % 1.0);
    }
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.showSecondWave != showSecondWave;
  }
}
