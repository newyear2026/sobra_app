import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:google_mobile_ads/src/ad_instance_manager.dart';
import 'package:google_mobile_ads/src/ump/user_messaging_channel.dart';
import 'package:google_mobile_ads/src/ump/user_messaging_codec.dart';
import 'package:sobra_app/services/admob_consent_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const privacy = MethodChannel('com.sobra.app/mediation_privacy');
  final ump = MethodChannel(
    'plugins.flutter.io/google_mobile_ads/ump',
    StandardMethodCodec(UserMessagingCodec()),
  );
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late AdMobConsentController consent;
  late List<String> calls;
  late List<bool> access;
  late bool failSync;
  late bool allowed;
  Completer<void>? form;
  Completer<void>? sync;

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    calls = [];
    access = [];
    failSync = false;
    allowed = true;
    form = null;
    sync = null;
    UserMessagingChannel.instance = UserMessagingChannel(ump);
    instanceManager = AdInstanceManager('plugins.flutter.io/google_mobile_ads');
    consent = AdMobConsentController();
    consent.addListener(() => access.add(consent.canRequestAds));
    messenger.setMockMethodCallHandler(ump, (call) async {
      calls.add(call.method);
      if (call.method == 'ConsentInformation#canRequestAds') return allowed;
      if (call.method ==
          'ConsentInformation#getPrivacyOptionsRequirementStatus') {
        return 1;
      }
      if (call.method == 'UserMessagingPlatform#showPrivacyOptionsForm') {
        await form?.future;
      }
      return null;
    });
    messenger.setMockMethodCallHandler(privacy, (call) async {
      calls.add(call.method);
      if (call.method == 'pauseMetaPrivacy') return null;
      await sync?.future;
      if (failSync) throw PlatformException(code: 'US_PRIVACY_UNAVAILABLE');
      return true; // Opted out still allows contextual ads after synchronization.
    });
    messenger.setMockMethodCallHandler(instanceManager.channel, (call) async {
      calls.add(call.method);
      if (call.method == 'MobileAds#initialize') {
        return InitializationStatus({});
      }
      return null;
    });
  });

  tearDown(() {
    consent.dispose();
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(ump, null);
    messenger.setMockMethodCallHandler(privacy, null);
    messenger.setMockMethodCallHandler(instanceManager.channel, null);
  });

  test('applies network privacy before and after SDK initialization', () async {
    await consent.initialize();
    final init = calls.indexOf('MobileAds#initialize');
    expect(calls.first, 'pauseMetaPrivacy');
    expect(calls.indexOf('syncUsPrivacy'), lessThan(init));
    expect(calls.lastIndexOf('syncUsPrivacy'), greaterThan(init));
    expect(consent.canRequestAds, isTrue);
    expect(consent.privacyOptionsRequired, isTrue);
    expect(access, [false, true]);
  });

  test('sync failure prevents SDK initialization and ad requests', () async {
    failSync = true;
    await consent.initialize();
    expect(consent.canRequestAds, isFalse);
    expect(calls, isNot(contains('MobileAds#initialize')));
  });

  test(
    'keeps requests paused until changed privacy reaches the SDKs',
    () async {
      await consent.initialize();
      form = Completer<void>();
      sync = Completer<void>();
      final changing = consent.showPrivacyOptions();
      expect(consent.canRequestAds, isFalse);
      expect(await consent.showPrivacyOptions(), isFalse);
      form!.complete();
      await Future<void>.delayed(Duration.zero);
      expect(consent.canRequestAds, isFalse);
      sync!.complete();
      expect(await changing, isTrue);
      expect(consent.canRequestAds, isTrue);
      expect(calls.where((c) => c == 'MobileAds#initialize'), hasLength(1));
      expect(
        calls.lastIndexOf('pauseMetaPrivacy'),
        lessThan(calls.indexOf('UserMessagingPlatform#showPrivacyOptionsForm')),
      );
    },
  );

  test(
    'failure after editing privacy cannot reopen the request gate',
    () async {
      await consent.initialize();
      failSync = true;
      expect(await consent.showPrivacyOptions(), isFalse);
      expect(consent.canRequestAds, isFalse);
      failSync = false;
      expect(await consent.showPrivacyOptions(), isTrue);
      expect(consent.canRequestAds, isTrue);
    },
  );

  test(
    'UMP disallow remains disallowed even when network sync succeeds',
    () async {
      allowed = false;
      await consent.initialize();
      expect(consent.canRequestAds, isFalse);
      expect(calls, contains('syncUsPrivacy'));
      expect(calls, isNot(contains('MobileAds#initialize')));
    },
  );
}
