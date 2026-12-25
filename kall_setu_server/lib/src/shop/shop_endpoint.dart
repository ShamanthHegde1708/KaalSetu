import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Server-authoritative cosmetic shop and customizable avatar appearance.
///
/// Security: balances are computed strictly from persisted PostgreSQL records.
/// Demo discoveries (`discoveryMethod == 'dev_demo'`) never grant spendable
/// online shop points. Purchases lock the caller's `user_appearance` row inside
/// a transaction to prevent concurrent double-spend races.
class ShopEndpoint extends Endpoint {
  static const String _defaultAvatar = 'compass';
  static const String _defaultFrame = 'brass';
  static const String _defaultTitle = 'Heritage Explorer';
  static const String _defaultMarker = 'beacon';

  /// Returns all active cosmetics annotated with ownership and equip status.
  Future<List<ShopItemView>> getShopCatalog(Session session) async {
    final userId = _requireUserId(session);
    final appearance = await _getOrCreateAppearance(session, userId);

    final items = await CosmeticItem.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderByList: (t) => [t.type, t.costPoints],
      limit: 200,
    );

    final ownedRows = await UserCosmetic.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      limit: 200,
    );
    final ownedIds = ownedRows.map((e) => e.cosmeticItemId).toSet();

    return items.map((item) {
      final isOwned = item.costPoints == 0 || ownedIds.contains(item.id);
      return ShopItemView(
        item: item,
        isOwned: isOwned,
        isEquipped: _isEquipped(appearance, item),
      );
    }).toList();
  }

  /// Returns server-computed point balance and current avatar appearance.
  Future<WalletSummary> getWalletAndAppearance(Session session) async {
    final userId = _requireUserId(session);
    final appearance = await _getOrCreateAppearance(session, userId);
    final earned = await _computeEarnedOnlinePoints(session, userId);
    final spent = await _computeSpentPoints(session, userId);
    final available = earned > spent ? earned - spent : 0;

    return WalletSummary(
      totalEarnedPoints: earned,
      spentPoints: spent,
      availablePoints: available,
      appearance: appearance,
    );
  }

  /// Atomically purchases [cosmeticItemId] using verified earned points.
  ///
  /// Uses a transaction with `LockMode.forUpdate` on `user_appearance` plus
  /// a unique `(userId, cosmeticItemId)` index to stop duplicate or concurrent
  /// overspend attacks.
  Future<WalletSummary> purchaseItem(
    Session session,
    int cosmeticItemId,
  ) async {
    final userId = _requireUserId(session);
    if (cosmeticItemId <= 0) {
      throw HeritageAccessException(
        code: 'invalid_id',
        message: 'Cosmetic item ID must be a positive integer.',
      );
    }

    // Ensure caller row exists so we have a stable lock target.
    await _getOrCreateAppearance(session, userId);

    try {
      return await session.db.transaction((tx) async {
        // Serialize concurrent purchases per user.
        final appearance = await UserAppearance.db.findFirstRow(
          session,
          where: (t) => t.userId.equals(userId),
          lockMode: LockMode.forUpdate,
          transaction: tx,
        );
        if (appearance == null) {
          throw HeritageAccessException(
            code: 'not_found',
            message: 'Explorer profile not found.',
          );
        }

        final item = await CosmeticItem.db.findFirstRow(
          session,
          where: (t) => t.id.equals(cosmeticItemId) & t.isActive.equals(true),
          transaction: tx,
        );
        if (item == null || item.id == null) {
          throw HeritageAccessException(
            code: 'not_found',
            message: 'Cosmetic item is unavailable.',
          );
        }

        if (item.costPoints <= 0) {
          throw HeritageAccessException(
            code: 'already_owned',
            message: 'This starter item is already unlocked for you.',
          );
        }

        final existing = await UserCosmetic.db.findFirstRow(
          session,
          where: (t) =>
              t.userId.equals(userId) & t.cosmeticItemId.equals(item.id!),
          transaction: tx,
        );
        if (existing != null) {
          throw HeritageAccessException(
            code: 'already_owned',
            message: 'You already own ${item.name}.',
          );
        }

        final earned = await _computeEarnedOnlinePoints(
          session,
          userId,
          transaction: tx,
        );
        final spent = await _computeSpentPoints(
          session,
          userId,
          transaction: tx,
        );
        final available = earned - spent;

        if (available < item.costPoints) {
          throw HeritageAccessException(
            code: 'insufficient_points',
            message:
                'You need ${item.costPoints} pts (${available < 0 ? 0 : available} available). '
                'Discover real landmarks or complete quizzes to earn more!',
          );
        }

        await UserCosmetic.db.insertRow(
          session,
          UserCosmetic(
            userId: userId,
            cosmeticItemId: item.id!,
            pricePaid: item.costPoints,
            purchasedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );

        final updatedAppearance = _applyEquip(appearance, item);
        final savedAppearance = await UserAppearance.db.updateRow(
          session,
          updatedAppearance,
          transaction: tx,
        );

        final newSpent = spent + item.costPoints;
        return WalletSummary(
          totalEarnedPoints: earned,
          spentPoints: newSpent,
          availablePoints: earned > newSpent ? earned - newSpent : 0,
          appearance: savedAppearance,
        );
      });
    } on DatabaseException catch (_) {
      throw HeritageAccessException(
        code: 'already_owned',
        message: 'This cosmetic item was already purchased.',
      );
    }
  }

  /// Equips an owned (or free starter) cosmetic item on the caller's profile.
  Future<UserAppearance> equipItem(
    Session session,
    int cosmeticItemId,
  ) async {
    final userId = _requireUserId(session);
    if (cosmeticItemId <= 0) {
      throw HeritageAccessException(
        code: 'invalid_id',
        message: 'Cosmetic item ID must be a positive integer.',
      );
    }

    final item = await CosmeticItem.db.findFirstRow(
      session,
      where: (t) => t.id.equals(cosmeticItemId) & t.isActive.equals(true),
    );
    if (item == null || item.id == null) {
      throw HeritageAccessException(
        code: 'not_found',
        message: 'Cosmetic item not found.',
      );
    }

    if (item.costPoints > 0) {
      final owned = await UserCosmetic.db.findFirstRow(
        session,
        where: (t) =>
            t.userId.equals(userId) & t.cosmeticItemId.equals(item.id!),
      );
      if (owned == null) {
        throw HeritageAccessException(
          code: 'not_owned',
          message: 'Purchase ${item.name} before equipping it.',
        );
      }
    }

    final appearance = await _getOrCreateAppearance(session, userId);
    final updated = _applyEquip(appearance, item);
    return UserAppearance.db.updateRow(session, updated);
  }

  /// Updates the caller's public explorer display name (sanitized & bounded).
  Future<UserAppearance> updateDisplayName(
    Session session,
    String displayName,
  ) async {
    final userId = _requireUserId(session);
    final trimmed = displayName.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (trimmed.length < 3 || trimmed.length > 24) {
      throw HeritageAccessException(
        code: 'invalid_name',
        message: 'Display name must be between 3 and 24 characters.',
      );
    }
    if (!RegExp(r'^[a-zA-Z0-9 _.-]+$').hasMatch(trimmed)) {
      throw HeritageAccessException(
        code: 'invalid_name',
        message:
            'Display name may only contain letters, numbers, spaces, '
            'underscores, dots, or hyphens.',
      );
    }

    final appearance = await _getOrCreateAppearance(session, userId);
    return UserAppearance.db.updateRow(
      session,
      appearance.copyWith(
        displayName: trimmed,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<UserAppearance> _getOrCreateAppearance(
    Session session,
    UuidValue userId,
  ) async {
    final existing = await UserAppearance.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (existing != null) return existing;

    final suffix = userId.uuid
        .replaceAll('-', '')
        .substring(0, 6)
        .toUpperCase();
    try {
      return await UserAppearance.db.insertRow(
        session,
        UserAppearance(
          userId: userId,
          displayName: 'Explorer $suffix',
          avatarKey: _defaultAvatar,
          frameKey: _defaultFrame,
          titleKey: _defaultTitle,
          markerKey: _defaultMarker,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    } on DatabaseException catch (_) {
      final row = await UserAppearance.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId),
      );
      if (row != null) return row;
      rethrow;
    }
  }

  Future<int> _computeEarnedOnlinePoints(
    Session session,
    UuidValue userId, {
    Transaction? transaction,
  }) async {
    // Only real (non-demo) discoveries earn online spendable shop points.
    final discoveries = await UserDiscovery.db.find(
      session,
      where: (t) =>
          t.userId.equals(userId) & t.discoveryMethod.notEquals('dev_demo'),
      transaction: transaction,
    );
    final discoveryPts = discoveries.fold<int>(
      0,
      (sum, d) => sum + d.awardedPoints,
    );

    final realPlaceIds = discoveries.map((d) => d.heritagePlaceId).toSet();
    var artifactPts = 0;
    if (realPlaceIds.isNotEmpty) {
      final artifacts = await Artifact.db.find(
        session,
        where: (t) => t.isActive.equals(true),
        transaction: transaction,
      );
      final artifactById = {
        for (final a in artifacts)
          if (a.id != null) a.id!: a,
      };
      final owned = await UserCollection.db.find(
        session,
        where: (t) =>
            t.userId.equals(userId) & t.heritagePlaceId.inSet(realPlaceIds),
        transaction: transaction,
      );
      artifactPts = owned.fold<int>(
        0,
        (sum, entry) =>
            sum + (artifactById[entry.artifactId]?.pointsReward ?? 0),
      );
    }

    final completions = await ChallengeCompletion.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      transaction: transaction,
    );
    final challengePts = completions.fold<int>(
      0,
      (sum, c) => sum + c.awardedPoints,
    );

    return discoveryPts + artifactPts + challengePts;
  }

  Future<int> _computeSpentPoints(
    Session session,
    UuidValue userId, {
    Transaction? transaction,
  }) async {
    final rows = await UserCosmetic.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      transaction: transaction,
    );
    return rows.fold<int>(0, (sum, r) => sum + r.pricePaid);
  }

  static bool _isEquipped(UserAppearance appearance, CosmeticItem item) {
    switch (item.type) {
      case 'avatar':
        return appearance.avatarKey == item.visualKey;
      case 'frame':
        return appearance.frameKey == item.visualKey;
      case 'title':
        return appearance.titleKey == item.visualKey;
      case 'marker':
        return appearance.markerKey == item.visualKey;
      default:
        return false;
    }
  }

  static UserAppearance _applyEquip(
    UserAppearance appearance,
    CosmeticItem item,
  ) {
    final now = DateTime.now().toUtc();
    switch (item.type) {
      case 'avatar':
        return appearance.copyWith(avatarKey: item.visualKey, updatedAt: now);
      case 'frame':
        return appearance.copyWith(frameKey: item.visualKey, updatedAt: now);
      case 'title':
        return appearance.copyWith(titleKey: item.visualKey, updatedAt: now);
      case 'marker':
        return appearance.copyWith(markerKey: item.visualKey, updatedAt: now);
      default:
        return appearance;
    }
  }

  UuidValue _requireUserId(Session session) {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw HeritageAccessException(
        code: 'unauthorized',
        message:
            'Sign in to access the cosmetic shop and customize your avatar.',
      );
    }
    return userId;
  }
}
