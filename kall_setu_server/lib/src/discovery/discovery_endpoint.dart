import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import '../utils/geo_utils.dart';

/// Endpoints for server-validated GPS landmark discovery, story unlocking,
/// and transactional artifact awarding.
///
/// Security note: Ordinary client-submitted GPS coordinates can be spoofed.
/// For this MVP we validate coordinate ranges, optional accuracy readings,
/// radius bounds, authentication, and uniqueness in a database transaction,
/// and strictly limit demo simulation to `development` run mode.
class DiscoveryEndpoint extends Endpoint {
  /// Server-determined points awarded for discovering a heritage landmark.
  static const int discoveryPointsReward = 100;

  /// Reject obviously unusable GPS readings when the client reports accuracy.
  static const double maxAcceptedAccuracyMeters = 1000.0;

  /// Returns whether the clearly labeled dev-only arrival simulator is enabled.
  ///
  /// Always `false` in staging, production, and test run modes.
  Future<bool> isDemoModeAvailable(Session session) async {
    return session.server.runMode == ServerpodRunMode.development;
  }

  /// Validates proximity to [placeId], unlocks its historical story, and
  /// awards its signature cultural artifact atomically in one transaction.
  ///
  /// Repeat discoveries never grant duplicate points or duplicate artifacts.
  Future<DiscoveryResult> discoverPlace(
    Session session,
    int placeId,
    double latitude,
    double longitude, {
    double? accuracyMeters,
    bool useDemoSimulation = false,
  }) async {
    final userId = _requireUserId(session);

    if (placeId <= 0) {
      throw HeritageAccessException(
        code: 'invalid_id',
        message: 'Heritage place ID must be a positive integer.',
      );
    }

    final isDevDemo =
        useDemoSimulation &&
        session.server.runMode == ServerpodRunMode.development;

    if (useDemoSimulation && !isDevDemo) {
      throw HeritageAccessException(
        code: 'demo_disabled',
        message:
            'Simulated arrival is only available in development mode. '
            'Visit this landmark in person to unlock its story.',
      );
    }

    if (!isDevDemo) {
      if (!GeoUtils.isValidCoordinate(latitude, longitude)) {
        throw HeritageAccessException(
          code: 'invalid_coordinates',
          message: 'Submitted GPS coordinates are invalid.',
        );
      }
      if (accuracyMeters != null) {
        if (!accuracyMeters.isFinite || accuracyMeters < 0) {
          throw HeritageAccessException(
            code: 'invalid_accuracy',
            message: 'GPS accuracy reading is invalid.',
          );
        }
        if (accuracyMeters > maxAcceptedAccuracyMeters) {
          throw HeritageAccessException(
            code: 'low_accuracy',
            message:
                'GPS signal accuracy (${accuracyMeters.round()} m) is too low '
                'to verify arrival. Try stepping into an open area.',
          );
        }
      }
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

    final computedDistance = isDevDemo
        ? 0.0
        : GeoUtils.distanceMeters(
            fromLat: latitude,
            fromLng: longitude,
            toLat: place.latitude,
            toLng: place.longitude,
          );

    // Existing discovery: allow returning explorers to reopen stories from
    // anywhere without duplicate rewards. Backfill an artifact once only if
    // the discovery was recorded before Phase 3 artifacts were seeded.
    final existing = await UserDiscovery.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId) & t.heritagePlaceId.equals(placeId),
    );
    if (existing != null) {
      final artifact = await _ensureArtifactForExistingDiscovery(
        session,
        userId: userId,
        discovery: existing,
      );
      return DiscoveryResult(
        alreadyDiscovered: true,
        discovery: artifact != null && existing.artifactId == null
            ? existing.copyWith(artifactId: artifact.id)
            : existing,
        story: _toStory(place, existing.discoveredAt),
        earnedArtifact: null,
        distanceMeters: computedDistance,
        message:
            'Already discovered on ${_formatDate(existing.discoveredAt)}. '
            'No additional points awarded.',
      );
    }

    if (!isDevDemo && computedDistance > place.discoveryRadiusMeters) {
      throw HeritageAccessException(
        code: 'outside_radius',
        message:
            'You are ${_formatDistance(computedDistance)} away. Move within '
            '${_formatDistance(place.discoveryRadiusMeters)} of ${place.title} '
            'to unlock its story.',
      );
    }

    // Atomic transaction: insert discovery + award unique signature artifact.
    UserDiscovery savedDiscovery;
    Artifact? awardedArtifact;
    var alreadyDiscovered = false;

    try {
      final outcome = await session.db.transaction((tx) async {
        final doubleCheck = await UserDiscovery.db.findFirstRow(
          session,
          where: (t) =>
              t.userId.equals(userId) & t.heritagePlaceId.equals(placeId),
          transaction: tx,
        );
        if (doubleCheck != null) {
          return (discovery: doubleCheck, artifact: null, duplicate: true);
        }

        final now = DateTime.now().toUtc();
        final placeArtifact = await Artifact.db.findFirstRow(
          session,
          where: (t) =>
              t.heritagePlaceId.equals(placeId) & t.isActive.equals(true),
          transaction: tx,
        );

        final insertedDiscovery = await UserDiscovery.db.insertRow(
          session,
          UserDiscovery(
            userId: userId,
            heritagePlaceId: placeId,
            discoveredAt: now,
            discoveryMethod: isDevDemo ? 'dev_demo' : 'gps',
            awardedPoints: discoveryPointsReward,
            artifactId: placeArtifact?.id,
          ),
          transaction: tx,
        );

        Artifact? granted;
        if (placeArtifact != null && placeArtifact.id != null) {
          final existingCollection = await UserCollection.db.findFirstRow(
            session,
            where: (t) =>
                t.userId.equals(userId) &
                t.artifactId.equals(placeArtifact.id!),
            transaction: tx,
          );
          if (existingCollection == null) {
            await UserCollection.db.insertRow(
              session,
              UserCollection(
                userId: userId,
                artifactId: placeArtifact.id!,
                heritagePlaceId: placeId,
                collectedAt: now,
              ),
              transaction: tx,
            );
            granted = placeArtifact;
          }
        }

        return (
          discovery: insertedDiscovery,
          artifact: granted,
          duplicate: false,
        );
      });

      savedDiscovery = outcome.discovery;
      awardedArtifact = outcome.artifact;
      alreadyDiscovered = outcome.duplicate;
    } on DatabaseException catch (_) {
      final concurrentRow = await UserDiscovery.db.findFirstRow(
        session,
        where: (t) =>
            t.userId.equals(userId) & t.heritagePlaceId.equals(placeId),
      );
      if (concurrentRow == null) rethrow;
      savedDiscovery = concurrentRow;
      alreadyDiscovered = true;
    }

    final totalGranted =
        discoveryPointsReward + (awardedArtifact?.pointsReward ?? 0);

    return DiscoveryResult(
      alreadyDiscovered: alreadyDiscovered,
      discovery: savedDiscovery,
      story: _toStory(place, savedDiscovery.discoveredAt),
      earnedArtifact: awardedArtifact,
      distanceMeters: computedDistance,
      message: alreadyDiscovered
          ? 'Already discovered. No duplicate points awarded.'
          : isDevDemo
          ? 'Story unlocked in DEV DEMO mode (+$totalGranted pts).'
          : 'Landmark discovered! Story & artifact unlocked (+$totalGranted pts).',
    );
  }

  /// Backfills a missing artifact entry idempotently for discoveries created
  /// before Phase 3 artifacts existed.
  Future<Artifact?> _ensureArtifactForExistingDiscovery(
    Session session, {
    required UuidValue userId,
    required UserDiscovery discovery,
  }) async {
    if (discovery.artifactId != null) return null;

    final placeArtifact = await Artifact.db.findFirstRow(
      session,
      where: (t) =>
          t.heritagePlaceId.equals(discovery.heritagePlaceId) &
          t.isActive.equals(true),
    );
    if (placeArtifact == null || placeArtifact.id == null) return null;

    try {
      await session.db.transaction((tx) async {
        final owned = await UserCollection.db.findFirstRow(
          session,
          where: (t) =>
              t.userId.equals(userId) & t.artifactId.equals(placeArtifact.id!),
          transaction: tx,
        );
        if (owned == null) {
          await UserCollection.db.insertRow(
            session,
            UserCollection(
              userId: userId,
              artifactId: placeArtifact.id!,
              heritagePlaceId: discovery.heritagePlaceId,
              collectedAt: discovery.discoveredAt,
            ),
            transaction: tx,
          );
        }
        await UserDiscovery.db.updateRow(
          session,
          discovery.copyWith(artifactId: placeArtifact.id),
          transaction: tx,
        );
      });
    } on DatabaseException catch (_) {
      // Unique constraint protects against concurrent backfill races.
    }

    return placeArtifact;
  }

  /// Returns all discoveries belonging to the authenticated user.
  Future<List<UserDiscovery>> getMyDiscoveries(Session session) async {
    final userId = _requireUserId(session);
    return UserDiscovery.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.discoveredAt.desc(),
      limit: 200,
    );
  }

  /// Returns discovery status for [placeId] owned by the authenticated user.
  Future<DiscoveryStatus> getDiscoveryStatus(
    Session session,
    int placeId,
  ) async {
    final userId = _requireUserId(session);
    if (placeId <= 0) {
      throw HeritageAccessException(
        code: 'invalid_id',
        message: 'Heritage place ID must be a positive integer.',
      );
    }

    final discovery = await UserDiscovery.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId) & t.heritagePlaceId.equals(placeId),
    );
    if (discovery == null) {
      return DiscoveryStatus(
        placeId: placeId,
        isDiscovered: false,
      );
    }

    return DiscoveryStatus(
      placeId: placeId,
      isDiscovered: true,
      discoveredAt: discovery.discoveredAt,
      discoveryMethod: discovery.discoveryMethod,
      awardedPoints: discovery.awardedPoints,
    );
  }

  UuidValue _requireUserId(Session session) {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw HeritageAccessException(
        code: 'unauthorized',
        message: 'Sign in to discover heritage landmarks and unlock stories.',
      );
    }
    return userId;
  }

  static HeritageStory _toStory(HeritagePlace place, DateTime discoveredAt) {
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
      discoveredAt: discoveredAt,
    );
  }

  static String _formatDistance(double meters) {
    if (meters < 1000) return '${meters.round()} m';
    return '${(meters / 1000.0).toStringAsFixed(1)} km';
  }

  static String _formatDate(DateTime date) {
    final utc = date.toUtc();
    return '${utc.year}-${utc.month.toString().padLeft(2, '0')}-'
        '${utc.day.toString().padLeft(2, '0')}';
  }
}
