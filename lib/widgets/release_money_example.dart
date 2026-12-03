import 'package:flutter/material.dart';

import '../data/release_notes.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/currency.dart';
import '../state/sobra_store.dart';
import '../theme/app_theme.dart';
import 'pixel_ui.dart';

/// Illustrative amounts only. Opening or replaying the tour never reads a
/// balance or records a transaction. Use the ledger's currency and formatting.
class ReleaseMoneyExample extends StatelessWidget {
  const ReleaseMoneyExample({super.key, required this.highlight});
  final ReleaseHighlight highlight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = SobraScope.maybeOf(context)?.currency ?? Currency.usd;
    // Round, easy-to-compare examples in whole currency units, not FX rates.
    final coffee = switch (currency) {
      Currency.cop || Currency.krw => 5000,
      Currency.ars || Currency.clp => 2000,
      Currency.jpy => 500,
      Currency.mxn => 50,
      Currency.sar || Currency.aed => 20,
      Currency.pen || Currency.brl => 10,
      _ => 5,
    };
    final expense = highlight == ReleaseHighlight.expenseBalance;
    final start = expense || coffee >= 50 ? coffee * 20 : 1000;
    final amount = expense ? coffee : start ~/ 5;
    String money(int units) => l10n.money(
      currency,
      units * Currency.minorUnitsPerUnit,
      showCode: currency.symbol.isEmpty || l10n.gulfNumbers != null,
    );
    final change = _BalanceChange(
      before: money(start),
      after: money(start - amount),
      large: expense,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 4 / 3,
          child: Image.asset(
            highlight.asset,
            fit: BoxFit.contain,
            excludeFromSemantics: true,
            filterQuality: FilterQuality.medium,
          ),
        ),
        if (expense)
          FractionalTranslation(
            translation: const Offset(0, -.075),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: _Receipt(
                child: Column(
                  children: [
                    _ExampleRow(
                      icon: _Symbol.coffee,
                      label: l10n.releaseTourCoffee,
                      value: Text(
                        money(-amount),
                        style: pixelText(
                          size: 28,
                          bold: true,
                          color: AppColors.cashInk,
                        ),
                      ),
                    ),
                    const Divider(
                      height: 10,
                      color: AppColors.line,
                      thickness: 2,
                    ),
                    Text(
                      l10n.savingsBudget,
                      textAlign: TextAlign.center,
                      style: pixelText(size: 21, bold: true),
                    ),
                    const SizedBox(height: 4),
                    change,
                  ],
                ),
              ),
            ),
          )
        else ...[
          const SizedBox(height: 10),
          Text(
            l10n.releaseTourSavingsExample(money(amount)),
            style: pixelText(size: 23, bold: true),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: AppColors.tealSoft.withValues(alpha: 0.45),
              border: Border.all(width: 2, color: AppColors.tealInk),
            ),
            child: Column(
              children: [
                _ExampleRow(
                  icon: _Symbol.income,
                  label: l10n.savingsNew,
                  value: Text(
                    l10n.releaseTourUnchanged,
                    textAlign: TextAlign.end,
                    style: pixelText(
                      size: 19,
                      bold: true,
                      color: AppColors.tealInk,
                    ),
                  ),
                ),
                const Divider(height: 1, color: AppColors.tealInk),
                _ExampleRow(
                  icon: _Symbol.wallet,
                  label: l10n.savingsBudget,
                  value: change,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _BalanceChange extends StatelessWidget {
  const _BalanceChange({
    required this.before,
    required this.after,
    required this.large,
  });
  final String before;
  final String after;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final size = large ? 41.0 : 21.0;
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            before,
            style: pixelText(
              size: size,
              bold: true,
              color: large ? AppColors.ink : AppColors.tealInk,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: large ? 10 : 4),
            child: Icon(
              Icons.arrow_forward,
              size: size,
              color: large ? AppColors.ink : AppColors.tealInk,
            ),
          ),
          Text(
            after,
            style: pixelText(
              size: size,
              bold: true,
              color: large ? AppColors.teal : AppColors.cashInk,
            ),
          ),
        ],
      ),
    );
  }
}

enum _Symbol { coffee, income, wallet }

class _ExampleRow extends StatelessWidget {
  const _ExampleRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  final _Symbol icon;
  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    // The sprite sheet always runs left-to-right, including on Arabic phones.
    final symbol = SizedBox.square(
      dimension: 56,
      child: ClipRect(
        child: OverflowBox(
          minWidth: 168,
          maxWidth: 168,
          alignment: Alignment(icon.index - 1.0, 0),
          child: Image.asset(
            'assets/events/update-money-icons-1022.webp',
            excludeFromSemantics: true,
            filterQuality: FilterQuality.medium,
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(5, 4, 10, 4),
      child: LayoutBuilder(
        builder: (context, box) {
          final title = Text(label, style: pixelText(size: 19, bold: true));
          final stack =
              MediaQuery.textScalerOf(context).scale(17) > 22 ||
              box.maxWidth < 254;
          return Row(
            children: [
              symbol,
              const SizedBox(width: 4),
              if (stack)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [title, value],
                  ),
                )
              else ...[
                Expanded(child: title),
                const SizedBox(width: 5),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: (box.maxWidth - 65) * .57,
                  ),
                  child: value,
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// The serrated edge follows the dynamic height of the localized receipt.
class _Receipt extends StatelessWidget {
  const _Receipt({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => PhysicalShape(
    clipper: const _ReceiptClipper(),
    color: AppColors.ink,
    clipBehavior: Clip.antiAlias,
    child: Padding(
      padding: const EdgeInsets.all(2.5),
      child: PhysicalShape(
        clipper: const _ReceiptClipper(),
        color: AppColors.surface,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(7, 0, 7, 12),
          child: child,
        ),
      ),
    ),
  );
}

class _ReceiptClipper extends CustomClipper<Path> {
  const _ReceiptClipper();
  @override
  Path getClip(Size size) {
    const steps = 16;
    final width = size.width / steps;
    final edge = size.height - 6;
    final path = Path()
      ..moveTo(0, 9)
      ..lineTo(9, 0)
      ..lineTo(size.width - 9, 0)
      ..lineTo(size.width, 9)
      ..lineTo(size.width, edge);
    for (var i = steps; i > 0; i--) {
      path
        ..lineTo((i - .5) * width, size.height)
        ..lineTo((i - 1) * width, edge);
    }
    return path..close();
  }

  @override
  bool shouldReclip(_ReceiptClipper oldClipper) => false;
}
