import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../utils/geo_utils.dart';

/// Public and discovery-gated endpoints for Indian heritage landmarks.
class HeritageEndpoint extends Endpoint {
  static const int _maxResults = 200;
  static const int _maxFilterLength = 100;

  /// Returns published landmarks with safe summary fields (story omitted).
  ///
  /// Optional [category], [region], and free-text [query] filters are trimmed
  /// and matched case-insensitively on the server.
  Future<List<HeritagePlaceSummary>> getPublishedPlaces(
    Session session, {
    String? category,
    String? region,
    String? query,
  }) async {
    final cleanCategory = _sanitizeFilter(category);
    final cleanRegion = _sanitizeFilter(region);
    final cleanQuery = _sanitizeFilter(query);

    final places = await HeritagePlace.db.find(
      session,
      where: (t) {
        var expr = t.isPublished.equals(true);
        if (cleanCategory != null) {
          expr = expr & t.category.ilike(cleanCategory);
        }
        if (cleanRegion != null) {
          expr = expr & t.region.ilike(cleanRegion);
        }
        if (cleanQuery != null) {
          final pattern = '%$cleanQuery%';
          expr =
              expr &
              (t.title.ilike(pattern) |
                  t.description.ilike(pattern) |
                  t.region.ilike(pattern) |
                  t.category.ilike(pattern));
        }
        return expr;
      },
      orderBy: (t) => t.title,
      limit: _maxResults,
    );

    return places.map(_toSummary).toList();
  }

  /// Returns a single published landmark summary, or null when missing.
  Future<HeritagePlaceSummary?> getPlaceById(
    Session session,
    int placeId,
  ) async {
    if (placeId <= 0) {
      throw HeritageAccessException(
        code: 'invalid_id',
        message: 'Heritage place ID must be a positive integer.',
      );
    }

    final place = await HeritagePlace.db.findFirstRow(
      session,
      where: (t) => t.id.equals(placeId) & t.isPublished.equals(true),
    );
    if (place == null) {
      return null;
    }
    return _toSummary(place);
  }

  /// Returns published landmarks within [radiusMeters] sorted nearest-first.
  Future<List<HeritagePlaceSummary>> getNearbyPlaces(
    Session session,
    double latitude,
    double longitude,
    double radiusMeters,
  ) async {
    if (!GeoUtils.isValidCoordinate(latitude, longitude)) {
      throw HeritageAccessException(
        code: 'invalid_coordinates',
        message: 'Latitude must be between -90 and 90, longitude -180 to 180.',
      );
    }
    if (!radiusMeters.isFinite || radiusMeters <= 0) {
      throw HeritageAccessException(
        code: 'invalid_radius',
        message: 'Search radius must be a positive finite distance.',
      );
    }

    final effectiveRadius = radiusMeters > GeoUtils.maxQueryRadiusMeters
        ? GeoUtils.maxQueryRadiusMeters
        : radiusMeters;

    final places = await HeritagePlace.db.find(
      session,
      where: (t) => t.isPublished.equals(true),
      limit: _maxResults,
    );

    final matches = <HeritagePlaceSummary>[];
    for (final place in places) {
      final dist = GeoUtils.distanceMeters(
        fromLat: latitude,
        fromLng: longitude,
        toLat: place.latitude,
        toLng: place.longitude,
      );
      if (dist <= effectiveRadius) {
        matches.add(_toSummary(place, distanceMeters: dist));
      }
    }

    matches.sort(
      (a, b) => (a.distanceMeters ?? double.infinity).compareTo(
        b.distanceMeters ?? double.infinity,
      ),
    );
    return matches;
  }

  /// Returns the unlocked story only for authenticated users who discovered
  /// this landmark.
  Future<HeritageStory> getPlaceStory(
    Session session,
    int placeId,
  ) async {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw HeritageAccessException(
        code: 'unauthorized',
        message: 'Sign in to access unlocked heritage stories.',
      );
    }
    if (placeId <= 0) {
      throw HeritageAccessException(
        code: 'invalid_id',
        message: 'Heritage place ID must be a positive integer.',
      );
    }

    final place = await HeritagePlace.db.findFirstRow(
      session,
      where: (t) => t.id.equals(placeId) & t.isPublished.equals(true),
    );
    if (place == null) {
      throw HeritageAccessException(
        code: 'not_found',
        message: 'Heritage landmark not found.',
      );
    }

    final discovery = await UserDiscovery.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId) & t.heritagePlaceId.equals(placeId),
    );
    if (discovery == null) {
      throw HeritageAccessException(
        code: 'discovery_required',
        message:
            'Visit ${place.title} in person to unlock its historical story.',
      );
    }

    return HeritageStory(
      placeId: place.id!,
      title: place.title,
      historicalStory: place.historicalStory,
      category: place.category,
      region: place.region,
      era: place.era,
      imageUrl: place.imageUrl,
      historicalImageUrl: place.historicalImageUrl,
      historicalImageCaption: place.historicalImageCaption,
      historicalImageSource: place.historicalImageSource,
      sourceTitle: place.sourceTitle,
      sourceUrl: place.sourceUrl,
      discoveredAt: discovery.discoveredAt,
    );
  }

  static String? _sanitizeFilter(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    // Strip LIKE wildcards and escape character from raw user input.
    final safe = trimmed
        .replaceAll('\\', '')
        .replaceAll('%', '')
        .replaceAll('_', '');
    if (safe.isEmpty) return null;
    return safe.length > _maxFilterLength
        ? safe.substring(0, _maxFilterLength)
        : safe;
  }

  static HeritagePlaceSummary _toSummary(
    HeritagePlace place, {
    double? distanceMeters,
  }) {
    return HeritagePlaceSummary(
      id: place.id!,
      slug: place.slug,
      title: place.title,
      description: place.description,
      latitude: place.latitude,
      longitude: place.longitude,
      discoveryRadiusMeters: place.discoveryRadiusMeters,
      imageUrl: place.imageUrl,
      historicalImageUrl: place.historicalImageUrl,
      historicalImageCaption: place.historicalImageCaption,
      historicalImageSource: place.historicalImageSource,
      category: place.category,
      region: place.region,
      era: place.era,
      sourceTitle: place.sourceTitle,
      sourceUrl: place.sourceUrl,
      distanceMeters: distanceMeters,
      createdAt: place.createdAt,
    );
  }
}
