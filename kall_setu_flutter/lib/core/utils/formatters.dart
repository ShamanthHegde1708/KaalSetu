import 'package:url_launcher/url_launcher.dart';

/// Formats a distance in meters into a concise human-readable label.
String formatDistanceMeters(double meters) {
  if (meters < 1000) {
    return '${meters.round()} m';
  }
  final km = meters / 1000.0;
  if (km < 10) {
    return '${km.toStringAsFixed(1)} km';
  }
  return '${km.round()} km';
}

/// Validates that [rawUrl] is a well-formed HTTPS link with a non-empty host.
Uri? parseVerifiedSourceUrl(String rawUrl) {
  final uri = Uri.tryParse(rawUrl.trim());
  if (uri == null || uri.scheme != 'https' || !uri.hasAuthority) {
    return null;
  }
  if (uri.host.isEmpty) {
    return null;
  }
  return uri;
}

/// Safely opens an external verified HTTPS source citation URL.
Future<bool> openVerifiedSourceUrl(String rawUrl) async {
  final uri = parseVerifiedSourceUrl(rawUrl);
  if (uri == null) {
    return false;
  }
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}
