import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/main.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/screens/register_screen.dart';
import 'package:sobra_app/screens/settings_screen.dart';
import 'package:sobra_app/services/daily_reminder.dart';
import 'package:sobra_app/services/sobra_widget_sync.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';
import 'package:sobra_app/widgets/pixel_ui.dart';

import 'support/localizations.dart';

void main() {
  const channel = MethodChannel('com.sobra.app/daily_reminder');
  late SobraStore store;
  late List<MethodCall> calls;
  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'sobra_daily_reminder_permission_offered': true,
    });
    store = await SobraStore.load(now: () => DateTime(2026, 11, 23, 19));
    await store.configureOnboarding(
      budgetCentavos: 500000,
      schedule: const PaySchedule.semiMonthly(),
    );
    await store.completeOnboarding();
    await store.setReducedMotion(true);
    calls = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return switch (call.method) {
            'isEnabled' => true,
            'setEnabled' => call.arguments,
            _ => null,
          };
        });
    await DailyReminder.initialize(store);
  });
  tearDown(() {
    DailyReminder.resetForTesting();
    SobraWidgetSync.destination.value = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  testWidgets(
    'settings shows 20:30 and persists an opt-out through the channel',
    (tester) async {
      useSpanishDevice(tester);
      await tester.pumpWidget(
        SobraScope(
          store: store,
          child: MaterialApp(
            localizationsDelegates: sobraLocalizationsDelegates,
            supportedLocales: sobraSupportedLocales,
            theme: buildSobraTheme(),
            home: const Scaffold(body: SettingsScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final reminder = find.byWidgetPredicate(
        (widget) =>
            widget is PixelSwitch &&
            widget.semanticLabel == 'Recordatorio de la noche',
      );
      await tester.scrollUntilVisible(
        reminder,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('20:30'), findsOneWidget);
      await tester.tap(reminder);
      await tester.pumpAndSettle();
      expect(
        calls.where((call) => call.method == 'setEnabled').single.arguments,
        false,
      );
      expect(tester.widget<PixelSwitch>(reminder).value, false);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('notification destination opens the working expense entry form', (
    tester,
  ) async {
    useSpanishDevice(tester);
    await tester.pumpWidget(SobraApp(store: store));
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    SobraWidgetSync.destination.value = SobraWidgetDestination.register;
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(
      tester.widget<RegisterScreen>(find.byType(RegisterScreen)).initialMode,
      RegisterMode.expense,
    );
    expect(SobraWidgetSync.destination.value, isNull);
    expect(tester.takeException(), isNull);
  });
}
