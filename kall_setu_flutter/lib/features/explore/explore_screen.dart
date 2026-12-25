import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:kall_setu_client/kall_setu_client.dart';
import 'package:latlong2/latlong.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../core/theme/kaal_setu_transitions.dart';
import '../../core/utils/formatters.dart';
import '../../providers/auth_providers.dart';
import '../../providers/challenge_providers.dart';
import '../../providers/collection_providers.dart';
import '../../providers/discovery_providers.dart';
import '../../providers/heritage_providers.dart';
import '../../providers/motion_safety_provider.dart';
import '../../providers/preferences_providers.dart';
import '../../providers/shop_leaderboard_providers.dart';
import '../../widgets/avatar_badge.dart';
import '../../widgets/demo_joystick.dart';
import '../../widgets/glass_surface.dart';
import '../../widgets/heritage_art_banner.dart';
import '../../widgets/india_focus_overlay.dart';
import '../../widgets/landmark_pin.dart';
import '../../widgets/overworld_3d_scene.dart';
import '../../widgets/standing_3d_marker.dart';
import '../../widgets/state_views.dart';
import '../auth/auth_sheet.dart';
import '../leaderboard/leaderboard_screen.dart';
import 'add_place_sheet.dart';
import 'landmark_detail_sheet.dart';

/// Primary Explore India screen featuring an interactive GPS-optional map,
/// server-backed filtering, landmark preview sheets, and a list fallback.
class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen>
    with WidgetsBindingObserver {
  static const LatLng _indiaCenter = LatLng(22.2, 79.0);
  static const double _indiaZoom = 4.9;
  static final LatLngBounds _indiaBounds = LatLngBounds(
    const LatLng(6.2, 67.5),
    const LatLng(37.4, 97.8),
  );

  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();
  Timer? _searchDebounce;
  StreamSubscription<Position>? _positionSub;
  double _currentZoom = _indiaZoom;
  bool _locatingPlayer = false;
  late final MotionSafetyNotifier _motionSafety;

  @override
  void initState() {
    super.initState();
    _motionSafety = ref.read(motionSafetyProvider.notifier);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      _stopLiveTrackingStreams();
    } else if (state == AppLifecycleState.resumed &&
        ref.read(liveTrackingEnabledProvider)) {
      unawaited(_startLiveTrackingStreams());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopLiveTrackingStreams();
    _searchDebounce?.cancel();
    _searchController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  void _stopLiveTrackingStreams() {
    _positionSub?.cancel();
    _positionSub = null;
    _motionSafety.stopSensors();
  }

  Future<void> _startLiveTrackingStreams() async {
    final lowPower = ref.read(lowPowerModeProvider);
    ref.read(motionSafetyProvider.notifier).startSensors(lowPower: lowPower);

    final settings = LocationSettings(
      accuracy: lowPower ? LocationAccuracy.medium : LocationAccuracy.high,
      distanceFilter: lowPower ? 25 : 8,
    );

    await _positionSub?.cancel();
    try {
      _positionSub = Geolocator.getPositionStream(locationSettings: settings)
          .listen(
            (pos) {
              if (!mounted) return;
              ref
                  .read(userLocationProvider.notifier)
                  .update(
                    LocationReadResult(
                      status: LocationReadStatus.success,
                      latitude: pos.latitude,
                      longitude: pos.longitude,
                      accuracyMeters: pos.accuracy,
                    ),
                  );
              ref
                  .read(motionSafetyProvider.notifier)
                  .reportGpsSpeed(pos.speed, accuracyMeters: pos.accuracy);
            },
            onError: (_) {
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Lost live GPS signal. Core map browsing remains available.',
                  ),
                ),
              );
            },
          );
    } catch (_) {
      // Gracefully keep browsing usable without GPS stream.
    }
  }

  Future<void> _toggleLiveTracking() async {
    if (_locatingPlayer) return;
    final currentlyOn = ref.read(liveTrackingEnabledProvider);
    if (currentlyOn) {
      _stopLiveTrackingStreams();
      ref.read(motionSafetyProvider.notifier).reset();
      ref.read(liveTrackingEnabledProvider.notifier).setEnabled(false);
      return;
    }

    setState(() => _locatingPlayer = true);
    final initial = await readCurrentDeviceLocation();
    if (!mounted) return;
    setState(() => _locatingPlayer = false);

    if (!initial.hasCoordinates) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 6),
          content: Text(
            initial.errorMessage ?? 'Location access unavailable right now.',
          ),
          action: SnackBarAction(
            label: 'Try Demo Avatar',
            onPressed: () {
              if (!ref.read(demoJoystickModeProvider)) {
                _toggleDemoJoystick();
              }
            },
          ),
        ),
      );
      return;
    }

    ref.read(demoJoystickModeProvider.notifier).setEnabled(false);
    ref.read(userLocationProvider.notifier).update(initial);
    ref.read(liveTrackingEnabledProvider.notifier).setEnabled(true);
    final is3d = ref.read(is3dModeProvider) && !ref.read(lowPowerModeProvider);
    if (!is3d) {
      _safeMapMove(
        LatLng(initial.latitude!, initial.longitude!),
        12.8,
      );
    }
    await _startLiveTrackingStreams();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Live player marker enabled!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _safeMapMove(LatLng center, double zoom) {
    try {
      _mapController.move(center, zoom);
    } catch (_) {
      // MapController is detached while 3D Overworld or List view is active.
    }
  }

  void _toggle3dOverworld() {
    final lowPower = ref.read(lowPowerModeProvider);
    if (lowPower) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Turn off Low-Power Mode in Profile to enable 3D Overworld.',
          ),
        ),
      );
      return;
    }

    final notifier = ref.read(is3dModeProvider.notifier);
    notifier.toggle();
    final next3d = ref.read(is3dModeProvider);
    if (next3d) {
      final userLoc = ref.read(userLocationProvider);
      final demoOn = ref.read(demoJoystickModeProvider);
      final liveOn = ref.read(liveTrackingEnabledProvider);
      if (!demoOn && !(liveOn && userLoc != null && userLoc.hasCoordinates)) {
        // Auto-enable the Demo Avatar so 3D Overworld immediately has an explorer hero.
        ref.read(demoJoystickModeProvider.notifier).setEnabled(true);
      }
    } else {
      // Re-center flat 2D map gracefully after widget rebuilds.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final demoOn = ref.read(demoJoystickModeProvider);
        final target = demoOn
            ? ref.read(demoAvatarPositionProvider)
            : _indiaCenter;
        _safeMapMove(target, demoOn ? 11.5 : _indiaZoom);
      });
    }
  }

  void _toggleDemoJoystick() {
    final next = !ref.read(demoJoystickModeProvider);
    ref.read(demoJoystickModeProvider.notifier).setEnabled(next);
    if (next) {
      // Keep Demo strictly separated from live GPS tracking.
      if (ref.read(liveTrackingEnabledProvider)) {
        _stopLiveTrackingStreams();
        ref.read(liveTrackingEnabledProvider.notifier).setEnabled(false);
      }
      final demoPos = ref.read(demoAvatarPositionProvider);
      final is3d =
          ref.read(is3dModeProvider) && !ref.read(lowPowerModeProvider);
      if (!is3d) {
        _safeMapMove(demoPos, 13.5);
      }
    }
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        ref.read(heritageFilterProvider.notifier).setQuery(value);
      }
    });
  }

  void _recenterIndia() {
    if (ref.read(is3dModeProvider)) {
      ref.read(is3dModeProvider.notifier).setEnabled(false);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _safeMapMove(_indiaCenter, _indiaZoom);
      });
    } else {
      _safeMapMove(_indiaCenter, _indiaZoom);
    }
    ref.read(selectedPlaceIdProvider.notifier).select(null);
  }

  LandmarkState _resolveState(
    int placeId,
    Set<int> discoveredIds,
    Set<int> browsedIds,
  ) {
    if (discoveredIds.contains(placeId)) return LandmarkState.discovered;
    if (browsedIds.contains(placeId)) return LandmarkState.browsed;
    return LandmarkState.locked;
  }

  void _openLandmark(HeritagePlaceSummary place, {bool moveMap = false}) {
    ref.read(selectedPlaceIdProvider.notifier).select(place.id);
    ref.read(browsedLandmarksProvider.notifier).markBrowsed(place.id);
    if (moveMap) {
      _safeMapMove(LatLng(place.latitude, place.longitude), 7.2);
    }

    final discoveredIds = ref.read(discoveredPlaceIdsProvider);
    final browsedIds = ref.read(browsedLandmarksProvider);
    final state = _resolveState(place.id, discoveredIds, browsedIds);

    showLandmarkDetailSheet(
      context: context,
      place: place,
      state: state,
    );
  }

  Future<void> _handleAccountAction() async {
    final isSignedIn = ref.read(isSignedInProvider);
    if (!isSignedIn) {
      final ok = await showKaalSetuAuthSheet(context);
      if (ok) {
        ref.invalidate(myDiscoveriesProvider);
        ref.invalidate(myCollectionProvider);
        ref.invalidate(myProgressProvider);
        ref.invalidate(myAvailableChallengesProvider);
        ref.invalidate(myChallengeCompletionsProvider);
      }
      return;
    }

    final discoveredCount = ref.read(discoveredPlaceIdsProvider).length;
    final progress = ref.read(myProgressProvider).asData?.value;
    final totalPoints =
        progress?.totalPoints ?? ref.read(discoveryPointsTotalProvider);
    final artifactsText = progress != null
        ? '\nArtifacts collected: ${progress.collectedArtifacts}/${progress.totalArtifacts}'
        : '';
    final rankText = progress != null ? '\nRank: ${progress.explorerRank}' : '';
    final shouldSignOut = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: KaalSetuColors.midnightSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: KaalSetuColors.gold.withValues(alpha: 0.35)),
        ),
        title: const Text(
          'Explorer Account',
          style: TextStyle(color: KaalSetuColors.goldLight),
        ),
        content: Text(
          'Discovered landmarks: $discoveredCount'
          '$artifactsText'
          '$rankText'
          '\nTotal points earned: $totalPoints pts',
          style: const TextStyle(
            color: KaalSetuColors.parchment,
            height: 1.6,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(
              'Close',
              style: TextStyle(color: KaalSetuColors.inkLightMuted),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: KaalSetuColors.sandstone,
              foregroundColor: KaalSetuColors.parchment,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
    if (shouldSignOut == true) {
      await ref.read(isSignedInProvider.notifier).signOut();
      ref.invalidate(myDiscoveriesProvider);
      ref.invalidate(myCollectionProvider);
      ref.invalidate(myProgressProvider);
      ref.invalidate(myAvailableChallengesProvider);
      ref.invalidate(myChallengeCompletionsProvider);
    }
  }

  void _clearFilters() {
    _searchDebounce?.cancel();
    _searchController.clear();
    ref.read(heritageFilterProvider.notifier).clearAll();
  }

  @override
  Widget build(BuildContext context) {
    final viewMode = ref.watch(exploreViewModeProvider);
    final filter = ref.watch(heritageFilterProvider);
    final placesAsync = ref.watch(filteredHeritagePlacesProvider);
    final categories = ref.watch(heritageCategoriesProvider);
    final selectedId = ref.watch(selectedPlaceIdProvider);
    final browsedIds = ref.watch(browsedLandmarksProvider);
    final discoveredIds = ref.watch(discoveredPlaceIdsProvider);
    final isSignedIn = ref.watch(isSignedInProvider);
    final progress = ref.watch(myProgressProvider).asData?.value;
    final discoveryPts = ref.watch(discoveryPointsTotalProvider);
    final int totalPoints = progress?.totalPoints ?? discoveryPts;
    final lowPower = ref.watch(lowPowerModeProvider);
    final is3d = ref.watch(is3dModeProvider) && !lowPower;
    final liveTracking = ref.watch(liveTrackingEnabledProvider);
    final demoMode = ref.watch(demoJoystickModeProvider);
    final motionSafety = ref.watch(motionSafetyProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final appearance = ref
        .watch(walletSummaryProvider)
        .asData
        ?.value
        ?.appearance;
    final userLoc = ref.watch(userLocationProvider);
    final demoPos = ref.watch(demoAvatarPositionProvider);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background layer: Map or List
          Positioned.fill(
            child: placesAsync.when(
              loading: () => const ColoredBox(
                color: KaalSetuColors.midnight,
                child: KaalSetuLoadingView(),
              ),
              error: (_, _) => ColoredBox(
                color: KaalSetuColors.midnight,
                child: KaalSetuErrorView(
                  message:
                      'Check your connection and that the KaalSetu server is '
                      'reachable, then try again.',
                  onRetry: () {
                    ref.invalidate(allHeritagePlacesProvider);
                    ref.invalidate(filteredHeritagePlacesProvider);
                  },
                ),
              ),
              data: (places) {
                return AnimatedSwitcher(
                  duration: lowPower
                      ? Duration.zero
                      : const Duration(milliseconds: 280),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  child: viewMode == ExploreViewMode.list
                      ? KeyedSubtree(
                          key: const ValueKey('explore_list_view'),
                          child: _buildListView(
                            places,
                            filter,
                            browsedIds,
                            discoveredIds,
                          ),
                        )
                      : KeyedSubtree(
                          key: ValueKey(
                            is3d ? 'explore_3d_view' : 'explore_2d_view',
                          ),
                          child: _buildMapView(
                            places,
                            filter,
                            selectedId,
                            browsedIds,
                            discoveredIds,
                            isDark: isDark,
                            lowPower: lowPower,
                            is3d: is3d,
                            liveTracking: liveTracking,
                            demoMode: demoMode,
                            userLoc: userLoc,
                            demoPos: demoPos,
                            appearance: appearance,
                          ),
                        ),
                );
              },
            ),
          ),

          // Floating Top HUD
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _TopHudCard(
                      viewMode: viewMode,
                      searchController: _searchController,
                      hasActiveFilters: filter.hasActiveFilters,
                      isSignedIn: isSignedIn,
                      isDark: isDark,
                      totalPoints: totalPoints,
                      onAccountTap: _handleAccountAction,
                      onToggleTheme: () =>
                          ref.read(themeModeProvider.notifier).toggle(),
                      onModeChanged: (mode) => ref
                          .read(exploreViewModeProvider.notifier)
                          .setMode(mode),
                      onSearchChanged: _onSearchChanged,
                      onClearSearch: () {
                        _searchDebounce?.cancel();
                        _searchController.clear();
                        ref.read(heritageFilterProvider.notifier).setQuery('');
                      },
                      onRefresh: () {
                        ref.invalidate(allHeritagePlacesProvider);
                        ref.invalidate(filteredHeritagePlacesProvider);
                        ref.invalidate(myDiscoveriesProvider);
                        ref.invalidate(myCollectionProvider);
                        ref.invalidate(myProgressProvider);
                        ref.invalidate(myAvailableChallengesProvider);
                        ref.invalidate(myChallengeCompletionsProvider);
                      },
                      lowPower: lowPower,
                    ),
                    if (categories.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      _FilterStrip(
                        categories: categories,
                        selectedCategory: filter.category,
                        onCategorySelected: (cat) => ref
                            .read(heritageFilterProvider.notifier)
                            .setCategory(
                              filter.category == cat ? null : cat,
                            ),
                        onClearAll: filter.hasActiveFilters
                            ? _clearFilters
                            : null,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),

          // Accessible Driving / Fast-Movement Safety Banner
          if (motionSafety.shouldShowBanner)
            Positioned(
              left: 14,
              right: 14,
              bottom: demoMode ? 196 : 82,
              child: SafeArea(
                top: false,
                child: Semantics(
                  liveRegion: true,
                  label:
                      'Safety warning: You may be moving too fast to use the '
                      'app safely. Please do not use your phone while driving.',
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7A1F1B),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFFFFD166),
                        width: 1.6,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,
                          color: Color(0xFFFFD166),
                          size: 26,
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'You may be moving too fast to use the app safely. '
                            'Please don’t use your phone while driving.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.6,
                              fontWeight: FontWeight.w700,
                              height: 1.35,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Dismiss safety warning',
                          onPressed: () => ref
                              .read(motionSafetyProvider.notifier)
                              .dismissWarning(),
                          icon: const Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

          // Offline Demo Joystick Controls (strictly no online points)
          if (viewMode == ExploreViewMode.map && demoMode)
            Positioned(
              left: 16,
              bottom: 78,
              child: SafeArea(
                top: false,
                child: DemoJoystick(
                  onMove: (delta) {
                    ref
                        .read(demoAvatarPositionProvider.notifier)
                        .moveBy(
                          deltaLat: delta.dy * 0.015,
                          deltaLng: delta.dx * 0.015,
                        );
                    final next = ref.read(demoAvatarPositionProvider);
                    if (!is3d) {
                      _safeMapMove(next, _currentZoom);
                    }
                  },
                  onReset: () {
                    ref.read(demoAvatarPositionProvider.notifier).reset();
                    if (!is3d) {
                      _safeMapMove(
                        DemoAvatarPositionNotifier.initialCenter,
                        10.5,
                      );
                    }
                  },
                ),
              ),
            ),

          // Reachable Right-Side Quick Controls Rail (Map view only)
          if (viewMode == ExploreViewMode.map)
            Positioned(
              right: 12,
              bottom: 148,
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _MapRailButton(
                      tooltip: 'Add your own heritage location in India',
                      icon: Icons.add_location_alt_rounded,
                      active: false,
                      onTap: () async {
                        final lat = userLoc != null && userLoc.hasCoordinates
                            ? userLoc.latitude
                            : _indiaCenter.latitude;
                        final lng = userLoc != null && userLoc.hasCoordinates
                            ? userLoc.longitude
                            : _indiaCenter.longitude;
                        final created = await showAddPlaceSheet(
                          context,
                          initialLat: lat,
                          initialLng: lng,
                        );
                        if (created != null && mounted) {
                          ScaffoldMessenger.of(this.context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${created.title} added to the India map!',
                              ),
                            ),
                          );
                          _openLandmark(created, moveMap: true);
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    _MapRailButton(
                      tooltip: _locatingPlayer
                          ? 'Getting your location…'
                          : liveTracking
                          ? 'Stop live GPS tracking'
                          : 'Enable live GPS player marker',
                      icon: liveTracking
                          ? Icons.gps_fixed_rounded
                          : Icons.gps_not_fixed_rounded,
                      active: liveTracking,
                      loading: _locatingPlayer,
                      onTap: _toggleLiveTracking,
                    ),
                    const SizedBox(height: 8),
                    _MapRailButton(
                      tooltip: demoMode
                          ? 'Exit offline demo joystick'
                          : 'Open offline demo joystick (no online points)',
                      icon: Icons.sports_esports_rounded,
                      active: demoMode,
                      onTap: _toggleDemoJoystick,
                    ),
                    const SizedBox(height: 8),
                    _MapRailButton(
                      tooltip: lowPower
                          ? '3D paused in Low-Power Mode'
                          : is3d
                          ? 'Switch to 2D Map'
                          : 'Enable 3D Overworld Mode',
                      icon: is3d
                          ? Icons.view_in_ar_rounded
                          : Icons.layers_rounded,
                      active: is3d,
                      onTap: _toggle3dOverworld,
                    ),
                    const SizedBox(height: 8),
                    _MapRailButton(
                      tooltip: 'View Explorer Leaderboard',
                      icon: Icons.leaderboard_rounded,
                      active: false,
                      onTap: () => Navigator.of(context).push(
                        kaalSetuRoute<void>(const LeaderboardScreen()),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Bottom floating legend + quick actions (Map view only)
          if (viewMode == ExploreViewMode.map)
            placesAsync.maybeWhen(
              data: (places) => Positioned(
                left: 14,
                right: 14,
                bottom: 84,
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Flexible(
                        child: GlassSurface(
                          lowPower: lowPower,
                          blurSigma: 12,
                          opacity: 0.72,
                          borderRadius: BorderRadius.circular(999),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.explore_rounded,
                                size: 15,
                                color: KaalSetuColors.goldLight,
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  demoMode
                                      ? 'DEMO MODE • Simulated movement (no points)'
                                      : discoveredIds.isNotEmpty
                                      ? '${discoveredIds.length}/${places.length} discovered • $totalPoints pts'
                                      : '${places.length} India sites • Tap + to add',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: KaalSetuColors.parchment,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      FloatingActionButton.small(
                        heroTag: 'recenter_india_fab',
                        backgroundColor: KaalSetuColors.midnight.withValues(
                          alpha: 0.88,
                        ),
                        foregroundColor: KaalSetuColors.goldLight,
                        tooltip: 'Center on India',
                        shape: CircleBorder(
                          side: BorderSide(
                            color: KaalSetuColors.gold.withValues(alpha: 0.55),
                          ),
                        ),
                        onPressed: _recenterIndia,
                        child: const Icon(Icons.public_rounded, size: 20),
                      ),
                    ],
                  ),
                ),
              ),
              orElse: () => const SizedBox.shrink(),
            ),
        ],
      ),
    );
  }

  Widget _buildMapView(
    List<HeritagePlaceSummary> places,
    HeritageFilter filter,
    int? selectedId,
    Set<int> browsedIds,
    Set<int> discoveredIds, {
    required bool isDark,
    required bool lowPower,
    required bool is3d,
    required bool liveTracking,
    required bool demoMode,
    required LocationReadResult? userLoc,
    required LatLng demoPos,
    required UserAppearance? appearance,
  }) {
    final activePlayerPos = demoMode
        ? demoPos
        : (liveTracking && userLoc != null && userLoc.hasCoordinates)
        ? LatLng(userLoc.latitude!, userLoc.longitude!)
        : null;

    if (is3d && !lowPower) {
      final scenePlayerPos =
          activePlayerPos ?? DemoAvatarPositionNotifier.initialCenter;
      return Stack(
        fit: StackFit.expand,
        children: [
          Overworld3dScene(
            places: places,
            discoveredIds: discoveredIds,
            browsedIds: browsedIds,
            playerPosition: scenePlayerPos,
            isDemo: demoMode || activePlayerPos == null,
            isDark: isDark,
            lowPower: lowPower,
            avatarKey: appearance?.avatarKey ?? 'compass',
            frameKey: appearance?.frameKey ?? 'brass',
            markerKey: appearance?.markerKey ?? 'beacon',
            onPlaceTap: (place) => _openLandmark(place),
            onExit3d: _toggle3dOverworld,
          ),
          if (places.isEmpty)
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.only(top: 160),
                child: KaalSetuEmptyView(
                  title: 'No matching landmarks',
                  description:
                      'Try clearing your search or region/category filters to '
                      'explore all Indian heritage sites.',
                  actionLabel: filter.hasActiveFilters ? 'Clear Filters' : null,
                  onAction: filter.hasActiveFilters ? _clearFilters : null,
                ),
              ),
            ),
        ],
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: _indiaCenter,
            initialZoom: _indiaZoom,
            minZoom: 4.5,
            maxZoom: 18,
            cameraConstraint: CameraConstraint.contain(bounds: _indiaBounds),
            backgroundColor: isDark
                ? const Color(0xFF132236)
                : const Color(0xFFE7DBC5),
            onPositionChanged: (camera, _) {
              if ((camera.zoom - _currentZoom).abs() > 0.25) {
                setState(() => _currentZoom = camera.zoom);
              }
            },
            onTap: (_, _) =>
                ref.read(selectedPlaceIdProvider.notifier).select(null),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'space.serverpod.kall_setu',
              tileBuilder: lowPower
                  ? null
                  : (context, tileWidget, tile) {
                      return ColorFiltered(
                        colorFilter: isDark
                            ? const ColorFilter.matrix([
                                0.78,
                                0.06,
                                0.0,
                                0,
                                10,
                                0.04,
                                0.76,
                                0.06,
                                0,
                                8,
                                0.0,
                                0.08,
                                0.82,
                                0,
                                20,
                                0,
                                0,
                                0,
                                1,
                                0,
                              ])
                            : const ColorFilter.matrix([
                                1.02,
                                0.02,
                                0.0,
                                0,
                                6,
                                0.0,
                                0.98,
                                0.0,
                                0,
                                2,
                                0.0,
                                0.0,
                                0.88,
                                0,
                                -4,
                                0,
                                0,
                                0,
                                1,
                                0,
                              ]),
                        child: tileWidget,
                      );
                    },
              errorTileCallback: (_, _, _) {},
            ),
            // Ground-level discovery radius rings around landmarks & player
            CircleLayer(
              circles: [
                for (final place in places)
                  CircleMarker(
                    point: LatLng(place.latitude, place.longitude),
                    radius: place.discoveryRadiusMeters,
                    useRadiusInMeter: true,
                    color:
                        _resolveState(
                              place.id,
                              discoveredIds,
                              browsedIds,
                            ) ==
                            LandmarkState.discovered
                        ? KaalSetuColors.discoveredEmerald.withValues(
                            alpha: 0.16,
                          )
                        : KaalSetuColors.gold.withValues(alpha: 0.14),
                    borderColor:
                        _resolveState(
                              place.id,
                              discoveredIds,
                              browsedIds,
                            ) ==
                            LandmarkState.discovered
                        ? KaalSetuColors.discoveredEmerald.withValues(
                            alpha: 0.65,
                          )
                        : KaalSetuColors.gold.withValues(alpha: 0.55),
                    borderStrokeWidth: 1.6,
                  ),
                if (activePlayerPos != null)
                  CircleMarker(
                    point: activePlayerPos,
                    radius: 140,
                    useRadiusInMeter: true,
                    color:
                        (demoMode
                                ? const Color(0xFF4FB3E8)
                                : markerKeyColor(
                                    appearance?.markerKey ?? 'beacon',
                                  ))
                            .withValues(alpha: 0.12),
                    borderColor:
                        (demoMode
                                ? const Color(0xFF4FB3E8)
                                : markerKeyColor(
                                    appearance?.markerKey ?? 'beacon',
                                  ))
                            .withValues(alpha: 0.55),
                    borderStrokeWidth: 1.5,
                  ),
              ],
            ),
            MarkerLayer(
              markers: [
                ...places.map((place) {
                  final isSelected = selectedId == place.id;
                  final showExpanded = isSelected || _currentZoom >= 6.4;
                  final state = _resolveState(
                    place.id,
                    discoveredIds,
                    browsedIds,
                  );

                  return Marker(
                    point: LatLng(place.latitude, place.longitude),
                    width: showExpanded ? 140 : 54,
                    height: showExpanded ? 82 : 52,
                    alignment: Alignment.center,
                    child: LandmarkPin(
                      title: place.title,
                      category: place.category,
                      state: state,
                      isSelected: showExpanded,
                      onTap: () => _openLandmark(place, moveMap: true),
                    ),
                  );
                }),
                if (activePlayerPos != null)
                  Marker(
                    point: activePlayerPos,
                    width: 96,
                    height: 96,
                    alignment: Alignment.center,
                    child: OverworldPlayer3d(
                      avatarKey: appearance?.avatarKey ?? 'compass',
                      frameKey: appearance?.frameKey ?? 'brass',
                      markerKey: appearance?.markerKey ?? 'beacon',
                      isDemo: demoMode,
                      is3d: false,
                      lowPower: lowPower,
                    ),
                  ),
              ],
            ),
          ],
        ),
        IndiaFocusOverlay(
          isDark: isDark,
          enabled: !lowPower,
        ),
        Positioned(
          left: 14,
          bottom: 66,
          child: SafeArea(
            top: false,
            child: InkWell(
              onTap: () => openVerifiedSourceUrl(
                'https://www.openstreetmap.org/copyright',
              ),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 7,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: KaalSetuColors.midnight.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  '© OpenStreetMap',
                  style: TextStyle(
                    color: KaalSetuColors.inkLightMuted,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (places.isEmpty)
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.only(top: 160),
              child: KaalSetuEmptyView(
                title: 'No matching landmarks',
                description:
                    'Try clearing your search or region/category filters to '
                    'explore all Indian heritage sites.',
                actionLabel: filter.hasActiveFilters ? 'Clear Filters' : null,
                onAction: filter.hasActiveFilters ? _clearFilters : null,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildListView(
    List<HeritagePlaceSummary> places,
    HeritageFilter filter,
    Set<int> browsedIds,
    Set<int> discoveredIds,
  ) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            KaalSetuColors.midnight,
            Color(0xFF17273C),
            KaalSetuColors.midnight,
          ],
        ),
      ),
      child: places.isEmpty
          ? Padding(
              padding: const EdgeInsets.only(top: 170),
              child: KaalSetuEmptyView(
                title: 'No landmarks found',
                description:
                    'No published heritage sites match your current filters.',
                actionLabel: filter.hasActiveFilters ? 'Clear Filters' : null,
                onAction: filter.hasActiveFilters ? _clearFilters : null,
              ),
            )
          : RefreshIndicator(
              color: KaalSetuColors.gold,
              backgroundColor: KaalSetuColors.midnightSurface,
              onRefresh: () async {
                ref.invalidate(allHeritagePlacesProvider);
                ref.invalidate(filteredHeritagePlacesProvider);
                await ref.read(filteredHeritagePlacesProvider.future);
              },
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 198, 16, 110),
                itemCount: places.length,
                separatorBuilder: (_, _) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final place = places[index];
                  final state = _resolveState(
                    place.id,
                    discoveredIds,
                    browsedIds,
                  );
                  return _LandmarkListCard(
                    place: place,
                    state: state,
                    onTap: () => _openLandmark(place),
                  );
                },
              ),
            ),
    );
  }
}

class _TopHudCard extends StatelessWidget {
  final ExploreViewMode viewMode;
  final TextEditingController searchController;
  final bool hasActiveFilters;
  final bool isSignedIn;
  final bool isDark;
  final int totalPoints;
  final VoidCallback onAccountTap;
  final VoidCallback onToggleTheme;
  final ValueChanged<ExploreViewMode> onModeChanged;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final VoidCallback onRefresh;
  final bool lowPower;

  const _TopHudCard({
    required this.viewMode,
    required this.searchController,
    required this.hasActiveFilters,
    required this.isSignedIn,
    required this.isDark,
    required this.totalPoints,
    required this.onAccountTap,
    required this.onToggleTheme,
    required this.onModeChanged,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onRefresh,
    required this.lowPower,
  });

  @override
  Widget build(BuildContext context) {
    final titleColor = isDark
        ? KaalSetuColors.goldLight
        : KaalSetuColors.midnight;
    final iconColor = isDark
        ? KaalSetuColors.parchment
        : KaalSetuColors.inkDark;

    return GlassSurface(
      lowPower: lowPower,
      blurSigma: 16,
      opacity: isDark ? 0.68 : 0.8,
      borderRadius: BorderRadius.circular(22),
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.temple_hindu_rounded,
                color: titleColor,
                size: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'KAALSETU',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: titleColor,
                    fontSize: 18,
                    letterSpacing: 1.6,
                  ),
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: isDark
                    ? 'Switch to Light Mode'
                    : 'Switch to Dark Mode',
                onPressed: onToggleTheme,
                icon: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  color: titleColor,
                  size: 20,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: isSignedIn
                    ? 'Explorer Account ($totalPoints pts)'
                    : 'Sign In',
                onPressed: onAccountTap,
                icon: Icon(
                  isSignedIn
                      ? Icons.verified_user_rounded
                      : Icons.person_outline_rounded,
                  color: isSignedIn
                      ? KaalSetuColors.discoveredEmerald
                      : titleColor,
                  size: 20,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: 'Refresh landmarks',
                onPressed: onRefresh,
                icon: Icon(
                  Icons.refresh_rounded,
                  color: iconColor,
                  size: 20,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: KaalSetuColors.midnightElevated,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: KaalSetuColors.gold.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ModeToggleButton(
                      icon: Icons.map_rounded,
                      label: 'Map',
                      active: viewMode == ExploreViewMode.map,
                      onTap: () => onModeChanged(ExploreViewMode.map),
                    ),
                    _ModeToggleButton(
                      icon: Icons.view_list_rounded,
                      label: 'List',
                      active: viewMode == ExploreViewMode.list,
                      onTap: () => onModeChanged(ExploreViewMode.list),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: searchController,
            onChanged: onSearchChanged,
            style: const TextStyle(
              color: KaalSetuColors.parchment,
              fontSize: 13.5,
            ),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              hintText: 'Search monuments, regions, or categories…',
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: KaalSetuColors.gold,
                size: 19,
              ),
              suffixIcon: searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: KaalSetuColors.inkLightMuted,
                      ),
                      onPressed: onClearSearch,
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeToggleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _ModeToggleButton({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: active ? KaalSetuColors.gold : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14,
              color: active
                  ? KaalSetuColors.midnight
                  : KaalSetuColors.parchment,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: active
                    ? KaalSetuColors.midnight
                    : KaalSetuColors.parchment,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterStrip extends StatelessWidget {
  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String> onCategorySelected;
  final VoidCallback? onClearAll;

  const _FilterStrip({
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    this.onClearAll,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          if (onClearAll != null) ...[
            _ChipPill(
              label: 'Reset',
              icon: Icons.filter_alt_off_rounded,
              selected: false,
              highlightBorder: KaalSetuColors.sandstone,
              onTap: onClearAll!,
            ),
            const SizedBox(width: 6),
          ],
          for (final category in categories) ...[
            _ChipPill(
              label: category,
              selected: selectedCategory == category,
              onTap: () => onCategorySelected(category),
            ),
            const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }
}

class _ChipPill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final Color? highlightBorder;
  final VoidCallback onTap;

  const _ChipPill({
    required this.label,
    this.icon,
    required this.selected,
    this.highlightBorder,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: selected
              ? KaalSetuColors.gold
              : KaalSetuColors.midnight.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected
                ? KaalSetuColors.goldLight
                : (highlightBorder ??
                      KaalSetuColors.gold.withValues(alpha: 0.3)),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 13,
                color: selected
                    ? KaalSetuColors.midnight
                    : (highlightBorder ?? KaalSetuColors.goldLight),
              ),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: selected
                    ? KaalSetuColors.midnight
                    : KaalSetuColors.parchment,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LandmarkListCard extends StatelessWidget {
  final HeritagePlaceSummary place;
  final LandmarkState state;
  final VoidCallback onTap;

  const _LandmarkListCard({
    required this.place,
    required this.state,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDiscovered = state == LandmarkState.discovered;
    final isBrowsed = state == LandmarkState.browsed;
    final badgeColor = isDiscovered
        ? KaalSetuColors.discoveredEmerald
        : isBrowsed
        ? KaalSetuColors.sandstone
        : KaalSetuColors.gold;
    final badgeIcon = isDiscovered
        ? Icons.verified_rounded
        : isBrowsed
        ? Icons.visibility_rounded
        : Icons.lock_rounded;
    final badgeLabel = isDiscovered
        ? 'Discovered'
        : isBrowsed
        ? 'Browsed'
        : 'Locked';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        decoration: BoxDecoration(
          color: KaalSetuColors.midnightSurface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: badgeColor.withValues(alpha: 0.32),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(21),
              ),
              child: SizedBox(
                height: 132,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (place.imageUrl != null &&
                        place.imageUrl!.trim().isNotEmpty)
                      Image.network(
                        place.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => HeritageArtBanner(
                          category: place.category,
                          era: place.era,
                          height: 132,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(21),
                          ),
                        ),
                      )
                    else
                      HeritageArtBanner(
                        category: place.category,
                        era: place.era,
                        height: 132,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(21),
                        ),
                      ),
                    if (place.isCommunitySubmitted)
                      Positioned(
                        left: 10,
                        top: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.sandstoneDeep.withValues(
                              alpha: 0.9,
                            ),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: const Text(
                            'COMMUNITY',
                            style: TextStyle(
                              color: KaalSetuColors.parchment,
                              fontSize: 9.8,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                      ),
                    if (place.historicalImageUrl != null &&
                        place.historicalImageUrl!.trim().isNotEmpty)
                      Positioned(
                        right: 10,
                        top: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.midnight.withValues(
                              alpha: 0.86,
                            ),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: KaalSetuColors.gold.withValues(alpha: 0.6),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.history_rounded,
                                size: 12,
                                color: KaalSetuColors.goldLight,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Past Era',
                                style: TextStyle(
                                  color: KaalSetuColors.goldLight,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          place.title,
                          style: Theme.of(
                            context,
                          ).textTheme.headlineSmall?.copyWith(fontSize: 17.5),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: badgeColor.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              badgeIcon,
                              size: 12,
                              color: badgeColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              badgeLabel,
                              style: TextStyle(
                                color: badgeColor,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    place.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.place_outlined,
                        size: 14,
                        color: KaalSetuColors.gold,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          place.region,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: KaalSetuColors.parchmentWarm,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          '${formatDistanceMeters(place.discoveryRadiusMeters)} radius',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            color: KaalSetuColors.goldLight,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapRailButton extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final bool active;
  final bool loading;
  final VoidCallback onTap;

  const _MapRailButton({
    required this.tooltip,
    required this.icon,
    required this.active,
    this.loading = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: active
            ? KaalSetuColors.gold
            : KaalSetuColors.midnight.withValues(alpha: 0.92),
        shape: CircleBorder(
          side: BorderSide(
            color: active
                ? KaalSetuColors.goldLight
                : KaalSetuColors.gold.withValues(alpha: 0.45),
            width: 1.4,
          ),
        ),
        elevation: 4,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 46,
            height: 46,
            child: Center(
              child: loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: KaalSetuColors.goldLight,
                      ),
                    )
                  : Icon(
                      icon,
                      size: 21,
                      color: active
                          ? KaalSetuColors.midnight
                          : KaalSetuColors.goldLight,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
