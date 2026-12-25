import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'totp_service.dart';

/// Server-verified TOTP two-factor authentication endpoint.
///
/// Security:
/// - TOTP secrets are AES-256-GCM encrypted at rest (`scope=serverOnly`).
/// - Recovery codes are stored only as salted SHA-256 hashes.
/// - Repeated invalid attempts lock verification for 5 minutes.
/// - Replay of already-used TOTP codes is blocked via `lastUsedTimeStep`.
class TwoFactorEndpoint extends Endpoint {
  static const String _issuer = 'KaalSetu';
  static const int _maxFailedAttempts = 5;
  static const Duration _lockoutDuration = Duration(minutes: 5);

  /// Returns non-sensitive 2FA status for the signed-in user.
  Future<TwoFactorStatus> getStatus(Session session) async {
    final userId = _requireUserId(session);
    final record = await UserTwoFactor.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (record == null) {
      return TwoFactorStatus(
        isEnabled: false,
        remainingRecoveryCodes: 0,
        isLocked: false,
      );
    }

    final now = DateTime.now().toUtc();
    final isLocked =
        record.lockedUntil != null && record.lockedUntil!.isAfter(now);
    return TwoFactorStatus(
      isEnabled: record.isEnabled,
      enabledAt: record.enabledAt,
      remainingRecoveryCodes: record.recoveryCodeHashes?.length ?? 0,
      isLocked: isLocked,
      lockedUntil: isLocked ? record.lockedUntil : null,
    );
  }

  /// Starts TOTP enrollment and returns the one-time setup key & `otpauth://` URI.
  Future<TwoFactorEnrollment> beginEnrollment(Session session) async {
    final userId = _requireUserId(session);
    final masterKey = _requireMasterKey(session);
    final secret = TotpService.generateBase32Secret();
    final encrypted = await TotpService.encryptSecret(secret, masterKey);

    final existing = await UserTwoFactor.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (existing != null && existing.isEnabled) {
      throw HeritageAccessException(
        code: 'already_enabled',
        message:
            'Two-factor authentication is already enabled on this account.',
      );
    }

    if (existing == null) {
      await UserTwoFactor.db.insertRow(
        session,
        UserTwoFactor(
          userId: userId,
          pendingEncryptedSecret: encrypted,
          isEnabled: false,
          failedAttempts: 0,
        ),
      );
    } else {
      await UserTwoFactor.db.updateRow(
        session,
        existing.copyWith(
          pendingEncryptedSecret: encrypted,
          failedAttempts: 0,
          lockedUntil: null,
        ),
      );
    }

    final accountLabel =
        'Explorer-${userId.uuid.replaceAll('-', '').substring(0, 6).toUpperCase()}';
    return TwoFactorEnrollment(
      base32Secret: secret,
      otpauthUri: TotpService.buildOtpAuthUri(
        issuer: _issuer,
        accountLabel: accountLabel,
        base32Secret: secret,
      ),
      issuer: _issuer,
    );
  }

  /// Confirms pending enrollment with a valid 6-digit TOTP code and returns
  /// 8 one-time recovery codes (stored ONLY as salted SHA-256 hashes).
  Future<TwoFactorVerifyResult> confirmEnrollment(
    Session session,
    String code,
  ) async {
    final userId = _requireUserId(session);
    final masterKey = _requireMasterKey(session);
    final record = await UserTwoFactor.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (record == null || record.pendingEncryptedSecret == null) {
      throw HeritageAccessException(
        code: 'no_pending_enrollment',
        message: 'Start two-factor setup before verifying a code.',
      );
    }

    final now = DateTime.now().toUtc();
    _checkLockout(record, now);

    final pendingSecret = await TotpService.decryptSecret(
      record.pendingEncryptedSecret!,
      masterKey,
    );
    final matchedStep = TotpService.verifyTotpCode(
      base32Secret: pendingSecret,
      code: code,
      nowUtc: now,
    );
    if (matchedStep == null) {
      await _recordFailure(session, record, now);
      return TwoFactorVerifyResult(
        success: false,
        message:
            'Invalid 6-digit code. Check your authenticator app and retry.',
      );
    }

    final recoveryCodes = TotpService.generateRecoveryCodes();
    final hashedCodes = recoveryCodes
        .map(TotpService.hashRecoveryCode)
        .toList();

    await UserTwoFactor.db.updateRow(
      session,
      record.copyWith(
        encryptedSecret: record.pendingEncryptedSecret,
        pendingEncryptedSecret: null,
        recoveryCodeHashes: hashedCodes,
        isEnabled: true,
        enabledAt: now,
        failedAttempts: 0,
        lockedUntil: null,
        lastUsedTimeStep: matchedStep,
      ),
    );

    return TwoFactorVerifyResult(
      success: true,
      message:
          'Two-factor authentication enabled! Save these recovery codes safely — '
          'they will not be shown again.',
      recoveryCodes: recoveryCodes,
    );
  }

  /// Verifies a 6-digit TOTP code (anti-replay) or consumes a one-time recovery code.
  Future<TwoFactorVerifyResult> verifyCode(
    Session session,
    String code,
  ) async {
    final userId = _requireUserId(session);
    final masterKey = _requireMasterKey(session);
    final record = await UserTwoFactor.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (record == null || !record.isEnabled || record.encryptedSecret == null) {
      throw HeritageAccessException(
        code: 'not_enabled',
        message: 'Two-factor authentication is not enabled on this account.',
      );
    }

    final now = DateTime.now().toUtc();
    _checkLockout(record, now);

    final secret = await TotpService.decryptSecret(
      record.encryptedSecret!,
      masterKey,
    );
    final matchedStep = TotpService.verifyTotpCode(
      base32Secret: secret,
      code: code,
      nowUtc: now,
      lastUsedTimeStep: record.lastUsedTimeStep,
    );
    if (matchedStep != null) {
      await UserTwoFactor.db.updateRow(
        session,
        record.copyWith(
          failedAttempts: 0,
          lockedUntil: null,
          lastUsedTimeStep: matchedStep,
        ),
      );
      return TwoFactorVerifyResult(
        success: true,
        message: 'Two-factor code verified.',
      );
    }

    // Try consuming a one-time recovery code.
    final hashes = List<String>.from(record.recoveryCodeHashes ?? const []);
    final recoveryIndex = TotpService.matchRecoveryCodeHash(code, hashes);
    if (recoveryIndex >= 0) {
      hashes.removeAt(recoveryIndex);
      await UserTwoFactor.db.updateRow(
        session,
        record.copyWith(
          recoveryCodeHashes: hashes,
          failedAttempts: 0,
          lockedUntil: null,
        ),
      );
      return TwoFactorVerifyResult(
        success: true,
        message:
            'Recovery code accepted and consumed. '
            '${hashes.length} recovery codes remaining.',
      );
    }

    await _recordFailure(session, record, now);
    return TwoFactorVerifyResult(
      success: false,
      message: 'Invalid or already-used verification code.',
    );
  }

  /// Disables 2FA only after verifying a valid TOTP or recovery code.
  Future<TwoFactorVerifyResult> disable(
    Session session,
    String code,
  ) async {
    final verify = await verifyCode(session, code);
    if (!verify.success) {
      return verify;
    }

    final userId = _requireUserId(session);
    final record = await UserTwoFactor.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (record != null) {
      await UserTwoFactor.db.updateRow(
        session,
        record.copyWith(
          encryptedSecret: null,
          pendingEncryptedSecret: null,
          recoveryCodeHashes: null,
          isEnabled: false,
          enabledAt: null,
          failedAttempts: 0,
          lockedUntil: null,
          lastUsedTimeStep: null,
        ),
      );
    }

    return TwoFactorVerifyResult(
      success: true,
      message: 'Two-factor authentication has been disabled.',
    );
  }

  void _checkLockout(UserTwoFactor record, DateTime nowUtc) {
    if (record.lockedUntil != null && record.lockedUntil!.isAfter(nowUtc)) {
      throw HeritageAccessException(
        code: 'rate_limited',
        message:
            'Too many failed verification attempts. Please wait a few minutes '
            'before trying again.',
      );
    }
  }

  Future<void> _recordFailure(
    Session session,
    UserTwoFactor record,
    DateTime nowUtc,
  ) async {
    final nextAttempts = record.failedAttempts + 1;
    final lock = nextAttempts >= _maxFailedAttempts
        ? nowUtc.add(_lockoutDuration)
        : null;
    await UserTwoFactor.db.updateRow(
      session,
      record.copyWith(
        failedAttempts: lock != null ? 0 : nextAttempts,
        lockedUntil: lock,
      ),
    );
  }

  String _requireMasterKey(Session session) {
    final key =
        session.passwords['totpEncryptionKey'] ??
        session.passwords['jwtHmacSha512PrivateKey'];
    if (key == null || key.trim().isEmpty) {
      throw HeritageAccessException(
        code: 'config_error',
        message: 'Two-factor encryption key is not configured on this server.',
      );
    }
    return key;
  }

  UuidValue _requireUserId(Session session) {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw HeritageAccessException(
        code: 'unauthorized',
        message: 'Sign in to manage two-factor authentication.',
      );
    }
    return userId;
  }
}
