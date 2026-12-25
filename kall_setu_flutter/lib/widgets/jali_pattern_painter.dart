// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Paints a subtle repeating geometric jali / lattice pattern inspired by
/// Indian sandstone screens.
class JaliPatternPainter extends CustomPainter {
  final Color color;
  final double cellSize;
  final double strokeWidth;

  const JaliPatternPainter({
    required this.color,
    this.cellSize = 38,
    this.strokeWidth = 0.9,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final cols = (size.width / cellSize).ceil() + 1;
    final rows = (size.height / cellSize).ceil() + 1;
    final half = cellSize / 2;
    final inner = cellSize * 0.24;

    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final cx = c * cellSize;
        final cy = r * cellSize;

        // Outer diamond
        final path = Path()
          ..moveTo(cx, cy - half)
          ..lineTo(cx + half, cy)
          ..lineTo(cx, cy + half)
          ..lineTo(cx - half, cy)
          ..close();
        canvas.drawPath(path, paint);

        // Inner medallion ring
        canvas.drawCircle(Offset(cx, cy), inner, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant JaliPatternPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.cellSize != cellSize ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
