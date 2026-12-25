/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:kall_setu_client/src/protocol/challenges/challenge_completion.dart'
    as _i30schaw;
import 'package:kall_setu_client/src/protocol/challenges/heritage_challenge_public.dart'
    as _i683zdph;
import 'package:kall_setu_client/src/protocol/collection/collection_item.dart'
    as _ionohu2i;
import 'package:kall_setu_client/src/protocol/discovery/user_discovery.dart'
    as _imggteap;
import 'package:kall_setu_client/src/protocol/heritage/heritage_place_summary.dart'
    as _ic7rxfkt;
import 'package:kall_setu_client/src/protocol/leaderboard/leaderboard_entry.dart'
    as _ihea3bdm;
import 'package:kall_setu_client/src/protocol/shop/shop_item_view.dart'
    as _id815f6y;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'challenges/challenge_completion.dart' as _il69geoa;
import 'challenges/challenge_submission_result.dart' as _i1er1a83;
import 'challenges/heritage_challenge.dart' as _idzfhx5l;
import 'challenges/heritage_challenge_public.dart' as _icuz7q47;
import 'collection/artifact.dart' as _i4kxc7uc;
import 'collection/collection_item.dart' as _iawegrsx;
import 'collection/explorer_progress.dart' as _iny997t3;
import 'collection/user_collection.dart' as _iq1k9z5q;
import 'discovery/discovery_result.dart' as _igeoheqy;
import 'discovery/discovery_status.dart' as _ifemj10k;
import 'discovery/user_discovery.dart' as _itfw7wu4;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'heritage/heritage_access_exception.dart' as _is18j1ji;
import 'heritage/heritage_place.dart' as _ix34b1in;
import 'heritage/heritage_place_summary.dart' as _iy11s12u;
import 'heritage/heritage_story.dart' as _itxtrv7u;
import 'leaderboard/leaderboard_entry.dart' as _izbd4ghu;
import 'security/two_factor_enrollment.dart' as _i9tlnvmt;
import 'security/two_factor_status.dart' as _i7lmr3cx;
import 'security/two_factor_verify_result.dart' as _itytn4lk;
import 'security/user_two_factor.dart' as _iuvmy373;
import 'shop/cosmetic_item.dart' as _i1yh2m5e;
import 'shop/shop_item_view.dart' as _ikq63kaf;
import 'shop/user_appearance.dart' as _i47n0cmy;
import 'shop/user_cosmetic.dart' as _ihxtlh5c;
import 'shop/wallet_summary.dart' as _ivo2hhwm;
export 'challenges/challenge_completion.dart';
export 'challenges/challenge_submission_result.dart';
export 'challenges/heritage_challenge.dart';
export 'challenges/heritage_challenge_public.dart';
export 'collection/artifact.dart';
export 'collection/collection_item.dart';
export 'collection/explorer_progress.dart';
export 'collection/user_collection.dart';
export 'discovery/discovery_result.dart';
export 'discovery/discovery_status.dart';
export 'discovery/user_discovery.dart';
export 'greetings/greeting.dart';
export 'heritage/heritage_access_exception.dart';
export 'heritage/heritage_place.dart';
export 'heritage/heritage_place_summary.dart';
export 'heritage/heritage_story.dart';
export 'leaderboard/leaderboard_entry.dart';
export 'security/two_factor_enrollment.dart';
export 'security/two_factor_status.dart';
export 'security/two_factor_verify_result.dart';
export 'security/user_two_factor.dart';
export 'shop/cosmetic_item.dart';
export 'shop/shop_item_view.dart';
export 'shop/user_appearance.dart';
export 'shop/user_cosmetic.dart';
export 'shop/wallet_summary.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_il69geoa.ChallengeCompletion>,
          _isc.getType<_i1er1a83.ChallengeSubmissionResult>,
          _isc.getType<_idzfhx5l.HeritageChallenge>,
          _isc.getType<_icuz7q47.HeritageChallengePublic>,
          _isc.getType<_i4kxc7uc.Artifact>,
          _isc.getType<_iawegrsx.CollectionItem>,
          _isc.getType<_iny997t3.ExplorerProgress>,
          _isc.getType<_iq1k9z5q.UserCollection>,
          _isc.getType<_igeoheqy.DiscoveryResult>,
          _isc.getType<_ifemj10k.DiscoveryStatus>,
          _isc.getType<_itfw7wu4.UserDiscovery>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_is18j1ji.HeritageAccessException>,
          _isc.getType<_ix34b1in.HeritagePlace>,
          _isc.getType<_iy11s12u.HeritagePlaceSummary>,
          _isc.getType<_itxtrv7u.HeritageStory>,
          _isc.getType<_izbd4ghu.LeaderboardEntry>,
          _isc.getType<_i9tlnvmt.TwoFactorEnrollment>,
          _isc.getType<_i7lmr3cx.TwoFactorStatus>,
          _isc.getType<_itytn4lk.TwoFactorVerifyResult>,
          _isc.getType<_iuvmy373.UserTwoFactor>,
          _isc.getType<_i1yh2m5e.CosmeticItem>,
          _isc.getType<_ikq63kaf.ShopItemView>,
          _isc.getType<_i47n0cmy.UserAppearance>,
          _isc.getType<_ihxtlh5c.UserCosmetic>,
          _isc.getType<_ivo2hhwm.WalletSummary>,
          _isc.getType<_il69geoa.ChallengeCompletion?>,
          _isc.getType<_i1er1a83.ChallengeSubmissionResult?>,
          _isc.getType<_idzfhx5l.HeritageChallenge?>,
          _isc.getType<_icuz7q47.HeritageChallengePublic?>,
          _isc.getType<_i4kxc7uc.Artifact?>,
          _isc.getType<_iawegrsx.CollectionItem?>,
          _isc.getType<_iny997t3.ExplorerProgress?>,
          _isc.getType<_iq1k9z5q.UserCollection?>,
          _isc.getType<_igeoheqy.DiscoveryResult?>,
          _isc.getType<_ifemj10k.DiscoveryStatus?>,
          _isc.getType<_itfw7wu4.UserDiscovery?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_is18j1ji.HeritageAccessException?>,
          _isc.getType<_ix34b1in.HeritagePlace?>,
          _isc.getType<_iy11s12u.HeritagePlaceSummary?>,
          _isc.getType<_itxtrv7u.HeritageStory?>,
          _isc.getType<_izbd4ghu.LeaderboardEntry?>,
          _isc.getType<_i9tlnvmt.TwoFactorEnrollment?>,
          _isc.getType<_i7lmr3cx.TwoFactorStatus?>,
          _isc.getType<_itytn4lk.TwoFactorVerifyResult?>,
          _isc.getType<_iuvmy373.UserTwoFactor?>,
          _isc.getType<_i1yh2m5e.CosmeticItem?>,
          _isc.getType<_ikq63kaf.ShopItemView?>,
          _isc.getType<_i47n0cmy.UserAppearance?>,
          _isc.getType<_ihxtlh5c.UserCosmetic?>,
          _isc.getType<_ivo2hhwm.WalletSummary?>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_i683zdph.HeritageChallengePublic>>,
          _isc.getType<List<_i30schaw.ChallengeCompletion>>,
          _isc.getType<List<_ionohu2i.CollectionItem>>,
          _isc.getType<List<_imggteap.UserDiscovery>>,
          _isc.getType<List<_ic7rxfkt.HeritagePlaceSummary>>,
          _isc.getType<List<_ihea3bdm.LeaderboardEntry>>,
          _isc.getType<List<_id815f6y.ShopItemView>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'ChallengeCompletion',
          'ChallengeSubmissionResult',
          'HeritageChallenge',
          'HeritageChallengePublic',
          'Artifact',
          'CollectionItem',
          'ExplorerProgress',
          'UserCollection',
          'DiscoveryResult',
          'DiscoveryStatus',
          'UserDiscovery',
          'Greeting',
          'HeritageAccessException',
          'HeritagePlace',
          'HeritagePlaceSummary',
          'HeritageStory',
          'LeaderboardEntry',
          'TwoFactorEnrollment',
          'TwoFactorStatus',
          'TwoFactorVerifyResult',
          'UserTwoFactor',
          'CosmeticItem',
          'ShopItemView',
          'UserAppearance',
          'UserCosmetic',
          'WalletSummary',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _il69geoa.ChallengeCompletion) {
      return _il69geoa.ChallengeCompletion.fromJson(data) as T;
    }
    if (t == _i1er1a83.ChallengeSubmissionResult) {
      return _i1er1a83.ChallengeSubmissionResult.fromJson(data) as T;
    }
    if (t == _idzfhx5l.HeritageChallenge) {
      return _idzfhx5l.HeritageChallenge.fromJson(data) as T;
    }
    if (t == _icuz7q47.HeritageChallengePublic) {
      return _icuz7q47.HeritageChallengePublic.fromJson(data) as T;
    }
    if (t == _i4kxc7uc.Artifact) {
      return _i4kxc7uc.Artifact.fromJson(data) as T;
    }
    if (t == _iawegrsx.CollectionItem) {
      return _iawegrsx.CollectionItem.fromJson(data) as T;
    }
    if (t == _iny997t3.ExplorerProgress) {
      return _iny997t3.ExplorerProgress.fromJson(data) as T;
    }
    if (t == _iq1k9z5q.UserCollection) {
      return _iq1k9z5q.UserCollection.fromJson(data) as T;
    }
    if (t == _igeoheqy.DiscoveryResult) {
      return _igeoheqy.DiscoveryResult.fromJson(data) as T;
    }
    if (t == _ifemj10k.DiscoveryStatus) {
      return _ifemj10k.DiscoveryStatus.fromJson(data) as T;
    }
    if (t == _itfw7wu4.UserDiscovery) {
      return _itfw7wu4.UserDiscovery.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is18j1ji.HeritageAccessException) {
      return _is18j1ji.HeritageAccessException.fromJson(data) as T;
    }
    if (t == _ix34b1in.HeritagePlace) {
      return _ix34b1in.HeritagePlace.fromJson(data) as T;
    }
    if (t == _iy11s12u.HeritagePlaceSummary) {
      return _iy11s12u.HeritagePlaceSummary.fromJson(data) as T;
    }
    if (t == _itxtrv7u.HeritageStory) {
      return _itxtrv7u.HeritageStory.fromJson(data) as T;
    }
    if (t == _izbd4ghu.LeaderboardEntry) {
      return _izbd4ghu.LeaderboardEntry.fromJson(data) as T;
    }
    if (t == _i9tlnvmt.TwoFactorEnrollment) {
      return _i9tlnvmt.TwoFactorEnrollment.fromJson(data) as T;
    }
    if (t == _i7lmr3cx.TwoFactorStatus) {
      return _i7lmr3cx.TwoFactorStatus.fromJson(data) as T;
    }
    if (t == _itytn4lk.TwoFactorVerifyResult) {
      return _itytn4lk.TwoFactorVerifyResult.fromJson(data) as T;
    }
    if (t == _iuvmy373.UserTwoFactor) {
      return _iuvmy373.UserTwoFactor.fromJson(data) as T;
    }
    if (t == _i1yh2m5e.CosmeticItem) {
      return _i1yh2m5e.CosmeticItem.fromJson(data) as T;
    }
    if (t == _ikq63kaf.ShopItemView) {
      return _ikq63kaf.ShopItemView.fromJson(data) as T;
    }
    if (t == _i47n0cmy.UserAppearance) {
      return _i47n0cmy.UserAppearance.fromJson(data) as T;
    }
    if (t == _ihxtlh5c.UserCosmetic) {
      return _ihxtlh5c.UserCosmetic.fromJson(data) as T;
    }
    if (t == _ivo2hhwm.WalletSummary) {
      return _ivo2hhwm.WalletSummary.fromJson(data) as T;
    }
    if (t == _isc.getType<_il69geoa.ChallengeCompletion?>()) {
      return (data != null
              ? _il69geoa.ChallengeCompletion.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i1er1a83.ChallengeSubmissionResult?>()) {
      return (data != null
              ? _i1er1a83.ChallengeSubmissionResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idzfhx5l.HeritageChallenge?>()) {
      return (data != null ? _idzfhx5l.HeritageChallenge.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icuz7q47.HeritageChallengePublic?>()) {
      return (data != null
              ? _icuz7q47.HeritageChallengePublic.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4kxc7uc.Artifact?>()) {
      return (data != null ? _i4kxc7uc.Artifact.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iawegrsx.CollectionItem?>()) {
      return (data != null ? _iawegrsx.CollectionItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iny997t3.ExplorerProgress?>()) {
      return (data != null ? _iny997t3.ExplorerProgress.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq1k9z5q.UserCollection?>()) {
      return (data != null ? _iq1k9z5q.UserCollection.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igeoheqy.DiscoveryResult?>()) {
      return (data != null ? _igeoheqy.DiscoveryResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifemj10k.DiscoveryStatus?>()) {
      return (data != null ? _ifemj10k.DiscoveryStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itfw7wu4.UserDiscovery?>()) {
      return (data != null ? _itfw7wu4.UserDiscovery.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_is18j1ji.HeritageAccessException?>()) {
      return (data != null
              ? _is18j1ji.HeritageAccessException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ix34b1in.HeritagePlace?>()) {
      return (data != null ? _ix34b1in.HeritagePlace.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iy11s12u.HeritagePlaceSummary?>()) {
      return (data != null
              ? _iy11s12u.HeritagePlaceSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itxtrv7u.HeritageStory?>()) {
      return (data != null ? _itxtrv7u.HeritageStory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izbd4ghu.LeaderboardEntry?>()) {
      return (data != null ? _izbd4ghu.LeaderboardEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9tlnvmt.TwoFactorEnrollment?>()) {
      return (data != null
              ? _i9tlnvmt.TwoFactorEnrollment.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7lmr3cx.TwoFactorStatus?>()) {
      return (data != null ? _i7lmr3cx.TwoFactorStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itytn4lk.TwoFactorVerifyResult?>()) {
      return (data != null
              ? _itytn4lk.TwoFactorVerifyResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iuvmy373.UserTwoFactor?>()) {
      return (data != null ? _iuvmy373.UserTwoFactor.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1yh2m5e.CosmeticItem?>()) {
      return (data != null ? _i1yh2m5e.CosmeticItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikq63kaf.ShopItemView?>()) {
      return (data != null ? _ikq63kaf.ShopItemView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i47n0cmy.UserAppearance?>()) {
      return (data != null ? _i47n0cmy.UserAppearance.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihxtlh5c.UserCosmetic?>()) {
      return (data != null ? _ihxtlh5c.UserCosmetic.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivo2hhwm.WalletSummary?>()) {
      return (data != null ? _ivo2hhwm.WalletSummary.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i683zdph.HeritageChallengePublic>) {
      return (data as List)
              .map((e) => deserialize<_i683zdph.HeritageChallengePublic>(e))
              .toList()
          as T;
    }
    if (t == List<_i30schaw.ChallengeCompletion>) {
      return (data as List)
              .map((e) => deserialize<_i30schaw.ChallengeCompletion>(e))
              .toList()
          as T;
    }
    if (t == List<_ionohu2i.CollectionItem>) {
      return (data as List)
              .map((e) => deserialize<_ionohu2i.CollectionItem>(e))
              .toList()
          as T;
    }
    if (t == List<_imggteap.UserDiscovery>) {
      return (data as List)
              .map((e) => deserialize<_imggteap.UserDiscovery>(e))
              .toList()
          as T;
    }
    if (t == List<_ic7rxfkt.HeritagePlaceSummary>) {
      return (data as List)
              .map((e) => deserialize<_ic7rxfkt.HeritagePlaceSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ihea3bdm.LeaderboardEntry>) {
      return (data as List)
              .map((e) => deserialize<_ihea3bdm.LeaderboardEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_id815f6y.ShopItemView>) {
      return (data as List)
              .map((e) => deserialize<_id815f6y.ShopItemView>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _il69geoa.ChallengeCompletion => 'ChallengeCompletion',
      _i1er1a83.ChallengeSubmissionResult => 'ChallengeSubmissionResult',
      _idzfhx5l.HeritageChallenge => 'HeritageChallenge',
      _icuz7q47.HeritageChallengePublic => 'HeritageChallengePublic',
      _i4kxc7uc.Artifact => 'Artifact',
      _iawegrsx.CollectionItem => 'CollectionItem',
      _iny997t3.ExplorerProgress => 'ExplorerProgress',
      _iq1k9z5q.UserCollection => 'UserCollection',
      _igeoheqy.DiscoveryResult => 'DiscoveryResult',
      _ifemj10k.DiscoveryStatus => 'DiscoveryStatus',
      _itfw7wu4.UserDiscovery => 'UserDiscovery',
      _izw8z7ou.Greeting => 'Greeting',
      _is18j1ji.HeritageAccessException => 'HeritageAccessException',
      _ix34b1in.HeritagePlace => 'HeritagePlace',
      _iy11s12u.HeritagePlaceSummary => 'HeritagePlaceSummary',
      _itxtrv7u.HeritageStory => 'HeritageStory',
      _izbd4ghu.LeaderboardEntry => 'LeaderboardEntry',
      _i9tlnvmt.TwoFactorEnrollment => 'TwoFactorEnrollment',
      _i7lmr3cx.TwoFactorStatus => 'TwoFactorStatus',
      _itytn4lk.TwoFactorVerifyResult => 'TwoFactorVerifyResult',
      _iuvmy373.UserTwoFactor => 'UserTwoFactor',
      _i1yh2m5e.CosmeticItem => 'CosmeticItem',
      _ikq63kaf.ShopItemView => 'ShopItemView',
      _i47n0cmy.UserAppearance => 'UserAppearance',
      _ihxtlh5c.UserCosmetic => 'UserCosmetic',
      _ivo2hhwm.WalletSummary => 'WalletSummary',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('kall_setu.', '');
    }

    switch (data) {
      case _il69geoa.ChallengeCompletion():
        return 'ChallengeCompletion';
      case _i1er1a83.ChallengeSubmissionResult():
        return 'ChallengeSubmissionResult';
      case _idzfhx5l.HeritageChallenge():
        return 'HeritageChallenge';
      case _icuz7q47.HeritageChallengePublic():
        return 'HeritageChallengePublic';
      case _i4kxc7uc.Artifact():
        return 'Artifact';
      case _iawegrsx.CollectionItem():
        return 'CollectionItem';
      case _iny997t3.ExplorerProgress():
        return 'ExplorerProgress';
      case _iq1k9z5q.UserCollection():
        return 'UserCollection';
      case _igeoheqy.DiscoveryResult():
        return 'DiscoveryResult';
      case _ifemj10k.DiscoveryStatus():
        return 'DiscoveryStatus';
      case _itfw7wu4.UserDiscovery():
        return 'UserDiscovery';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _is18j1ji.HeritageAccessException():
        return 'HeritageAccessException';
      case _ix34b1in.HeritagePlace():
        return 'HeritagePlace';
      case _iy11s12u.HeritagePlaceSummary():
        return 'HeritagePlaceSummary';
      case _itxtrv7u.HeritageStory():
        return 'HeritageStory';
      case _izbd4ghu.LeaderboardEntry():
        return 'LeaderboardEntry';
      case _i9tlnvmt.TwoFactorEnrollment():
        return 'TwoFactorEnrollment';
      case _i7lmr3cx.TwoFactorStatus():
        return 'TwoFactorStatus';
      case _itytn4lk.TwoFactorVerifyResult():
        return 'TwoFactorVerifyResult';
      case _iuvmy373.UserTwoFactor():
        return 'UserTwoFactor';
      case _i1yh2m5e.CosmeticItem():
        return 'CosmeticItem';
      case _ikq63kaf.ShopItemView():
        return 'ShopItemView';
      case _i47n0cmy.UserAppearance():
        return 'UserAppearance';
      case _ihxtlh5c.UserCosmetic():
        return 'UserCosmetic';
      case _ivo2hhwm.WalletSummary():
        return 'WalletSummary';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ChallengeCompletion') {
      return deserialize<_il69geoa.ChallengeCompletion>(data['data']);
    }
    if (dataClassName == 'ChallengeSubmissionResult') {
      return deserialize<_i1er1a83.ChallengeSubmissionResult>(data['data']);
    }
    if (dataClassName == 'HeritageChallenge') {
      return deserialize<_idzfhx5l.HeritageChallenge>(data['data']);
    }
    if (dataClassName == 'HeritageChallengePublic') {
      return deserialize<_icuz7q47.HeritageChallengePublic>(data['data']);
    }
    if (dataClassName == 'Artifact') {
      return deserialize<_i4kxc7uc.Artifact>(data['data']);
    }
    if (dataClassName == 'CollectionItem') {
      return deserialize<_iawegrsx.CollectionItem>(data['data']);
    }
    if (dataClassName == 'ExplorerProgress') {
      return deserialize<_iny997t3.ExplorerProgress>(data['data']);
    }
    if (dataClassName == 'UserCollection') {
      return deserialize<_iq1k9z5q.UserCollection>(data['data']);
    }
    if (dataClassName == 'DiscoveryResult') {
      return deserialize<_igeoheqy.DiscoveryResult>(data['data']);
    }
    if (dataClassName == 'DiscoveryStatus') {
      return deserialize<_ifemj10k.DiscoveryStatus>(data['data']);
    }
    if (dataClassName == 'UserDiscovery') {
      return deserialize<_itfw7wu4.UserDiscovery>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'HeritageAccessException') {
      return deserialize<_is18j1ji.HeritageAccessException>(data['data']);
    }
    if (dataClassName == 'HeritagePlace') {
      return deserialize<_ix34b1in.HeritagePlace>(data['data']);
    }
    if (dataClassName == 'HeritagePlaceSummary') {
      return deserialize<_iy11s12u.HeritagePlaceSummary>(data['data']);
    }
    if (dataClassName == 'HeritageStory') {
      return deserialize<_itxtrv7u.HeritageStory>(data['data']);
    }
    if (dataClassName == 'LeaderboardEntry') {
      return deserialize<_izbd4ghu.LeaderboardEntry>(data['data']);
    }
    if (dataClassName == 'TwoFactorEnrollment') {
      return deserialize<_i9tlnvmt.TwoFactorEnrollment>(data['data']);
    }
    if (dataClassName == 'TwoFactorStatus') {
      return deserialize<_i7lmr3cx.TwoFactorStatus>(data['data']);
    }
    if (dataClassName == 'TwoFactorVerifyResult') {
      return deserialize<_itytn4lk.TwoFactorVerifyResult>(data['data']);
    }
    if (dataClassName == 'UserTwoFactor') {
      return deserialize<_iuvmy373.UserTwoFactor>(data['data']);
    }
    if (dataClassName == 'CosmeticItem') {
      return deserialize<_i1yh2m5e.CosmeticItem>(data['data']);
    }
    if (dataClassName == 'ShopItemView') {
      return deserialize<_ikq63kaf.ShopItemView>(data['data']);
    }
    if (dataClassName == 'UserAppearance') {
      return deserialize<_i47n0cmy.UserAppearance>(data['data']);
    }
    if (dataClassName == 'UserCosmetic') {
      return deserialize<_ihxtlh5c.UserCosmetic>(data['data']);
    }
    if (dataClassName == 'WalletSummary') {
      return deserialize<_ivo2hhwm.WalletSummary>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('kall_setu', this);
    _iacc.Protocol().registerHostProtocol('kall_setu', this);
  }

  @override
  String getModuleName() => 'kall_setu';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
