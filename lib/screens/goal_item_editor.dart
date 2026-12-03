import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/savings_goal.dart';
import '../services/goal_product_import.dart';
import '../state/sobra_store.dart';
import '../theme/app_theme.dart';
import '../widgets/goal_product_thumbnail.dart';
import '../widgets/pixel_ui.dart';
import 'goal_product_browser_screen.dart';
import 'savings_goal_screen.dart' show GoalProductLoader;

Future<SavingsGoalItem?> showGoalItemEditor(
  BuildContext context, {
  SavingsGoalItem? item,
  required int goalTotalCentavos,
  GoalProductLoader? importProduct,
}) => showModalBottomSheet<SavingsGoalItem>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: AppColors.surface,
  shape: const RoundedRectangleBorder(
    side: BorderSide(color: AppColors.ink, width: 2),
  ),
  builder: (_) => _ItemEditor(
    item: item,
    total: goalTotalCentavos,
    importer: importProduct,
  ),
);

class _ItemEditor extends StatefulWidget {
  const _ItemEditor({this.item, required this.total, this.importer});
  final SavingsGoalItem? item;
  final int total;
  final GoalProductLoader? importer;
  @override
  State<_ItemEditor> createState() => _ItemEditorState();
}

class _ItemEditorState extends State<_ItemEditor> {
  static int _sequence = 0;
  final _form = GlobalKey<FormState>();
  final _link = TextEditingController();
  final _name = TextEditingController();
  final _price = TextEditingController();
  bool _initialized = false;
  bool _withLink = true;
  bool _busy = false;
  String? _image;
  String? _merchant;
  String? _error;
  String? _currencyNote;
  String? _sourceUrl;
  String? _sourceName;
  String? _sourcePrice;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final item = widget.item;
    if (item == null) return;
    _link.text = item.productUrl ?? '';
    _withLink = item.productUrl != null;
    _name.text = item.name;
    _price.text = AppLocalizations.of(
      context,
    ).amountText(SobraScope.of(context).currency, item.targetCentavos);
    _image = item.imageUrl;
    _merchant = item.merchantName;
    _sourceUrl = item.productUrl;
    _sourceName = _name.text;
    _sourcePrice = _price.text;
  }

  @override
  void dispose() {
    _link.dispose();
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _import() async {
    final l10n = AppLocalizations.of(context);
    final uri = safeGoalUrl(_link.text);
    if (uri == null) {
      setState(() => _error = l10n.goalInvalidLink);
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final result = await (widget.importer ?? openGoalProductBrowser)(
        context,
        uri.toString(),
      );
      if (!mounted || result == null) return;
      final currency = SobraScope.of(context).currency;
      setState(() {
        _link.text = result.sourceUrl;
        _name.text = String.fromCharCodes((result.title ?? '').runes.take(60));
        _image = result.imageUrl;
        _merchant = result.merchantName;
        _price.text =
            result.priceCentavos != null && result.currencyCode == currency.code
            ? l10n.amountText(currency, result.priceCentavos!)
            : '';
        _currencyNote = result.currencyCode != currency.code
            ? l10n.goalCurrencyMismatch(result.currencyCode ?? '?')
            : null;
        _sourceUrl = result.sourceUrl;
        _sourceName = _name.text;
        _sourcePrice = _price.text;
      });
    } on Object {
      if (mounted) setState(() => _error = l10n.goalBrowserLoadFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _linkChanged(String value) {
    setState(() {
      _error = null;
      if (value.trim() == _sourceUrl) return;
      _image = null;
      _merchant = null;
      _currencyNote = null;
      if (value.trim().isNotEmpty) {
        if (_name.text == _sourceName) _name.clear();
        if (_price.text == _sourcePrice) _price.clear();
      }
    });
  }

  void _save() {
    if (_busy || !_form.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    final raw = _withLink ? _link.text.trim() : '';
    final url = safeGoalUrl(raw);
    if (raw.isNotEmpty && url == null) {
      setState(() => _error = l10n.goalInvalidLink);
      return;
    }
    final price = l10n.readAmount(
      SobraScope.of(context).currency,
      _price.text,
    )!;
    final total = widget.total - (widget.item?.targetCentavos ?? 0) + price;
    if (total > SavingsGoal.maxAmountCentavos) {
      setState(() => _error = l10n.goalTargetAmountInvalid);
      return;
    }
    Navigator.pop(
      context,
      SavingsGoalItem(
        id:
            widget.item?.id ??
            'goal-item-draft-${DateTime.now().microsecondsSinceEpoch}-${_sequence++}',
        name: _name.text,
        targetCentavos: price,
        productUrl: url?.toString(),
        imageUrl: _withLink ? _image : null,
        merchantName: _withLink ? _merchant : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = SobraScope.of(context).currency;
    final total =
        widget.total -
        (widget.item?.targetCentavos ?? 0) +
        (l10n.readAmount(currency, _price.text) ??
            widget.item?.targetCentavos ??
            0);
    return PopScope(
      canPop: !_busy,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.item == null ? l10n.goalItemAdd : l10n.edit,
                        style: pixelText(size: 19, bold: true),
                      ),
                    ),
                    IconButton(
                      onPressed: _busy ? null : () => Navigator.pop(context),
                      tooltip: l10n.cancel,
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                PixelSegmented<bool>(
                  segments: [
                    PixelSegment(
                      value: true,
                      label: l10n.goalPasteLink,
                      icon: Icons.link,
                    ),
                    PixelSegment(
                      value: false,
                      label: l10n.goalItemsManual,
                      icon: Icons.edit_outlined,
                    ),
                  ],
                  selected: _withLink,
                  onChanged: (value) {
                    if (!_busy) {
                      setState(() {
                        _withLink = value;
                        _error = null;
                        _currencyNote = null;
                      });
                    }
                  },
                ),
                if (_withLink) ...[
                  const SizedBox(height: 16),
                  TextField(
                    key: const ValueKey('goal-item-link'),
                    controller: _link,
                    enabled: !_busy,
                    keyboardType: TextInputType.url,
                    maxLength: 2048,
                    onChanged: _linkChanged,
                    decoration: InputDecoration(
                      labelText: l10n.goalProductLink,
                      counterText: '',
                      suffixIcon: IconButton(
                        tooltip: l10n.goalPasteLink,
                        icon: const Icon(Icons.content_paste),
                        onPressed: _busy
                            ? null
                            : () async {
                                try {
                                  final data = await Clipboard.getData(
                                    Clipboard.kTextPlain,
                                  );
                                  if (mounted) {
                                    _link.text = data?.text?.trim() ?? '';
                                    _linkChanged(_link.text);
                                  }
                                } on Object {
                                  if (mounted) {
                                    setState(
                                      () => _error = l10n.goalInvalidLink,
                                    );
                                  }
                                }
                              },
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  PixelButton(
                    key: const ValueKey('goal-item-import'),
                    label: _busy
                        ? l10n.goalBrowserLoading
                        : l10n.goalImportFromLink,
                    variant: PixelButtonVariant.secondary,
                    onPressed: _busy ? null : _import,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _currencyNote ?? l10n.goalPriceReview,
                    style: pixelText(size: 13, color: AppColors.muted),
                  ),
                ],
                if (_image != null) ...[
                  const SizedBox(height: 12),
                  GoalProductThumbnail(url: _image, size: 56),
                ],
                const SizedBox(height: 16),
                TextFormField(
                  key: const ValueKey('goal-item-name'),
                  controller: _name,
                  enabled: !_busy,
                  maxLength: 60,
                  decoration: InputDecoration(labelText: l10n.goalItemName),
                  validator: (value) => (value ?? '').trim().isEmpty
                      ? l10n.goalNameRequired
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const ValueKey('goal-item-price'),
                  controller: _price,
                  enabled: !_busy,
                  keyboardType: amountKeyboardType(currency),
                  inputFormatters: l10n.amountFormatters(currency),
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: l10n.goalItemPrice,
                    prefixText: '${currency.symbol} ',
                    suffixText: l10n.currencyUnit(currency),
                  ),
                  validator: (value) =>
                      l10n.readAmount(currency, value ?? '') == null
                      ? l10n.goalTargetAmountInvalid
                      : null,
                ),
                const SizedBox(height: 16),
                PixelHint(
                  text: l10n.goalItemsTotal(l10n.money(currency, total)),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _error!,
                    style: pixelText(size: 13, color: AppColors.dangerInk),
                  ),
                ],
                const SizedBox(height: 16),
                PixelButton(
                  key: const ValueKey('goal-item-save'),
                  label: widget.item == null ? l10n.goalItemAdd : l10n.goalSave,
                  onPressed: _busy ? null : _save,
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
