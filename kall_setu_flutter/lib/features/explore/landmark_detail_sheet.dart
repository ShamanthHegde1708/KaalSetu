// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../core/theme/kaal_setu_transitions.dart';
import '../../core/utils/formatters.dart';
import '../../providers/auth_providers.dart';
import '../../providers/challenge_providers.dart';
import '../../providers/client_provider.dart';
import '../../providers/collection_providers.dart';
import '../../providers/discovery_providers.dart';
import '../../providers/heritage_providers.dart';
import '../../widgets/heritage_photo_viewer.dart';
import '../auth/auth_sheet.dart';
import '../collection/artifact_reveal_dialog.dart';
import '../story/story_reader_screen.dart';

/// Opens the styled bottom sheet previewing a heritage landmark with GPS
/// discovery, dev-only demo simulation, and unlocked story access.
Future<void> showLandmarkDetailSheet({
  required BuildContext context,
  required HeritagePlaceSummary place,
  required LandmarkState state,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) =>
        LandmarkDetailSheet(place: place, initialState: state),
  );
}

/// Editorial bottom sheet displaying landmark summary, discovery radius,
/// live unlock controls, verified source citation, and story status.
class LandmarkDetailSheet extends ConsumerStatefulWidget {
  final HeritagePlaceSummary place;
  final LandmarkState initialState;

  const LandmarkDetailSheet({
    super.key,
    required this.place,
    required this.initialState,
  });

  @override
  ConsumerState<LandmarkDetailSheet> createState() =>
      _LandmarkDetailSheetState();
}

class _LandmarkDetailSheetState extends ConsumerState<LandmarkDetailSheet> {
  bool _isWorking = false;
  String? _statusMessage;
  bool _statusIsError = false;

  void _setFeedback(String message, {bool isError = false}) {
    if (!mounted) return;
    setState(() {
      _statusMessage = message;
      _statusIsError = isError;
    });
  }

  Future<bool> _ensureSignedIn() async {
    final isSignedIn = ref.read(isSignedInProvider);
    if (isSignedIn) return true;
    final authenticated = await showKaalSetuAuthSheet(
      context,
      reason:
          'Sign in to verify your visit to ${widget.place.title}, unlock its '
          'historical story, and earn discovery points.',
    );
    if (authenticated) {
      ref.invalidate(myDiscoveriesProvider);
      ref.invalidate(myCollectionProvider);
      ref.invalidate(myProgressProvider);
      ref.invalidate(myAvailableChallengesProvider);
      ref.invalidate(myChallengeCompletionsProvider);
    }
    return authenticated;
  }

  Future<bool> _confirmLocationRationale() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: KaalSetuColors.midnightSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: KaalSetuColors.gold.withValues(alpha: 0.35)),
        ),
        title: const Row(
          children: [
            Icon(Icons.my_location_rounded, color: KaalSetuColors.goldLight),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Verify Your Location',
                style: TextStyle(color: KaalSetuColors.parchment, fontSize: 18),
              ),
            ),
          ],
        ),
        content: Text(
          'KaalSetu needs one-time access to your device location to confirm '
          'you are within ${formatDistanceMeters(widget.place.discoveryRadiusMeters)} '
          'of ${widget.place.title} and unlock its historical story.\n\n'
          'Your coordinates are only sent to Serverpod during this check and '
          'are not continuously tracked or shared publicly.',
          style: const TextStyle(
            color: KaalSetuColors.inkLightMuted,
            fontSize: 13.5,
            height: 1.48,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(
              'Keep Browsing',
              style: TextStyle(color: KaalSetuColors.inkLightMuted),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Allow & Check'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  Future<void> _unlockWithGps() async {
    if (_isWorking) return;
    if (!await _ensureSignedIn()) return;
    if (!mounted) return;
    if (!await _confirmLocationRationale()) return;

    setState(() {
      _isWorking = true;
      _statusMessage = 'Reading your GPS position…';
      _statusIsError = false;
    });

    try {
      final location = await readCurrentDeviceLocation();
      if (!location.hasCoordinates) {
        _setFeedback(
          location.errorMessage ?? 'Could not read your device location.',
          isError: true,
        );
        return;
      }

      ref.read(userLocationProvider.notifier).update(location);

      final client = ref.read(serverpodClientProvider);
      final result = await client.discovery.discoverPlace(
        widget.place.id,
        location.latitude!,
        location.longitude!,
        accuracyMeters: location.accuracyMeters,
        useDemoSimulation: false,
      );

      ref.invalidate(myDiscoveriesProvider);
      ref.invalidate(myCollectionProvider);
      ref.invalidate(myProgressProvider);
      ref.invalidate(myAvailableChallengesProvider);
      ref.invalidate(myChallengeCompletionsProvider);
      if (!mounted) return;

      final navigator = Navigator.of(context);
      final rootContext = navigator.context;
      navigator.pop();
      if (result.earnedArtifact != null && rootContext.mounted) {
        await showArtifactRevealDialog(
          context: rootContext,
          artifact: result.earnedArtifact!,
          placeTitle: widget.place.title,
        );
      }
      if (!rootContext.mounted) return;
      await navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => StoryReaderScreen(
            story: result.story,
            awardedPoints:
                result.discovery.awardedPoints +
                (result.earnedArtifact?.pointsReward ?? 0),
            discoveryMethod: result.discovery.discoveryMethod,
            justUnlocked: !result.alreadyDiscovered,
            alreadyDiscovered: result.alreadyDiscovered,
          ),
        ),
      );
    } on HeritageAccessException catch (e) {
      _setFeedback(e.message, isError: true);
    } catch (e) {
      _setFeedback(
        'Could not reach the KaalSetu server to verify discovery. '
        'Please check your connection and try again.',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() => _isWorking = false);
      }
    }
  }

  Future<void> _unlockWithDevDemo() async {
    if (_isWorking) return;
    if (!await _ensureSignedIn()) return;

    setState(() {
      _isWorking = true;
      _statusMessage = 'Simulating arrival (DEV ONLY)…';
      _statusIsError = false;
    });

    try {
      final client = ref.read(serverpodClientProvider);
      final result = await client.discovery.discoverPlace(
        widget.place.id,
        widget.place.latitude,
        widget.place.longitude,
        useDemoSimulation: true,
      );

      ref.invalidate(myDiscoveriesProvider);
      ref.invalidate(myCollectionProvider);
      ref.invalidate(myProgressProvider);
      ref.invalidate(myAvailableChallengesProvider);
      ref.invalidate(myChallengeCompletionsProvider);
      if (!mounted) return;

      final navigator = Navigator.of(context);
      final rootContext = navigator.context;
      navigator.pop();
      if (result.earnedArtifact != null && rootContext.mounted) {
        await showArtifactRevealDialog(
          context: rootContext,
          artifact: result.earnedArtifact!,
          placeTitle: widget.place.title,
        );
      }
      if (!rootContext.mounted) return;
      await navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => StoryReaderScreen(
            story: result.story,
            awardedPoints:
                result.discovery.awardedPoints +
                (result.earnedArtifact?.pointsReward ?? 0),
            discoveryMethod: result.discovery.discoveryMethod,
            justUnlocked: !result.alreadyDiscovered,
            alreadyDiscovered: result.alreadyDiscovered,
          ),
        ),
      );
    } on HeritageAccessException catch (e) {
      _setFeedback(e.message, isError: true);
    } catch (_) {
      _setFeedback(
        'Dev simulation failed. Verify Serverpod is running in development mode.',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() => _isWorking = false);
      }
    }
  }

  Future<void> _readUnlockedStory() async {
    if (_isWorking) return;
    if (!await _ensureSignedIn()) return;

    setState(() {
      _isWorking = true;
      _statusMessage = 'Opening unlocked chronicle…';
      _statusIsError = false;
    });

    try {
      final client = ref.read(serverpodClientProvider);
      final story = await client.heritage.getPlaceStory(widget.place.id);
      if (!mounted) return;

      final navigator = Navigator.of(context);
      navigator.pop();
      await navigator.push(
        kaalSetuRoute<void>(
          StoryReaderScreen(
            story: story,
            justUnlocked: false,
          ),
        ),
      );
    } on HeritageAccessException catch (e) {
      _setFeedback(e.message, isError: true);
    } catch (_) {
      _setFeedback(
        'Unable to load the unlocked story right now. Please try again.',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() => _isWorking = false);
      }
    }
  }

  String _stateLabel(LandmarkState state) {
    switch (state) {
      case LandmarkState.discovered:
        return 'Discovered • Story Unlocked';
      case LandmarkState.browsed:
        return 'Browsed • Story Locked';
      case LandmarkState.locked:
        return 'Story Locked';
    }
  }

  Color _stateColor(LandmarkState state) {
    switch (state) {
      case LandmarkState.discovered:
        return KaalSetuColors.discoveredEmerald;
      case LandmarkState.browsed:
        return KaalSetuColors.sandstone;
      case LandmarkState.locked:
        return KaalSetuColors.gold;
    }
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;
    final discoveredIds = ref.watch(discoveredPlaceIdsProvider);
    final demoAvailable =
        ref.watch(demoModeAvailableProvider).asData?.value ?? false;
    final userLoc = ref.watch(userLocationProvider);

    final isDiscovered = discoveredIds.contains(place.id);
    final currentState = isDiscovered
        ? LandmarkState.discovered
        : widget.initialState;
    final accent = _stateColor(currentState);

    final computedDistance =
        place.distanceMeters ??
        (userLoc != null && userLoc.hasCoordinates
            ? distanceBetweenMeters(
                startLat: userLoc.latitude!,
                startLng: userLoc.longitude!,
                endLat: place.latitude,
                endLng: place.longitude,
              )
            : null);

    return DraggableScrollableSheet(
      initialChildSize: 0.76,
      minChildSize: 0.5,
      maxChildSize: 0.94,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: KaalSetuColors.midnight,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(
              color: KaalSetuColors.gold.withValues(alpha: 0.3),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 28,
                offset: const Offset(0, -6),
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: KaalSetuColors.gold.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
                  children: [
                    HeritagePhotoViewer(
                      category: place.category,
                      era: place.era,
                      modernImageUrl: place.imageUrl,
                      historicalImageUrl: place.historicalImageUrl,
                      historicalImageCaption: place.historicalImageCaption,
                      historicalImageSource: place.historicalImageSource,
                      height: 196,
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _MetaPill(
                          icon: isDiscovered
                              ? Icons.verified_rounded
                              : Icons.lock_outline_rounded,
                          label: _stateLabel(currentState),
                          color: accent,
                        ),
                        _MetaPill(
                          icon: Icons.place_outlined,
                          label: place.region,
                          color: KaalSetuColors.parchmentWarm,
                        ),
                        _MetaPill(
                          icon: Icons.radar_rounded,
                          label:
                              '${formatDistanceMeters(place.discoveryRadiusMeters)} radius',
                          color: KaalSetuColors.goldLight,
                        ),
                        if (place.isCommunitySubmitted)
                          const _MetaPill(
                            icon: Icons.group_rounded,
                            label: 'Community Site',
                            color: KaalSetuColors.terracotta,
                          ),
                        if (computedDistance != null)
                          _MetaPill(
                            icon: Icons.near_me_rounded,
                            label:
                                '${formatDistanceMeters(computedDistance)} away',
                            color: const Color(0xFF7BE0BF),
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      place.title,
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium?.copyWith(fontSize: 24),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      place.description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: KaalSetuColors.parchment.withValues(alpha: 0.9),
                        fontSize: 14.5,
                        height: 1.58,
                      ),
                    ),
                    const SizedBox(height: 18),
                    // Story Unlock / Read Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: KaalSetuColors.midnightSurface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: accent.withValues(alpha: 0.45),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  isDiscovered
                                      ? Icons.auto_stories_rounded
                                      : Icons.lock_rounded,
                                  color: accent,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      isDiscovered
                                          ? 'Story Unlocked'
                                          : 'Hidden Historical Story',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      isDiscovered
                                          ? 'Available anytime in your explorer log.'
                                          : 'Browsing does not unlock the story.',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: accent.withValues(alpha: 0.92),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            isDiscovered
                                ? 'You have already verified your visit to ${place.title}. '
                                      'Open its full historical chronicle and citations below.'
                                : 'Travel within ${formatDistanceMeters(place.discoveryRadiusMeters)} '
                                      'of this monument to verify your arrival on Serverpod '
                                      'and unlock its story (+100 pts).',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          if (_statusMessage != null) ...[
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(11),
                              decoration: BoxDecoration(
                                color: _statusIsError
                                    ? KaalSetuColors.errorCrimson.withValues(
                                        alpha: 0.18,
                                      )
                                    : KaalSetuColors.gold.withValues(
                                        alpha: 0.12,
                                      ),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: _statusIsError
                                      ? KaalSetuColors.errorCrimson.withValues(
                                          alpha: 0.6,
                                        )
                                      : KaalSetuColors.gold.withValues(
                                          alpha: 0.35,
                                        ),
                                ),
                              ),
                              child: Text(
                                _statusMessage!,
                                style: TextStyle(
                                  fontSize: 12.3,
                                  color: _statusIsError
                                      ? const Color(0xFFFFB5B0)
                                      : KaalSetuColors.goldLight,
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: isDiscovered
                                ? ElevatedButton.icon(
                                    onPressed: _isWorking
                                        ? null
                                        : _readUnlockedStory,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          KaalSetuColors.discoveredEmerald,
                                      foregroundColor: KaalSetuColors.parchment,
                                    ),
                                    icon: _isWorking
                                        ? const SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: KaalSetuColors.parchment,
                                            ),
                                          )
                                        : const Icon(
                                            Icons.auto_stories_rounded,
                                          ),
                                    label: const Text('Read Unlocked Story'),
                                  )
                                : ElevatedButton.icon(
                                    onPressed: _isWorking
                                        ? null
                                        : _unlockWithGps,
                                    icon: _isWorking
                                        ? const SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: KaalSetuColors.midnight,
                                            ),
                                          )
                                        : const Icon(Icons.my_location_rounded),
                                    label: const Text(
                                      'Verify Location & Unlock',
                                    ),
                                  ),
                          ),
                          if (!isDiscovered && demoAvailable) ...[
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: _isWorking
                                    ? null
                                    : _unlockWithDevDemo,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: KaalSetuColors.goldLight,
                                  side: BorderSide(
                                    color: KaalSetuColors.sandstone.withValues(
                                      alpha: 0.75,
                                    ),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.science_outlined,
                                  size: 18,
                                ),
                                label: const Text(
                                  'DEV DEMO: Simulate Arrival',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12.8,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Development-only helper — disabled automatically '
                              'in staging and production servers.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 10.8,
                                color: KaalSetuColors.inkLightMuted.withValues(
                                  alpha: 0.75,
                                ),
                              ),
                            ),
                          ],
                          if (!isDiscovered) ...[
                            const SizedBox(height: 8),
                            Text(
                              'MVP note: GPS checks validate submitted coordinates '
                              'server-side but are not spoof-proof.',
                              style: TextStyle(
                                fontSize: 10.6,
                                color: KaalSetuColors.inkLightMuted.withValues(
                                  alpha: 0.65,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Verified source card
                    InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () async {
                        final opened = await openVerifiedSourceUrl(
                          place.sourceUrl,
                        );
                        if (!opened && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Could not open external source.'),
                            ),
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: KaalSetuColors.parchment.withValues(
                            alpha: 0.06,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: KaalSetuColors.parchment.withValues(
                              alpha: 0.16,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.menu_book_rounded,
                              color: KaalSetuColors.gold,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'VERIFIED SOURCE',
                                    style: TextStyle(
                                      color: KaalSetuColors.gold,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    place.sourceTitle,
                                    style: const TextStyle(
                                      color: KaalSetuColors.parchment,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.open_in_new_rounded,
                              color: KaalSetuColors.goldLight,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Coordinates: ${place.latitude.toStringAsFixed(4)}° N, '
                      '${place.longitude.toStringAsFixed(4)}° E',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: KaalSetuColors.inkLightMuted.withValues(
                          alpha: 0.72,
                        ),
                      ),
                    ),
                    if (place.submittedByMe) ...[
                      const SizedBox(height: 12),
                      TextButton.icon(
                        onPressed: _isWorking
                            ? null
                            : () async {
                                setState(() => _isWorking = true);
                                try {
                                  final client = ref.read(
                                    serverpodClientProvider,
                                  );
                                  await client.heritage.deleteMySubmittedPlace(
                                    place.id,
                                  );
                                  ref.invalidate(allHeritagePlacesProvider);
                                  ref.invalidate(
                                    filteredHeritagePlacesProvider,
                                  );
                                  if (context.mounted) {
                                    Navigator.of(context).pop();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Removed ${place.title} from the map.',
                                        ),
                                      ),
                                    );
                                  }
                                } on HeritageAccessException catch (e) {
                                  _setFeedback(e.message, isError: true);
                                } catch (_) {
                                  _setFeedback(
                                    'Could not remove this location right now.',
                                    isError: true,
                                  );
                                } finally {
                                  if (mounted) {
                                    setState(() => _isWorking = false);
                                  }
                                }
                              },
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFFFF9A94),
                        ),
                        icon: const Icon(Icons.delete_outline_rounded),
                        label: const Text('Remove My Location'),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MetaPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MetaPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
