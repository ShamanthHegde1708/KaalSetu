import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../utils/geo_utils.dart';

/// Public and discovery-gated endpoints for Indian heritage landmarks.
class HeritageEndpoint extends Endpoint {
  static const int _maxResults = 200;
  static const int _maxFilterLength = 100;
  static const int _maxSubmissionsPerUser = 20;
  static const Set<String> _allowedCategories = {
    'Temple',
    'Fort & Palace',
    'Monument',
    'Tomb & Garden',
    'Stepwell',
    'Rock-Cut Caves',
    'Ruins & City',
    'Observatory',
    'Cultural Site',
  };
  static const Set<String> _allowedRegions = {
    'North India',
    'South India',
    'East India',
    'West India',
    'Central India',
    'Northeast India',
  };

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
    final callerId = session.authenticated?.authUserId;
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

    return places.map((p) => _toSummary(p, callerId: callerId)).toList();
  }

  /// Returns a single published landmark summary, or null when missing.
  Future<HeritagePlaceSummary?> getPlaceById(
    Session session,
    int placeId,
  ) async {
    final callerId = session.authenticated?.authUserId;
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
    return _toSummary(place, callerId: callerId);
  }

  /// Allows an authenticated explorer to add a community heritage location in
  /// India with strict server-side validation, HTTPS-only URLs, and per-user
  /// submission limits.
  Future<HeritagePlaceSummary> submitHeritagePlace(
    Session session, {
    required String title,
    required String description,
    required double latitude,
    required double longitude,
    required String category,
    String region = 'North India',
    String? era,
    String? imageUrl,
    String? sourceTitle,
    String? sourceUrl,
  }) async {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw HeritageAccessException(
        code: 'unauthorized',
        message: 'Sign in to add your own heritage location.',
      );
    }

    final cleanTitle = title.trim().replaceAll(RegExp(r'\s+'), ' ');
    final cleanDesc = description.trim();
    if (cleanTitle.length < 3 || cleanTitle.length > 80) {
      throw HeritageAccessException(
        code: 'invalid_title',
        message: 'Location name must be between 3 and 80 characters.',
      );
    }
    if (cleanDesc.length < 10 || cleanDesc.length > 800) {
      throw HeritageAccessException(
        code: 'invalid_description',
        message: 'Description must be between 10 and 800 characters.',
      );
    }
    if (!GeoUtils.isWithinIndia(latitude, longitude)) {
      throw HeritageAccessException(
        code: 'outside_india',
        message:
            'Coordinates must be inside India '
            '(latitude 6.5°–37.5° N, longitude 68.0°–97.5° E).',
      );
    }

    final cleanCategory = _allowedCategories.contains(category.trim())
        ? category.trim()
        : 'Cultural Site';
    final cleanRegion = _allowedRegions.contains(region.trim())
        ? region.trim()
        : 'North India';
    final cleanEra = _cleanOptionalText(era, maxLen: 48);

    final validImageUrl = _validateOptionalHttpsUrl(
      imageUrl,
      fieldLabel: 'Photo URL',
    );
    final validSourceUrl =
        _validateOptionalHttpsUrl(sourceUrl, fieldLabel: 'Source URL') ??
        'https://www.incredibleindia.gov.in';
    final cleanSourceTitle =
        _cleanOptionalText(sourceTitle, maxLen: 120) ??
        'Community Explorer Contribution';

    final existingCount = await HeritagePlace.db.count(
      session,
      where: (t) => t.submittedByUserId.equals(userId),
    );
    if (existingCount >= _maxSubmissionsPerUser) {
      throw HeritageAccessException(
        code: 'submission_limit',
        message:
            'You have reached the limit of $_maxSubmissionsPerUser community '
            'locations. Remove an older one to add another.',
      );
    }

    final slugPart = cleanTitle
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    final shortSlug = slugPart.isEmpty
        ? 'site'
        : (slugPart.length > 36 ? slugPart.substring(0, 36) : slugPart);
    final stamp = DateTime.now().toUtc().millisecondsSinceEpoch;
    final userTag = userId.uuid.replaceAll('-', '').substring(0, 6);
    final slug = 'community-$shortSlug-$userTag-$stamp';

    final created = await HeritagePlace.db.insertRow(
      session,
      HeritagePlace(
        slug: slug,
        title: cleanTitle,
        description: cleanDesc,
        historicalStory:
            '$cleanDesc\n\n'
            'Note: This entry was contributed by a KaalSetu community explorer '
            'and has not been independently verified by heritage authorities.',
        latitude: latitude,
        longitude: longitude,
        discoveryRadiusMeters: 250,
        imageUrl: validImageUrl,
        category: cleanCategory,
        region: cleanRegion,
        era: cleanEra,
        sourceTitle: cleanSourceTitle,
        sourceUrl: validSourceUrl,
        isPublished: true,
        isCommunitySubmitted: true,
        submittedByUserId: userId,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    return _toSummary(created, callerId: userId);
  }

  /// Deletes a community heritage location strictly owned by the caller.
  Future<bool> deleteMySubmittedPlace(
    Session session,
    int placeId,
  ) async {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw HeritageAccessException(
        code: 'unauthorized',
        message: 'Sign in to manage your submitted locations.',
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
      where: (t) => t.id.equals(placeId),
    );
    if (place == null) {
      return false;
    }
    if (!place.isCommunitySubmitted || place.submittedByUserId != userId) {
      throw HeritageAccessException(
        code: 'forbidden',
        message: 'You can only remove locations that you added.',
      );
    }

    await UserCollection.db.deleteWhere(
      session,
      where: (t) => t.heritagePlaceId.equals(placeId),
    );
    await UserDiscovery.db.deleteWhere(
      session,
      where: (t) => t.heritagePlaceId.equals(placeId),
    );
    await HeritagePlace.db.deleteRow(session, place);
    return true;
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

    final callerId = session.authenticated?.authUserId;
    final matches = <HeritagePlaceSummary>[];
    for (final place in places) {
      final dist = GeoUtils.distanceMeters(
        fromLat: latitude,
        fromLng: longitude,
        toLat: place.latitude,
        toLng: place.longitude,
      );
      if (dist <= effectiveRadius) {
        matches.add(
          _toSummary(place, distanceMeters: dist, callerId: callerId),
        );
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

  static String? _cleanOptionalText(String? value, {required int maxLen}) {
    if (value == null) return null;
    final trimmed = value.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (trimmed.isEmpty) return null;
    return trimmed.length > maxLen ? trimmed.substring(0, maxLen) : trimmed;
  }

  static String? _validateOptionalHttpsUrl(
    String? value, {
    required String fieldLabel,
  }) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri == null ||
        uri.scheme.toLowerCase() != 'https' ||
        uri.host.isEmpty ||
        trimmed.length > 500) {
      throw HeritageAccessException(
        code: 'invalid_url',
        message: '$fieldLabel must be a valid https:// URL.',
      );
    }
    return uri.toString();
  }

  static HeritagePlaceSummary _toSummary(
    HeritagePlace place, {
    double? distanceMeters,
    UuidValue? callerId,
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
      isCommunitySubmitted: place.isCommunitySubmitted,
      submittedByMe: callerId != null && place.submittedByUserId == callerId,
      createdAt: place.createdAt,
    );
  }
}
