// Render the production dialog, with both pages visible for design review.
// flutter test tool/preview_release_highlights_test.dart --update-goldens
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sobra_app/data/release_notes.dart';
import 'package:sobra_app/l10n/generated/app_localizations.dart';
import 'package:sobra_app/theme/app_theme.dart';
import 'package:sobra_app/widgets/release_highlights_dialog.dart';

Future<void> _loadFonts() async {
  for (final (family, files) in [
    ('PixelifySans', ['assets/fonts/PixelifySans.ttf']),
    (
      'SobraHangul',
      ['assets/fonts/SobraHangul.ttf', 'assets/fonts/SobraHangul-Bold.ttf'],
    ),
    ('SobraJapanese', ['assets/fonts/SobraJapanese.ttf']),
    ('MaterialIcons', ['fonts/MaterialIcons-Regular.otf']),
  ]) {
    final loader = FontLoader(family);
    for (final file in files) {
      loader.addFont(rootBundle.load(file));
    }
    await loader.load();
  }
}

void main() {
  final version = const String.fromEnvironment(
    'PREVIEW_VERSION',
    defaultValue: '1.0.21',
  );
  final note = releaseNotes.singleWhere((n) => n.version == version);
  for (final locale in ['ko', 'es', 'en', 'pt', 'ja', 'de', 'fr']) {
    testWidgets('production release pages in $locale', (tester) async {
      tester.view.physicalSize = const Size(840, 820);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await _loadFonts();
      await tester.pumpWidget(
        RepaintBoundary(
          key: const ValueKey('preview-board'),
          child: Row(
            textDirection: TextDirection.ltr,
            children: [
              for (var i = 0; i < 2; i++)
                Expanded(
                  child: MaterialApp(
                    debugShowCheckedModeBanner: false,
                    locale: Locale(locale),
                    theme: buildSobraTheme(),
                    localizationsDelegates:
                        AppLocalizations.localizationsDelegates,
                    supportedLocales: AppLocalizations.supportedLocales,
                    home: Scaffold(
                      backgroundColor: AppColors.ink,
                      body: ReleaseHighlightsDialog(note: note),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
      await tester.runAsync(() async {
        final context = tester.element(
          find.byType(ReleaseHighlightsDialog).first,
        );
        for (final highlight in note.highlights) {
          await precacheImage(AssetImage(highlight.asset), context);
        }
      });
      await tester.pumpAndSettle();
      await tester.drag(find.byType(PageView).last, const Offset(-350, 0));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byKey(const ValueKey('preview-board')),
        matchesGoldenFile('../design/update/$version/preview-$locale.png'),
      );
    });
  }
}
