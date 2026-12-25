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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../challenges/challenge_endpoint.dart' as _isevdt6i;
import '../collection/collection_endpoint.dart' as _igyw9xw4;
import '../discovery/discovery_endpoint.dart' as _i3lausix;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../heritage/heritage_endpoint.dart' as _iob6pl5l;
import '../leaderboard/leaderboard_endpoint.dart' as _io6aq3ur;
import '../security/two_factor_endpoint.dart' as _i8f95uvj;
import '../shop/shop_endpoint.dart' as _ig43k7x5;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'challenge': _isevdt6i.ChallengeEndpoint()
        ..initialize(
          server,
          'challenge',
          null,
        ),
      'collection': _igyw9xw4.CollectionEndpoint()
        ..initialize(
          server,
          'collection',
          null,
        ),
      'discovery': _i3lausix.DiscoveryEndpoint()
        ..initialize(
          server,
          'discovery',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'heritage': _iob6pl5l.HeritageEndpoint()
        ..initialize(
          server,
          'heritage',
          null,
        ),
      'leaderboard': _io6aq3ur.LeaderboardEndpoint()
        ..initialize(
          server,
          'leaderboard',
          null,
        ),
      'twoFactor': _i8f95uvj.TwoFactorEndpoint()
        ..initialize(
          server,
          'twoFactor',
          null,
        ),
      'shop': _ig43k7x5.ShopEndpoint()
        ..initialize(
          server,
          'shop',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['challenge'] = _is.EndpointConnector(
      name: 'challenge',
      endpoint: endpoints['challenge']!,
      methodConnectors: {
        'getChallengesForPlace': _is.MethodConnector(
          name: 'getChallengesForPlace',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _isevdt6i.ChallengeEndpoint)
                  .getChallengesForPlace(
                    session,
                    params['placeId'],
                  ),
        ),
        'getMyAvailableChallenges': _is.MethodConnector(
          name: 'getMyAvailableChallenges',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _isevdt6i.ChallengeEndpoint)
                  .getMyAvailableChallenges(session),
        ),
        'submitChallengeAnswer': _is.MethodConnector(
          name: 'submitChallengeAnswer',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'answer': _is.ParameterDescription(
              name: 'answer',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _isevdt6i.ChallengeEndpoint)
                  .submitChallengeAnswer(
                    session,
                    params['challengeId'],
                    params['answer'],
                  ),
        ),
        'getMyChallengeCompletions': _is.MethodConnector(
          name: 'getMyChallengeCompletions',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _isevdt6i.ChallengeEndpoint)
                  .getMyChallengeCompletions(session),
        ),
      },
    );
    connectors['collection'] = _is.EndpointConnector(
      name: 'collection',
      endpoint: endpoints['collection']!,
      methodConnectors: {
        'getMyCollection': _is.MethodConnector(
          name: 'getMyCollection',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _igyw9xw4.CollectionEndpoint)
                      .getMyCollection(session),
        ),
        'getMyProgress': _is.MethodConnector(
          name: 'getMyProgress',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _igyw9xw4.CollectionEndpoint)
                      .getMyProgress(session),
        ),
        'getArtifactDetails': _is.MethodConnector(
          name: 'getArtifactDetails',
          params: {
            'artifactId': _is.ParameterDescription(
              name: 'artifactId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['collection'] as _igyw9xw4.CollectionEndpoint)
                      .getArtifactDetails(
                        session,
                        params['artifactId'],
                      ),
        ),
      },
    );
    connectors['discovery'] = _is.EndpointConnector(
      name: 'discovery',
      endpoint: endpoints['discovery']!,
      methodConnectors: {
        'isDemoModeAvailable': _is.MethodConnector(
          name: 'isDemoModeAvailable',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .isDemoModeAvailable(session),
        ),
        'discoverPlace': _is.MethodConnector(
          name: 'discoverPlace',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'accuracyMeters': _is.ParameterDescription(
              name: 'accuracyMeters',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'useDemoSimulation': _is.ParameterDescription(
              name: 'useDemoSimulation',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .discoverPlace(
                    session,
                    params['placeId'],
                    params['latitude'],
                    params['longitude'],
                    accuracyMeters: params['accuracyMeters'],
                    useDemoSimulation: params['useDemoSimulation'],
                  ),
        ),
        'getMyDiscoveries': _is.MethodConnector(
          name: 'getMyDiscoveries',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .getMyDiscoveries(session),
        ),
        'getDiscoveryStatus': _is.MethodConnector(
          name: 'getDiscoveryStatus',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['discovery'] as _i3lausix.DiscoveryEndpoint)
                  .getDiscoveryStatus(
                    session,
                    params['placeId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['heritage'] = _is.EndpointConnector(
      name: 'heritage',
      endpoint: endpoints['heritage']!,
      methodConnectors: {
        'getPublishedPlaces': _is.MethodConnector(
          name: 'getPublishedPlaces',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'region': _is.ParameterDescription(
              name: 'region',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iob6pl5l.HeritageEndpoint)
                  .getPublishedPlaces(
                    session,
                    category: params['category'],
                    region: params['region'],
                    query: params['query'],
                  ),
        ),
        'getPlaceById': _is.MethodConnector(
          name: 'getPlaceById',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iob6pl5l.HeritageEndpoint)
                  .getPlaceById(
                    session,
                    params['placeId'],
                  ),
        ),
        'submitHeritagePlace': _is.MethodConnector(
          name: 'submitHeritagePlace',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'region': _is.ParameterDescription(
              name: 'region',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'era': _is.ParameterDescription(
              name: 'era',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'imageUrl': _is.ParameterDescription(
              name: 'imageUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sourceTitle': _is.ParameterDescription(
              name: 'sourceTitle',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'sourceUrl': _is.ParameterDescription(
              name: 'sourceUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iob6pl5l.HeritageEndpoint)
                  .submitHeritagePlace(
                    session,
                    title: params['title'],
                    description: params['description'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    category: params['category'],
                    region: params['region'],
                    era: params['era'],
                    imageUrl: params['imageUrl'],
                    sourceTitle: params['sourceTitle'],
                    sourceUrl: params['sourceUrl'],
                  ),
        ),
        'deleteMySubmittedPlace': _is.MethodConnector(
          name: 'deleteMySubmittedPlace',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iob6pl5l.HeritageEndpoint)
                  .deleteMySubmittedPlace(
                    session,
                    params['placeId'],
                  ),
        ),
        'getNearbyPlaces': _is.MethodConnector(
          name: 'getNearbyPlaces',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'radiusMeters': _is.ParameterDescription(
              name: 'radiusMeters',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iob6pl5l.HeritageEndpoint)
                  .getNearbyPlaces(
                    session,
                    params['latitude'],
                    params['longitude'],
                    params['radiusMeters'],
                  ),
        ),
        'getPlaceStory': _is.MethodConnector(
          name: 'getPlaceStory',
          params: {
            'placeId': _is.ParameterDescription(
              name: 'placeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iob6pl5l.HeritageEndpoint)
                  .getPlaceStory(
                    session,
                    params['placeId'],
                  ),
        ),
      },
    );
    connectors['leaderboard'] = _is.EndpointConnector(
      name: 'leaderboard',
      endpoint: endpoints['leaderboard']!,
      methodConnectors: {
        'getTopExplorers': _is.MethodConnector(
          name: 'getTopExplorers',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['leaderboard'] as _io6aq3ur.LeaderboardEndpoint)
                      .getTopExplorers(
                        session,
                        limit: params['limit'],
                      ),
        ),
      },
    );
    connectors['twoFactor'] = _is.EndpointConnector(
      name: 'twoFactor',
      endpoint: endpoints['twoFactor']!,
      methodConnectors: {
        'getStatus': _is.MethodConnector(
          name: 'getStatus',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['twoFactor'] as _i8f95uvj.TwoFactorEndpoint)
                  .getStatus(session),
        ),
        'beginEnrollment': _is.MethodConnector(
          name: 'beginEnrollment',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['twoFactor'] as _i8f95uvj.TwoFactorEndpoint)
                  .beginEnrollment(session),
        ),
        'confirmEnrollment': _is.MethodConnector(
          name: 'confirmEnrollment',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['twoFactor'] as _i8f95uvj.TwoFactorEndpoint)
                  .confirmEnrollment(
                    session,
                    params['code'],
                  ),
        ),
        'verifyCode': _is.MethodConnector(
          name: 'verifyCode',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['twoFactor'] as _i8f95uvj.TwoFactorEndpoint)
                  .verifyCode(
                    session,
                    params['code'],
                  ),
        ),
        'disable': _is.MethodConnector(
          name: 'disable',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['twoFactor'] as _i8f95uvj.TwoFactorEndpoint)
                  .disable(
                    session,
                    params['code'],
                  ),
        ),
      },
    );
    connectors['shop'] = _is.EndpointConnector(
      name: 'shop',
      endpoint: endpoints['shop']!,
      methodConnectors: {
        'getShopCatalog': _is.MethodConnector(
          name: 'getShopCatalog',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shop'] as _ig43k7x5.ShopEndpoint)
                  .getShopCatalog(session),
        ),
        'getWalletAndAppearance': _is.MethodConnector(
          name: 'getWalletAndAppearance',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shop'] as _ig43k7x5.ShopEndpoint)
                  .getWalletAndAppearance(session),
        ),
        'purchaseItem': _is.MethodConnector(
          name: 'purchaseItem',
          params: {
            'cosmeticItemId': _is.ParameterDescription(
              name: 'cosmeticItemId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['shop'] as _ig43k7x5.ShopEndpoint).purchaseItem(
                    session,
                    params['cosmeticItemId'],
                  ),
        ),
        'equipItem': _is.MethodConnector(
          name: 'equipItem',
          params: {
            'cosmeticItemId': _is.ParameterDescription(
              name: 'cosmeticItemId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['shop'] as _ig43k7x5.ShopEndpoint).equipItem(
                    session,
                    params['cosmeticItemId'],
                  ),
        ),
        'updateDisplayName': _is.MethodConnector(
          name: 'updateDisplayName',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['shop'] as _ig43k7x5.ShopEndpoint)
                  .updateDisplayName(
                    session,
                    params['displayName'],
                  ),
        ),
      },
    );
  }
}
