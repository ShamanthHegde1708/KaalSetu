import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import 'auth_providers.dart';
import 'client_provider.dart';

/// Outcome of requesting and reading the device's current GPS position.
enum LocationReadStatus {
  success,
  serviceDisabled,
  permissionDenied,
  permissionPermanentlyDenied,
  unavailable,
}

class LocationReadResult {
  final LocationReadStatus status;
  final double? latitude;
  final double? longitude;
  final double? accuracyMeters;
  final String? errorMessage;

  const LocationReadResult({
    required this.status,
    this.latitude,
    this.longitude,
    this.accuracyMeters,
    this.errorMessage,
  });

  bool get hasCoordinates =>
      status == LocationReadStatus.success &&
      latitude != null &&
      longitude != null;
}

/// Coordinates cached for displaying live distance pills on the map/list.
class UserLocationNotifier extends Notifier<LocationReadResult?> {
  @override
  LocationReadResult? build() => null;

  void update(LocationReadResult? result) => state = result;
}

final userLocationProvider =
    NotifierProvider<UserLocationNotifier, LocationReadResult?>(
      UserLocationNotifier.new,
    );

/// Reads the user's current GPS location safely using `geolocator`.
Future<LocationReadResult> readCurrentDeviceLocation() async {
  try {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return const LocationReadResult(
        status: LocationReadStatus.serviceDisabled,
        errorMessage:
            'Location services are turned off on your device. '
            'Enable GPS to verify your visit, or continue browsing without it.',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      return const LocationReadResult(
        status: LocationReadStatus.permissionDenied,
        errorMessage:
            'Location permission was denied. KaalSetu only needs it while '
            'checking your arrival at a heritage landmark.',
      );
    }

    if (permission == LocationPermission.deniedForever) {
      return const LocationReadResult(
        status: LocationReadStatus.permissionPermanentlyDenied,
        errorMessage:
            'Location permission is permanently denied in device settings. '
            'Enable it in Settings to unlock stories with GPS.',
      );
    }

    Position? position;
    try {
      position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 8),
        ),
      );
    } catch (_) {
      // Fallback to cached device location when live GPS times out indoors.
      position = await Geolocator.getLastKnownPosition();
    }

    if (position == null) {
      return const LocationReadResult(
        status: LocationReadStatus.unavailable,
        errorMessage:
            'Could not get a GPS fix right now. If you are on a web preview '
            'or indoors, tap Demo Avatar to preview your live marker.',
      );
    }

    return LocationReadResult(
      status: LocationReadStatus.success,
      latitude: position.latitude,
      longitude: position.longitude,
      accuracyMeters: position.accuracy,
    );
  } catch (e) {
    return LocationReadResult(
      status: LocationReadStatus.unavailable,
      errorMessage:
          'Unable to determine your GPS location right now. '
          'Try moving into an open area or checking browser permissions.',
    );
  }
}

/// Computes straight-line distance in meters between two WGS-84 coordinates.
double distanceBetweenMeters({
  required double startLat,
  required double startLng,
  required double endLat,
  required double endLng,
}) {
  return Geolocator.distanceBetween(startLat, startLng, endLat, endLng);
}

/// Queries whether the Serverpod server has dev-only arrival simulation enabled.
///
/// Always `false` in staging/production builds.
final demoModeAvailableProvider = FutureProvider<bool>((ref) async {
  try {
    final client = ref.watch(serverpodClientProvider);
    return await client.discovery.isDemoModeAvailable();
  } catch (_) {
    return false;
  }
});

/// Fetches personal discoveries for the signed-in user (empty when signed out).
final myDiscoveriesProvider = FutureProvider<List<UserDiscovery>>((ref) async {
  final isSignedIn = ref.watch(isSignedInProvider);
  if (!isSignedIn) return const <UserDiscovery>[];

  final client = ref.watch(serverpodClientProvider);
  return client.discovery.getMyDiscoveries();
});

/// Fast lookup set of landmark IDs discovered by the signed-in user.
final discoveredPlaceIdsProvider = Provider<Set<int>>((ref) {
  final discoveries = ref.watch(myDiscoveriesProvider).asData?.value ?? [];
  return discoveries.map((d) => d.heritagePlaceId).toSet();
});

/// Total discovery points earned so far by the signed-in user.
final discoveryPointsTotalProvider = Provider<int>((ref) {
  final discoveries = ref.watch(myDiscoveriesProvider).asData?.value ?? [];
  return discoveries.fold<int>(0, (sum, d) => sum + d.awardedPoints);
});
