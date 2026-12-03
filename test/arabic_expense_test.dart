import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/l10n/generated/app_localizations.dart';
import 'package:sobra_app/models/currency.dart';
import 'package:sobra_app/models/language.dart';
import 'package:sobra_app/widgets/pixel_ui.dart';
import 'package:sobra_app/screens/first_expense_screen.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';

import 'support/localizations.dart';

void main() {
  for (final (country, currency, input, expectedMinorUnits) in [
    ('AE', Currency.aed, '١٬٢٣٤٫٥٠', 123450),
    ('SA', Currency.sar, '1,234.50', 123450),
  ]) {
    testWidgets('records an Arabic expense in ${currency.code}', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      final store = await SobraStore.load(deviceCountry: country);
      await store.setLanguageCode('ar');
      await store.completeOnboarding();

      await tester.pumpWidget(
        SobraScope(
          store: store,
          child: MaterialApp(
            locale: SobraLanguage.explicitLocale(
              store.languageCode,
              Locale('en', country),
            ),
            localeListResolutionCallback: SobraLanguage.resolveLocales,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: sobraLocalizationsDelegates,
            theme: buildSobraTheme(),
            home: const FirstExpenseScreen(origin: FirstExpenseOrigin.homeCard),
          ),
        ),
      );
      await tester.pump();
      final amount = find.byType(TextField);
      final context = tester.element(amount);
      expect(Directionality.of(context), TextDirection.rtl);
      final copy = AppLocalizations.of(context);
      expect(Localizations.localeOf(context), Locale('ar', country));
      final number = country == 'SA' ? '١٬٢٣٤٫٥٠' : '1,234.50';
      final unit = country == 'SA' ? 'ر.س.' : 'د.إ.';
      expect(copy.currencyUnit(currency), unit);
      expect(
        copy.firstExpenseStepOf(2, 2),
        contains(country == 'SA' ? '٢ من ٢' : '2 من 2'),
      );
      expect(copy.daysCount(15), contains(country == 'SA' ? '١٥' : '15'));
      await tester.enterText(amount, input);
      await tester.pump();
      expect(tester.widget<TextField>(amount).controller!.text, number);
      await tester.tap(find.text(copy.continueLabel));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 450));
      final displayed = '\u200f$number\u00a0$unit\u200f';
      expect(find.text(displayed), findsOneWidget);
      expect(copy.readAmount(currency, displayed), expectedMinorUnits);
      expect(
        copy.money(currency, 100),
        contains(country == 'SA' ? '١٫٠٠' : '1.00'),
      );
      await tester.tap(find.text(copy.firstExpenseSave));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 450));

      final reopened = await SobraStore.load();
      expect(reopened.languageCode, 'ar');
      expect(reopened.currency, currency);
      expect(reopened.transactions.single.amountCentavos, expectedMinorUnits);
    });
  }
}
