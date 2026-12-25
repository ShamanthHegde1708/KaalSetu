// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Subtle visual vignette framing the India-focused map viewport to gently
/// de-emphasize areas beyond the core region without blocking controls or
/// making the map unusable. Disabled in Low-Power Mode.
class IndiaFocusOverlay extends StatelessWidget {
  final bool isDark;
  final bool enabled;

  const IndiaFocusOverlay({
    super.key,
    required this.isDark,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return const SizedBox.shrink();

    final edgeColor = isDark
        ? const Color(0xAA08111D)
        : const Color(0x88E7DCC6);

    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0.0, 0.04),
            radius: 0.92,
            colors: [
              Colors.transparent,
              Colors.transparent,
              edgeColor.withValues(alpha: 0.25),
              edgeColor,
            ],
            stops: const [0.0, 0.56, 0.78, 1.0],
          ),
        ),
      ),
    );
  }
}
