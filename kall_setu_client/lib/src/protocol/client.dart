/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:kall_setu_client/src/protocol/challenges/challenge_completion.dart'
    as _i30schaw;
import 'package:kall_setu_client/src/protocol/challenges/challenge_submission_result.dart'
    as _ixk71swv;
import 'package:kall_setu_client/src/protocol/challenges/heritage_challenge_public.dart'
    as _i683zdph;
import 'package:kall_setu_client/src/protocol/collection/collection_item.dart'
    as _ionohu2i;
import 'package:kall_setu_client/src/protocol/collection/explorer_progress.dart'
    as _izsf9ysi;
import 'package:kall_setu_client/src/protocol/discovery/discovery_result.dart'
    as _iynxmmmt;
import 'package:kall_setu_client/src/protocol/discovery/discovery_status.dart'
    as _i75uhgfw;
import 'package:kall_setu_client/src/protocol/discovery/user_discovery.dart'
    as _imggteap;
import 'package:kall_setu_client/src/protocol/greetings/greeting.dart'
    as _i3ibk1yn;
import 'package:kall_setu_client/src/protocol/heritage/heritage_place_summary.dart'
    as _ic7rxfkt;
import 'package:kall_setu_client/src/protocol/heritage/heritage_story.dart'
    as _irosbb2h;
import 'package:kall_setu_client/src/protocol/leaderboard/leaderboard_entry.dart'
    as _ihea3bdm;
import 'package:kall_setu_client/src/protocol/security/two_factor_enrollment.dart'
    as _i955yo95;
import 'package:kall_setu_client/src/protocol/security/two_factor_status.dart'
    as _ikkyp8f6;
import 'package:kall_setu_client/src/protocol/security/two_factor_verify_result.dart'
    as _iqby2ljd;
import 'package:kall_setu_client/src/protocol/shop/shop_item_view.dart'
    as _id815f6y;
import 'package:kall_setu_client/src/protocol/shop/user_appearance.dart'
    as _ispvq1ra;
import 'package:kall_setu_client/src/protocol/shop/wallet_summary.dart'
    as _i9k29as9;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Endpoints for heritage quiz challenges with server-side answer validation.
///
/// Security guarantee: `correctAnswer` is marked `scope=serverOnly` AND all
/// client endpoints return `HeritageChallengePublic` DTOs that omit it.
/// {@category Endpoint}
class EndpointChallenge extends _isc.EndpointRef {
  EndpointChallenge(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'challenge';

  /// Returns active challenges for a discovered heritage landmark.
  _ida.Future<List<_i683zdph.HeritageChallengePublic>> getChallengesForPlace(
    int placeId,
  ) => caller.callServerEndpoint<List<_i683zdph.HeritageChallengePublic>>(
    'challenge',
    'getChallengesForPlace',
    {'placeId': placeId},
  );

  /// Returns all active challenges across landmarks the caller has discovered.
  _ida.Future<List<_i683zdph.HeritageChallengePublic>>
  getMyAvailableChallenges() =>
      caller.callServerEndpoint<List<_i683zdph.HeritageChallengePublic>>(
        'challenge',
        'getMyAvailableChallenges',
        {},
      );

  /// Validates [answer] server-side and awards points once per challenge.
  ///
  /// Incorrect submissions never reveal the correct answer.
  _ida.Future<_ixk71swv.ChallengeSubmissionResult> submitChallengeAnswer(
    int challengeId,
    String answer,
  ) => caller.callServerEndpoint<_ixk71swv.ChallengeSubmissionResult>(
    'challenge',
    'submitChallengeAnswer',
    {
      'challengeId': challengeId,
      'answer': answer,
    },
  );

  /// Returns completion history strictly belonging to the signed-in user.
  _ida.Future<List<_i30schaw.ChallengeCompletion>>
  getMyChallengeCompletions() =>
      caller.callServerEndpoint<List<_i30schaw.ChallengeCompletion>>(
        'challenge',
        'getMyChallengeCompletions',
        {},
      );
}

/// Endpoints for viewing personal cultural artifacts and exploration progress.
/// {@category Endpoint}
class EndpointCollection extends _isc.EndpointRef {
  EndpointCollection(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'collection';

  /// Returns all active artifacts annotated with the caller's collection status.
  _ida.Future<List<_ionohu2i.CollectionItem>> getMyCollection() =>
      caller.callServerEndpoint<List<_ionohu2i.CollectionItem>>(
        'collection',
        'getMyCollection',
        {},
      );

  /// Computes authoritative progress totals from PostgreSQL for the caller.
  _ida.Future<_izsf9ysi.ExplorerProgress> getMyProgress() =>
      caller.callServerEndpoint<_izsf9ysi.ExplorerProgress>(
        'collection',
        'getMyProgress',
        {},
      );

  /// Returns details for a single active artifact annotated with ownership state.
  _ida.Future<_ionohu2i.CollectionItem?> getArtifactDetails(int artifactId) =>
      caller.callServerEndpoint<_ionohu2i.CollectionItem?>(
        'collection',
        'getArtifactDetails',
        {'artifactId': artifactId},
      );
}

/// Endpoints for server-validated GPS landmark discovery, story unlocking,
/// and transactional artifact awarding.
///
/// Security note: Ordinary client-submitted GPS coordinates can be spoofed.
/// For this MVP we validate coordinate ranges, optional accuracy readings,
/// radius bounds, authentication, and uniqueness in a database transaction,
/// and strictly limit demo simulation to `development` run mode.
/// {@category Endpoint}
class EndpointDiscovery extends _isc.EndpointRef {
  EndpointDiscovery(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'discovery';

  /// Returns whether the clearly labeled dev-only arrival simulator is enabled.
  ///
  /// Always `false` in staging, production, and test run modes.
  _ida.Future<bool> isDemoModeAvailable() => caller.callServerEndpoint<bool>(
    'discovery',
    'isDemoModeAvailable',
    {},
  );

  /// Validates proximity to [placeId], unlocks its historical story, and
  /// awards its signature cultural artifact atomically in one transaction.
  ///
  /// Repeat discoveries never grant duplicate points or duplicate artifacts.
  _ida.Future<_iynxmmmt.DiscoveryResult> discoverPlace(
    int placeId,
    double latitude,
    double longitude, {
    double? accuracyMeters,
    required bool useDemoSimulation,
  }) => caller.callServerEndpoint<_iynxmmmt.DiscoveryResult>(
    'discovery',
    'discoverPlace',
    {
      'placeId': placeId,
      'latitude': latitude,
      'longitude': longitude,
      'accuracyMeters': accuracyMeters,
      'useDemoSimulation': useDemoSimulation,
    },
  );

  /// Returns all discoveries belonging to the authenticated user.
  _ida.Future<List<_imggteap.UserDiscovery>> getMyDiscoveries() =>
      caller.callServerEndpoint<List<_imggteap.UserDiscovery>>(
        'discovery',
        'getMyDiscoveries',
        {},
      );

  /// Returns discovery status for [placeId] owned by the authenticated user.
  _ida.Future<_i75uhgfw.DiscoveryStatus> getDiscoveryStatus(int placeId) =>
      caller.callServerEndpoint<_i75uhgfw.DiscoveryStatus>(
        'discovery',
        'getDiscoveryStatus',
        {'placeId': placeId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i3ibk1yn.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i3ibk1yn.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Public and discovery-gated endpoints for Indian heritage landmarks.
/// {@category Endpoint}
class EndpointHeritage extends _isc.EndpointRef {
  EndpointHeritage(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'heritage';

  /// Returns published landmarks with safe summary fields (story omitted).
  ///
  /// Optional [category], [region], and free-text [query] filters are trimmed
  /// and matched case-insensitively on the server.
  _ida.Future<List<_ic7rxfkt.HeritagePlaceSummary>> getPublishedPlaces({
    String? category,
    String? region,
    String? query,
  }) => caller.callServerEndpoint<List<_ic7rxfkt.HeritagePlaceSummary>>(
    'heritage',
    'getPublishedPlaces',
    {
      'category': category,
      'region': region,
      'query': query,
    },
  );

  /// Returns a single published landmark summary, or null when missing.
  _ida.Future<_ic7rxfkt.HeritagePlaceSummary?> getPlaceById(int placeId) =>
      caller.callServerEndpoint<_ic7rxfkt.HeritagePlaceSummary?>(
        'heritage',
        'getPlaceById',
        {'placeId': placeId},
      );

  /// Allows an authenticated explorer to add a community heritage location in
  /// India with strict server-side validation, HTTPS-only URLs, and per-user
  /// submission limits.
  _ida.Future<_ic7rxfkt.HeritagePlaceSummary> submitHeritagePlace({
    required String title,
    required String description,
    required double latitude,
    required double longitude,
    required String category,
    required String region,
    String? era,
    String? imageUrl,
    String? sourceTitle,
    String? sourceUrl,
  }) => caller.callServerEndpoint<_ic7rxfkt.HeritagePlaceSummary>(
    'heritage',
    'submitHeritagePlace',
    {
      'title': title,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'category': category,
      'region': region,
      'era': era,
      'imageUrl': imageUrl,
      'sourceTitle': sourceTitle,
      'sourceUrl': sourceUrl,
    },
  );

  /// Deletes a community heritage location strictly owned by the caller.
  _ida.Future<bool> deleteMySubmittedPlace(int placeId) =>
      caller.callServerEndpoint<bool>(
        'heritage',
        'deleteMySubmittedPlace',
        {'placeId': placeId},
      );

  /// Returns published landmarks within [radiusMeters] sorted nearest-first.
  _ida.Future<List<_ic7rxfkt.HeritagePlaceSummary>> getNearbyPlaces(
    double latitude,
    double longitude,
    double radiusMeters,
  ) => caller.callServerEndpoint<List<_ic7rxfkt.HeritagePlaceSummary>>(
    'heritage',
    'getNearbyPlaces',
    {
      'latitude': latitude,
      'longitude': longitude,
      'radiusMeters': radiusMeters,
    },
  );

  /// Returns the unlocked story only for authenticated users who discovered
  /// this landmark.
  _ida.Future<_irosbb2h.HeritageStory> getPlaceStory(int placeId) =>
      caller.callServerEndpoint<_irosbb2h.HeritageStory>(
        'heritage',
        'getPlaceStory',
        {'placeId': placeId},
      );
}

/// Public-safe online leaderboard computed exclusively from server records.
///
/// Privacy & fairness:
/// - Omits emails, UUIDs, coordinates, and timestamps.
/// - Excludes `dev_demo` discoveries so simulated activity never earns
///   online leaderboard credit.
/// {@category Endpoint}
class EndpointLeaderboard extends _isc.EndpointRef {
  EndpointLeaderboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'leaderboard';

  /// Returns top explorers ranked by server-verified points.
  _ida.Future<List<_ihea3bdm.LeaderboardEntry>> getTopExplorers({
    required int limit,
  }) => caller.callServerEndpoint<List<_ihea3bdm.LeaderboardEntry>>(
    'leaderboard',
    'getTopExplorers',
    {'limit': limit},
  );
}

/// Server-verified TOTP two-factor authentication endpoint.
///
/// Security:
/// - TOTP secrets are AES-256-GCM encrypted at rest (`scope=serverOnly`).
/// - Recovery codes are stored only as salted SHA-256 hashes.
/// - Repeated invalid attempts lock verification for 5 minutes.
/// - Replay of already-used TOTP codes is blocked via `lastUsedTimeStep`.
/// {@category Endpoint}
class EndpointTwoFactor extends _isc.EndpointRef {
  EndpointTwoFactor(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'twoFactor';

  /// Returns non-sensitive 2FA status for the signed-in user.
  _ida.Future<_ikkyp8f6.TwoFactorStatus> getStatus() =>
      caller.callServerEndpoint<_ikkyp8f6.TwoFactorStatus>(
        'twoFactor',
        'getStatus',
        {},
      );

  /// Starts TOTP enrollment and returns the one-time setup key & `otpauth://` URI.
  _ida.Future<_i955yo95.TwoFactorEnrollment> beginEnrollment() =>
      caller.callServerEndpoint<_i955yo95.TwoFactorEnrollment>(
        'twoFactor',
        'beginEnrollment',
        {},
      );

  /// Confirms pending enrollment with a valid 6-digit TOTP code and returns
  /// 8 one-time recovery codes (stored ONLY as salted SHA-256 hashes).
  _ida.Future<_iqby2ljd.TwoFactorVerifyResult> confirmEnrollment(String code) =>
      caller.callServerEndpoint<_iqby2ljd.TwoFactorVerifyResult>(
        'twoFactor',
        'confirmEnrollment',
        {'code': code},
      );

  /// Verifies a 6-digit TOTP code (anti-replay) or consumes a one-time recovery code.
  _ida.Future<_iqby2ljd.TwoFactorVerifyResult> verifyCode(String code) =>
      caller.callServerEndpoint<_iqby2ljd.TwoFactorVerifyResult>(
        'twoFactor',
        'verifyCode',
        {'code': code},
      );

  /// Disables 2FA only after verifying a valid TOTP or recovery code.
  _ida.Future<_iqby2ljd.TwoFactorVerifyResult> disable(String code) =>
      caller.callServerEndpoint<_iqby2ljd.TwoFactorVerifyResult>(
        'twoFactor',
        'disable',
        {'code': code},
      );
}

/// Server-authoritative cosmetic shop and customizable avatar appearance.
///
/// Security: balances are computed strictly from persisted PostgreSQL records.
/// Demo discoveries (`discoveryMethod == 'dev_demo'`) never grant spendable
/// online shop points. Purchases lock the caller's `user_appearance` row inside
/// a transaction to prevent concurrent double-spend races.
/// {@category Endpoint}
class EndpointShop extends _isc.EndpointRef {
  EndpointShop(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'shop';

  /// Returns all active cosmetics annotated with ownership and equip status.
  _ida.Future<List<_id815f6y.ShopItemView>> getShopCatalog() =>
      caller.callServerEndpoint<List<_id815f6y.ShopItemView>>(
        'shop',
        'getShopCatalog',
        {},
      );

  /// Returns server-computed point balance and current avatar appearance.
  _ida.Future<_i9k29as9.WalletSummary> getWalletAndAppearance() =>
      caller.callServerEndpoint<_i9k29as9.WalletSummary>(
        'shop',
        'getWalletAndAppearance',
        {},
      );

  /// Atomically purchases [cosmeticItemId] using verified earned points.
  ///
  /// Uses a transaction with `LockMode.forUpdate` on `user_appearance` plus
  /// a unique `(userId, cosmeticItemId)` index to stop duplicate or concurrent
  /// overspend attacks.
  _ida.Future<_i9k29as9.WalletSummary> purchaseItem(int cosmeticItemId) =>
      caller.callServerEndpoint<_i9k29as9.WalletSummary>(
        'shop',
        'purchaseItem',
        {'cosmeticItemId': cosmeticItemId},
      );

  /// Equips an owned (or free starter) cosmetic item on the caller's profile.
  _ida.Future<_ispvq1ra.UserAppearance> equipItem(int cosmeticItemId) =>
      caller.callServerEndpoint<_ispvq1ra.UserAppearance>(
        'shop',
        'equipItem',
        {'cosmeticItemId': cosmeticItemId},
      );

  /// Updates the caller's public explorer display name (sanitized & bounded).
  _ida.Future<_ispvq1ra.UserAppearance> updateDisplayName(String displayName) =>
      caller.callServerEndpoint<_ispvq1ra.UserAppearance>(
        'shop',
        'updateDisplayName',
        {'displayName': displayName},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointChallenge challenge = EndpointChallenge(this);

  late final EndpointCollection collection = EndpointCollection(this);

  late final EndpointDiscovery discovery = EndpointDiscovery(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointHeritage heritage = EndpointHeritage(this);

  late final EndpointLeaderboard leaderboard = EndpointLeaderboard(this);

  late final EndpointTwoFactor twoFactor = EndpointTwoFactor(this);

  late final EndpointShop shop = EndpointShop(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'challenge': challenge,
    'collection': collection,
    'discovery': discovery,
    'greeting': greeting,
    'heritage': heritage,
    'leaderboard': leaderboard,
    'twoFactor': twoFactor,
    'shop': shop,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
