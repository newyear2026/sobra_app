import 'package:flutter/widgets.dart';
import 'package:intl/number_symbols.dart';
import 'package:intl/number_symbols_data.dart';

import '../models/currency.dart';
import 'generated/app_localizations.dart';

/// The regional format is independent of the currency selected in the ledger.
enum GulfNumbers {
  uae,
  saudi;

  static GulfNumbers? forLocale(String name) => switch (name) {
    'ar_AE' => uae,
    'ar_SA' => saudi,
    _ => null,
  };

  String digits(String text) => this == saudi
      ? text
            .replaceAll('%', '٪')
            .replaceAllMapped(
              RegExp('[0-9]'),
              (m) => String.fromCharCode(0x0660 + m[0]!.codeUnitAt(0) - 0x30),
            )
      : text;

  String amountDigits(String canonical) => this == saudi
      ? digits(canonical.replaceAll(',', '٬').replaceAll('.', '٫'))
      : canonical;

  String unit(Currency currency) => switch (currency) {
    Currency.aed => 'د.إ.',
    Currency.sar => 'ر.س.',
    _ => currency.code,
  };
}

extension RegionalAppNumbers on AppLocalizations {
  GulfNumbers? get gulfNumbers => GulfNumbers.forLocale(localeName);

  String displayDigits(String text) => gulfNumbers?.digits(text) ?? text;

  String currencyUnit(Currency currency) =>
      gulfNumbers?.unit(currency) ?? currency.code;
}

/// intl 0.20 ships generic Arabic with Latin digits and lacks the Saudi entry.
/// Register the CLDR Saudi number symbols before gen-l10n formats counts.
class SobraLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const SobraLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.delegate.isSupported(locale);

  @override
  Future<AppLocalizations> load(Locale locale) {
    if (locale == const Locale('ar', 'SA')) {
      compactNumberSymbols.putIfAbsent(
        'ar_SA',
        () => compactNumberSymbols['ar']!,
      );
      numberFormatSymbols.putIfAbsent(
        'ar_SA',
        () => const NumberSymbols(
          NAME: 'ar_SA',
          DECIMAL_SEP: '٫',
          GROUP_SEP: '٬',
          PERCENT: '٪\u061c',
          ZERO_DIGIT: '٠',
          PLUS_SIGN: '\u061c+',
          MINUS_SIGN: '\u061c-',
          EXP_SYMBOL: 'أس',
          PERMILL: '؉',
          INFINITY: '∞',
          NAN: 'ليس رقمًا',
          DECIMAL_PATTERN: '#,##0.###',
          SCIENTIFIC_PATTERN: '#E0',
          PERCENT_PATTERN: '#,##0%',
          CURRENCY_PATTERN: '\u200f#,##0.00\u00a0¤',
          DEF_CURRENCY_CODE: 'SAR',
        ),
      );
    }
    return AppLocalizations.delegate.load(locale);
  }

  @override
  bool shouldReload(SobraLocalizationsDelegate old) => false;
}
