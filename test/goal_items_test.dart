import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:sobra_app/l10n/generated/app_localizations.dart';
import 'package:sobra_app/models/expense_entry.dart';
import 'package:sobra_app/models/income_entry.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/models/savings_goal.dart';
import 'package:sobra_app/screens/register_screen.dart';
import 'package:sobra_app/screens/savings_goal_details_screen.dart';
import 'package:sobra_app/screens/savings_goal_screen.dart';
import 'package:sobra_app/services/goal_product_import.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';

import 'support/localizations.dart';

const _capture = bool.fromEnvironment('CAPTURE_GOAL_ITEMS');
const _captureKey = ValueKey('capture-goal-items');
List<SavingsGoalItem> _items() => [
  SavingsGoalItem(
    id: 'jacket',
    name: '데님 재킷',
    targetCentavos: 120000,
    productUrl: 'https://www.mercadolibre.com.mx/jacket',
    merchantName: 'mercadolibre.com.mx',
  ),
  SavingsGoalItem(
    id: 'flight',
    name: '왕복 항공권',
    targetCentavos: 380000,
    productUrl: 'https://www.vivaaerobus.com/flight',
    merchantName: 'vivaaerobus.com',
  ),
  SavingsGoalItem(id: 'hotel', name: '호텔 3박', targetCentavos: 450000),
];

Future<(SobraStore, void Function(DateTime))> _store({
  bool reset = true,
  int starting = 420000,
}) async {
  if (reset) SharedPreferences.setMockInitialValues({});
  var now = DateTime(2026, 11, 16, 10);
  final store = await SobraStore.load(now: () => now);
  await store.configureOnboarding(
    budgetCentavos: 300000,
    schedule: const PaySchedule.weekly(weeklyPayDay: DateTime.monday),
    cashCentavos: 500000,
  );
  await store.completeOnboarding();
  await store.saveSavingsGoal(
    name: '오아하카 여행',
    targetCentavos: 950000,
    startingCentavos: starting,
    items: _items(),
  );
  now = DateTime(2026, 11, 16, 11);
  return (store, (value) => now = value);
}

Future<ExpenseEntry> _buy(
  SobraStore store, {
  String id = 'jacket',
  int amount = 115000,
  PaymentMethod payment = PaymentMethod.card,
}) => store.recordSavingsGoalItemPurchase(
  goalId: store.activeSavingsGoal!.id,
  itemId: id,
  amountCentavos: amount,
  paymentMethod: payment,
);

class _BreakableStore extends InMemorySharedPreferencesStore {
  _BreakableStore() : super.empty();
  bool fail = false;
  @override
  Future<bool> setValue(String type, String key, Object value) =>
      fail ? Future.value(false) : super.setValue(type, key, value);
}

void main() {
  test(
    'purchase records one expense, spends goal funds, keeps budget and goal',
    () async {
      final (store, _) = await _store();
      final today = store.todayRemainingCentavos;
      final budget = store.remainingBudgetCentavos;
      final cash = store.expectedCashCentavos;
      final goalId = store.activeSavingsGoal!.id;
      final entry = await _buy(store);
      expect(store.activeSavingsGoal!.id, goalId);
      expect(store.completedSavingsGoals, isEmpty);
      expect(store.transactions.single.id, entry.id);
      expect(entry.savingsGoalItemId, 'jacket');
      expect(entry.isOutsideBudget, isTrue);
      expect(entry.note, '데님 재킷');
      expect(store.savingsGoalProgressCentavos, 420000);
      expect(store.savingsGoalPurchasedCentavos, 115000);
      expect(store.savingsGoalAvailableCentavos, 305000);
      expect(store.activeSavingsGoal!.targetCentavos, 945000);
      expect(store.savingsGoalItemAllocatedCentavos('flight'), 305000);
      expect(store.savingsGoalItemAllocatedCentavos('hotel'), 0);
      expect(store.todayRemainingCentavos, today);
      expect(store.remainingBudgetCentavos, budget);
      expect(store.totalSpentCentavos, 0);
      expect(store.expectedCashCentavos, cash);
      expect(store.movements.single.amountCentavos, -115000);
    },
  );

  test('cash purchase, edit, delete and undo stay synchronized', () async {
    final (store, _) = await _store();
    final cash = store.expectedCashCentavos;
    final entry = await _buy(store, payment: PaymentMethod.cash);
    expect(store.expectedCashCentavos, cash - 115000);
    final edited = entry.copyWith(amountCentavos: 110000);
    await store.updateExpense(edited);
    expect(store.savingsGoalAvailableCentavos, 310000);
    expect(store.activeSavingsGoal!.items.first.purchaseCentavos, 110000);
    expect(store.activeSavingsGoal!.targetCentavos, 940000);
    expect(store.expectedCashCentavos, cash - 110000);
    await store.deleteExpense(entry.id);
    expect(store.activeSavingsGoal!.items.first.isPurchased, isFalse);
    expect(store.activeSavingsGoal!.targetCentavos, 950000);
    expect(store.savingsGoalAvailableCentavos, 420000);
    expect(store.expectedCashCentavos, cash);
    await store.restoreExpense(edited);
    expect(store.savingsGoalAvailableCentavos, 310000);
    expect(store.transactions.single.id, entry.id);
    expect(store.expectedCashCentavos, cash - 110000);
    expect(store.totalSpentCentavos, 0);
  });

  test(
    'duplicate and overfunded purchases cannot consume funds twice',
    () async {
      final (store, _) = await _store();
      await _buy(store);
      await expectLater(_buy(store), throwsStateError);
      await expectLater(
        _buy(store, id: 'flight', amount: 305001),
        throwsArgumentError,
      );
      await expectLater(
        store.updateExpense(
          store.transactions.single.copyWith(amountCentavos: 420001),
        ),
        throwsArgumentError,
      );
      expect(store.transactions.length, 1);
      expect(store.savingsGoalAvailableCentavos, 305000);
      await expectLater(
        store.recordSavingsGoalPurchase(
          goalId: store.activeSavingsGoal!.id,
          amountCentavos: 100,
          paymentMethod: PaymentMethod.card,
        ),
        throwsStateError,
      );
    },
  );

  test('simultaneous taps create only one durable purchase', () async {
    final (store, _) = await _store();
    final results = await Future.wait(
      [_buy(store), _buy(store)].map((future) async {
        try {
          await future;
          return true;
        } on StateError {
          return false;
        }
      }),
    );
    expect(results.where((saved) => saved).length, 1);
    expect(store.transactions.length, 1);
    expect(store.savingsGoalAvailableCentavos, 305000);
  });

  test('undo cannot restore a second purchase for the same item', () async {
    final (store, _) = await _store();
    final first = await _buy(store);
    await store.deleteExpense(first.id);
    final second = await _buy(store, amount: 100000);
    await expectLater(store.restoreExpense(first), throwsStateError);
    expect(store.transactions.single.id, second.id);
    expect(store.savingsGoalAvailableCentavos, 320000);
  });

  test(
    'reorder, add, edit and remove change allocation without moving money',
    () async {
      final (store, _) = await _store();
      final id = store.activeSavingsGoal!.id;
      await store.reorderSavingsGoalItems(id, ['hotel', 'flight', 'jacket']);
      expect(store.savingsGoalItemAllocatedCentavos('hotel'), 420000);
      expect(store.savingsGoalItemAllocatedCentavos('jacket'), 0);
      await store.saveSavingsGoalItem(
        goalId: id,
        adding: true,
        item: SavingsGoalItem(
          id: 'draft',
          name: 'Shoes',
          targetCentavos: 149900,
        ),
      );
      expect(store.activeSavingsGoal!.targetCentavos, 1099900);
      final added = store.activeSavingsGoal!.items.last;
      await store.saveSavingsGoalItem(
        goalId: id,
        item: SavingsGoalItem(
          id: added.id,
          name: 'Shoes',
          targetCentavos: 100000,
        ),
      );
      expect(store.activeSavingsGoal!.targetCentavos, 1050000);
      await store.removeSavingsGoalItem(id, added.id);
      expect(store.activeSavingsGoal!.targetCentavos, 950000);
      expect(store.savingsGoalProgressCentavos, 420000);
      expect(store.transactions, isEmpty);
      await expectLater(
        store.reorderSavingsGoalItems(id, ['hotel', 'hotel', 'jacket']),
        throwsArgumentError,
      );
    },
  );

  test('savings corrections cannot make spent money available again', () async {
    final (store, _) = await _store(starting: 0);
    final income = await store.addIncome(
      amountCentavos: 420000,
      kind: IncomeKind.extra,
      note: 'Savings',
      occurredAt: DateTime(2026, 11, 16, 11),
      destination: PaymentMethod.card,
      allocation: IncomeAllocation.savings,
    );
    await _buy(store);
    await store.deleteIncome(income.id);
    expect(store.savingsGoalAvailableCentavos, 0);
    await expectLater(
      _buy(store, id: 'flight', amount: 100),
      throwsArgumentError,
    );
    await store.restoreIncome(income);
    expect(store.savingsGoalAvailableCentavos, 305000);
  });

  test(
    'reload and backup retain item order and exact expense links; forged links rejected',
    () async {
      final (store, _) = await _store();
      await _buy(store);
      final backup = store.exportJson();
      final reloaded = await SobraStore.load(
        now: () => DateTime(2026, 11, 16, 12),
      );
      expect(reloaded.hasStorageError, isFalse);
      expect(reloaded.savingsGoalAvailableCentavos, 305000);
      await reloaded.importBackup(backup);
      expect(reloaded.transactions.single.savingsGoalItemId, 'jacket');
      expect(reloaded.activeSavingsGoal!.items.map((item) => item.id), [
        'jacket',
        'flight',
        'hotel',
      ]);
      final tampered = jsonDecode(backup) as Map<String, dynamic>;
      ((tampered['activeSavingsGoal']['items'] as List).first
              as Map)['purchaseCentavos'] =
          100;
      await expectLater(
        reloaded.importBackup(jsonEncode(tampered)),
        throwsFormatException,
      );
      expect(reloaded.savingsGoalAvailableCentavos, 305000);
    },
  );

  test(
    'single-item schema 12 goal opts in without resetting its funding',
    () async {
      final (store, _) = await _store();
      final json = jsonDecode(store.exportJson()) as Map<String, dynamic>;
      json['schemaVersion'] = 12;
      (json['activeSavingsGoal'] as Map).remove('items');
      await store.importBackup(jsonEncode(json));
      final goal = store.activeSavingsGoal!;
      expect(goal.items, isEmpty);
      await store.saveSavingsGoalItem(
        goalId: goal.id,
        adding: true,
        item: SavingsGoalItem(
          id: 'draft',
          name: 'New item',
          targetCentavos: 10000,
        ),
      );
      expect(store.activeSavingsGoal!.items.first.name, goal.name);
      expect(store.activeSavingsGoal!.targetCentavos, 960000);
      expect(store.savingsGoalProgressCentavos, 420000);
      expect(
        store.activeSavingsGoal!.excludedIncomeIds,
        goal.excludedIncomeIds,
      );
    },
  );

  test(
    'failed storage rolls back purchase, cash, item state and retry',
    () async {
      final prefs = _BreakableStore();
      SharedPreferencesStorePlatform.instance = prefs;
      SharedPreferences.resetStatic();
      addTearDown(SharedPreferences.resetStatic);
      final (store, _) = await _store(reset: false);
      final before = store.exportJson();
      prefs.fail = true;
      await expectLater(
        _buy(store, payment: PaymentMethod.cash),
        throwsA(isA<Exception>()),
      );
      expect(store.exportJson(), before);
      prefs.fail = false;
      await _buy(store, payment: PaymentMethod.cash);
      expect(store.transactions.length, 1);
      expect(store.savingsGoalAvailableCentavos, 305000);
    },
  );

  test(
    'closed cycle budget excludes purchases and archive keeps item records',
    () async {
      final (store, setNow) = await _store(starting: 1000000);
      final id = store.activeSavingsGoal!.id;
      await _buy(store);
      await _buy(store, id: 'flight', amount: 380000);
      await _buy(store, id: 'hotel', amount: 450000);
      expect(store.savingsGoalAvailableCentavos, 55000);
      expect(store.isSavingsGoalComplete, isTrue);
      setNow(DateTime(2026, 11, 23, 11));
      await store.settleCycles();
      expect(store.cycleRecords.single.spentCentavos, 0);
      await store.saveSavingsGoal(
        replacingCompletedGoalId: id,
        name: 'Next',
        targetCentavos: 100000,
        startingCentavos: 55000,
      );
      expect(store.completedSavingsGoals.single.goal.purchasedCentavos, 945000);
      expect(store.savingsGoalAvailableCentavos, 55000);
      final first = store.transactions.first;
      await store.updateExpense(first.copyWith(amountCentavos: 114000));
      expect(store.completedSavingsGoals.single.goal.purchasedCentavos, 944000);
      expect(store.savingsGoalAvailableCentavos, 55000);
      await expectLater(
        store.updateExpense(first.copyWith(amountCentavos: 116000)),
        throwsArgumentError,
      );
    },
  );

  Future<void> pump(
    WidgetTester tester,
    SobraStore store,
    Widget screen, {
    Locale locale = const Locale('ko'),
    double scale = 1,
    Size size = const Size(390, 844),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      SobraScope(
        store: store,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: locale,
          localizationsDelegates: sobraLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: buildSobraTheme(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: RepaintBoundary(key: _captureKey, child: child!),
          ),
          home: screen,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String key) async {
    final finder = find.byKey(ValueKey(key));
    if (finder.evaluate().isEmpty) {
      await tester.scrollUntilVisible(
        finder,
        250,
        scrollable: find.byType(Scrollable).first,
      );
    }
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> capture(WidgetTester tester, String name) async {
    if (!_capture) return;
    await tester.runAsync(() async {
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(_captureKey),
      );
      final image = await boundary.toImage(pixelRatio: 2);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final file = File('output/goal-items-implemented-20261116/$name.png');
      await file.parent.create(recursive: true);
      await file.writeAsBytes(bytes!.buffer.asUint8List());
      image.dispose();
    });
  }

  testWidgets(
    'purchase flow records expense and keeps goal; renders all four stages',
    (tester) async {
      if (_capture) {
        for (final entry in {
          'PixelifySans': ['assets/fonts/PixelifySans.ttf'],
          'SobraHangul': [
            'assets/fonts/SobraHangul.ttf',
            'assets/fonts/SobraHangul-Bold.ttf',
          ],
          'MaterialIcons': ['fonts/MaterialIcons-Regular.otf'],
        }.entries) {
          final loader = FontLoader(entry.key);
          for (final path in entry.value) {
            loader.addFont(rootBundle.load(path));
          }
          await loader.load();
        }
      }
      final (store, _) = await _store();
      final today = store.todayRemainingCentavos;
      await pump(
        tester,
        store,
        SavingsGoalDetailsScreen(goalId: store.activeSavingsGoal!.id),
      );
      await capture(tester, '01-before');
      await tap(tester, 'goal-buy-jacket');
      await tester.enterText(
        find.byKey(const ValueKey('goal-purchase-amount')),
        '1150',
      );
      await tester.pumpAndSettle();
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await capture(tester, '02-record');
      await tap(tester, 'goal-purchase-confirm');
      expect(store.transactions.single.amountCentavos, 115000);
      expect(store.todayRemainingCentavos, today);
      expect(store.activeSavingsGoal, isNotNull);
      expect(find.byKey(const ValueKey('goal-items-summary')), findsOneWidget);
      expect(find.text('\$3,050'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      await capture(tester, '03-after');
      await tap(tester, 'goal-view-ledger');
      expect(find.text('데님 재킷'), findsOneWidget);
      expect(find.text('−\$1,150'), findsOneWidget);
      await capture(tester, '04-ledger');
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('record savings opens a savings-only form and comes back', (
    tester,
  ) async {
    final (store, _) = await _store();
    await store.setReducedMotion(true);
    final before = store.savingsGoalProgressCentavos;
    await pump(
      tester,
      store,
      SavingsGoalDetailsScreen(goalId: store.activeSavingsGoal!.id),
    );
    await tap(tester, 'goal-record-savings');
    final form = find.byType(RegisterScreen);
    expect(form, findsOneWidget);
    final l10n = AppLocalizations.of(tester.element(form));
    // One top bar, named after the button, and no way to turn it into an
    // expense: the goal asked for savings.
    expect(
      find.descendant(of: form, matching: find.text(l10n.goalRecordSavings)),
      findsWidgets,
    );
    expect(find.text(l10n.registerTitle), findsNothing);
    expect(find.text(l10n.registerExpense), findsNothing);
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);

    await tester.enterText(
      find.descendant(of: form, matching: find.byType(TextFormField)).first,
      '500',
    );
    await tester.pump();
    expect(find.byKey(const ValueKey('allocation-cycle')), findsNothing);
    await tap(tester, 'savings-source-newIncome');
    final save = find.byKey(const ValueKey('register-save'));
    await tester.ensureVisible(save);
    await tester.pump();
    await tester.tap(save);
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(find.byType(RegisterScreen), findsNothing);
    expect(store.incomes.single.allocation, IncomeAllocation.savings);
    expect(store.savingsGoalProgressCentavos, before + 50000);
    expect(find.byKey(const ValueKey('record-toast')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'create an item goal, import a link, add manual amount, then save',
    (tester) async {
      final (store, _) = await _store();
      await store.removeSavingsGoal(store.activeSavingsGoal!.id);
      await pump(
        tester,
        store,
        SavingsGoalScreen(
          importProduct: (_, _) async => const GoalProductImport(
            sourceUrl: 'https://shop.example.com/jacket',
            title: 'Jacket',
            priceCentavos: 120000,
            currencyCode: 'MXN',
          ),
        ),
      );
      await tap(tester, 'goal-type-items');
      await tester.enterText(find.byKey(const ValueKey('goal-name')), 'Trip');
      await tap(tester, 'goal-draft-add');
      await tester.enterText(
        find.byKey(const ValueKey('goal-item-link')),
        'https://shop.example.com/jacket',
      );
      await tap(tester, 'goal-item-import');
      await tap(tester, 'goal-item-save');
      expect(
        tester
            .widget<TextField>(
              find.descendant(
                of: find.byKey(const ValueKey('goal-name')),
                matching: find.byType(TextField),
              ),
            )
            .focusNode!
            .hasFocus,
        isFalse,
      );
      expect(tester.testTextInput.isVisible, isFalse);
      await tap(tester, 'goal-draft-add');
      await tester.enterText(
        find.byKey(const ValueKey('goal-item-name')),
        'Hotel',
      );
      await tester.enterText(
        find.byKey(const ValueKey('goal-item-price')),
        '4500',
      );
      await tap(tester, 'goal-item-save');
      await tap(tester, 'goal-save');
      expect(store.activeSavingsGoal!.items.length, 2);
      expect(store.activeSavingsGoal!.targetCentavos, 570000);
      expect(
        store.activeSavingsGoal!.items.first.productUrl,
        'https://shop.example.com/jacket',
      );
      expect(store.activeSavingsGoal!.items.last.productUrl, isNull);
      expect(store.transactions, isEmpty);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'detail and purchase fit small phones with enlarged text in every locale',
    (tester) async {
      final (store, _) = await _store();
      for (final locale in AppLocalizations.supportedLocales) {
        await pump(
          tester,
          store,
          SavingsGoalDetailsScreen(goalId: store.activeSavingsGoal!.id),
          locale: locale,
          size: const Size(320, 640),
          scale: 1.3,
        );
        expect(tester.takeException(), isNull, reason: '$locale detail');
        await tap(tester, 'goal-buy-jacket');
        await tester.ensureVisible(
          find.byKey(const ValueKey('goal-purchase-confirm')),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$locale purchase');
        await tester.pumpWidget(const SizedBox.shrink());
      }
    },
  );
}
