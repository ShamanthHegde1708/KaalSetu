import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// Advisory motion safety state derived from combined GPS speed + brief
/// in-memory accelerometer/gyroscope activity hints.
///
/// Important: Accelerometer and gyroscope readings alone are NEVER treated as
/// a reliable speed measurement, and no raw sensor samples are stored or sent
/// to the backend. Warnings are advisory only and never award or deny points.
class MotionSafetyState {
  final bool sensorAvailable;
  final bool isMovingTooFast;
  final bool warningDismissed;
  final double? estimatedSpeedMps;
  final double motionActivityHint;

  const MotionSafetyState({
    this.sensorAvailable = false,
    this.isMovingTooFast = false,
    this.warningDismissed = false,
    this.estimatedSpeedMps,
    this.motionActivityHint = 0.0,
  });

  bool get shouldShowBanner => isMovingTooFast && !warningDismissed;

  MotionSafetyState copyWith({
    bool? sensorAvailable,
    bool? isMovingTooFast,
    bool? warningDismissed,
    double? estimatedSpeedMps,
    bool clearSpeed = false,
    double? motionActivityHint,
  }) {
    return MotionSafetyState(
      sensorAvailable: sensorAvailable ?? this.sensorAvailable,
      isMovingTooFast: isMovingTooFast ?? this.isMovingTooFast,
      warningDismissed: warningDismissed ?? this.warningDismissed,
      estimatedSpeedMps: clearSpeed
          ? null
          : (estimatedSpeedMps ?? this.estimatedSpeedMps),
      motionActivityHint: motionActivityHint ?? this.motionActivityHint,
    );
  }
}

/// Manages foreground-only motion sensing and speed-safety warning state.
class MotionSafetyNotifier extends Notifier<MotionSafetyState> {
  /// ~20 km/h (5.56 m/s) — comfortably above normal walking (~1.4 m/s) and
  /// jogging, tolerating short GPS jitter and casual cycling spikes.
  static const double unsafeSpeedThresholdMps = 5.56;
  static const int _requiredConsecutiveFastSamples = 2;

  StreamSubscription<UserAccelerometerEvent>? _accelSub;
  StreamSubscription<GyroscopeEvent>? _gyroSub;
  int _consecutiveFastGpsSamples = 0;
  double _lastAccelMag = 0.0;
  double _lastGyroMag = 0.0;

  @override
  MotionSafetyState build() {
    ref.onDispose(stopSensors);
    return const MotionSafetyState();
  }

  /// Starts lightweight foreground sensor sampling (automatically throttled
  /// in low-power mode). Fails silently when unsupported (e.g. desktop/web).
  void startSensors({required bool lowPower}) {
    stopSensors();
    final interval = lowPower
        ? const Duration(milliseconds: 500)
        : SensorInterval.normalInterval;

    try {
      _accelSub = userAccelerometerEventStream(samplingPeriod: interval).listen(
        (event) {
          _lastAccelMag = math.sqrt(
            event.x * event.x + event.y * event.y + event.z * event.z,
          );
          _updateActivityHint();
        },
        onError: (_) {
          // Device or browser does not expose accelerometer.
          stopSensors();
        },
      );
      _gyroSub = gyroscopeEventStream(samplingPeriod: interval).listen(
        (event) {
          _lastGyroMag = math.sqrt(
            event.x * event.x + event.y * event.y + event.z * event.z,
          );
          _updateActivityHint();
        },
        onError: (_) {
          // Device or browser does not expose gyroscope.
        },
      );
      state = state.copyWith(sensorAvailable: true);
    } catch (_) {
      state = state.copyWith(sensorAvailable: false);
    }
  }

  /// Stops all sensor subscriptions immediately (e.g., on pause or toggle off).
  void stopSensors() {
    _accelSub?.cancel();
    _gyroSub?.cancel();
    _accelSub = null;
    _gyroSub = null;
    _lastAccelMag = 0.0;
    _lastGyroMag = 0.0;
  }

  /// Evaluates an incoming GPS speed reading (m/s) with consecutive-sample
  /// smoothing to avoid noisy single-point warnings.
  void reportGpsSpeed(double? speedMps, {double? accuracyMeters}) {
    if (speedMps == null || !speedMps.isFinite || speedMps < 0) {
      return;
    }
    // Ignore very noisy fixes when assessing speed.
    if (accuracyMeters != null && accuracyMeters > 60) {
      return;
    }

    if (speedMps >= unsafeSpeedThresholdMps) {
      _consecutiveFastGpsSamples++;
    } else {
      _consecutiveFastGpsSamples = 0;
    }

    final shouldWarn =
        _consecutiveFastGpsSamples >= _requiredConsecutiveFastSamples;
    state = state.copyWith(
      estimatedSpeedMps: speedMps,
      isMovingTooFast: shouldWarn,
      // Re-arm warning only after user slows down and speeds back up.
      warningDismissed: shouldWarn ? state.warningDismissed : false,
    );
  }

  /// Allows the user to dismiss the advisory safety banner easily.
  void dismissWarning() {
    state = state.copyWith(warningDismissed: true);
  }

  /// Clears advisory warning and sensor hint when tracking stops.
  void reset() {
    stopSensors();
    _consecutiveFastGpsSamples = 0;
    state = const MotionSafetyState();
  }

  void _updateActivityHint() {
    // Simple rolling blend for UI transparency only — never used as speed.
    final blended = (_lastAccelMag * 0.65) + (_lastGyroMag * 0.35);
    final smoothed = (state.motionActivityHint * 0.7) + (blended * 0.3);
    if ((smoothed - state.motionActivityHint).abs() > 0.25) {
      state = state.copyWith(motionActivityHint: smoothed);
    }
  }
}

final motionSafetyProvider =
    NotifierProvider<MotionSafetyNotifier, MotionSafetyState>(
      MotionSafetyNotifier.new,
    );
