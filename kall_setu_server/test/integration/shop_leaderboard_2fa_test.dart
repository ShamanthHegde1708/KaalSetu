import 'package:kall_setu_server/src/collection/artifact_seed.dart';
import 'package:kall_setu_server/src/generated/protocol.dart';
import 'package:kall_setu_server/src/heritage/heritage_seed.dart';
import 'package:kall_setu_server/src/security/totp_service.dart';
import 'package:kall_setu_server/src/shop/cosmetic_seed.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Shop, Leaderboard, and TwoFactor endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    late HeritagePlace tajMahal;
    final explorerA = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '44444444-4444-4444-8444-000000000010',
        {},
      ),
    );
    final demoOnlyUser = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '44444444-4444-4444-8444-000000000020',
        {},
      ),
    );

    setUp(() async {
      final session = sessionBuilder.build();
      await seedHeritagePlaces(session);
      await seedArtifacts(session);
      await seedCosmetics(session);
      final found = await HeritagePlace.db.findFirstRow(
        session,
        where: (t) => t.slug.equals('taj-mahal-agra'),
      );
      tajMahal = found!;
    });

    test('seedCosmetics is idempotent across repeated calls', () async {
      final session = sessionBuilder.build();
      final before = await CosmeticItem.db.count(session);
      final inserted = await seedCosmetics(session);
      final after = await CosmeticItem.db.count(session);

      expect(before, 12);
      expect(inserted, 0);
      expect(after, before);
    });

    test(
      'shop enforces server balances, duplicates, ownership & excludes demo',
      () async {
        // Real discovery by explorerA: 100 discovery + 150 legendary artifact = 250 pts
        await endpoints.discovery.discoverPlace(
          explorerA,
          tajMahal.id!,
          tajMahal.latitude,
          tajMahal.longitude,
          useDemoSimulation: false,
        );

        // Insert a dev_demo discovery for demoOnlyUser directly in test DB.
        final session = sessionBuilder.build();
        await UserDiscovery.db.insertRow(
          session,
          UserDiscovery(
            userId: UuidValue.fromString(
              '44444444-4444-4444-8444-000000000020',
            ),
            heritagePlaceId: tajMahal.id!,
            discoveredAt: DateTime.now().toUtc(),
            discoveryMethod: 'dev_demo',
            awardedPoints: 100,
          ),
        );

        final demoWallet = await endpoints.shop.getWalletAndAppearance(
          demoOnlyUser,
        );
        expect(demoWallet.totalEarnedPoints, 0);
        expect(demoWallet.availablePoints, 0);

        final catalog = await endpoints.shop.getShopCatalog(explorerA);
        final sunAvatar = catalog.firstWhere(
          (c) => c.item.slug == 'avatar-sun-traveler',
        );
        final peacockAvatar = catalog.firstWhere(
          (c) => c.item.slug == 'avatar-royal-peacock',
        );

        // Equipping unowned item is rejected.
        await expectLater(
          endpoints.shop.equipItem(explorerA, sunAvatar.item.id!),
          throwsA(
            isA<HeritageAccessException>().having(
              (e) => e.code,
              'code',
              'not_owned',
            ),
          ),
        );

        // Purchase sun avatar (80 pts): 250 - 80 = 170 left.
        final afterBuy = await endpoints.shop.purchaseItem(
          explorerA,
          sunAvatar.item.id!,
        );
        expect(afterBuy.spentPoints, 80);
        expect(afterBuy.availablePoints, 170);
        expect(afterBuy.appearance.avatarKey, 'surya');

        // Duplicate purchase rejected.
        await expectLater(
          endpoints.shop.purchaseItem(explorerA, sunAvatar.item.id!),
          throwsA(
            isA<HeritageAccessException>().having(
              (e) => e.code,
              'code',
              'already_owned',
            ),
          ),
        );

        // Buying 180-pt item with only 170 left rejected.
        await expectLater(
          endpoints.shop.purchaseItem(explorerA, peacockAvatar.item.id!),
          throwsA(
            isA<HeritageAccessException>().having(
              (e) => e.code,
              'code',
              'insufficient_points',
            ),
          ),
        );

        // Display name validation.
        await expectLater(
          endpoints.shop.updateDisplayName(explorerA, '<script>'),
          throwsA(
            isA<HeritageAccessException>().having(
              (e) => e.code,
              'code',
              'invalid_name',
            ),
          ),
        );
        await endpoints.shop.updateDisplayName(explorerA, 'Asha Explorer');

        // Leaderboard includes real explorerA, excludes demoOnlyUser, omits private fields.
        final board = await endpoints.leaderboard.getTopExplorers(
          explorerA,
          limit: 25,
        );
        expect(board.length, 1);
        expect(board.first.displayName, 'Asha Explorer');
        expect(board.first.totalPoints, 250);
        expect(board.first.isCurrentUser, isTrue);
        final json = board.first.toJson();
        expect(json.containsKey('email'), isFalse);
        expect(json.containsKey('userId'), isFalse);
      },
    );

    test(
      'TOTP 2FA encrypts secret, blocks replay, consumes recovery code & locks out',
      () async {
        final enrollment = await endpoints.twoFactor.beginEnrollment(explorerA);
        expect(enrollment.base32Secret, isNotEmpty);
        expect(enrollment.otpauthUri, startsWith('otpauth://totp/'));

        // Secret stored in DB must NOT be plaintext.
        final session = sessionBuilder.build();
        final storedPending = await UserTwoFactor.db.findFirstRow(
          session,
          where: (t) => t.userId.equals(
            UuidValue.fromString('44444444-4444-4444-8444-000000000010'),
          ),
        );
        expect(
          storedPending!.pendingEncryptedSecret,
          isNot(contains(enrollment.base32Secret)),
        );

        final currentStep =
            DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000 ~/ 30;
        final validCode = TotpService.generateCodeForStep(
          enrollment.base32Secret,
          currentStep,
        );
        final nearbyCodes = {
          for (final d in [-1, 0, 1])
            TotpService.generateCodeForStep(
              enrollment.base32Secret,
              currentStep + d,
            ),
        };
        final wrongCode = ['000000', '111111', '222222', '333333'].firstWhere(
          (c) => !nearbyCodes.contains(c),
        );

        // Wrong code fails.
        final badConfirm = await endpoints.twoFactor.confirmEnrollment(
          explorerA,
          wrongCode,
        );
        expect(badConfirm.success, isFalse);

        // Confirm enrollment succeeds & returns 8 recovery codes once.
        final confirmed = await endpoints.twoFactor.confirmEnrollment(
          explorerA,
          validCode,
        );
        expect(confirmed.success, isTrue);
        expect(confirmed.recoveryCodes?.length, 8);

        // Recovery codes stored strictly as salted hashes, not plaintext.
        final enabledRow = await UserTwoFactor.db.findFirstRow(
          session,
          where: (t) => t.userId.equals(
            UuidValue.fromString('44444444-4444-4444-8444-000000000010'),
          ),
        );
        expect(
          enabledRow!.recoveryCodeHashes!.any(
            (h) => h.contains(confirmed.recoveryCodes!.first),
          ),
          isFalse,
        );

        // Replaying the exact same TOTP code is blocked.
        final replay = await endpoints.twoFactor.verifyCode(
          explorerA,
          validCode,
        );
        expect(replay.success, isFalse);

        // One-time recovery code works once, then cannot be reused.
        final recovery = confirmed.recoveryCodes!.first;
        final usedRecovery = await endpoints.twoFactor.verifyCode(
          explorerA,
          recovery,
        );
        expect(usedRecovery.success, isTrue);

        final reusedRecovery = await endpoints.twoFactor.verifyCode(
          explorerA,
          recovery,
        );
        expect(reusedRecovery.success, isFalse);

        // Remaining recovery codes decreased to 7.
        final status = await endpoints.twoFactor.getStatus(explorerA);
        expect(status.isEnabled, isTrue);
        expect(status.remainingRecoveryCodes, 7);

        // Lockout after 5 total failures (reusedRecovery counted as #1).
        for (var i = 0; i < 4; i++) {
          final fail = await endpoints.twoFactor.verifyCode(
            explorerA,
            wrongCode,
          );
          expect(fail.success, isFalse);
        }
        await expectLater(
          endpoints.twoFactor.verifyCode(explorerA, wrongCode),
          throwsA(
            isA<HeritageAccessException>().having(
              (e) => e.code,
              'code',
              'rate_limited',
            ),
          ),
        );
      },
    );
  });
}
