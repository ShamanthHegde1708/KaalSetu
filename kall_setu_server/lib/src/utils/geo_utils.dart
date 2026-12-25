import 'dart:math' as math;

/// Geographic validation and great-circle distance utilities.
class GeoUtils {
  static const double _earthRadiusMeters = 6371000.0;

  /// Maximum allowed radius for public nearby-place queries (5,000 km).
  static const double maxQueryRadiusMeters = 5000000.0;

  /// Returns true when [latitude] and [longitude] are finite WGS-84 values.
  static bool isValidCoordinate(double latitude, double longitude) {
    if (!latitude.isFinite || !longitude.isFinite) {
      return false;
    }
    return latitude >= -90.0 &&
        latitude <= 90.0 &&
        longitude >= -180.0 &&
        longitude <= 180.0;
  }

  /// Returns true when [latitude] and [longitude] fall inside India's
  /// geographic bounding box (used for community-submitted India landmarks).
  static bool isWithinIndia(double latitude, double longitude) {
    if (!isValidCoordinate(latitude, longitude)) return false;
    return latitude >= 6.5 &&
        latitude <= 37.5 &&
        longitude >= 68.0 &&
        longitude <= 97.5;
  }

  /// Calculates the Haversine great-circle distance in meters between two points.
  static double distanceMeters({
    required double fromLat,
    required double fromLng,
    required double toLat,
    required double toLng,
  }) {
    final dLat = _toRadians(toLat - fromLat);
    final dLng = _toRadians(toLng - fromLng);
    final lat1 = _toRadians(fromLat);
    final lat2 = _toRadians(toLat);

    final sinHalfLat = math.sin(dLat / 2);
    final sinHalfLng = math.sin(dLng / 2);
    final a =
        sinHalfLat * sinHalfLat +
        math.cos(lat1) * math.cos(lat2) * sinHalfLng * sinHalfLng;
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return _earthRadiusMeters * c;
  }

  static double _toRadians(double degrees) => degrees * (math.pi / 180.0);
}
