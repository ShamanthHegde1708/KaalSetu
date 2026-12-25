import 'package:kall_setu_server/src/challenges/challenge_seed.dart';
import 'package:kall_setu_server/src/collection/artifact_seed.dart';
import 'package:kall_setu_server/src/generated/protocol.dart';
import 'package:kall_setu_server/src/heritage/heritage_seed.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given ChallengeEndpoint', (sessionBuilder, endpoints) {
    late HeritagePlace tajMahal;
    final explorerA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '33333333-3333-4333-8333-000000000010',
        {},
      ),
    );
    final explorerB = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '33333333-3333-4333-8333-000000000020',
        {},
      ),
    );

    setUp(() async {
      final session = sessionBuilder.build();
      await seedHeritagePlaces(session);
      await seedArtifacts(session);
      await seedChallenges(session);
      final found = await HeritagePlace.db.findFirstRow(
        session,
        where: (t) => t.slug.equals('taj-mahal-agra'),
      );
      tajMahal = found!;
    });

    test('seedChallenges is idempotent across repeated calls', () async {
      final session = sessionBuilder.build();
      final before = await HeritageChallenge.db.count(session);
      final inserted = await seedChallenges(session);
      final after = await HeritageChallenge.db.count(session);

      expect(before, 15);
      expect(inserted, 0);
      expect(after, before);
    });

    test('unauthenticated requests are denied', () async {
      await expectLater(
        endpoints.challenge.getChallengesForPlace(sessionBuilder, tajMahal.id!),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
      await expectLater(
        endpoints.challenge.getMyAvailableChallenges(sessionBuilder),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
      await expectLater(
        endpoints.challenge.submitChallengeAnswer(sessionBuilder, 1, 'test'),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
      await expectLater(
        endpoints.challenge.getMyChallengeCompletions(sessionBuilder),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'unauthorized',
          ),
        ),
      );
    });

    test('undiscovered landmark challenges are blocked', () async {
      await expectLater(
        endpoints.challenge.getChallengesForPlace(explorerA, tajMahal.id!),
        throwsA(
          isA<HeritageAccessException>().having(
            (e) => e.code,
            'code',
            'discovery_required',
          ),
        ),
      );
    });

    test(
      'public DTO never leaks correctAnswer; validates wrong, right, duplicate & ownership',
      () async {
        // Explorer A discovers Taj Mahal first (100 discovery + 150 artifact = 250)
        await endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          tajMahal.latitude,
          tajMahal.longitude,
          useDemoSimulation: false,
        );

        final challenges = await endpoints.challenge.getChallengesForPlace(
          explorerA,
          tajMahal.id!,
        );
        expect(challenges.length, 1);
        final challenge = challenges.first;

        // Verify serialized JSON omits correctAnswer
        expect(challenge.toJson().containsKey('correctAnswer'), isFalse);

        // Non-option answer string is rejected cleanly
        await expectLater(
          endpoints.challenge.submitChallengeAnswer(
            explorerA,
            challenge.id,
            'InjectedArbitraryOption',
          ),
          throwsA(
            isA<HeritageAccessException>().having(
              (e) => e.code,
              'code',
              'invalid_answer',
            ),
          ),
        );

        // Wrong answer awards 0 points and does NOT reveal the correct answer
        final wrong = await endpoints.challenge.submitChallengeAnswer(
          explorerA,
          challenge.id,
          'Kintsugi',
        );
        expect(wrong.isCorrect, isFalse);
        expect(wrong.awardedPoints, 0);
        expect(wrong.feedback.toLowerCase(), isNot(contains('pietra dura')));

        // Correct answer awards points once (case-insensitive trimmed check)
        final right = await endpoints.challenge.submitChallengeAnswer(
          explorerA,
          challenge.id,
          '  pietra dura  ',
        );
        expect(right.isCorrect, isTrue);
        expect(right.alreadyCompleted, isFalse);
        expect(right.awardedPoints, 60);

        // Duplicate correct submission yields alreadyCompleted = true and 0 pts
        final repeat = await endpoints.challenge.submitChallengeAnswer(
          explorerA,
          challenge.id,
          'Pietra dura',
        );
        expect(repeat.isCorrect, isTrue);
        expect(repeat.alreadyCompleted, isTrue);
        expect(repeat.awardedPoints, 0);

        final completionsA = await endpoints.challenge
            .getMyChallengeCompletions(explorerA);
        expect(completionsA.length, 1);

        // Progress reflects discovery (100) + artifact (150) + challenge (60) = 310
        final progressA = await endpoints.collection.getMyProgress(explorerA);
        expect(progressA.challengePoints, 60);
        expect(progressA.totalPoints, 310);

        // Explorer B cannot see A's completion or submit without discovering
        final completionsB = await endpoints.challenge
            .getMyChallengeCompletions(explorerB);
        expect(completionsB, isEmpty);

        await expectLater(
          endpoints.challenge.submitChallengeAnswer(
            explorerB,
            challenge.id,
            'Pietra dura',
          ),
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
