import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Endpoints for viewing personal cultural artifacts and exploration progress.
class CollectionEndpoint extends Endpoint {
  /// Returns all active artifacts annotated with the caller's collection status.
  Future<List<CollectionItem>> getMyCollection(Session session) async {
    final userId = _requireUserId(session);

    final artifacts = await Artifact.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.name,
      limit: 200,
    );
    if (artifacts.isEmpty) return const [];

    final places = await HeritagePlace.db.find(
      session,
      where: (t) => t.isPublished.equals(true),
      limit: 200,
    );
    final placeById = {
      for (final place in places)
        if (place.id != null) place.id!: place,
    };

    final userEntries = await UserCollection.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      limit: 200,
    );
    final entryByArtifactId = {
      for (final entry in userEntries) entry.artifactId: entry,
    };

    final items = <CollectionItem>[];
    for (final artifact in artifacts) {
      final place = placeById[artifact.heritagePlaceId];
      if (place == null) continue;
      final owned = entryByArtifactId[artifact.id];
      items.add(
        CollectionItem(
          artifact: artifact,
          placeTitle: place.title,
          placeRegion: place.region,
          isCollected: owned != null,
          collectedAt: owned?.collectedAt,
        ),
      );
    }

    // Sort collected first, then highest rarity, then alphabetical name.
    items.sort((a, b) {
      if (a.isCollected != b.isCollected) {
        return a.isCollected ? -1 : 1;
      }
      final rarityDiff = _rarityRank(
        b.artifact.rarity,
      ).compareTo(_rarityRank(a.artifact.rarity));
      if (rarityDiff != 0) return rarityDiff;
      return a.artifact.name.compareTo(b.artifact.name);
    });

    return items;
  }

  /// Computes authoritative progress totals from PostgreSQL for the caller.
  Future<ExplorerProgress> getMyProgress(Session session) async {
    final userId = _requireUserId(session);

    final totalPlaces = await HeritagePlace.db.count(
      session,
      where: (t) => t.isPublished.equals(true),
    );
    final discoveries = await UserDiscovery.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      limit: 200,
    );
    final activeArtifacts = await Artifact.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      limit: 200,
    );
    final artifactById = {
      for (final artifact in activeArtifacts)
        if (artifact.id != null) artifact.id!: artifact,
    };

    final ownedEntries = await UserCollection.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      limit: 200,
    );

    final completions = await ChallengeCompletion.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      limit: 200,
    );

    final discoveryPoints = discoveries.fold<int>(
      0,
      (sum, d) => sum + d.awardedPoints,
    );
    final artifactPoints = ownedEntries.fold<int>(
      0,
      (sum, entry) => sum + (artifactById[entry.artifactId]?.pointsReward ?? 0),
    );
    final challengePoints = completions.fold<int>(
      0,
      (sum, c) => sum + c.awardedPoints,
    );
    final totalPoints = discoveryPoints + artifactPoints + challengePoints;

    return ExplorerProgress(
      totalPlaces: totalPlaces,
      discoveredPlaces: discoveries.length,
      totalArtifacts: activeArtifacts.length,
      collectedArtifacts: ownedEntries.length,
      discoveryPoints: discoveryPoints,
      artifactPoints: artifactPoints,
      challengePoints: challengePoints,
      totalPoints: totalPoints,
      explorerRank: _computeRank(discoveries.length, totalPlaces),
    );
  }

  /// Returns details for a single active artifact annotated with ownership state.
  Future<CollectionItem?> getArtifactDetails(
    Session session,
    int artifactId,
  ) async {
    final userId = _requireUserId(session);
    if (artifactId <= 0) {
      throw HeritageAccessException(
        code: 'invalid_id',
        message: 'Artifact ID must be a positive integer.',
      );
    }

    final artifact = await Artifact.db.findFirstRow(
      session,
      where: (t) => t.id.equals(artifactId) & t.isActive.equals(true),
    );
    if (artifact == null) return null;

    final place = await HeritagePlace.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(artifact.heritagePlaceId) & t.isPublished.equals(true),
    );
    if (place == null) return null;

    final owned = await UserCollection.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId) & t.artifactId.equals(artifactId),
    );

    return CollectionItem(
      artifact: artifact,
      placeTitle: place.title,
      placeRegion: place.region,
      isCollected: owned != null,
      collectedAt: owned?.collectedAt,
    );
  }

  UuidValue _requireUserId(Session session) {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw HeritageAccessException(
        code: 'unauthorized',
        message: 'Sign in to view your cultural artifact collection.',
      );
    }
    return userId;
  }

  static int _rarityRank(String rarity) {
    switch (rarity.toLowerCase()) {
      case 'legendary':
        return 4;
      case 'epic':
        return 3;
      case 'rare':
        return 2;
      default:
        return 1;
    }
  }

  static String _computeRank(int discovered, int total) {
    if (discovered == 0) return 'Novice Wanderer';
    if (total > 0 && discovered >= total) return 'Guardian of Heritage';
    final ratio = total > 0 ? discovered / total : 0.0;
    if (ratio >= 0.66) return 'Master Chronicler';
    if (ratio >= 0.33) return 'Field Historian';
    return 'Seeker of Stories';
  }
}
