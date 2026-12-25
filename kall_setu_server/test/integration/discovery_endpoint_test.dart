import 'package:kall_setu_server/src/discovery/discovery_endpoint.dart';
import 'package:kall_setu_server/src/generated/protocol.dart';
import 'package:kall_setu_server/src/heritage/heritage_seed.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given DiscoveryEndpoint', (sessionBuilder, endpoints) {
    late HeritagePlace tajMahal;
    final explorerA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '11111111-1111-4111-8111-000000000010',
        {},
      ),
    );
    final explorerB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '11111111-1111-4111-8111-000000000020',
        {},
      ),
    );

    setUp(() async {
      final session = sessionBuilder.build();
      await seedHeritagePlaces(session);
      final found = await HeritagePlace.db.findFirstRow(
        session,
        where: (t) => t.slug.equals('taj-mahal-agra'),
      );
      tajMahal = found!;
    });

    test(
      'isDemoModeAvailable returns false outside development mode',
      () async {
        final available = await endpoints.discovery.isDemoModeAvailable(
          sessionBuilder,
        );
        expect(available, isFalse);
      },
    );

    test('unauthenticated requests are denied', () async {
      await expectLater(
        endpoints.discovery.discoverPlace(
          sessionBuilder,
          tajMahal.id!,
          tajMahal.latitude,
          tajMahal.longitude,
          useDemoSimulation: false,
        ),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
      await expectLater(
        endpoints.discovery.getMyDiscoveries(sessionBuilder),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
      await expectLater(
        endpoints.discovery.getDiscoveryStatus(sessionBuilder, tajMahal.id!),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
    });

    test('rejects demo simulation outside development mode', () async {
      await expectLater(
        endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          tajMahal.latitude,
          tajMahal.longitude,
          useDemoSimulation: true,
        ),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'demo_disabled',
          ),
        ),
      );
    });

    test('rejects outside-radius, invalid coords, and low accuracy', () async {
      // ~500 km away in Jaipur
      await expectLater(
        endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          26.92472,
          75.82500,
          useDemoSimulation: false,
        ),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'outside_radius',
          ),
        ),
      );

      await expectLater(
        endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          999,
          78.0,
          useDemoSimulation: false,
        ),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'invalid_coordinates',
          ),
        ),
      );

      await expectLater(
        endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          tajMahal.latitude,
          tajMahal.longitude,
          accuracyMeters: 2500,
          useDemoSimulation: false,
        ),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'low_accuracy',
          ),
        ),
      );
    });

    test(
      'inside-radius unlocks story, awards points once, and enforces ownership',
      () async {
        // Before discovery: story is locked
        await expectLater(
          endpoints.heritage.getPlaceStory(explorerA, tajMahal.id!),
          throwsA(
            isA<HeritageAccessException>().having(
              (e) => e.code,
              'code',
              'discovery_required',
            ),
          ),
        );

        // First valid inside-radius discovery
        final result = await endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          tajMahal.latitude,
          tajMahal.longitude,
          accuracyMeters: 15,
          useDemoSimulation: false,
        );
        expect(result.alreadyDiscovered, isFalse);
        expect(result.discovery.discoveryMethod, 'gps');
        expect(
          result.discovery.awardedPoints,
          DiscoveryEndpoint.discoveryPointsReward,
        );
        expect(result.story.historicalStory, contains('Shah Jahan'));

        // Repeat discovery returns existing record without duplicate row/points
        final repeat = await endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          tajMahal.latitude,
          tajMahal.longitude,
          useDemoSimulation: false,
        );
        expect(repeat.alreadyDiscovered, isTrue);
        expect(repeat.discovery.id, result.discovery.id);

        final discoveriesA = await endpoints.discovery.getMyDiscoveries(
          explorerA,
        );
        expect(discoveriesA.length, 1);

        // Owner can now read full story via HeritageEndpoint
        final storyA = await endpoints.heritage.getPlaceStory(
          explorerA,
          tajMahal.id!,
        );
        expect(storyA.title, tajMahal.title);

        final statusA = await endpoints.discovery.getDiscoveryStatus(
          explorerA,
          tajMahal.id!,
        );
        expect(statusA.isDiscovered, isTrue);

        // Another user does NOT see Explorer A's discovery or unlocked story
        final discoveriesB = await endpoints.discovery.getMyDiscoveries(
          explorerB,
        );
        expect(discoveriesB, isEmpty);

        final statusB = await endpoints.discovery.getDiscoveryStatus(
          explorerB,
          tajMahal.id!,
        );
        expect(statusB.isDiscovered, isFalse);

        await expectLater(
          endpoints.heritage.getPlaceStory(explorerB, tajMahal.id!),
          throwsA(
            isA<HeritageAccessException>().having(
              (e) => e.code,
              'code',
              'discovery_required',
            ),
          ),
        );
      },
    );
  });
}
