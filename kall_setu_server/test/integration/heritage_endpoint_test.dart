import 'package:kall_setu_server/src/generated/protocol.dart';
import 'package:kall_setu_server/src/heritage/heritage_seed.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given HeritageEndpoint', (sessionBuilder, endpoints) {
    setUp(() async {
      final session = sessionBuilder.build();
      await seedHeritagePlaces(session);
      await HeritagePlace.db.insertRow(
        session,
        HeritagePlace(
          slug: 'draft-unpublished-site',
          title: 'Unpublished Draft Site',
          description: 'Internal draft that must never appear publicly.',
          historicalStory: 'Secret draft story.',
          latitude: 28.6,
          longitude: 77.2,
          discoveryRadiusMeters: 200,
          category: 'Monument',
          region: 'North India',
          sourceTitle: 'Internal Draft',
          sourceUrl: 'https://example.org',
          isPublished: false,
          createdAt: DateTime.now().toUtc(),
        ),
      );
    });

    test('seedHeritagePlaces is idempotent across repeated calls', () async {
      final session = sessionBuilder.build();
      final beforeCount = await HeritagePlace.db.count(session);
      final inserted = await seedHeritagePlaces(session);
      final afterCount = await HeritagePlace.db.count(session);

      expect(inserted, 0);
      expect(afterCount, beforeCount);
    });

    test('getPublishedPlaces returns only published summaries', () async {
      final places = await endpoints.heritage.getPublishedPlaces(
        sessionBuilder,
      );

      expect(places.length, 15);
      expect(places.every((p) => p.slug != 'draft-unpublished-site'), isTrue);
      final taj = places.firstWhere((p) => p.slug == 'taj-mahal-agra');
      expect(taj.imageUrl, isNotNull);
      expect(taj.historicalImageUrl, isNotNull);
      expect(taj.historicalImageCaption, isNotNull);
      expect(taj.historicalImageSource, isNotNull);
      // Confirm public summary DTO does not serialize historicalStory.
      final json = places.first.toJson();
      expect(json.containsKey('historicalStory'), isFalse);
    });

    test('getPublishedPlaces filters by region, category, and query', () async {
      final south = await endpoints.heritage.getPublishedPlaces(
        sessionBuilder,
        region: 'South India',
      );
      expect(south.length, 2);

      final temples = await endpoints.heritage.getPublishedPlaces(
        sessionBuilder,
        category: 'Temple',
      );
      expect(temples.length, 3);

      final search = await endpoints.heritage.getPublishedPlaces(
        sessionBuilder,
        query: 'Konark',
      );
      expect(search.length, 1);
      expect(search.first.slug, 'konark-sun-temple-odisha');

      final empty = await endpoints.heritage.getPublishedPlaces(
        sessionBuilder,
        query: 'NonExistentLandmarkXYZ',
      );
      expect(empty, isEmpty);

      // Wildcard and escape-only input is stripped safely (returns all sites).
      final wildcardOnly = await endpoints.heritage.getPublishedPlaces(
        sessionBuilder,
        query: '%_\\',
      );
      expect(wildcardOnly.length, 15);
    });

    test('getPlaceById validates IDs and hides unpublished places', () async {
      await expectLater(
        endpoints.heritage.getPlaceById(sessionBuilder, 0),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'invalid_id',
          ),
        ),
      );

      final session = sessionBuilder.build();
      final draft = await HeritagePlace.db.findFirstRow(
        session,
        where: (t) => t.slug.equals('draft-unpublished-site'),
      );
      final hidden = await endpoints.heritage.getPlaceById(
        sessionBuilder,
        draft!.id!,
      );
      expect(hidden, isNull);

      final places = await endpoints.heritage.getPublishedPlaces(
        sessionBuilder,
      );
      final found = await endpoints.heritage.getPlaceById(
        sessionBuilder,
        places.first.id,
      );
      expect(found?.slug, places.first.slug);
    });

    test('getNearbyPlaces sorts nearest-first and validates inputs', () async {
      // Near New Delhi (Qutb Minar & Humayun's Tomb are closest).
      final nearby = await endpoints.heritage.getNearbyPlaces(
        sessionBuilder,
        28.59,
        77.25,
        250000,
      );

      expect(nearby.length, greaterThanOrEqualTo(2));
      expect(nearby.first.slug, 'humayuns-tomb-delhi');
      expect(nearby.first.distanceMeters, isNotNull);
      expect(
        nearby[0].distanceMeters! <= nearby[1].distanceMeters!,
        isTrue,
      );

      await expectLater(
        endpoints.heritage.getNearbyPlaces(sessionBuilder, 120, 77, 1000),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'invalid_coordinates',
          ),
        ),
      );

      await expectLater(
        endpoints.heritage.getNearbyPlaces(sessionBuilder, 28, 77, -10),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'invalid_radius',
          ),
        ),
      );
    });

    test(
      'getPlaceStory denies unauthenticated and undiscovered access',
      () async {
        final places = await endpoints.heritage.getPublishedPlaces(
          sessionBuilder,
        );
        final placeId = places.first.id;

        await expectLater(
          endpoints.heritage.getPlaceStory(sessionBuilder, placeId),
          throwsA(
            isA<HeritageAccessException>().having(
              (e) => e.code,
              'code',
              'unauthorized',
            ),
          ),
        );

        final authedSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '11111111-1111-4111-8111-000000000001',
            {},
          ),
        );
        await expectLater(
          endpoints.heritage.getPlaceStory(authedSession, placeId),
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
