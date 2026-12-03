import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/data/release_notes.dart';
import 'package:sobra_app/main.dart' show SobraApp;
import 'package:sobra_app/models/expense_entry.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/l10n/generated/app_localizations.dart';
import 'package:sobra_app/models/language.dart';
import 'package:sobra_app/screens/release_notes_screen.dart';
import 'package:sobra_app/services/app_version_service.dart';
import 'package:sobra_app/services/release_announcement_service.dart';
import 'package:sobra_app/theme/app_theme.dart';
import 'package:sobra_app/widgets/release_announcement.dart';
import 'package:sobra_app/widgets/release_highlights_dialog.dart';

const _next = ValueKey('release-tour-next');
const _close = ValueKey('release-tour-close');
const _pages = ValueKey('release-tour-pages');

Future<ReleaseAnnouncements> _announcements({bool fresh = false}) async {
  SharedPreferences.setMockInitialValues({
    if (!fresh) 'sobra_notes_announced_version': '1.0.19',
    if (!fresh) 'sobra_notes_read_version': '1.0.19',
  });
  final service = ReleaseAnnouncements(
    preferences: await SharedPreferences.getInstance(),
    versionLoader: () async =>
        const AppVersion(version: '1.0.20', buildNumber: '33'),
  );
  await service.start();
  return service;
}

Future<void> _mount(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  double scale = 1,
  Widget child = const SizedBox(key: ValueKey('anchor')),
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: buildSobraTheme(),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: SobraLanguage.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: Scaffold(body: child),
    ),
  );
}

Future<void> _open(WidgetTester tester, ReleaseAnnouncements service) async {
  unawaited(
    showReleaseAnnouncement(
      tester.element(find.byKey(const ValueKey('anchor'))),
      announcements: service,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('screen reader gets a separate action with a single label', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    try {
      final service = await _announcements();
      await _mount(tester);
      await _open(tester, service);
      final action = find.byKey(
        const ValueKey('release-tour-action-semantics'),
      );
      expect(tester.getSemantics(action).label, 'Next');
      expect(tester.getSemantics(action).rect.height, lessThan(100));
      await tester.tap(find.byKey(_next));
      await tester.pumpAndSettle();
      expect(tester.getSemantics(action).label, 'Done');
    } finally {
      semantics.dispose();
    }
  });
  testWidgets('upgrade opens two pages; Next, swipe back, dots and Done work', (
    tester,
  ) async {
    final service = await _announcements();
    await _mount(tester);
    await _open(tester, service);
    expect(find.text('1 / 2'), findsOneWidget);
    expect(find.text('Everything you want,\none savings goal'), findsOneWidget);
    expect(service.shouldAnnounce, isFalse);
    await tester.tap(find.byKey(_next));
    await tester.pumpAndSettle();
    expect(find.text('2 / 2'), findsOneWidget);
    expect(find.text('Unlock each forever by watching 2 ads'), findsOneWidget);
    await tester.drag(find.byKey(_pages), const Offset(400, 0));
    await tester.pumpAndSettle();
    expect(find.text('1 / 2'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('release-tour-dot-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(_next));
    await tester.pumpAndSettle();
    expect(find.byType(ReleaseHighlightsDialog), findsNothing);
    final restarted = ReleaseAnnouncements(
      preferences: await SharedPreferences.getInstance(),
      versionLoader: () async =>
          const AppVersion(version: '1.0.20', buildNumber: '34'),
    );
    await restarted.start();
    expect(restarted.shouldAnnounce, isFalse);
  });

  testWidgets('closing page one persists and does not reopen on this version', (
    tester,
  ) async {
    final service = await _announcements();
    await _mount(tester);
    await _open(tester, service);
    await tester.tap(find.byKey(_close));
    await tester.pumpAndSettle();
    await _open(tester, service);
    expect(find.byType(ReleaseHighlightsDialog), findsNothing);
    expect(
      (await SharedPreferences.getInstance()).getString(
        'sobra_notes_announced_version',
      ),
      '1.0.20',
    );
  });

  testWidgets('a fresh install does not show the update tour', (tester) async {
    final service = await _announcements(fresh: true);
    await _mount(tester);
    await _open(tester, service);
    expect(find.byType(ReleaseHighlightsDialog), findsNothing);
  });

  testWidgets('Settings can replay the tour after dismissal', (tester) async {
    await _mount(tester, child: const ReleaseNotesScreen());
    final oldPreview = find.byKey(
      const ValueKey('release-notes-preview-1.0.20'),
    );
    // 1.0.22 sits on top now, so 1.0.20's card starts below the fold.
    await tester.scrollUntilVisible(oldPreview, 200);
    await tester.ensureVisible(oldPreview);
    await tester.pumpAndSettle();
    await tester.tap(oldPreview);
    await tester.pumpAndSettle();
    expect(find.byType(ReleaseHighlightsDialog), findsOneWidget);
    expect(find.text('1 / 2'), findsOneWidget);
  });

  for (final locale in SobraLanguage.supportedLocales) {
    testWidgets('1.0.20 upgrade can claim the opening-day gift in $locale', (
      tester,
    ) async {
      // Store a different phone locale to detect accidental device-language copy.
      final phone = Locale(
        locale.languageCode == 'ja' ? 'en' : 'ja',
        locale.countryCode,
      );
      tester.platformDispatcher.localeTestValue = phone;
      tester.platformDispatcher.localesTestValue = [phone];
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      SharedPreferences.setMockInitialValues({
        'sobra_notes_announced_version': '1.0.20',
        'sobra_notes_read_version': '1.0.20',
      });
      final now = DateTime(2026, 11, 30, 12);
      final store = await SobraStore.load(now: () => now);
      await store.configureOnboarding(
        budgetCentavos: 600000,
        schedule: const PaySchedule.semiMonthly(),
      );
      await store.completeOnboarding();
      await store.takeLaunchGiftNotice();
      await store.addExpense(
        amountCentavos: 8500,
        category: ExpenseCategory.values.first,
        note: '',
        occurredAt: now.subtract(const Duration(days: 1)),
        paymentMethod: PaymentMethod.values.first,
      );
      store.takePendingXpNotice();
      await store.takeFirstExpenseGuide();
      await store.setLanguageCode(locale.languageCode);
      await store.setReducedMotion(true);
      final service = ReleaseAnnouncements(
        versionLoader: () async =>
            const AppVersion(version: '1.0.21', buildNumber: '34'),
        preferences: await SharedPreferences.getInstance(),
      );
      await tester.pumpWidget(SobraApp(store: store, announcements: service));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      final tour = find.byType(ReleaseHighlightsDialog);
      final l10n = lookupAppLocalizations(locale);
      expect(Localizations.localeOf(tester.element(tour)), locale);
      Finder inside(Finder finder) =>
          find.descendant(of: tour, matching: finder);
      void checkCopy(List<String> lines) {
        for (final text in lines) {
          expect(inside(find.text(text)), findsOneWidget);
        }
      }

      expect(
        inside(find.image(AssetImage(ReleaseHighlight.christmasGift.asset))),
        findsOneWidget,
      );
      checkCopy([
        l10n.releaseNotesTitle,
        l10n.christmasGiftTitle,
        l10n.releaseTourChristmasOffer,
        l10n.seasonalGiftKeeps,
        l10n.seasonalGiftLockedCharacters,
      ]);
      final action = inside(
        find.byKey(const ValueKey('release-tour-action-semantics')),
      );
      expect(
        tester.widget<Semantics>(action).properties.label,
        l10n.releaseTourNext,
      );
      await tester.tap(find.byKey(_next));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump();
      expect(
        inside(find.image(AssetImage(ReleaseHighlight.christmasHome.asset))),
        findsOneWidget,
      );
      checkCopy([
        l10n.releaseTourChristmasHomeTitle,
        l10n.releaseTourChristmasChoose(l10n.costumeChange),
        l10n.releaseTourChristmasWear(l10n.costumeApply),
        l10n.releaseTourChristmasHome,
      ]);
      expect(
        tester.widget<Semantics>(action).properties.label,
        l10n.seasonalGiftView,
      );
      await tester.tap(find.byKey(_next));
      await tester.pumpAndSettle();
      final claim = find.byKey(const ValueKey('claim-seasonal-costumes'));
      await tester.ensureVisible(claim);
      await tester.tap(claim);
      await tester.pumpAndSettle();
      expect(find.text(l10n.seasonalGiftReceived), findsOneWidget);
      expect(store.ownedCostumeIds, hasLength(13));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
  testWidgets(
    'Christmas preview can be reopened from Settings after the event',
    (tester) async {
      await _mount(tester, child: const ReleaseNotesScreen());
      final christmas = find.byKey(
        const ValueKey('release-notes-preview-1.0.21'),
      );
      await tester.scrollUntilVisible(christmas, 200);
      await tester.ensureVisible(christmas);
      await tester.pumpAndSettle();
      await tester.tap(christmas);
      await tester.pumpAndSettle();
      expect(
        find.image(AssetImage(ReleaseHighlight.christmasGift.asset)),
        findsOneWidget,
      );
      await tester.tap(find.byKey(_next));
      await tester.pumpAndSettle();
      expect(
        find.image(AssetImage(ReleaseHighlight.christmasHome.asset)),
        findsOneWidget,
      );
      expect(
        tester
            .widget<Semantics>(
              find.byKey(const ValueKey('release-tour-action-semantics')),
            )
            .properties
            .label,
        'Done',
      );
    },
  );

  for (final locale in SobraLanguage.supportedLocales) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('$locale pages fit a 320x568 phone at text scale $scale', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final service = await _announcements();
        await _mount(tester, locale: locale, scale: scale);
        await _open(tester, service);
        final l10n = lookupAppLocalizations(locale);
        expect(find.text(l10n.releaseTourGoalsTitle), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.byKey(_next));
        await tester.pumpAndSettle();
        expect(find.text(l10n.releaseTourCompanionTitle), findsOneWidget);
        // The helper may need vertical scrolling, but remains reachable.
        await Scrollable.ensureVisible(
          tester.element(find.text(l10n.releaseTourUnlockHint)),
          alignment: 0.5,
        );
        await tester.pumpAndSettle();
        expect(
          find.text(l10n.releaseTourUnlockHint).hitTestable(),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
        expect(find.byKey(_close).hitTestable(), findsOneWidget);
        expect(find.byKey(_next).hitTestable(), findsOneWidget);
      });
    }
  }
}
