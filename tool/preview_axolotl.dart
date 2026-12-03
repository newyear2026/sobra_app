// Device QA entry point. Isolated native preferences and simulated rewards;
// the production main.dart uses the real rewarded-ad provider.
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/data/catalog_preview_data.dart';
import 'package:sobra_app/main.dart' show SobraApp;
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/services/rewarded_ad_service.dart';
import 'package:sobra_app/startup.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/widgets/cat_sprite.dart';

class _QaRewardedAdPort implements RewardedAdPort {
  bool _ready = false;
  int completed = 0;
  @override
  bool get isReady => _ready;
  @override
  Future<void> load() async => _ready = true;
  @override
  Future<RewardedAdResult> show() async {
    _ready = false;
    await Future<void>.delayed(const Duration(seconds: 1));
    completed++;
    return RewardedAdResult.earned;
  }
}

Future<void> main() async {
  if (!kDebugMode) throw StateError('Axolotl QA is debug-only.');
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setPrefix('sobra.axolotlQa.20261117.');
  final store = await SobraStore.load();
  if (!store.hasCompletedOnboarding) {
    await store.configureOnboarding(
      budgetCentavos: 300000,
      cashCentavos: 500000,
      schedule: const PaySchedule.weekly(weeklyPayDay: DateTime.monday),
    );
    await store.completeOnboarding();
    await store.takeLaunchGiftNotice();
    await store.setLanguageCode('ko');
    await store.setReducedMotion(false);
    store.takePendingXpNotice();
  }
  final port = _QaRewardedAdPort();
  final ads = RewardedAds(port: port, store: store);
  final errors = <String>[];
  final previousErrorHandler = FlutterError.onError;
  FlutterError.onError = (details) {
    errors.add(details.toString());
    previousErrorHandler?.call(details);
  };
  developer.registerExtension('ext.sobra.axolotlQaSnapshot', (_, _) async {
    final nodes = <Map<String, Object?>>[];
    final sprites = <Map<String, Object?>>[];
    void visit(Element element) {
      final widget = element.widget;
      if (widget is Offstage && widget.offstage) return;
      if (widget is Visibility && !widget.visible) return;
      if (widget is CharacterSprite) {
        sprites.add({
          'characterId': widget.characterId,
          'role': widget.role.name,
          'animate': widget.animate,
        });
      }
      final key = widget.key;
      final label = widget is Text
          ? widget.data ?? widget.textSpan?.toPlainText()
          : widget is IconButton
          ? widget.tooltip
          : null;
      if (key is ValueKey<String> || label != null) {
        final render = element.findRenderObject();
        if (render is RenderBox && render.hasSize && render.attached) {
          final origin = render.localToGlobal(Offset.zero);
          if (origin.dx.isFinite && origin.dy.isFinite) {
            nodes.add({
              'type': widget.runtimeType.toString(),
              if (key is ValueKey<String>) 'key': key.value,
              if (label != null) 'text': label,
              'x': origin.dx,
              'y': origin.dy,
              'w': render.size.width,
              'h': render.size.height,
            });
          }
        }
      }
      element.visitChildElements(visit);
    }

    final root = WidgetsBinding.instance.rootElement;
    if (root != null) visit(root);
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final axolotl = CatalogPreviewData.characters.firstWhere(
      (e) => e.id == 'axolotl',
    );
    return developer.ServiceExtensionResponse.result(
      jsonEncode({
        'density': view.devicePixelRatio,
        'physicalWidth': view.physicalSize.width,
        'physicalHeight': view.physicalSize.height,
        'characterId': store.characterId,
        'axolotlOwned': store.ownsCatalogEntry(axolotl),
        'axolotlAdProgress': store.rewardedAdProgressFor('axolotl'),
        'simulatedRewardsThisRun': port.completed,
        'errors': errors,
        'sprites': sprites,
        'nodes': nodes,
      }),
    );
  });
  runApp(
    SobraStartup(
      initialize: (onPreferencesReady) async {
        onPreferencesReady((
          languageCode: store.languageCode,
          reducedMotion: store.reducedMotion,
        ));
        return SobraApp(store: store, ads: ads);
      },
    ),
  );
}
