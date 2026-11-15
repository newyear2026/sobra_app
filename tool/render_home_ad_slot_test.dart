import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/l10n/generated/app_localizations.dart';
import 'package:sobra_app/models/expense_entry.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/screens/app_shell.dart';
import 'package:sobra_app/services/admob_config.dart';
import 'package:sobra_app/services/native_ad_service.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';
import 'package:sobra_app/widgets/gamification_ui.dart';
import 'package:sobra_app/widgets/savings_goal_card.dart';
import 'package:sobra_app/widgets/sobra_native_ad.dart';
import 'package:sobra_app/widgets/transaction_row.dart';

/// Captures the Inicio column with and without the native slot, so the
/// placement can be judged against the real screen rather than a sketch.
///
/// NOT a live SDK impression: the card carries Google's own small-template
/// reference image in the real, measured frame.
const _directory = 'design/ads/home-slot';
const _reference = 'design/ads/exit-popup-implemented/google-small-reference.png';

/// The phone this is measured on, matching the exit-dialog captures.
const _viewport = Size(390, 844);

Future<void> _loadFonts() async {
  for (final (family, paths) in [
    ('PixelifySans', ['assets/fonts/PixelifySans.ttf']),
    (
      'SobraHangul',
      ['assets/fonts/SobraHangul.ttf', 'assets/fonts/SobraHangul-Bold.ttf'],
    ),
    ('SobraJapanese', ['assets/fonts/SobraJapanese.ttf']),
    ('MaterialIcons', ['fonts/MaterialIcons-Regular.otf']),
  ]) {
    final font = FontLoader(family);
    for (final path in paths) {
      font.addFont(rootBundle.load(path));
    }
    await font.load();
  }
}

Future<SobraStore> _seedStore({required bool countedCash}) async {
  // ignore: invalid_use_of_visible_for_testing_member
  SharedPreferences.setMockInitialValues({});
  final now = DateTime(2026, 11, 12, 10);
  final store = await SobraStore.load(now: () => now);
  // Onboarding itself no longer asks for cash (onboarding_screen.dart:128),
  // so [SobraStore.hasCashBaseline] is false until someone opens the cash
  // screen and counts. That — not a filled-in figure — is the default state.
  await store.configureOnboarding(
    budgetCentavos: 600000,
    cashCentavos: countedCash ? 150000 : null,
    schedule: const PaySchedule.semiMonthly(),
  );
  await store.completeOnboarding();
  await store.takeLaunchGiftNotice();
  for (final (amount, category, note, ago) in [
    (13500, ExpenseCategory.food, '점심 식사', 0),
    (4200, ExpenseCategory.transport, '버스', 1),
    (28000, ExpenseCategory.home, '장보기', 2),
  ]) {
    await store.addExpense(
      amountCentavos: amount,
      category: category,
      note: note,
      occurredAt: now.subtract(Duration(days: ago)),
      paymentMethod: PaymentMethod.cash,
    );
  }
  store.takePendingXpNotice();
  await store.setLanguageCode('ko');
  await store.setReducedMotion(true);
  return store;
}

/// One captured column. [rulerStep] draws the real visible viewport height
/// across the image, so «how far down» is readable rather than guessed.
Widget _column({
  required SobraStore store,
  required NativeAds? ads,
  required Widget? preview,
  double? rulerStep,
}) {
  Widget shell = const AppShell();
  if (ads != null && preview != null) {
    shell = NativeAdPreviewScope(
      preview: preview,
      child: HomeNativeAdScope(ads: ads, child: shell),
    );
  }
  final app = MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildSobraTheme(),
    locale: const Locale('ko'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: SobraScope(store: store, child: shell),
  );
  if (rulerStep == null) return app;
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Stack(
      children: [
        Positioned.fill(child: app),
        for (var screen = 1; screen < 6; screen++)
          Positioned(
            top: rulerStep * screen,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(height: 2, color: const Color(0xCCE5484D)),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      color: const Color(0xCCE5484D),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      child: Text(
                        '$screen번째 화면 끝',
                        style: const TextStyle(
                          // SobraHangul carries no Latin glyphs, so a digit
                          // styled with it alone renders as nothing at all.
                          fontFamily: 'PixelifySans',
                          fontFamilyFallback: ['SobraHangul'],
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
  );
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 700)),
  );
  await tester.pumpAndSettle();
}

Future<void> _write(WidgetTester tester, GlobalKey key, String name) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    await File('$_directory/$name.png').writeAsBytes(data!.buffer.asUint8List());
    image.dispose();
  });
}

/// The bottom padding of the Inicio sliver, which the last row sits inside.
const _listBottomPadding = 28.0;

void main() {
  for (final (name, withAd, countedCash) in [
    ('inicio-today', false, true),
    ('inicio-with-slot', true, true),
    // What a user who has never counted actually sees.
    ('inicio-cash-never-counted', true, false),
  ]) {
    testWidgets('capture the Inicio column: $name', (tester) async {
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await _loadFonts();
      final store = await _seedStore(countedCash: countedCash);
      final preview = withAd
          ? ColoredBox(
              color: Colors.white,
              child: Image.memory(
                File(_reference).readAsBytesSync(),
                fit: BoxFit.contain,
                gaplessPlayback: true,
              ),
            )
          : null;
      NativeAds? ads;
      if (withAd) {
        // Only the SDK flag is set by hand. The visit is left to AppShell,
        // which is the thing under test: Inicio is the tab the shell opens
        // on, so nothing ever transitions into it.
        ads = NativeAds(
          store: store,
          placement: NativeAdPlacement.home,
          graceDays: AdMobConfig.nativeGraceDays,
        )..setSdkReady(true);
        addTearDown(ads.dispose);
      }
      Widget tree({double? rulerStep}) => _column(
        store: store,
        ads: ads,
        preview: preview,
        rulerStep: rulerStep,
      );

      // The shell keeps all five tabs alive in an IndexedStack, so every
      // finder is scoped to Inicio's own scroll view.
      final column = find.byKey(const PageStorageKey('home-scroll'));
      Finder inColumn(Finder matching) =>
          find.descendant(of: column, matching: matching);
      final rows = inColumn(find.byType(MovementRow));
      final slot = inColumn(find.byType(NativeAdFrame));

      // Pass one, the real phone: how much of the column one screen shows
      // once the shell's own navigation bar is taking its share.
      tester.view.physicalSize = _viewport;
      final phone = GlobalKey();
      await tester.pumpWidget(RepaintBoundary(key: phone, child: tree()));
      await _settle(tester);
      final position = tester
          .state<ScrollableState>(inColumn(find.byType(Scrollable)).first)
          .position;
      final visible = position.viewportDimension;
      // ignore: avoid_print
      print('[$name] one ${_viewport.height.toStringAsFixed(0)}pt screen '
          'shows ${visible.toStringAsFixed(1)}pt of the column');
      if (withAd) {
        expect(slot, findsOneWidget, reason: 'AppShell must open the visit');
        await tester.dragUntilVisible(
          slot,
          inColumn(find.byType(Scrollable)).first,
          const Offset(0, -120),
        );
        await tester.pumpAndSettle();
        // ignore: avoid_print
        print('[$name] phone scrolled ${position.pixels.toStringAsFixed(0)}pt '
            'to bring the slot fully on screen');
        await _write(tester, phone, 'phone-slot-on-screen');
      }

      // Pass two, on a viewport tall enough that nothing is left unbuilt.
      // [SliverList.list] builds lazily, so a phone-height pass reports only
      // an ESTIMATED maxScrollExtent — measuring there put the column 231pt
      // out and silently dropped the level strip.
      tester.view.physicalSize = Size(_viewport.width, 4000);
      await tester.pumpWidget(tree());
      await _settle(tester);
      expect(rows, findsNWidgets(3));
      final total = tester.getRect(rows.last).bottom + _listBottomPadding;
      // ignore: avoid_print
      print('[$name] column ${total.toStringAsFixed(1)}pt = '
          '${(total / visible).toStringAsFixed(2)} screens');
      for (final (label, finder) in [
        ('savings card', inColumn(find.byType(SavingsGoalCard))),
        ('level strip', inColumn(find.byType(LevelStrip))),
        (
          countedCash ? 'cash card (counted)' : 'cash card (NEVER COUNTED)',
          inColumn(find.text(countedCash ? '예상 현금' : '현금 미설정')),
        ),
        ('last row', rows.last),
      ]) {
        final rect = tester.getRect(finder.first);
        // ignore: avoid_print
        print('[$name]   $label top ${rect.top.toStringAsFixed(0)}pt '
            '(${(rect.top / visible).toStringAsFixed(2)} screens)');
      }
      if (withAd) {
        expect(slot, findsOneWidget);
        final frame = tester.getRect(slot);
        expect(frame.height, 124);
        // ignore: avoid_print
        print('[$name]   >> AD SLOT top ${frame.top.toStringAsFixed(0)}pt '
            '(${(frame.top / visible).toStringAsFixed(2)} screens), '
            '${(visible - frame.top).toStringAsFixed(0)}pt of it already '
            'on the first screen');
      }

      // Pass three: the whole column in one image, ruled by what one screen
      // of the real phone actually shows.
      tester.view.physicalSize = Size(_viewport.width, total.ceilToDouble());
      final capture = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(key: capture, child: tree(rulerStep: visible)),
      );
      await _settle(tester);
      expect(tester.takeException(), isNull);
      await _write(tester, capture, name);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
