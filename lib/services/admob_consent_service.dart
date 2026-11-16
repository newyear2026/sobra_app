import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'admob_config.dart';

/// Owns Google's UMP consent flow and is the single gate in front of ad calls.
class AdMobConsentController extends ChangeNotifier {
  bool _canRequestAds = false;
  bool _privacyOptionsRequired = false;
  bool _sdkInitialized = false;
  bool _initializing = false;

  bool get canRequestAds => _canRequestAds && _sdkInitialized;
  bool get privacyOptionsRequired => _privacyOptionsRequired;

  /// Refreshes consent on every launch, then starts the ads SDK only when UMP
  /// says an ad request is allowed. A failed refresh still checks the cached
  /// consent state, as recommended by Google.
  Future<void> initialize() async {
    if (!AdMobConfig.isSupported || _initializing) return;
    _initializing = true;
    try {
      final updated = Completer<void>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        ConsentRequestParameters(),
        () => updated.complete(),
        (error) {
          debugPrint('AdMob consent update unavailable: ${error.message}');
          updated.complete();
        },
      );
      await updated.future;

      final formFinished = Completer<void>();
      await ConsentForm.loadAndShowConsentFormIfRequired((error) {
        if (error != null) {
          debugPrint('AdMob consent form unavailable: ${error.message}');
        }
        formFinished.complete();
      });
      await formFinished.future;
      await _refreshAccess();
    } on Object catch (error) {
      debugPrint('AdMob consent initialization failed: $error');
      await _refreshAccess();
    } finally {
      _initializing = false;
    }
  }

  /// Opens the always-available privacy choices required by UMP in applicable
  /// regions. Returns false only when the form itself could not be shown.
  Future<bool> showPrivacyOptions() async {
    if (!AdMobConfig.isSupported) return false;
    var succeeded = true;
    try {
      final finished = Completer<void>();
      await ConsentForm.showPrivacyOptionsForm((error) {
        if (error != null) {
          succeeded = false;
          debugPrint('AdMob privacy options unavailable: ${error.message}');
        }
        finished.complete();
      });
      await finished.future;
    } on Object catch (error) {
      debugPrint('AdMob privacy options failed: $error');
      succeeded = false;
    }
    await _refreshAccess();
    return succeeded;
  }

  /// Opens Google's Ad Inspector over the app.
  ///
  /// The SDK only opens it on a registered test device (AdMob console →
  /// Settings → Test devices, or [AdMobConfig.androidTestDeviceIds]); every
  /// other phone gets an error back and nothing is shown. That is what lets
  /// the entry to it sit in a release build: it is how the mediation
  /// sources (Liftoff, Unity) are checked against the live ad units, which
  /// a debug build never requests.
  ///
  /// Returns null once the inspector has been closed, or why it could not
  /// open.
  Future<String?> openAdInspector() async {
    if (!AdMobConfig.isSupported) return 'Ads are not supported here';
    if (!canRequestAds) return 'The ads SDK has not started';
    final closed = Completer<String?>();
    MobileAds.instance.openAdInspector((error) {
      if (closed.isCompleted) return;
      closed.complete(
        error == null ? null : '${error.code ?? '?'}: ${error.message ?? ''}',
      );
    });
    final result = await closed.future;
    if (result != null) debugPrint('Ad Inspector unavailable: $result');
    return result;
  }

  /// One line per mediation adapter, readable with
  /// `adb logcat | grep "Ad adapter"` — Unity and Liftoff should say ready.
  void _logAdapters(InitializationStatus status) {
    for (final MapEntry(key: name, value: adapter)
        in status.adapterStatuses.entries) {
      debugPrint(
        'Ad adapter $name: ${adapter.state.name} '
        '(${adapter.latency.toStringAsFixed(2)}s) ${adapter.description}',
      );
    }
  }

  Future<void> _refreshAccess() async {
    if (!AdMobConfig.isSupported) return;
    try {
      final allowed = await ConsentInformation.instance.canRequestAds();
      final requirement = await ConsentInformation.instance
          .getPrivacyOptionsRequirementStatus();
      _privacyOptionsRequired =
          requirement == PrivacyOptionsRequirementStatus.required;
      _canRequestAds = allowed;
      if (allowed && !_sdkInitialized) {
        await MobileAds.instance.updateRequestConfiguration(
          RequestConfiguration(testDeviceIds: AdMobConfig.androidTestDeviceIds),
        );
        final status = await MobileAds.instance.initialize();
        _sdkInitialized = true;
        _logAdapters(status);
      }
      notifyListeners();
    } on Object catch (error) {
      debugPrint('AdMob consent status unavailable: $error');
    }
  }
}

class AdMobConsentScope extends InheritedNotifier<AdMobConsentController> {
  const AdMobConsentScope({
    super.key,
    required AdMobConsentController consent,
    required super.child,
  }) : super(notifier: consent);

  static AdMobConsentController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AdMobConsentScope>()?.notifier;
}
