// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/kaal_setu_theme.dart';

/// Accessible on-screen virtual joystick strictly for offline Demo Mode.
///
/// Clearly labeled so simulated movement is never confused with real GPS.
class DemoJoystick extends StatefulWidget {
  final ValueChanged<Offset> onMove;
  final VoidCallback onReset;

  const DemoJoystick({
    super.key,
    required this.onMove,
    required this.onReset,
  });

  @override
  State<DemoJoystick> createState() => _DemoJoystickState();
}

class _DemoJoystickState extends State<DemoJoystick> {
  static const double _radius = 40.0;
  Offset _knob = Offset.zero;

  void _handleDelta(Offset localPos, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final raw = localPos - center;
    final dist = raw.distance;
    final clamped = dist > _radius ? raw * (_radius / dist) : raw;
    setState(() => _knob = clamped);
    widget.onMove(Offset(clamped.dx / _radius, -clamped.dy / _radius));
  }

  void _resetKnob() {
    setState(() => _knob = Offset.zero);
  }

  @override
  Widget build(BuildContext context) {
    const padSize = Size(116, 116);
    return Semantics(
      label: 'Demo joystick controls for simulated movement',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF0E3A54).withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: const Color(0xFF4FB3E8).withValues(alpha: 0.8),
              ),
            ),
            child: const Text(
              'DEMO ONLY • No Points',
              style: TextStyle(
                color: Color(0xFFBBE6FA),
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onPanStart: (d) => _handleDelta(d.localPosition, padSize),
                onPanUpdate: (d) => _handleDelta(d.localPosition, padSize),
                onPanEnd: (_) => _resetKnob(),
                onPanCancel: _resetKnob,
                child: Container(
                  width: padSize.width,
                  height: padSize.height,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: KaalSetuColors.midnight.withValues(alpha: 0.86),
                    border: Border.all(
                      color: const Color(0xFF4FB3E8).withValues(alpha: 0.72),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.4),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(
                        Icons.open_with_rounded,
                        color: Color(0x554FB3E8),
                        size: 46,
                      ),
                      Transform.translate(
                        offset: _knob,
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF4FB3E8),
                          ),
                          child: const Icon(
                            Icons.navigation_rounded,
                            color: KaalSetuColors.midnight,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                tooltip: 'Reset demo avatar position',
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFF0E3A54),
                  foregroundColor: const Color(0xFFBBE6FA),
                  minimumSize: const Size(44, 44),
                ),
                onPressed: widget.onReset,
                icon: const Icon(Icons.replay_rounded, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
