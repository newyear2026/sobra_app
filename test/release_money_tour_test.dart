import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/data/release_notes.dart';
import 'package:sobra_app/l10n/generated/app_localizations.dart';
import 'package:sobra_app/main.dart';
import 'package:sobra_app/models/currency.dart';
import 'package:sobra_app/models/expense_entry.dart';
import 'package:sobra_app/models/language.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/screens/release_notes_screen.dart';
import 'package:sobra_app/services/app_version_service.dart';
import 'package:sobra_app/services/release_announcement_service.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';
import 'package:sobra_app/widgets/cat_sprite.dart';
import 'package:sobra_app/widgets/release_announcement.dart';
import 'package:sobra_app/widgets/release_highlights_dialog.dart';

const _capture = bool.fromEnvironment('CAPTURE_MONEY_TOUR');
const _picture = ValueKey('money-tour-picture');
const _version = AppVersion(version: '1.0.22', buildNumber: '37');
final next = find.byKey(const ValueKey('release-tour-next'));
final close = find.byKey(const ValueKey('release-tour-close'));
final tour = find.byType(ReleaseHighlightsDialog);

Future<void> _snap(WidgetTester tester, String name) async {
  if (!_capture) return;
  final context = tester.element(tour);
  final images = {
    for (final image in tester.widgetList<Image>(find.byType(Image)))
      image.image,
    for (final sprite in tester.widgetList<CharacterSprite>(
      find.byType(CharacterSprite),
    ))
      AssetImage(sprite.asset),
  };
  await tester.runAsync(() async {
    await Future.wait([
      for (final provider in images) precacheImage(provider, context),
    ]);
  });
  await tester.pumpAndSettle();
  await tester.runAsync(() async {
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(_picture),
    );
    final bitmap = await boundary.toImage(pixelRatio: 2);
    final data = await bitmap.toByteData(format: ui.ImageByteFormat.png);
    final file = File('output/update-tour-1022/$name.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(data!.buffer.asUint8List());
    bitmap.dispose();
  });
}

Future<ReleaseAnnouncements> _service() async => ReleaseAnnouncements(
  preferences: await SharedPreferences.getInstance(),
  versionLoader: () async => _version,
);

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  if (_capture) {
    setUpAll(() async {
      for (final font in {
        'PixelifySans': ['assets/fonts/PixelifySans.ttf'],
        'SobraHangul': [
          'assets/fonts/SobraHangul.ttf',
          'assets/fonts/SobraHangul-Bold.ttf',
        ],
        'MaterialIcons': ['fonts/MaterialIcons-Regular.otf'],
      }.entries) {
        final loader = FontLoader(font.key);
        for (final path in font.value) {
          loader.addFont(rootBundle.load(path));
        }
        await loader.load();
      }
    });
  }

  testWidgets(
    'the upgrade opens the coffee and savings examples once without changing the ledger',
    (tester) async {
      _size(tester, const Size(390, 844));
      SharedPreferences.setMockInitialValues({
        'sobra_notes_announced_version': '1.0.21',
        'sobra_notes_read_version': '1.0.21',
      });
      final now = DateTime(2026, 12, 3, 12);
      final store = await SobraStore.load(now: () => now);
      await store.configureOnboarding(
        budgetCentavos: 77000,
        schedule: const PaySchedule.weekly(),
      );
      await store.completeOnboarding();
      await store.takeLaunchGiftNotice();
      await store.grantCatalogEntries({'michi', 'poodle'});
      await store.addExpense(
        amountCentavos: 1300,
        category: ExpenseCategory.food,
        note: '',
        occurredAt: now.subtract(const Duration(days: 1)),
        paymentMethod: PaymentMethod.card,
      );
      store.takePendingXpNotice();
      await store.takeFirstExpenseGuide();
      await store.setLanguageCode('ko');
      await store.setCurrency(Currency.usd);
      await store.setReducedMotion(true);
      final service = await _service();
      final before = (
        store.remainingBudgetCentavos,
        store.savedThisCycleCentavos,
        store.transactions.length,
      );
      await tester.pumpWidget(
        RepaintBoundary(
          key: _picture,
          child: SobraApp(store: store, announcements: service),
        ),
      );
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(tour, findsOneWidget);
      Finder inside(Finder f) => find.descendant(of: tour, matching: f);
      expect(
        inside(find.image(AssetImage(ReleaseHighlight.expenseBalance.asset))),
        findsOneWidget,
      );
      expect(inside(find.text(r'$100')), findsOneWidget);
      expect(inside(find.text(r'$95')), findsOneWidget);
      expect(inside(find.text(r'−$5')), findsOneWidget);
      expect(inside(find.text('1 / 2')), findsOneWidget);
      await _snap(tester, '01-expense-ko');
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(
        inside(find.image(AssetImage(ReleaseHighlight.savingsSources.asset))),
        findsOneWidget,
      );
      expect(inside(find.text(r'$1,000')), findsOneWidget);
      expect(inside(find.text(r'$800')), findsOneWidget);
      expect(inside(find.text('내 목표')), findsOneWidget);
      expect(inside(find.text('저축 기록하기')), findsOneWidget);
      expect(inside(find.text('2 / 2')), findsOneWidget);
      await _snap(tester, '02-savings-ko');
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(tour, findsNothing);
      expect((
        store.remainingBudgetCentavos,
        store.savedThisCycleCentavos,
        store.transactions.length,
      ), before);
      final restart = await _service();
      await restart.start();
      expect(restart.shouldAnnounce, isFalse);
      expect(restart.giftCardDue(canClaim: true, now: now), isFalse);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'first install skips the tour, then Settings replays it from the beginning',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final service = await _service();
      await service.start();
      expect(service.shouldAnnounce, isFalse);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: SobraLanguage.supportedLocales,
          locale: const Locale('ko'),
          theme: buildSobraTheme(),
          home: const ReleaseNotesScreen(currentVersion: _version),
        ),
      );
      await tester.pumpAndSettle();
      final button = find.byKey(const ValueKey('release-notes-preview-1.0.22'));
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.text('커피 한 잔'), findsOneWidget);
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(find.text('확인했어요'), findsOneWidget);
      await tester.tap(close);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.text('1 / 2'), findsOneWidget);
      await tester.tap(close);
      await tester.pumpAndSettle();
      expect(tour, findsNothing);
    },
  );

  for (final locale in SobraLanguage.supportedLocales) {
    testWidgets(
      'large text on small phones keeps both pages reachable in $locale',
      (tester) async {
        _size(tester, const Size(320, 568));
        SharedPreferences.setMockInitialValues({
          'sobra_notes_announced_version': '1.0.21',
        });
        final service = await _service();
        await service.start();
        final store = await SobraStore.load(now: () => DateTime(2026, 12, 3));
        await store.setCurrency(
          Currency.forCountry(locale.countryCode ?? 'KR'),
        );
        await tester.pumpWidget(
          SobraScope(
            store: store,
            child: MaterialApp(
              locale: locale,
              theme: buildSobraTheme(),
              supportedLocales: SobraLanguage.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(2)),
                child: child!,
              ),
              home: const Scaffold(body: SizedBox(key: ValueKey('open'))),
            ),
          ),
        );
        await tester.pumpAndSettle();
        unawaited(
          showReleaseAnnouncement(
            tester.element(find.byKey(const ValueKey('open'))),
            announcements: service,
          ),
        );
        await tester.pumpAndSettle();
        final messages = AppLocalizations.of(tester.element(tour));
        for (final hint in [
          messages.releaseTourExpenseHint,
          messages.goalRecordSavings,
        ]) {
          await Scrollable.ensureVisible(
            tester.element(find.text(hint)),
            alignment: .5,
          );
          await tester.pumpAndSettle();
          expect(find.text(hint).hitTestable(), findsOneWidget);
          expect(next.hitTestable(), findsOneWidget);
          expect(close.hitTestable(), findsOneWidget);
          expect(tester.takeException(), isNull);
          await tester.tap(next);
          await tester.pumpAndSettle();
        }
        expect(tour, findsNothing);
      },
    );
  }
}
