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
        ? const Color(0xDD07101C)
        : const Color(0xCCE7DCC6);

    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0.0, 0.02),
            radius: 0.78,
            colors: [
              Colors.transparent,
              Colors.transparent,
              edgeColor.withValues(alpha: 0.42),
              edgeColor,
            ],
            stops: const [0.0, 0.46, 0.72, 1.0],
          ),
        ),
      ),
    );
  }
}
