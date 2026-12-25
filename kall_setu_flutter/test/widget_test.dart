// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kall_setu/core/theme/kaal_setu_theme.dart';
import 'package:kall_setu/core/utils/formatters.dart';
import 'package:kall_setu/features/challenges/challenges_screen.dart';
import 'package:kall_setu/features/collection/artifact_reveal_dialog.dart';
import 'package:kall_setu/features/collection/collection_screen.dart';
import 'package:kall_setu/features/explore/add_place_sheet.dart';
import 'package:kall_setu/features/explore/explore_screen.dart';
import 'package:kall_setu/features/leaderboard/leaderboard_screen.dart';
import 'package:kall_setu/features/onboarding/onboarding_screen.dart';
import 'package:kall_setu/features/profile/profile_screen.dart';
import 'package:kall_setu/features/shop/shop_screen.dart';
import 'package:kall_setu/features/story/story_reader_screen.dart';
import 'package:kall_setu/providers/auth_providers.dart';
import 'package:kall_setu/providers/challenge_providers.dart';
import 'package:kall_setu/providers/collection_providers.dart';
import 'package:kall_setu/providers/discovery_providers.dart';
import 'package:kall_setu/providers/heritage_providers.dart';
import 'package:kall_setu/providers/shop_leaderboard_providers.dart';
import 'package:kall_setu/widgets/demo_joystick.dart';
import 'package:kall_setu/widgets/heritage_photo_viewer.dart';
import 'package:kall_setu/widgets/overworld_3d_scene.dart';
import 'package:kall_setu/widgets/standing_3d_marker.dart';
import 'package:kall_setu_client/kall_setu_client.dart';
import 'package:latlong2/latlong.dart';

class _FakeSignedOutAuthNotifier extends AuthStateNotifier {
  @override
  bool build() => false;
}

class _FakeSignedInAuthNotifier extends AuthStateNotifier {
  @override
  bool build() => true;
}

HeritagePlaceSummary _samplePlace({
  int id = 1,
  String title = 'Taj Mahal',
  String region = 'North India',
  String category = 'Tomb & Garden',
}) {
  return HeritagePlaceSummary(
    id: id,
    slug: title.toLowerCase().replaceAll(' ', '-'),
    title: title,
    description: 'An ivory-white marble mausoleum on the Yamuna River.',
    latitude: 27.17417,
    longitude: 78.04222,
    discoveryRadiusMeters: 250,
    category: category,
    region: region,
    era: '17th Century CE',
    sourceTitle: 'UNESCO World Heritage Centre — Taj Mahal (List #252)',
    sourceUrl: 'https://whc.unesco.org/en/list/252/',
    createdAt: DateTime.utc(2026, 1, 1),
  );
}

void main() {
  testWidgets('Onboarding displays KaalSetu branding and triggers callback', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    var started = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: KaalSetuTheme.buildTheme(),
        home: OnboardingScreen(onBeginExploration: () => started = true),
      ),
    );

    expect(find.text('KAALSETU'), findsOneWidget);
    expect(find.text('Explore the Past. Unlock the Story.'), findsOneWidget);
    await tester.ensureVisible(find.text('Begin Exploration'));
    await tester.tap(find.text('Begin Exploration'));
    await tester.pump();
    expect(started, isTrue);
  });

  testWidgets('Explore list fallback displays sites and locked detail sheet', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final samples = [
      _samplePlace(id: 1, title: 'Taj Mahal'),
      _samplePlace(
        id: 2,
        title: 'Sun Temple, Konark',
        region: 'East India',
        category: 'Temple',
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isSignedInProvider.overrideWith(_FakeSignedOutAuthNotifier.new),
          demoModeAvailableProvider.overrideWith((ref) async => false),
          myDiscoveriesProvider.overrideWith((ref) async => []),
          allHeritagePlacesProvider.overrideWith((ref) async => samples),
          filteredHeritagePlacesProvider.overrideWith((ref) async => samples),
        ],
        child: MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: const ExploreScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('List'));
    await tester.pumpAndSettle();

    expect(find.text('Taj Mahal'), findsOneWidget);
    expect(find.text('Sun Temple, Konark'), findsOneWidget);

    await tester.ensureVisible(find.text('Taj Mahal'));
    await tester.tap(find.text('Taj Mahal'));
    await tester.pumpAndSettle();

    expect(find.text('Hidden Historical Story'), findsOneWidget);
    expect(find.text('Browsing does not unlock the story.'), findsOneWidget);
    expect(find.text('Verify Location & Unlock'), findsOneWidget);
    // Demo button stays hidden when server reports false.
    expect(find.text('DEV DEMO: Simulate Arrival'), findsNothing);

    await tester.drag(
      find.text('Hidden Historical Story'),
      const Offset(0, -380),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('UNESCO World Heritage Centre — Taj Mahal (List #252)'),
      findsOneWidget,
    );
  });

  testWidgets('Explore shows empty state when no sites match', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isSignedInProvider.overrideWith(_FakeSignedOutAuthNotifier.new),
          demoModeAvailableProvider.overrideWith((ref) async => false),
          myDiscoveriesProvider.overrideWith((ref) async => []),
          allHeritagePlacesProvider.overrideWith((ref) async => []),
          filteredHeritagePlacesProvider.overrideWith((ref) async => []),
        ],
        child: MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: const ExploreScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('List'));
    await tester.pumpAndSettle();

    expect(find.text('No landmarks found'), findsOneWidget);
  });

  testWidgets('StoryReaderScreen renders unlocked narrative and citation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final story = HeritageStory(
      placeId: 1,
      title: 'Taj Mahal',
      historicalStory: 'Commissioned in 1631 by Mughal Emperor Shah Jahan.',
      category: 'Tomb & Garden',
      region: 'North India',
      era: '17th Century CE',
      sourceTitle: 'UNESCO World Heritage Centre — Taj Mahal (List #252)',
      sourceUrl: 'https://whc.unesco.org/en/list/252/',
      discoveredAt: DateTime.utc(2026, 12, 25),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: KaalSetuTheme.buildTheme(),
        home: StoryReaderScreen(
          story: story,
          awardedPoints: 100,
          discoveryMethod: 'gps',
          justUnlocked: true,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Seal Broken — Story Unlocked!'), findsOneWidget);
    expect(find.text('+100 PTS'), findsOneWidget);
    expect(
      find.text('Commissioned in 1631 by Mughal Emperor Shah Jahan.'),
      findsOneWidget,
    );
    await tester.drag(
      find.text('Commissioned in 1631 by Mughal Emperor Shah Jahan.'),
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('UNESCO World Heritage Centre — Taj Mahal (List #252)'),
      findsOneWidget,
    );
  });

  testWidgets('CollectionScreen displays progress summary and artifacts', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final artifact = Artifact(
      id: 1,
      slug: 'pietra-dura-lotus-seal',
      name: 'Pietra Dura Lotus Seal',
      description: 'Inlaid floral marble motif inspired by the Taj Mahal.',
      heritagePlaceId: 1,
      rarity: 'legendary',
      pointsReward: 150,
      symbolKey: 'lotus_dome',
      isActive: true,
    );

    final items = [
      CollectionItem(
        artifact: artifact,
        placeTitle: 'Taj Mahal',
        placeRegion: 'North India',
        isCollected: true,
        collectedAt: DateTime.utc(2026, 12, 25),
      ),
    ];

    final progress = ExplorerProgress(
      totalPlaces: 9,
      discoveredPlaces: 1,
      totalArtifacts: 9,
      collectedArtifacts: 1,
      discoveryPoints: 100,
      artifactPoints: 150,
      challengePoints: 0,
      totalPoints: 250,
      explorerRank: 'Seeker of Stories',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isSignedInProvider.overrideWith(_FakeSignedInAuthNotifier.new),
          myCollectionProvider.overrideWith((ref) async => items),
          myProgressProvider.overrideWith((ref) async => progress),
        ],
        child: MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: const CollectionScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Cultural Collection'), findsOneWidget);
    expect(find.text('Seeker of Stories'), findsOneWidget);
    expect(find.text('250 PTS'), findsOneWidget);
    expect(find.text('Pietra Dura Lotus Seal'), findsOneWidget);
    expect(find.text('Common'), findsOneWidget);
    expect(find.text('Rare'), findsOneWidget);
    expect(find.text('Epic'), findsOneWidget);
    expect(find.text('Legendary'), findsNWidgets(2));
    expect(find.text('1/1'), findsOneWidget);

    // Scroll filter chips horizontally to verify the Common rarity chip is reachable.
    await tester.drag(find.text('Legendary').last, const Offset(-320, 0));
    await tester.pumpAndSettle();
    expect(find.text('Common'), findsNWidgets(2));
  });

  testWidgets('ArtifactRevealDialog shows rarity, points, and claim action', (
    tester,
  ) async {
    final artifact = Artifact(
      id: 1,
      slug: 'surya-chariot-wheel-seal',
      name: 'Surya Chariot Wheel Seal',
      description: 'Inspired by the twenty-four sundial wheels of Konark.',
      heritagePlaceId: 8,
      rarity: 'legendary',
      pointsReward: 150,
      symbolKey: 'sun_wheel',
      isActive: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: KaalSetuTheme.buildTheme(),
        home: Scaffold(
          body: ArtifactRevealDialog(
            artifact: artifact,
            placeTitle: 'Sun Temple, Konark',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ARTIFACT DISCOVERED'), findsOneWidget);
    expect(find.text('Surya Chariot Wheel Seal'), findsOneWidget);
    expect(find.text('LEGENDARY • +150 PTS'), findsOneWidget);
    expect(find.text('Claim & Read Story'), findsOneWidget);
  });

  testWidgets('ChallengesScreen shows quiz options and points badge', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final challenges = [
      HeritageChallengePublic(
        id: 1,
        heritagePlaceId: 1,
        placeTitle: 'Taj Mahal',
        title: 'Craft of the Marble',
        description: 'Recall the stonework.',
        question: 'Which stone inlay adorns the Taj Mahal?',
        options: ['Pietra dura', 'Fresco secco'],
        pointsReward: 60,
        isCompleted: false,
      ),
    ];

    final progress = ExplorerProgress(
      totalPlaces: 9,
      discoveredPlaces: 1,
      totalArtifacts: 9,
      collectedArtifacts: 1,
      discoveryPoints: 100,
      artifactPoints: 150,
      challengePoints: 0,
      totalPoints: 250,
      explorerRank: 'Seeker of Stories',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isSignedInProvider.overrideWith(_FakeSignedInAuthNotifier.new),
          myAvailableChallengesProvider.overrideWith((ref) async => challenges),
          myProgressProvider.overrideWith((ref) async => progress),
        ],
        child: MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: const ChallengesScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Craft of the Marble'), findsOneWidget);
    expect(find.text('Pietra dura'), findsOneWidget);
    expect(find.text('Submit Answer'), findsOneWidget);
  });

  testWidgets('ProfileScreen displays points breakdown and history', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final progress = ExplorerProgress(
      totalPlaces: 9,
      discoveredPlaces: 1,
      totalArtifacts: 9,
      collectedArtifacts: 1,
      discoveryPoints: 100,
      artifactPoints: 150,
      challengePoints: 60,
      totalPoints: 310,
      explorerRank: 'Seeker of Stories',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isSignedInProvider.overrideWith(_FakeSignedInAuthNotifier.new),
          myProgressProvider.overrideWith((ref) async => progress),
          myDiscoveriesProvider.overrideWith((ref) async => []),
          myChallengeCompletionsProvider.overrideWith((ref) async => []),
          allHeritagePlacesProvider.overrideWith((ref) async => []),
          myAvailableChallengesProvider.overrideWith((ref) async => []),
        ],
        child: MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: const ProfileScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Profile & Progress'), findsOneWidget);
    expect(find.text('310 Total Points'), findsOneWidget);
    expect(find.text('60 pts'), findsOneWidget);
    expect(find.text('Change Avatar'), findsOneWidget);
    expect(find.text('Edit Display Name'), findsOneWidget);
  });

  test('parseVerifiedSourceUrl accepts only valid HTTPS URLs', () {
    expect(
      parseVerifiedSourceUrl('https://whc.unesco.org/en/list/252/')?.host,
      'whc.unesco.org',
    );
    expect(
      parseVerifiedSourceUrl('http://whc.unesco.org/en/list/252/'),
      isNull,
    );
    expect(parseVerifiedSourceUrl('javascript:alert(1)'), isNull);
    expect(parseVerifiedSourceUrl('file:///etc/passwd'), isNull);
    expect(parseVerifiedSourceUrl('https://'), isNull);
    expect(parseVerifiedSourceUrl('   '), isNull);
  });

  testWidgets('DemoJoystick labels simulated offline mode clearly', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: KaalSetuTheme.buildTheme(),
        home: Scaffold(
          body: DemoJoystick(onMove: (_) {}, onReset: () {}),
        ),
      ),
    );
    expect(find.text('DEMO ONLY • No Points'), findsOneWidget);
  });

  testWidgets('LeaderboardScreen displays ranked explorer safely', (
    tester,
  ) async {
    final entries = [
      LeaderboardEntry(
        rank: 1,
        displayName: 'Asha Explorer',
        totalPoints: 250,
        discoveredCount: 1,
        artifactCount: 1,
        challengeCount: 0,
        avatarKey: 'surya',
        frameKey: 'gilded',
        titleLabel: 'Stone Chronicler',
        isCurrentUser: true,
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          leaderboardProvider.overrideWith((ref) async => entries),
        ],
        child: MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: const LeaderboardScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Asha Explorer (You)'), findsOneWidget);
    expect(find.text('250 pts'), findsOneWidget);
  });

  testWidgets('ShopScreen renders wallet balance and cosmetic tabs', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final wallet = WalletSummary(
      totalEarnedPoints: 250,
      spentPoints: 80,
      availablePoints: 170,
      appearance: UserAppearance(
        userId: UuidValue.fromString('44444444-4444-4444-8444-000000000010'),
        displayName: 'Asha Explorer',
        avatarKey: 'surya',
        frameKey: 'brass',
        titleKey: 'Heritage Explorer',
        markerKey: 'beacon',
        updatedAt: DateTime.utc(2026, 12, 25),
      ),
    );
    final items = [
      ShopItemView(
        item: CosmeticItem(
          id: 1,
          slug: 'avatar-sun-traveler',
          name: 'Surya Traveler',
          description: 'Radiant sun-crest avatar.',
          type: 'avatar',
          costPoints: 80,
          rarity: 'rare',
          visualKey: 'surya',
          isActive: true,
        ),
        isOwned: true,
        isEquipped: true,
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isSignedInProvider.overrideWith(_FakeSignedInAuthNotifier.new),
          walletSummaryProvider.overrideWith((ref) async => wallet),
          shopCatalogProvider.overrideWith((ref) async => items),
        ],
        child: MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: const ShopScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Avatar Studio'), findsOneWidget);
    expect(find.text('Surya Traveler'), findsOneWidget);
    expect(find.text('Available: 170 pts  (Spent: 80)'), findsOneWidget);
  });

  testWidgets(
    'OverworldPlayer3d and OverworldLandmarkBeacon render in 3D mode',
    (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: Scaffold(
            body: Stack(
              children: [
                const OverworldPlayer3d(
                  avatarKey: 'surya',
                  frameKey: 'gilded',
                  markerKey: 'beacon',
                  isDemo: true,
                  is3d: true,
                  lowPower: true,
                ),
                OverworldLandmarkBeacon(
                  title: 'Taj Mahal',
                  category: 'Tomb & Garden',
                  state: LandmarkState.locked,
                  isSelected: true,
                  lowPower: true,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('DEMO'), findsOneWidget);
      expect(find.text('Taj Mahal'), findsOneWidget);
    },
  );

  testWidgets(
    'Overworld3dScene projects monuments, nearest chip, and handles taps',
    (tester) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      HeritagePlaceSummary? tapped;
      final place = _samplePlace(id: 7, title: 'Taj Mahal');

      await tester.pumpWidget(
        MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: Scaffold(
            body: Overworld3dScene(
              places: [place],
              discoveredIds: const {},
              browsedIds: const {},
              playerPosition: const LatLng(27.1700, 78.0422),
              isDemo: true,
              isDark: true,
              lowPower: true,
              avatarKey: 'surya',
              frameKey: 'brass',
              markerKey: 'beacon',
              onPlaceTap: (p) => tapped = p,
              onExit3d: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('DEMO'), findsOneWidget);
      expect(find.textContaining('Nearest: Taj Mahal'), findsOneWidget);
      expect(find.text('Taj Mahal'), findsOneWidget);

      await tester.tap(find.text('Taj Mahal'));
      await tester.pump();
      expect(tapped?.id, 7);
    },
  );

  testWidgets(
    'HeritagePhotoViewer toggles between Today and Past Era archival caption',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: const Scaffold(
            body: Padding(
              padding: EdgeInsets.all(16),
              child: HeritagePhotoViewer(
                category: 'Tomb & Garden',
                era: '17th Century CE',
                historicalImageUrl: 'https://example.com/archive.jpg',
                historicalImageCaption: 'View from the Yamuna River (1860s)',
                historicalImageSource: 'Wikimedia Commons (Public Domain)',
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('TODAY'), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Past Era'), findsOneWidget);
      expect(find.text('View from the Yamuna River (1860s)'), findsNothing);

      await tester.tap(find.text('Past Era'));
      await tester.pump();

      expect(find.text('ARCHIVAL PHOTO'), findsOneWidget);
      expect(find.text('View from the Yamuna River (1860s)'), findsOneWidget);
      expect(find.text('Wikimedia Commons (Public Domain)'), findsOneWidget);
    },
  );

  testWidgets(
    'Explore hides region tags (East/West/North/South) from top bar',
    (
      tester,
    ) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final samples = [
        _samplePlace(id: 1, title: 'Taj Mahal', region: 'North India'),
        _samplePlace(id: 2, title: 'Sun Temple, Konark', region: 'East India'),
        _samplePlace(id: 3, title: 'Ellora Caves', region: 'West India'),
      ];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            isSignedInProvider.overrideWith(_FakeSignedOutAuthNotifier.new),
            demoModeAvailableProvider.overrideWith((ref) async => false),
            myDiscoveriesProvider.overrideWith((ref) async => []),
            allHeritagePlacesProvider.overrideWith((ref) async => samples),
            filteredHeritagePlacesProvider.overrideWith((ref) async => samples),
          ],
          child: MaterialApp(
            theme: KaalSetuTheme.buildTheme(),
            home: const ExploreScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('East India'), findsNothing);
      expect(find.text('West India'), findsNothing);
      expect(find.text('North India'), findsNothing);
      expect(find.text('Tomb & Garden'), findsOneWidget);
    },
  );

  testWidgets('AddPlaceSheet renders India-scoped form and validates fields', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isSignedInProvider.overrideWith(_FakeSignedInAuthNotifier.new),
        ],
        child: MaterialApp(
          theme: KaalSetuTheme.buildTheme(),
          home: const Scaffold(
            body: AddPlaceSheet(initialLat: 20.5937, initialLng: 78.9629),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Add Heritage Location'), findsOneWidget);
    expect(find.text('Use My GPS Position'), findsOneWidget);
    expect(find.text('Add Location to India Map'), findsOneWidget);

    await tester.ensureVisible(find.text('Add Location to India Map'));
    await tester.tap(find.text('Add Location to India Map'));
    await tester.pump();
    expect(find.text('Enter at least 3 characters.'), findsOneWidget);
  });
}
