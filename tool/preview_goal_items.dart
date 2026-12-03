// Android QA entry point. Uses real preferences under an isolated prefix;
// production preferences and the normal lib/main.dart entry point are untouched.
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/main.dart' show SobraApp;
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/startup.dart';

Future<void> main() async {
  if (!kDebugMode) throw StateError('Goal QA is debug-only.');
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setPrefix(
    const String.fromEnvironment(
      'GOAL_QA_PREFIX',
      defaultValue: 'sobra.goalItemsQa.20261116.',
    ),
  );
  // Use the device clock: cash purchases must happen after the cash baseline,
  // rather than sharing an artificial, frozen onboarding timestamp.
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
    await store.setReducedMotion(true);
    store.takePendingXpNotice();
  }
  final errors = <String>[];
  final previousErrorHandler = FlutterError.onError;
  FlutterError.onError = (details) {
    errors.add(details.toString());
    previousErrorHandler?.call(details);
  };
  developer.registerExtension('ext.sobra.goalQaSnapshot', (_, _) async {
    final nodes = <Map<String, Object?>>[];
    var textScale = 1.0;
    void visit(Element element) {
      final widget = element.widget;
      if (widget is Offstage && widget.offstage) return;
      if (widget is Text) {
        textScale = MediaQuery.textScalerOf(element).scale(16) / 16;
      }
      final key = widget.key;
      final label = widget is Text
          ? widget.data ?? widget.textSpan?.toPlainText()
          : widget is EditableText
          ? widget.controller.text
          : widget is IconButton
          ? widget.tooltip
          : null;
      if (key is ValueKey<String> || label != null || widget is TextField) {
        final render = element.findRenderObject();
        if (render is RenderBox && render.hasSize && render.attached) {
          final origin = render.localToGlobal(Offset.zero);
          if (origin.dx.isFinite && origin.dy.isFinite) {
            nodes.add({
              'type': widget.runtimeType.toString(),
              if (key is ValueKey<String>) 'key': key.value,
              'text': ?label,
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
    return developer.ServiceExtensionResponse.result(
      jsonEncode({
        'density': view.devicePixelRatio,
        'textScale': textScale,
        'physicalHeight': view.physicalSize.height,
        'keyboardHeight': view.viewInsets.bottom,
        'today': store.todayRemainingCentavos,
        'budget': store.remainingBudgetCentavos,
        'cash': store.expectedCashCentavos,
        'funding': store.savingsGoalProgressCentavos,
        'available': store.savingsGoalAvailableCentavos,
        'purchased': store.savingsGoalPurchasedCentavos,
        'goal': store.activeSavingsGoal?.toJson(),
        'expenses': store.transactions.map((e) => e.toJson()).toList(),
        'errors': errors,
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
        return SobraApp(store: store);
      },
    ),
  );
}
