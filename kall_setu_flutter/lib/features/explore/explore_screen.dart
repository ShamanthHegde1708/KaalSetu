// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';
import 'package:latlong2/latlong.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../core/utils/formatters.dart';
import '../../providers/auth_providers.dart';
import '../../providers/challenge_providers.dart';
import '../../providers/collection_providers.dart';
import '../../providers/discovery_providers.dart';
import '../../providers/heritage_providers.dart';
import '../../widgets/heritage_art_banner.dart';
import '../../widgets/landmark_pin.dart';
import '../../widgets/state_views.dart';
import '../auth/auth_sheet.dart';
import 'landmark_detail_sheet.dart';

/// Primary Explore India screen featuring an interactive GPS-optional map,
/// server-backed filtering, landmark preview sheets, and a list fallback.
class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  static const LatLng _indiaCenter = LatLng(22.2, 79.0);
  static const double _indiaZoom = 4.9;

  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  void _recenterIndia() {
    _mapController.move(_indiaCenter, _indiaZoom);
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
      _mapController.move(LatLng(place.latitude, place.longitude), 7.2);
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
    _searchController.clear();
    ref.read(heritageFilterProvider.notifier).clearAll();
  }

  @override
  Widget build(BuildContext context) {
    final viewMode = ref.watch(exploreViewModeProvider);
    final filter = ref.watch(heritageFilterProvider);
    final placesAsync = ref.watch(filteredHeritagePlacesProvider);
    final regions = ref.watch(heritageRegionsProvider);
    final categories = ref.watch(heritageCategoriesProvider);
    final selectedId = ref.watch(selectedPlaceIdProvider);
    final browsedIds = ref.watch(browsedLandmarksProvider);
    final discoveredIds = ref.watch(discoveredPlaceIdsProvider);
    final isSignedIn = ref.watch(isSignedInProvider);
    final progress = ref.watch(myProgressProvider).asData?.value;
    final discoveryPts = ref.watch(discoveryPointsTotalProvider);
    final int totalPoints = progress?.totalPoints ?? discoveryPts;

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
              error: (error, _) => ColoredBox(
                color: KaalSetuColors.midnight,
                child: KaalSetuErrorView(
                  message:
                      'Check that the KaalSetu Serverpod server is running '
                      'and try again.\n($error)',
                  onRetry: () {
                    ref.invalidate(allHeritagePlacesProvider);
                    ref.invalidate(filteredHeritagePlacesProvider);
                  },
                ),
              ),
              data: (places) {
                if (viewMode == ExploreViewMode.list) {
                  return _buildListView(
                    places,
                    filter,
                    browsedIds,
                    discoveredIds,
                  );
                }
                return _buildMapView(
                  places,
                  filter,
                  selectedId,
                  browsedIds,
                  discoveredIds,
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
                      totalPoints: totalPoints,
                      onAccountTap: _handleAccountAction,
                      onModeChanged: (mode) => ref
                          .read(exploreViewModeProvider.notifier)
                          .setMode(mode),
                      onSearchChanged: (value) => ref
                          .read(heritageFilterProvider.notifier)
                          .setQuery(value),
                      onClearSearch: () {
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
                    ),
                    if (regions.isNotEmpty || categories.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      _FilterStrip(
                        regions: regions,
                        categories: categories,
                        selectedRegion: filter.region,
                        selectedCategory: filter.category,
                        onRegionSelected: (region) => ref
                            .read(heritageFilterProvider.notifier)
                            .setRegion(
                              filter.region == region ? null : region,
                            ),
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

          // Bottom floating legend + quick actions (Map view only)
          if (viewMode == ExploreViewMode.map)
            placesAsync.maybeWhen(
              data: (places) => Positioned(
                left: 14,
                right: 14,
                bottom: 18,
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.midnight.withValues(
                              alpha: 0.9,
                            ),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: KaalSetuColors.gold.withValues(
                                alpha: 0.32,
                              ),
                            ),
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
                                  discoveredIds.isNotEmpty
                                      ? '${discoveredIds.length}/${places.length} discovered • $totalPoints pts'
                                      : '${places.length} sites • Browsing without GPS',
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
                        backgroundColor: KaalSetuColors.midnight,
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
    Set<int> discoveredIds,
  ) {
    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: _indiaCenter,
            initialZoom: _indiaZoom,
            minZoom: 3.8,
            maxZoom: 18,
            backgroundColor: const Color(0xFF132236),
            onTap: (_, _) =>
                ref.read(selectedPlaceIdProvider.notifier).select(null),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'dev.kaalsetu.app',
              // Warm midnight-tinted parchment styling via color matrix
              tileBuilder: (context, tileWidget, tile) {
                return ColorFiltered(
                  colorFilter: const ColorFilter.matrix([
                    0.82, 0.08, 0.0, 0, 8, // Red warmth
                    0.04, 0.78, 0.04, 0, 2, // Green muted
                    0.0, 0.04, 0.70, 0, 12, // Blue subtle midnight
                    0, 0, 0, 1, 0,
                  ]),
                  child: tileWidget,
                );
              },
              errorTileCallback: (_, _, _) {
                // Gracefully keep warm background; users can always switch to List.
              },
            ),
            MarkerLayer(
              markers: places.map((place) {
                final isSelected = selectedId == place.id;
                final state = _resolveState(
                  place.id,
                  discoveredIds,
                  browsedIds,
                );

                return Marker(
                  point: LatLng(place.latitude, place.longitude),
                  width: isSelected ? 140 : 54,
                  height: isSelected ? 82 : 52,
                  alignment: Alignment.center,
                  child: LandmarkPin(
                    title: place.title,
                    category: place.category,
                    state: state,
                    isSelected: isSelected,
                    onTap: () => _openLandmark(place, moveMap: true),
                  ),
                );
              }).toList(),
            ),
          ],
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
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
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
            child: IgnorePointer(
              ignoring: false,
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
                padding: const EdgeInsets.fromLTRB(16, 198, 16, 32),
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
  final int totalPoints;
  final VoidCallback onAccountTap;
  final ValueChanged<ExploreViewMode> onModeChanged;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final VoidCallback onRefresh;

  const _TopHudCard({
    required this.viewMode,
    required this.searchController,
    required this.hasActiveFilters,
    required this.isSignedIn,
    required this.totalPoints,
    required this.onAccountTap,
    required this.onModeChanged,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
      decoration: BoxDecoration(
        color: KaalSetuColors.midnight.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: KaalSetuColors.gold.withValues(alpha: 0.28),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.32),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.temple_hindu_rounded,
                color: KaalSetuColors.goldLight,
                size: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'KAALSETU',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: KaalSetuColors.goldLight,
                    fontSize: 18,
                    letterSpacing: 1.6,
                  ),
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
                      ? const Color(0xFF7BE0BF)
                      : KaalSetuColors.goldLight,
                  size: 20,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: 'Refresh landmarks',
                onPressed: onRefresh,
                icon: const Icon(
                  Icons.refresh_rounded,
                  color: KaalSetuColors.parchment,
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
  final List<String> regions;
  final List<String> categories;
  final String? selectedRegion;
  final String? selectedCategory;
  final ValueChanged<String> onRegionSelected;
  final ValueChanged<String> onCategorySelected;
  final VoidCallback? onClearAll;

  const _FilterStrip({
    required this.regions,
    required this.categories,
    required this.selectedRegion,
    required this.selectedCategory,
    required this.onRegionSelected,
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
          for (final region in regions) ...[
            _ChipPill(
              label: region,
              icon: Icons.place_outlined,
              selected: selectedRegion == region,
              onTap: () => onRegionSelected(region),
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
            HeritageArtBanner(
              category: place.category,
              era: place.era,
              height: 126,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(21),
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
