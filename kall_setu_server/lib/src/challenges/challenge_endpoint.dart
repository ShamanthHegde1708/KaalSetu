import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Endpoints for heritage quiz challenges with server-side answer validation.
///
/// Security guarantee: `correctAnswer` is marked `scope=serverOnly` AND all
/// client endpoints return `HeritageChallengePublic` DTOs that omit it.
class ChallengeEndpoint extends Endpoint {
  static const int _maxAnswerLength = 200;

  /// Returns active challenges for a discovered heritage landmark.
  Future<List<HeritageChallengePublic>> getChallengesForPlace(
    Session session,
    int placeId,
  ) async {
    final userId = _requireUserId(session);
    if (placeId <= 0) {
      throw HeritageAccessException(
        code: 'invalid_id',
        message: 'Heritage place ID must be a positive integer.',
      );
    }

    final place = await HeritagePlace.db.findFirstRow(
      session,
      where: (t) => t.id.equals(placeId) & t.isPublished.equals(true),
    );
    if (place == null) {
      throw HeritageAccessException(
        code: 'not_found',
        message: 'Heritage landmark not found.',
      );
    }

    final discovery = await UserDiscovery.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId) & t.heritagePlaceId.equals(placeId),
    );
    if (discovery == null) {
      throw HeritageAccessException(
        code: 'discovery_required',
        message:
            'Discover ${place.title} first to unlock its heritage challenge.',
      );
    }

    final challenges = await HeritageChallenge.db.find(
      session,
      where: (t) => t.heritagePlaceId.equals(placeId) & t.isActive.equals(true),
      orderBy: (t) => t.id,
      limit: 50,
    );
    if (challenges.isEmpty) return const [];

    final completions = await ChallengeCompletion.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      limit: 200,
    );
    final completionByChallengeId = {
      for (final c in completions) c.challengeId: c,
    };

    return challenges
        .map(
          (ch) => _toPublic(
            ch,
            placeTitle: place.title,
            completion: completionByChallengeId[ch.id],
          ),
        )
        .toList();
  }

  /// Returns all active challenges across landmarks the caller has discovered.
  Future<List<HeritageChallengePublic>> getMyAvailableChallenges(
    Session session,
  ) async {
    final userId = _requireUserId(session);

    final discoveries = await UserDiscovery.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      limit: 200,
    );
    if (discoveries.isEmpty) return const [];

    final discoveredIds = discoveries.map((d) => d.heritagePlaceId).toSet();

    final places = await HeritagePlace.db.find(
      session,
      where: (t) => t.id.inSet(discoveredIds) & t.isPublished.equals(true),
      limit: 200,
    );
    final placeTitleById = {
      for (final p in places)
        if (p.id != null) p.id!: p.title,
    };

    final challenges = await HeritageChallenge.db.find(
      session,
      where: (t) =>
          t.heritagePlaceId.inSet(discoveredIds) & t.isActive.equals(true),
      orderBy: (t) => t.id,
      limit: 200,
    );
    if (challenges.isEmpty) return const [];

    final completions = await ChallengeCompletion.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      limit: 200,
    );
    final completionByChallengeId = {
      for (final c in completions) c.challengeId: c,
    };

    final results = <HeritageChallengePublic>[];
    for (final ch in challenges) {
      final placeTitle = placeTitleById[ch.heritagePlaceId];
      if (placeTitle == null) continue;
      results.add(
        _toPublic(
          ch,
          placeTitle: placeTitle,
          completion: completionByChallengeId[ch.id],
        ),
      );
    }

    // Show incomplete challenges first for immediate playability.
    results.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      return a.id.compareTo(b.id);
    });
    return results;
  }

  /// Validates [answer] server-side and awards points once per challenge.
  ///
  /// Incorrect submissions never reveal the correct answer.
  Future<ChallengeSubmissionResult> submitChallengeAnswer(
    Session session,
    int challengeId,
    String answer,
  ) async {
    final userId = _requireUserId(session);

    if (challengeId <= 0) {
      throw HeritageAccessException(
        code: 'invalid_id',
        message: 'Challenge ID must be a positive integer.',
      );
    }

    final cleanAnswer = answer.trim();
    if (cleanAnswer.isEmpty || cleanAnswer.length > _maxAnswerLength) {
      throw HeritageAccessException(
        code: 'invalid_answer',
        message: 'Please select a valid answer option before submitting.',
      );
    }

    final challenge = await HeritageChallenge.db.findFirstRow(
      session,
      where: (t) => t.id.equals(challengeId) & t.isActive.equals(true),
    );
    if (challenge == null) {
      throw HeritageAccessException(
        code: 'not_found',
        message: 'Heritage challenge not found.',
      );
    }

    final discovery = await UserDiscovery.db.findFirstRow(
      session,
      where: (t) =>
          t.userId.equals(userId) &
          t.heritagePlaceId.equals(challenge.heritagePlaceId),
    );
    if (discovery == null) {
      throw HeritageAccessException(
        code: 'discovery_required',
        message:
            'Discover this landmark first before attempting its challenge.',
      );
    }

    final isValidOption = challenge.options.any(
      (opt) => opt.trim().toLowerCase() == cleanAnswer.toLowerCase(),
    );
    if (!isValidOption) {
      throw HeritageAccessException(
        code: 'invalid_answer',
        message: 'Submitted answer must match one of the provided options.',
      );
    }

    final expectedAnswer = challenge.correctAnswer?.trim().toLowerCase();
    if (expectedAnswer == null || expectedAnswer.isEmpty) {
      throw HeritageAccessException(
        code: 'challenge_misconfigured',
        message: 'This heritage challenge is temporarily unavailable.',
      );
    }

    final isCorrect = cleanAnswer.toLowerCase() == expectedAnswer;
    if (!isCorrect) {
      return ChallengeSubmissionResult(
        challengeId: challengeId,
        isCorrect: false,
        alreadyCompleted: false,
        awardedPoints: 0,
        feedback:
            'Not quite right — revisit the unlocked heritage story and try again!',
      );
    }

    // Wrap completion insert in a transaction guarded by unique (userId, challengeId).
    var alreadyCompleted = false;
    var grantedPoints = 0;

    try {
      await session.db.transaction((tx) async {
        final existing = await ChallengeCompletion.db.findFirstRow(
          session,
          where: (t) =>
              t.userId.equals(userId) & t.challengeId.equals(challengeId),
          transaction: tx,
        );
        if (existing != null) {
          alreadyCompleted = true;
          grantedPoints = 0;
          return;
        }

        await ChallengeCompletion.db.insertRow(
          session,
          ChallengeCompletion(
            userId: userId,
            challengeId: challengeId,
            completedAt: DateTime.now().toUtc(),
            awardedPoints: challenge.pointsReward,
          ),
          transaction: tx,
        );
        grantedPoints = challenge.pointsReward;
      });
    } on DatabaseException catch (_) {
      alreadyCompleted = true;
      grantedPoints = 0;
    }

    return ChallengeSubmissionResult(
      challengeId: challengeId,
      isCorrect: true,
      alreadyCompleted: alreadyCompleted,
      awardedPoints: grantedPoints,
      feedback: alreadyCompleted
          ? 'Correct! You already completed this challenge — no duplicate points awarded.'
          : 'Correct! You earned +$grantedPoints pts for your explorer record.',
    );
  }

  /// Returns completion history strictly belonging to the signed-in user.
  Future<List<ChallengeCompletion>> getMyChallengeCompletions(
    Session session,
  ) async {
    final userId = _requireUserId(session);
    return ChallengeCompletion.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.completedAt.desc(),
      limit: 200,
    );
  }

  UuidValue _requireUserId(Session session) {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw HeritageAccessException(
        code: 'unauthorized',
        message: 'Sign in to play heritage challenges and earn rewards.',
      );
    }
    return userId;
  }

  static HeritageChallengePublic _toPublic(
    HeritageChallenge challenge, {
    required String placeTitle,
    ChallengeCompletion? completion,
  }) {
    return HeritageChallengePublic(
      id: challenge.id!,
      heritagePlaceId: challenge.heritagePlaceId,
      placeTitle: placeTitle,
      title: challenge.title,
      description: challenge.description,
      question: challenge.question,
      options: challenge.options,
      pointsReward: challenge.pointsReward,
      isCompleted: completion != null,
      completedAt: completion?.completedAt,
      awardedPoints: completion?.awardedPoints,
    );
  }
}
