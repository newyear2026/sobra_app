import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sobra_app/models/currency.dart';
import 'package:sobra_app/widgets/pixel_ui.dart';

TextEditingValue _at(String text, [int? caret]) => TextEditingValue(
  text: text,
  selection: TextSelection.collapsed(offset: caret ?? text.length),
);

/// What the field holds after [keys] are pressed one at a time.
TextEditingValue _typing(String keys, [Currency currency = Currency.mxn]) {
  final formatter = AmountInputFormatter(currency);
  var value = const TextEditingValue();
  for (final key in keys.split('')) {
    final caret = value.selection.end < 0
        ? value.text.length
        : value.selection.end;
    value = formatter.formatEditUpdate(
      value,
      _at(
        value.text.substring(0, caret) + key + value.text.substring(caret),
        caret + 1,
      ),
    );
  }
  return value;
}

/// What the field holds after [text] arrives whole, as a paste does.
String _pasting(String text, [Currency currency = Currency.mxn]) =>
    AmountInputFormatter(
      currency,
    ).formatEditUpdate(const TextEditingValue(), _at(text)).text;

void main() {
  group('amount field', () {
    test(
      'Gulf currencies accept Arabic and Latin digits down to one hundredth',
      () {
        for (final currency in [Currency.aed, Currency.sar]) {
          expect(_typing('١٢٫٥٠', currency).text, '12.50');
          expect(_typing('١٬٢٣٤٫٥٦', currency).text, '1,234.56');
          expect(_pasting('۱٬۲۳۴٫۵۶', currency), '1,234.56');
          for (final input in ['١٬٢٣٤٫٥٦', '۱٬۲۳۴٫۵۶', '1,234.56']) {
            expect(parseAmount(currency, input), 123456);
          }
          expect(formatMoney(currency, 123456), '1,234.56 ${currency.code}');
        }
      },
    );

    test('a separator typed over and over stays one decimal point', () {
      // 9,,,, used to reach the store as nine pesos with nobody the wiser.
      expect(_typing('9,,,,').text, '9.');
      expect(_typing('9..5').text, '9.5');
      expect(parseAmount(Currency.mxn, _typing('9,,,,').text), 900);
    });

    test('only digits and one separator survive being typed', () {
      expect(_typing('9abc').text, '9');
      expect(_typing(r'$9').text, '9');
      expect(_typing('€9').text, '9');
      expect(_typing('1e3').text, '13');
    });

    test('grouping is placed, not typed', () {
      expect(_typing('1234567').text, '1,234,567');
      // A fifth digit on 1,234 is a ten-thousand, not the centavos of a peso.
      expect(_typing('12345').text, '12,345');
      expect(_typing('0009').text, '9');
    });

    test('the separator key starts the centavos wherever it lands', () {
      expect(_typing('9,5').text, '9.5');
      expect(_typing('.5').text, '0.5');
      final typed = _typing('9.');
      expect(typed.text, '9.');
      expect(typed.selection.end, 2, reason: 'the caret waits past the point');
    });

    test('a third centavo digit is refused rather than rounded in', () {
      expect(_typing('9.999').text, '9.99');
      expect(_pasting('0.001'), '0.00');
    });

    test('a figure wider than the field is refused whole', () {
      expect(_typing('1234567890123').text, '123,456,789,012');
      expect(_pasting('99999999999999999999'), '');
    });

    test('a pasted figure keeps its value and loses its decoration', () {
      expect(_pasting(r'$1,200.50 MXN'), '1,200.50');
      expect(_pasting('€1,200.50 EUR'), '1,200.50');
      expect(_pasting('1,000,000'), '1,000,000');
      expect(_pasting('1,200'), '1,200');
      expect(_pasting('1.234,56'), '1,234.56');
      expect(_pasting('12,34'), '12.34');
    });

    test('what the field shows is what gets registered', () {
      for (final keys in ['9,,,,', '1234567', '9.999', '.5', '12345']) {
        final shown = _typing(keys).text;
        expect(
          parseAmount(Currency.mxn, shown),
          isNotNull,
          reason: '$keys shows $shown, which must read back',
        );
      }
    });

    test('a field opens on the figure it holds, centavos and all', () {
      expect(amountFieldText(Currency.mxn, 120050), '1,200.50');
      expect(amountFieldText(Currency.mxn, 600000), '6,000');
      expect(amountFieldText(Currency.mxn, 5), '0.05');
      expect(
        parseAmount(Currency.mxn, amountFieldText(Currency.mxn, 120050)),
        120050,
      );
    });
  });

  // The yen has no subdivision anybody spends, so the field has no decimals
  // to offer and the store keeps counting hundredths behind it.
  // Colombia, Argentina, Chile, Brazil and the euro write 1.234,56. The field
  // groups with points there, and either key still starts the decimals.
  group('amount field in a currency written with a decimal comma', () {
    test('grouping is placed with points', () {
      expect(_typing('1234567', Currency.ars).text, '1.234.567');
      expect(_typing('12345', Currency.eur).text, '12.345');
    });

    test('either separator key starts the decimals', () {
      expect(_typing('1234,5', Currency.ars).text, '1.234,5');
      expect(_typing('1234.5', Currency.ars).text, '1.234,5');
      expect(_typing('9,,,,', Currency.brl).text, '9,');
    });

    test('what the field shows is what gets registered', () {
      expect(
        parseAmount(Currency.ars, _typing('1234,56', Currency.ars).text),
        123456,
      );
      expect(parseAmount(Currency.ars, '1.200'), 120000);
      expect(parseAmount(Currency.ars, '1.234,56'), 123456);
      expect(parseAmount(Currency.eur, '9,99'), 999);
      // Finer than a centavo is still refused, in either shape.
      expect(parseAmount(Currency.ars, '9,999'), isNull);
    });

    test('a pasted figure keeps its value in either shape', () {
      expect(_pasting(r'$1.234,56 ARS', Currency.ars), '1.234,56');
      expect(_pasting(r'$1,234.56', Currency.ars), '1.234,56');
      expect(_pasting('15.000', Currency.clp), '15.000');
    });

    // The one that matters most: $15.000 CLP is fifteen thousand pesos.
    test('a Chilean or Colombian thousand is a thousand', () {
      expect(_typing('15000', Currency.clp).text, '15.000');
      expect(parseAmount(Currency.clp, '15.000'), 1500000);
      expect(parseAmount(Currency.cop, '1.500.000'), 150000000);
      // No decimals in the peso: a separator typed is ignored, as in the yen.
      expect(_typing('150,5', Currency.clp).text, '1.505');
      expect(_typing('150.5', Currency.clp).text, '1.505');
    });
  });

  group('amount field in a currency with no decimals', () {
    test('a separator never becomes a decimal point', () {
      expect(_typing('9.5', Currency.jpy).text, '95');
      expect(_typing('9,5', Currency.jpy).text, '95');
      expect(_typing('9,,,,', Currency.jpy).text, '9');
      expect(_typing('.5', Currency.jpy).text, '5');
    });

    test('the caret stays behind the digits a separator did not add', () {
      final typed = _typing('9.', Currency.jpy);
      expect(typed.text, '9');
      expect(typed.selection.end, 1);
    });

    test(
      'grouping is still placed, and a paste still loses its decoration',
      () {
        expect(_typing('1234567', Currency.jpy).text, '1,234,567');
        expect(_pasting('¥1,200 JPY', Currency.jpy), '1,200');
        expect(_pasting('1,200.50', Currency.jpy), '1,200');
      },
    );

    test('what the field shows registers as whole units of hundredths', () {
      expect(parseAmount(Currency.jpy, '1,200'), 120000);
      expect(
        parseAmount(Currency.jpy, _typing('9.5', Currency.jpy).text),
        9500,
      );
      // Nothing finer than a yen, for a figure that arrived past the field.
      expect(parseAmount(Currency.jpy, '1200.50'), isNull);
    });

    test('the won behaves the same way, being the other one', () {
      expect(_typing('9.5', Currency.krw).text, '95');
      expect(parseAmount(Currency.krw, '6,000'), 600000);
      expect(parseAmount(Currency.krw, '6000.50'), isNull);
      expect(amountFieldText(Currency.krw, 600000), '6,000');
    });

    test('a field opens on whole units, rounding what it cannot show', () {
      expect(amountFieldText(Currency.jpy, 120000), '1,200');
      // Only a figure relabelled out of a currency with decimals has any, and
      // the field rounds rather than dropping them.
      expect(amountFieldText(Currency.jpy, 120050), '1,201');
      expect(amountFieldText(Currency.jpy, 5), '0');
    });
  });
}
