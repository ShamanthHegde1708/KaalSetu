import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import 'auth_providers.dart';
import 'client_provider.dart';

/// Filter options for the Artifact Gallery screen.
enum ArtifactGalleryFilter {
  all,
  collected,
  locked,
  legendary,
  epic,
  rare,
  common,
}

class ArtifactGalleryFilterNotifier extends Notifier<ArtifactGalleryFilter> {
  @override
  ArtifactGalleryFilter build() => ArtifactGalleryFilter.all;

  void setFilter(ArtifactGalleryFilter filter) => state = filter;
}

final artifactGalleryFilterProvider =
    NotifierProvider<ArtifactGalleryFilterNotifier, ArtifactGalleryFilter>(
      ArtifactGalleryFilterNotifier.new,
    );

/// Fetches all active artifacts annotated with the caller's ownership state.
final myCollectionProvider = FutureProvider<List<CollectionItem>>((ref) async {
  final isSignedIn = ref.watch(isSignedInProvider);
  if (!isSignedIn) return const <CollectionItem>[];

  final client = ref.watch(serverpodClientProvider);
  return client.collection.getMyCollection();
});

/// Fetches authoritative server-computed explorer progress for the caller.
final myProgressProvider = FutureProvider<ExplorerProgress?>((ref) async {
  final isSignedIn = ref.watch(isSignedInProvider);
  if (!isSignedIn) return null;

  final client = ref.watch(serverpodClientProvider);
  return client.collection.getMyProgress();
});

/// Applies the selected gallery filter chip client-side over server data.
final filteredCollectionProvider = Provider<List<CollectionItem>>((ref) {
  final items = ref.watch(myCollectionProvider).asData?.value ?? const [];
  final filter = ref.watch(artifactGalleryFilterProvider);

  switch (filter) {
    case ArtifactGalleryFilter.all:
      return items;
    case ArtifactGalleryFilter.collected:
      return items.where((i) => i.isCollected).toList();
    case ArtifactGalleryFilter.locked:
      return items.where((i) => !i.isCollected).toList();
    case ArtifactGalleryFilter.legendary:
      return items
          .where((i) => i.artifact.rarity.toLowerCase() == 'legendary')
          .toList();
    case ArtifactGalleryFilter.epic:
      return items
          .where((i) => i.artifact.rarity.toLowerCase() == 'epic')
          .toList();
    case ArtifactGalleryFilter.rare:
      return items
          .where((i) => i.artifact.rarity.toLowerCase() == 'rare')
          .toList();
    case ArtifactGalleryFilter.common:
      return items
          .where((i) => i.artifact.rarity.toLowerCase() == 'common')
          .toList();
  }
});
