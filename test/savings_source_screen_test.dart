import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/l10n/generated/app_localizations.dart';
import 'package:sobra_app/models/currency.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/screens/register_screen.dart';
import 'package:sobra_app/screens/savings_goal_details_screen.dart';
import 'package:sobra_app/screens/savings_goal_screen.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';
import 'package:sobra_app/widgets/pixel_ui.dart';
import 'support/localizations.dart';

const _capture = bool.fromEnvironment('CAPTURE_SAVINGS_SOURCE');
const _boundary = ValueKey('source-capture');

Future<void> _shot(WidgetTester tester, String name) async {
  if (!_capture) return;
  await tester.runAsync(() async {
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(_boundary),
    );
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('output/savings-source-flutter-20261203/$name.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes!.buffer.asUint8List());
    image.dispose();
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  if (_capture) {
    setUpAll(() async {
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
    });
  }
  late SobraStore store;
  late String goalId;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    store = await SobraStore.load(now: () => DateTime(2026, 12, 3, 14));
    await store.configureOnboarding(
      budgetCentavos: 100000,
      cashCentavos: 20000,
      schedule: const PaySchedule.monthly(monthlyPayDay: 1),
    );
    await store.completeOnboarding();
    await store.setCurrency(Currency.usd);
    await store.setReducedMotion(true);
    goalId = (await store.saveSavingsGoal(
      name: '여행',
      targetCentavos: 50000,
      startingCentavos: 0,
    )).id;
  });

  Future<void> pump(
    WidgetTester tester,
    Widget home, {
    Locale locale = const Locale('ko'),
    bool small = false,
  }) async {
    tester.view.physicalSize = small
        ? const Size(320, 640)
        : const Size(390, 844);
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
            ).copyWith(textScaler: TextScaler.linear(small ? 1.3 : 1)),
            child: RepaintBoundary(key: _boundary, child: child!),
          ),
          home: home,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder key(String name) => find.byKey(ValueKey(name));
  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> enter(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextFormField).first, text);
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
  }

  Future<void> save(WidgetTester tester) async {
    final button = key('register-save');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> yesterday(WidgetTester tester) async {
    await tap(tester, key('register-date'));
    await tester.tap(find.text('2').last);
    await tester.pumpAndSettle();
    final ok = MaterialLocalizations.of(
      tester.element(find.byType(DatePickerDialog)),
    ).okButtonLabel;
    await tap(tester, find.text(ok));
  }

  testWidgets(
    'goal source must be explicit, updates budget preview, refuses excess, saves once',
    (tester) async {
      await pump(tester, SavingsGoalDetailsScreen(goalId: goalId));
      await tap(tester, key('goal-record-savings'));
      await enter(tester, '200');
      expect(
        tester.widget<PixelButton>(key('register-save')).onPressed,
        isNull,
      );
      expect(key('allocation-cycle'), findsNothing);
      await _shot(tester, 'choose');
      await tap(tester, key('savings-source-newIncome'));
      expect(find.text('40%'), findsOneWidget);
      expect(tester.widget<Text>(key('savings-remaining')).data, r'$1,000');
      await _shot(tester, 'income');
      await tap(tester, key('savings-source-budget'));
      expect(tester.widget<Text>(key('savings-remaining')).data, r'$800');
      await _shot(tester, 'budget');
      await enter(tester, '1001');
      expect(key('savings-error'), findsOneWidget);
      expect(
        tester.widget<PixelButton>(key('register-save')).onPressed,
        isNull,
      );
      await _shot(tester, 'limit');
      await enter(tester, '200');
      await save(tester);
      expect(find.byType(RegisterScreen), findsNothing);
      expect(store.incomes.single.isBudgetTransfer, isTrue);
      expect(store.savingsGoalProgressCentavos, 20000);
      expect(store.remainingBudgetCentavos, 80000);
      expect(store.totalSpentCentavos, 0);
      expect(tester.takeException(), isNull);
    },
  );
  for (final dedicated in [true, false]) {
    testWidgets(
      'pre-goal date explains general savings and does not promise 40% (dedicated=$dedicated)',
      (tester) async {
        if (dedicated) {
          await pump(
            tester,
            SavingsGoalScreen(existing: store.activeSavingsGoal),
          );
          await tap(tester, find.text('저축 기록하기'));
          expect(key('allocation-cycle'), findsNothing);
          await tap(tester, key('savings-source-newIncome'));
        } else {
          await pump(
            tester,
            Scaffold(
              body: RegisterScreen(
                initialMode: RegisterMode.income,
                onSaved: () {},
              ),
            ),
          );
          expect(key('allocation-cycle'), findsOneWidget);
          await tap(tester, key('allocation-savings'));
        }
        await enter(tester, '200');
        await yesterday(tester);
        expect(key('savings-before-goal'), findsOneWidget);
        expect(find.textContaining('40%'), findsNothing);
        expect(find.text('일반 저축으로만 기록하기'), findsOneWidget);
        await tester.ensureVisible(key('register-save'));
        await tester.pumpAndSettle();
        if (dedicated) await _shot(tester, 'before-goal');
        await save(tester);
        expect(store.savedThisCycleCentavos, 20000);
        expect(store.savingsGoalProgressCentavos, 0);
        expect(store.remainingBudgetCentavos, 100000);
        expect(tester.takeException(), isNull);
      },
    );
  }
  testWidgets(
    'both sources fit narrow screens with enlarged type in every locale',
    (tester) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await pump(
          tester,
          Scaffold(
            body: RegisterScreen(goalId: goalId, onSaved: () {}),
          ),
          locale: locale,
          small: true,
        );
        await enter(tester, '200');
        await tap(tester, key('savings-source-newIncome'));
        await tap(tester, find.byType(ExpansionTile));
        await tap(tester, key('savings-source-budget'));
        expect(tester.takeException(), isNull, reason: '$locale');
      }
    },
  );
}
