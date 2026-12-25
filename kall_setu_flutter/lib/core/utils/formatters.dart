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

/// Safely opens an external HTTPS source citation URL.
Future<bool> openVerifiedSourceUrl(String rawUrl) async {
  final uri = Uri.tryParse(rawUrl);
  if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
    return false;
  }
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}
