// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/theme/kaal_setu_theme.dart';
import '../providers/heritage_providers.dart';

/// Interactive heritage map marker inspired by location-exploration games.
class LandmarkPin extends StatelessWidget {
  final String title;
  final String category;
  final LandmarkState state;
  final bool isSelected;
  final VoidCallback onTap;

  const LandmarkPin({
    super.key,
    required this.title,
    required this.category,
    required this.state,
    required this.isSelected,
    required this.onTap,
  });

  Color _pinColor() {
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
    final accent = _pinColor();
    final scale = isSelected ? 1.18 : 1.0;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                if (isSelected)
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent.withValues(alpha: 0.28),
                      border: Border.all(
                        color: KaalSetuColors.goldLight.withValues(alpha: 0.7),
                        width: 1.5,
                      ),
                    ),
                  ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: KaalSetuColors.midnight,
                    border: Border.all(
                      color: accent,
                      width: isSelected ? 2.8 : 2.1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.45),
                        blurRadius: isSelected ? 14 : 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(
                    _icon(),
                    size: 18,
                    color: accent,
                  ),
                ),
                Positioned(
                  right: isSelected ? 4 : 0,
                  top: isSelected ? 4 : 0,
                  child: Container(
                    width: 13,
                    height: 13,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: state == LandmarkState.discovered
                          ? KaalSetuColors.discoveredEmerald
                          : KaalSetuColors.midnightElevated,
                      border: Border.all(color: accent, width: 1.1),
                    ),
                    child: Icon(
                      state == LandmarkState.discovered
                          ? Icons.check_rounded
                          : state == LandmarkState.browsed
                          ? Icons.visibility_rounded
                          : Icons.lock_rounded,
                      size: 8,
                      color: KaalSetuColors.goldLight,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            if (isSelected)
              Container(
                constraints: const BoxConstraints(maxWidth: 130),
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: KaalSetuColors.midnight.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: accent.withValues(alpha: 0.6)),
                ),
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: KaalSetuColors.inkLight,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
