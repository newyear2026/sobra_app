import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'support/localizations.dart';
import 'package:sobra_app/main.dart';
import 'package:sobra_app/models/cash_reconciliation.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/screens/settlement_screen.dart';
import 'package:sobra_app/screens/xp_history_screen.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';

void main() {
  void usePhoneSize(WidgetTester tester) {
    tester.view.physicalSize = const Size(520, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('XP history shows persisted reasons and totals', (tester) async {
    useSpanishDevice(tester);
    usePhoneSize(tester);
    var now = DateTime(2026, 9, 2, 10);
    SharedPreferences.setMockInitialValues({});
    final store = await SobraStore.load(now: () => now);
    await store.configureOnboarding(
      budgetCentavos: 700000,
      schedule: const PaySchedule.weekly(),
      cashCentavos: 200000,
    );
    await store.completeOnboarding();
    await store.reconcileCashCount(
      actualCentavos: 200000,
      resolution: CashResolution.correction,
    );
    store.takePendingXpNotice();

    await tester.pumpWidget(
      SobraScope(
        store: store,
        child: MaterialApp(
          localizationsDelegates: sobraLocalizationsDelegates,
          supportedLocales: sobraSupportedLocales,
          theme: buildSobraTheme(),
          home: const XpHistoryScreen(),
        ),
      ),
    );

    expect(find.text('Tu progreso'), findsOneWidget);
    expect(find.text('Michi curioso'), findsOneWidget);
    expect(find.text('25 XP totales'), findsOneWidget);
    expect(find.text('Conteo de efectivo'), findsOneWidget);
    expect(find.text('+25 XP'), findsOneWidget);
    expect(find.text('Ver cálculo'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('XP progress opens from home and is absent from settings', (
    tester,
  ) async {
    useSpanishDevice(tester);
    usePhoneSize(tester);
    SharedPreferences.setMockInitialValues({});
    final store = await SobraStore.load();
    await store.configureOnboarding(
      budgetCentavos: 700000,
      schedule: const PaySchedule.weekly(),
      cashCentavos: 200000,
    );
    await store.completeOnboarding();

    await tester.pumpWidget(SobraApp(store: store));

    await tester.tap(find.text('Michi curioso'));
    await tester.pumpAndSettle();
    expect(find.text('Tu progreso'), findsOneWidget);

    await tester.tap(find.byTooltip('Volver'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await tester.tap(find.text('Mi Sobrita'));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Niveles y XP'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('cycle XP rows expose their calculation', (tester) async {
    useSpanishDevice(tester);
    usePhoneSize(tester);
    var now = DateTime(2026, 9, 1, 9);
    SharedPreferences.setMockInitialValues({});
    final store = await SobraStore.load(now: () => now);
    await store.configureOnboarding(
      budgetCentavos: 700000,
      schedule: PaySchedule.irregular(
        planningHorizonDays: 7,
        irregularCycleStart: DateTime(2026, 9, 1),
      ),
    );
    await store.completeOnboarding();
    now = DateTime(2026, 9, 8, 8);
    await store.settleCycles();
    store.takePendingXpNotice();

    await tester.pumpWidget(
      SobraScope(
        store: store,
        child: MaterialApp(
          localizationsDelegates: sobraLocalizationsDelegates,
          supportedLocales: sobraSupportedLocales,
          theme: buildSobraTheme(),
          home: const XpHistoryScreen(),
        ),
      ),
    );
    await tester.tap(find.text('Ver cálculo').first);
    await tester.pumpAndSettle();

    expect(find.text('Cómo se calculó'), findsOneWidget);
    expect(find.text('Presupuesto'), findsOneWidget);
    expect(find.text('XP acreditado'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('saving an eligible cash count shows immediate XP feedback', (
    tester,
  ) async {
    useSpanishDevice(tester);
    usePhoneSize(tester);
    final now = DateTime(2026, 9, 2, 10);
    SharedPreferences.setMockInitialValues({});
    final store = await SobraStore.load(now: () => now);
    await store.configureOnboarding(
      budgetCentavos: 700000,
      schedule: const PaySchedule.weekly(),
      cashCentavos: 200000,
    );
    await store.completeOnboarding();

    await tester.pumpWidget(SobraApp(store: store));
    await tester.tap(find.text('Movim.'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await tester.tap(find.text('Efectivo estimado'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    await tester.enterText(find.byType(TextField).first, '2000');
    await tester.pump();
    await tester.tap(find.text('Guardar conteo'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Conteo de efectivo guardado'), findsOneWidget);
    expect(find.text('+25 XP'), findsOneWidget);
    expect(store.totalXp, 25);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a settlement completed before startup announces its total XP', (
    tester,
  ) async {
    useSpanishDevice(tester);
    usePhoneSize(tester);
    var now = DateTime(2026, 9, 1, 9);
    SharedPreferences.setMockInitialValues({});
    final store = await SobraStore.load(now: () => now);
    await store.configureOnboarding(
      budgetCentavos: 700000,
      schedule: PaySchedule.irregular(
        planningHorizonDays: 7,
        irregularCycleStart: DateTime(2026, 9, 1),
      ),
    );
    await store.completeOnboarding();
    now = DateTime(2026, 9, 8, 8);
    await store.settleCycles();

    await tester.pumpWidget(SobraApp(store: store));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // A green cycle opens the goal popup over Inicio. It still announces
    // the cycle's XP, and links to the full summary. Inicio's room keeps
    // animating, so the test steps time instead of settling.
    await tester.pump(const Duration(milliseconds: 400));
    expect(
      find.byKey(const ValueKey('goal-allocation-dialog')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('goal-allocation-xp')), findsOneWidget);
    expect(find.text('+130 XP'), findsOneWidget);
    expect(find.byType(SettlementScreen), findsNothing);

    final details = find.byKey(const ValueKey('goal-allocation-details'));
    await tester.ensureVisible(details);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(details);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byKey(const ValueKey('goal-allocation-dialog')), findsNothing);
    expect(find.byType(SettlementScreen), findsOneWidget);
    expect(find.text('Ciclo cerrado'), findsOneWidget);
    expect(find.text('+130 XP'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a green cycle with nothing left to assign shows the summary', (
    tester,
  ) async {
    useSpanishDevice(tester);
    usePhoneSize(tester);
    var now = DateTime(2026, 9, 1, 9);
    SharedPreferences.setMockInitialValues({});
    final store = await SobraStore.load(now: () => now);
    await store.configureOnboarding(
      budgetCentavos: 700000,
      schedule: PaySchedule.irregular(
        planningHorizonDays: 7,
        irregularCycleStart: DateTime(2026, 9, 1),
      ),
    );
    await store.completeOnboarding();
    now = DateTime(2026, 9, 8, 8);
    await store.settleCycles();
    // The popup was already answered (say, from Movimientos) before the
    // XP notice was shown: the close must not pass in silence.
    await store.acknowledgeSavingsGoalCyclePrompt(
      store.cycleRecords.single.start,
    );
    expect(store.pendingSavingsGoalCycle, isNull);
    expect(store.pendingXpNotice, isNotNull);

    await tester.pumpWidget(SobraApp(store: store));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(SettlementScreen), findsOneWidget);
    expect(find.text('+130 XP'), findsOneWidget);
    expect(find.byKey(const ValueKey('goal-allocation-dialog')), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
