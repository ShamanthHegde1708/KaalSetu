import 'package:kall_setu_server/src/collection/artifact_seed.dart';
import 'package:kall_setu_server/src/discovery/discovery_endpoint.dart';
import 'package:kall_setu_server/src/generated/protocol.dart';
import 'package:kall_setu_server/src/heritage/heritage_seed.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given CollectionEndpoint', (sessionBuilder, endpoints) {
    late HeritagePlace tajMahal;
    final explorerA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '22222222-2222-4222-8222-000000000010',
        {},
      ),
    );
    final explorerB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '22222222-2222-4222-8222-000000000020',
        {},
      ),
    );

    setUp(() async {
      final session = sessionBuilder.build();
      await seedHeritagePlaces(session);
      await seedArtifacts(session);
      final found = await HeritagePlace.db.findFirstRow(
        session,
        where: (t) => t.slug.equals('taj-mahal-agra'),
      );
      tajMahal = found!;
    });

    test('seedArtifacts is idempotent across repeated calls', () async {
      final session = sessionBuilder.build();
      final before = await Artifact.db.count(session);
      final inserted = await seedArtifacts(session);
      final after = await Artifact.db.count(session);

      expect(before, 25);
      expect(inserted, 0);
      expect(after, before);

      final all = await Artifact.db.find(session);
      final rarities = all.map((a) => a.rarity.toLowerCase()).toSet();
      expect(rarities, containsAll(['common', 'rare', 'epic', 'legendary']));
    });

    test('unauthenticated requests are denied', () async {
      await expectLater(
        endpoints.collection.getMyCollection(sessionBuilder),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
      await expectLater(
        endpoints.collection.getMyProgress(sessionBuilder),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
      await expectLater(
        endpoints.collection.getArtifactDetails(sessionBuilder, 1),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
    });

    test(
      'discovery grants unique artifact atomically and enforces ownership',
      () async {
        // Explorer A discovers Taj Mahal inside radius
        final first = await endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          tajMahal.latitude,
          tajMahal.longitude,
          useDemoSimulation: false,
        );
        expect(first.earnedArtifact, isNotNull);
        expect(first.earnedArtifact!.slug, 'pietra-dura-lotus-seal');
        expect(first.discovery.artifactId, first.earnedArtifact!.id);

        // Repeat discovery does not award a duplicate artifact
        final repeat = await endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          tajMahal.latitude,
          tajMahal.longitude,
          useDemoSimulation: false,
        );
        expect(repeat.alreadyDiscovered, isTrue);
        expect(repeat.earnedArtifact, isNull);

        final session = sessionBuilder.build();
        final ownedRows = await UserCollection.db.find(
          session,
          where: (t) => t.artifactId.equals(first.earnedArtifact!.id!),
        );
        expect(ownedRows.length, 1);

        // Explorer A progress reflects discovery (100) + legendary artifact (150)
        final progressA = await endpoints.collection.getMyProgress(explorerA);
        expect(progressA.totalPlaces, 25);
        expect(progressA.discoveredPlaces, 1);
        expect(progressA.totalArtifacts, 25);
        expect(progressA.collectedArtifacts, 1);
        expect(
          progressA.discoveryPoints,
          DiscoveryEndpoint.discoveryPointsReward,
        );
        expect(progressA.artifactPoints, 150);
        expect(progressA.totalPoints, 250);
        expect(progressA.explorerRank, 'Seeker of Stories');

        // Explorer A sees the artifact as collected; Explorer B sees it locked
        final detailsA = await endpoints.collection.getArtifactDetails(
          explorerA,
          first.earnedArtifact!.id!,
        );
        expect(detailsA?.isCollected, isTrue);

        final progressB = await endpoints.collection.getMyProgress(explorerB);
        expect(progressB.discoveredPlaces, 0);
        expect(progressB.collectedArtifacts, 0);
        expect(progressB.totalPoints, 0);
        expect(progressB.explorerRank, 'Novice Wanderer');

        final detailsB = await endpoints.collection.getArtifactDetails(
          explorerB,
          first.earnedArtifact!.id!,
        );
        expect(detailsB?.isCollected, isFalse);

        final collectionB = await endpoints.collection.getMyCollection(
          explorerB,
        );
        expect(collectionB.length, 25);
        expect(collectionB.every((item) => !item.isCollected), isTrue);
      },
    );

    test('getArtifactDetails rejects invalid IDs', () async {
      await expectLater(
        endpoints.collection.getArtifactDetails(explorerA, 0),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'invalid_id',
          ),
        ),
      );
    });
  });
}
