import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Public-safe online leaderboard computed exclusively from server records.
///
/// Privacy & fairness:
/// - Omits emails, UUIDs, coordinates, and timestamps.
/// - Excludes `dev_demo` discoveries so simulated activity never earns
///   online leaderboard credit.
class LeaderboardEndpoint extends Endpoint {
  static const int _maxLimit = 50;

  /// Returns top explorers ranked by server-verified points.
  Future<List<LeaderboardEntry>> getTopExplorers(
    Session session, {
    int limit = 25,
  }) async {
    final callerId = session.authenticated?.authUserId;
    final safeLimit = limit.clamp(1, _maxLimit);

    final realDiscoveries = await UserDiscovery.db.find(
      session,
      where: (t) => t.discoveryMethod.notEquals('dev_demo'),
      limit: 10000,
    );
    final artifacts = await Artifact.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      limit: 500,
    );
    final artifactById = {
      for (final a in artifacts)
        if (a.id != null) a.id!: a,
    };
    final collections = await UserCollection.db.find(session, limit: 10000);
    final completions = await ChallengeCompletion.db.find(
      session,
      limit: 10000,
    );
    final appearances = await UserAppearance.db.find(session, limit: 10000);
    final appearanceByUser = {for (final a in appearances) a.userId: a};

    final realPlacesByUser = <UuidValue, Set<int>>{};
    final pointsByUser = <UuidValue, int>{};
    final discoveredCountByUser = <UuidValue, int>{};
    final artifactCountByUser = <UuidValue, int>{};
    final challengeCountByUser = <UuidValue, int>{};

    for (final d in realDiscoveries) {
      pointsByUser[d.userId] = (pointsByUser[d.userId] ?? 0) + d.awardedPoints;
      discoveredCountByUser[d.userId] =
          (discoveredCountByUser[d.userId] ?? 0) + 1;
      realPlacesByUser
          .putIfAbsent(d.userId, () => <int>{})
          .add(
            d.heritagePlaceId,
          );
    }

    for (final c in collections) {
      // Only award leaderboard artifact points tied to non-demo discoveries.
      final userRealPlaces = realPlacesByUser[c.userId];
      if (userRealPlaces == null ||
          !userRealPlaces.contains(c.heritagePlaceId)) {
        continue;
      }
      final pts = artifactById[c.artifactId]?.pointsReward ?? 0;
      pointsByUser[c.userId] = (pointsByUser[c.userId] ?? 0) + pts;
      artifactCountByUser[c.userId] = (artifactCountByUser[c.userId] ?? 0) + 1;
    }

    for (final q in completions) {
      pointsByUser[q.userId] = (pointsByUser[q.userId] ?? 0) + q.awardedPoints;
      challengeCountByUser[q.userId] =
          (challengeCountByUser[q.userId] ?? 0) + 1;
    }

    final sortedUsers = pointsByUser.keys.toList()
      ..sort((a, b) {
        final scoreCmp = (pointsByUser[b] ?? 0).compareTo(
          pointsByUser[a] ?? 0,
        );
        if (scoreCmp != 0) return scoreCmp;
        return (discoveredCountByUser[b] ?? 0).compareTo(
          discoveredCountByUser[a] ?? 0,
        );
      });

    final entries = <LeaderboardEntry>[];
    for (var i = 0; i < sortedUsers.length && i < safeLimit; i++) {
      final uid = sortedUsers[i];
      final appearance = appearanceByUser[uid];
      final shortTag = uid.uuid
          .replaceAll('-', '')
          .substring(0, 6)
          .toUpperCase();
      entries.add(
        LeaderboardEntry(
          rank: i + 1,
          displayName: appearance?.displayName ?? 'Explorer $shortTag',
          totalPoints: pointsByUser[uid] ?? 0,
          discoveredCount: discoveredCountByUser[uid] ?? 0,
          artifactCount: artifactCountByUser[uid] ?? 0,
          challengeCount: challengeCountByUser[uid] ?? 0,
          avatarKey: appearance?.avatarKey ?? 'compass',
          frameKey: appearance?.frameKey ?? 'brass',
          titleLabel: appearance?.titleKey ?? 'Heritage Explorer',
          isCurrentUser: callerId != null && callerId == uid,
        ),
      );
    }

    return entries;
  }
}
