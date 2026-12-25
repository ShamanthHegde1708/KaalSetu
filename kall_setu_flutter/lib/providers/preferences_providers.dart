// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

/// User-controlled light/dark theme toggle.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.dark;

  void toggle() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }

  void setMode(ThemeMode mode) => state = mode;
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

/// Low-power mode reduces map filter GPU work, disables animations & 3D mode,
/// and throttles GPS/motion sensor sampling while preserving safety checks.
class LowPowerModeNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() {
    state = !state;
    if (state) {
      // Automatically fall back to crisp 2D map when saving battery.
      ref.read(is3dModeProvider.notifier).setEnabled(false);
    }
  }

  void setEnabled(bool enabled) {
    state = enabled;
    if (enabled) {
      ref.read(is3dModeProvider.notifier).setEnabled(false);
    }
  }
}

final lowPowerModeProvider = NotifierProvider<LowPowerModeNotifier, bool>(
  LowPowerModeNotifier.new,
);

/// Optional tilted perspective 3D avatar exploration mode (instant 2D fallback).
class Map3dModeNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() {
    if (ref.read(lowPowerModeProvider)) return;
    state = !state;
  }

  void setEnabled(bool enabled) => state = enabled;
}

final is3dModeProvider = NotifierProvider<Map3dModeNotifier, bool>(
  Map3dModeNotifier.new,
);

/// Explicit user consent toggle for foreground live player GPS tracking.
class LiveTrackingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setEnabled(bool enabled) => state = enabled;
}

final liveTrackingEnabledProvider =
    NotifierProvider<LiveTrackingNotifier, bool>(
      LiveTrackingNotifier.new,
    );

/// Strictly local, offline joystick exploration toggle (no server writes,
/// no online points, no leaderboard credit).
class DemoJoystickModeNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;

  void setEnabled(bool enabled) => state = enabled;
}

final demoJoystickModeProvider =
    NotifierProvider<DemoJoystickModeNotifier, bool>(
      DemoJoystickModeNotifier.new,
    );

/// Bounded showcase coordinates for local Demo Joystick exploration
/// (centered on the Agra–Delhi heritage corridor inside India).
class DemoAvatarPositionNotifier extends Notifier<LatLng> {
  static const LatLng initialCenter = LatLng(27.17417, 78.04222);
  static const double minLat = 26.85;
  static const double maxLat = 28.68;
  static const double minLng = 75.75;
  static const double maxLng = 78.45;

  @override
  LatLng build() => initialCenter;

  void moveBy({required double deltaLat, required double deltaLng}) {
    final nextLat = (state.latitude + deltaLat).clamp(minLat, maxLat);
    final nextLng = (state.longitude + deltaLng).clamp(minLng, maxLng);
    state = LatLng(nextLat, nextLng);
  }

  void reset() => state = initialCenter;
}

final demoAvatarPositionProvider =
    NotifierProvider<DemoAvatarPositionNotifier, LatLng>(
      DemoAvatarPositionNotifier.new,
    );
