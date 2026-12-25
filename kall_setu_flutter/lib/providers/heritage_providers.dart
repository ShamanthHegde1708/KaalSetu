import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import 'client_provider.dart';

/// View mode for the Explore India screen.
enum ExploreViewMode { map, list }

/// Visual discovery status of a heritage landmark during exploration.
enum LandmarkState { locked, browsed, discovered }

/// Active filters for browsing heritage landmarks.
class HeritageFilter {
  final String? region;
  final String? category;
  final String query;

  const HeritageFilter({
    this.region,
    this.category,
    this.query = '',
  });

  bool get hasActiveFilters =>
      region != null || category != null || query.trim().isNotEmpty;

  HeritageFilter copyWith({
    String? region,
    bool clearRegion = false,
    String? category,
    bool clearCategory = false,
    String? query,
  }) {
    return HeritageFilter(
      region: clearRegion ? null : (region ?? this.region),
      category: clearCategory ? null : (category ?? this.category),
      query: query ?? this.query,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is HeritageFilter &&
            other.region == region &&
            other.category == category &&
            other.query == query;
  }

  @override
  int get hashCode => Object.hash(region, category, query);
}

/// Manages active Explore filters using Riverpod Notifier.
class HeritageFilterNotifier extends Notifier<HeritageFilter> {
  @override
  HeritageFilter build() => const HeritageFilter();

  void setRegion(String? region) {
    state = region == null
        ? state.copyWith(clearRegion: true)
        : state.copyWith(region: region);
  }

  void setCategory(String? category) {
    state = category == null
        ? state.copyWith(clearCategory: true)
        : state.copyWith(category: category);
  }

  void setQuery(String query) {
    state = state.copyWith(query: query);
  }

  void clearAll() {
    state = const HeritageFilter();
  }
}

final heritageFilterProvider =
    NotifierProvider<HeritageFilterNotifier, HeritageFilter>(
      HeritageFilterNotifier.new,
    );

/// Tracks Map vs. List view fallback.
class ExploreViewModeNotifier extends Notifier<ExploreViewMode> {
  @override
  ExploreViewMode build() => ExploreViewMode.map;

  void setMode(ExploreViewMode mode) => state = mode;
}

final exploreViewModeProvider =
    NotifierProvider<ExploreViewModeNotifier, ExploreViewMode>(
      ExploreViewModeNotifier.new,
    );

/// Tracks IDs of landmarks the user opened while browsing (never counts as
/// a physical GPS discovery).
class BrowsedLandmarksNotifier extends Notifier<Set<int>> {
  @override
  Set<int> build() => <int>{};

  void markBrowsed(int placeId) {
    if (!state.contains(placeId)) {
      state = {...state, placeId};
    }
  }
}

final browsedLandmarksProvider =
    NotifierProvider<BrowsedLandmarksNotifier, Set<int>>(
      BrowsedLandmarksNotifier.new,
    );

/// Tracks the currently selected landmark ID on the map.
class SelectedPlaceIdNotifier extends Notifier<int?> {
  @override
  int? build() => null;

  void select(int? placeId) => state = placeId;
}

final selectedPlaceIdProvider = NotifierProvider<SelectedPlaceIdNotifier, int?>(
  SelectedPlaceIdNotifier.new,
);

/// Fetches all published landmarks (unfiltered) to populate region & category chips.
final allHeritagePlacesProvider = FutureProvider<List<HeritagePlaceSummary>>((
  ref,
) async {
  final client = ref.watch(serverpodClientProvider);
  return client.heritage.getPublishedPlaces();
});

/// Fetches published landmarks matching the active server-side filter.
final filteredHeritagePlacesProvider =
    FutureProvider<List<HeritagePlaceSummary>>((ref) async {
      final client = ref.watch(serverpodClientProvider);
      final filter = ref.watch(heritageFilterProvider);
      final trimmedQuery = filter.query.trim();

      return client.heritage.getPublishedPlaces(
        region: filter.region,
        category: filter.category,
        query: trimmedQuery.isEmpty ? null : trimmedQuery,
      );
    });

/// Derives sorted unique regions from published landmarks.
final heritageRegionsProvider = Provider<List<String>>((ref) {
  final allPlaces = ref.watch(allHeritagePlacesProvider).asData?.value ?? [];
  final regions = allPlaces.map((p) => p.region).toSet().toList()..sort();
  return regions;
});

/// Derives sorted unique categories from published landmarks.
final heritageCategoriesProvider = Provider<List<String>>((ref) {
  final allPlaces = ref.watch(allHeritagePlacesProvider).asData?.value ?? [];
  final categories = allPlaces.map((p) => p.category).toSet().toList()..sort();
  return categories;
});

/// Returns the current display state for a landmark.
///
/// In Phase 1, landmarks are either `locked` or `browsed`. Verified GPS
/// `discovered` state arrives in Phase 2 from Serverpod.
LandmarkState landmarkStateFor(WidgetRef ref, int placeId) {
  final browsed = ref.watch(browsedLandmarksProvider);
  return browsed.contains(placeId)
      ? LandmarkState.browsed
      : LandmarkState.locked;
}
