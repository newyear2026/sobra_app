// Debug-only UMP integration check. No ad loads and no Firebase initialization.
// flutter run -d <emulator> -t tool/us_privacy_probe.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:sobra_app/services/admob_consent_service.dart';

void main() {
  if (!kDebugMode) throw StateError('Privacy probe is debug-only');
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(home: _Probe()));
}

class _Probe extends StatefulWidget {
  const _Probe();
  @override
  State<_Probe> createState() => _ProbeState();
}

class _ProbeState extends State<_Probe> {
  late final consent = AdMobConsentController(
    consentRequestParameters: ConsentRequestParameters(
      consentDebugSettings: ConsentDebugSettings(
        debugGeography: DebugGeography.debugGeographyRegulatedUsState,
      ),
    ),
  );
  String state = 'Starting UMP US-state check…';
  bool busy = true;
  static const channel = MethodChannel('com.sobra.app/mediation_privacy');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => start());
  }

  Future<void> start() async {
    await consent.initialize();
    await refresh();
  }

  Future<void> refresh() async {
    try {
      final out = await channel.invokeMethod<bool>('syncUsPrivacy');
      final report =
          'US opt-out: $out\n'
          'Ad request gate: ${consent.canRequestAds}\n'
          'Privacy options required: ${consent.privacyOptionsRequired}\n'
          'No ad requests are made by this probe.';
      debugPrint('US_PRIVACY_PROBE $report');
      if (mounted) {
        setState(() {
          state = report;
          busy = false;
        });
      }
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          state = '$error';
          busy = false;
        });
      }
    }
  }

  Future<void> edit() async {
    setState(() => busy = true);
    await consent.showPrivacyOptions();
    await refresh();
  }

  @override
  void dispose() {
    consent.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sobrita US privacy QA')),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(state, style: const TextStyle(fontSize: 19)),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: busy ? null : edit,
            child: const Text('Privacy choices'),
          ),
          TextButton(
            onPressed: busy ? null : start,
            child: const Text('Recheck persisted choice'),
          ),
        ],
      ),
    ),
  );
}
