import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import 'auth_providers.dart';
import 'client_provider.dart';

/// Fetches all active challenges across landmarks the signed-in user discovered.
final myAvailableChallengesProvider =
    FutureProvider<List<HeritageChallengePublic>>((ref) async {
      final isSignedIn = ref.watch(isSignedInProvider);
      if (!isSignedIn) return const <HeritageChallengePublic>[];

      final client = ref.watch(serverpodClientProvider);
      return client.challenge.getMyAvailableChallenges();
    });

/// Fetches active challenges for a single discovered landmark.
final challengesForPlaceProvider =
    FutureProvider.family<List<HeritageChallengePublic>, int>((
      ref,
      placeId,
    ) async {
      final isSignedIn = ref.watch(isSignedInProvider);
      if (!isSignedIn) return const <HeritageChallengePublic>[];

      final client = ref.watch(serverpodClientProvider);
      return client.challenge.getChallengesForPlace(placeId);
    });

/// Fetches completion history belonging strictly to the signed-in user.
final myChallengeCompletionsProvider =
    FutureProvider<List<ChallengeCompletion>>((ref) async {
      final isSignedIn = ref.watch(isSignedInProvider);
      if (!isSignedIn) return const <ChallengeCompletion>[];

      final client = ref.watch(serverpodClientProvider);
      return client.challenge.getMyChallengeCompletions();
    });
