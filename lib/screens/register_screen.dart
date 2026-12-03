import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../l10n/labels.dart';
import '../models/expense_entry.dart';
import '../services/app_telemetry.dart';
import '../services/sobra_quick_entry.dart';
import '../models/income_entry.dart';
import '../models/pay_schedule.dart';
import '../models/store_failure.dart';
import '../state/sobra_store.dart';
import '../theme/app_theme.dart';
import '../widgets/cat_sprite.dart';
import '../widgets/pixel_ui.dart';
import '../widgets/receipt_field.dart';
import '../widgets/record_toast.dart';

enum RegisterMode { expense, income }

enum _SavingsSource { newIncome, budget }

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    required this.onSaved,
    this.initialMode = RegisterMode.expense,
    this.initialIncomeAllocation = IncomeAllocation.cycle,
    this.focusAmountOnOpen = false,
    this.title,
    this.onBack,
    this.goalId,
  });

  final VoidCallback onSaved;
  final RegisterMode initialMode;
  final IncomeAllocation initialIncomeAllocation;
  final bool focusAmountOnOpen;

  /// The top bar's title; the tab's own "Registrar" when null.
  final String? title;

  /// Set when the form is pushed over another screen: the top bar then gets
  /// a back arrow, as every pushed screen in the app has.
  final VoidCallback? onBack;

  final String? goalId;

  static Future<void> openGoalSavings(BuildContext context, String goalId) =>
      Navigator.of(context).push<void>(
        MaterialPageRoute(
          builder: (context) => Scaffold(
            backgroundColor: AppColors.surface,
            body: RegisterScreen(
              goalId: goalId,
              title: AppLocalizations.of(context).goalRecordSavings,
              onBack: () => Navigator.of(context).pop(),
              onSaved: () => Navigator.of(context).pop(),
            ),
          ),
        ),
      );

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  final _amountFocusNode = FocusNode();
  late RegisterMode _mode;
  ExpenseCategory _category = ExpenseCategory.food;
  PaymentMethod _paymentMethod = PaymentMethod.cash;
  IncomeKind _incomeKind = IncomeKind.salary;
  IncomeAllocation _incomeAllocation = IncomeAllocation.cycle;
  DateTime? _date;
  String? _receiptFileName;
  bool _saving = false;
  _SavingsSource? _source;
  bool get _goalMode => widget.goalId != null;
  bool get _fromBudget => _source == _SavingsSource.budget;
  bool get _isSavings =>
      _mode == RegisterMode.income &&
      _incomeAllocation == IncomeAllocation.savings;

  @override
  void initState() {
    super.initState();
    _mode = _goalMode ? RegisterMode.income : widget.initialMode;
    _incomeAllocation = _goalMode
        ? IncomeAllocation.savings
        : widget.initialIncomeAllocation;
    if (_goalMode) {
      _incomeKind = IncomeKind.extra;
      _paymentMethod = PaymentMethod.card;
    }
    // The income choices preview what the typed amount will do.
    _amountController.addListener(() {
      if (_mode == RegisterMode.income) setState(() {});
    });
    if (widget.focusAmountOnOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _amountFocusNode.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    _amountFocusNode.dispose();
    super.dispose();
  }

  Future<void> _pickDate(SobraStore store) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _date ?? store.today,
      firstDate: DateTime(store.today.year - 1),
      lastDate: store.today,
    );
    if (selected != null && mounted) setState(() => _date = selected);
  }

  DateTime _occurredAt(SobraStore store) {
    final date = _date ?? store.today;
    if (dateOnly(date) == store.today) return store.currentMoment;
    return DateTime(date.year, date.month, date.day, 12);
  }

  Future<bool> _shouldUsePendingDifference(
    SobraStore store,
    int amountCentavos,
  ) async {
    final pending = store.latestPendingCashExpense;
    if (_mode != RegisterMode.expense ||
        _paymentMethod != PaymentMethod.cash ||
        pending == null ||
        pending.amountCentavos != amountCentavos) {
      return false;
    }
    final answer = await showDialog<bool>(
      context: context,
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        final currency = SobraScope.of(context).currency;
        return AlertDialog(
          title: Text(l10n.registerReconcileQuestion),
          content: Text(
            l10n.registerReconcileBody(
              l10n.money(currency, pending.amountCentavos),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.registerReconcileNo),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.registerReconcileYes),
            ),
          ],
        );
      },
    );
    return answer == true;
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    final store = SobraScope.of(context);
    final l10n = AppLocalizations.of(context);
    final amount = l10n.readAmount(store.currency, _amountController.text);
    if (amount == null || (_goalMode && _source == null)) return;
    final messenger = ScaffoldMessenger.of(context);
    final reducedMotion = reducedMotionOf(context);
    final usePending = await _shouldUsePendingDifference(store, amount);
    if (!mounted || _saving) return;
    final before = _Figures.of(store);
    setState(() => _saving = true);
    // Whatever happens, the button comes back. Leaving _saving true on a throw
    // disables Guardar for the rest of the session with no way to recover.
    final bool saved;
    try {
      saved = await guardStoreWrite(messenger, l10n, () {
        if (usePending) {
          return store.classifyPendingCashExpense(
            expenseId: store.latestPendingCashExpense!.id,
            category: _category,
            note: _noteController.text,
          );
        }
        if (_mode == RegisterMode.expense) {
          return store.addExpense(
            amountCentavos: amount,
            category: _category,
            note: _noteController.text,
            occurredAt: _occurredAt(store),
            paymentMethod: _paymentMethod,
            receiptFileName: _receiptFileName,
          );
        }
        return store.addIncome(
          amountCentavos: amount,
          kind: _fromBudget ? IncomeKind.budgetTransfer : _incomeKind,
          expectedGoalId: widget.goalId,
          note: _noteController.text,
          occurredAt: _occurredAt(store),
          destination: _paymentMethod,
          allocation: _incomeAllocation,
        );
      });
    } finally {
      if (mounted) setState(() => _saving = false);
    }
    // Nothing was written, and guardStoreWrite has already said so. Celebrating
    // and clearing the form here would throw the entry away twice over.
    if (!saved) return;
    if (!usePending && !_fromBudget) {
      unawaited(
        AppTelemetry.instance.event(
          _mode == RegisterMode.expense
              ? TelemetryEvent.expenseRecorded
              : TelemetryEvent.incomeRecorded,
        ),
      );
    }
    if (!mounted) return;
    // The dialog closes itself on a timer. Awaiting a dialog that something
    // else has to pop deadlocks: the await only finishes once the route is
    // gone, so the line that pops it never runs.
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => _SavedDialog(
        motion: _mode == RegisterMode.expense
            ? CatMotion.walk
            : CatMotion.celebrate,
        message: usePending
            ? l10n.registerDifferenceReconciled
            : _mode == RegisterMode.expense
            ? l10n.registerExpenseSaved
            : _isSavings
            ? l10n.savedIncomeSavingsToast(
                l10n.money(store.currency, amount, showCode: false),
              )
            : l10n.registerIncomeSaved,
        animate: !reducedMotion,
        duration: reducedMotion
            ? const Duration(milliseconds: 400)
            : const Duration(milliseconds: 1100),
      ),
    );
    if (!mounted) return;
    _amountController.clear();
    _noteController.clear();
    setState(() {
      _category = ExpenseCategory.food;
      _date = null;
      // The photo belongs to the expense that just saved, not to the next one.
      _receiptFileName = null;
    });
    widget.onSaved();
    if (!usePending) _announce(messenger, l10n, store, amount, before);
    unawaited(SobraQuickEntry.offerAfterRecord());
  }

  _IncomePreview _incomePreview(
    SobraStore store,
    AppLocalizations l10n,
    int? amount,
    SavingsPreview preview,
  ) {
    if (amount == null || amount <= 0) return const _IncomePreview();
    String money(int value) =>
        l10n.money(store.currency, value, showCode: false);
    final from = store.savingsGoalPercentWith(0);
    final to = preview.goalPercent;
    return _IncomePreview(
      budget: store.hasBudget && preview.inCurrentCycle
          ? l10n.budgetChange(
              money(store.totalBudgetCentavos),
              money(store.totalBudgetCentavos + amount),
            )
          : null,
      savings: [
        if (preview.inCurrentCycle)
          l10n.savingsChange(
            money(store.savedThisCycleCentavos),
            money(preview.cycleCentavos),
          )
        else
          l10n.savingsOtherCycle,
        if (from != null &&
            to != null &&
            (to != from || !preview.appliesToGoal))
          l10n.goalPercentChange(
            l10n.displayDigits('$from'),
            l10n.displayDigits('$to'),
          ),
      ].join('\n'),
    );
  }

  /// Says what the record did to the figure it moved; see [recordSnackBar].
  void _announce(
    ScaffoldMessengerState messenger,
    AppLocalizations l10n,
    SobraStore store,
    int amount,
    _Figures before,
  ) {
    final after = _Figures.of(store);
    String money(int centavos) =>
        l10n.money(store.currency, centavos, showCode: false);
    // A backdated record can land in a closed cycle and move nothing on
    // screen; then the toast only confirms it and claims no change.
    String? change(int from, int to, String Function(String, String) line) =>
        from == to ? null : line(money(from), money(to));
    final String title;
    final List<String?> details;
    if (_mode == RegisterMode.expense) {
      title = l10n.savedExpenseToast(money(amount));
      details = [
        if (store.hasBudget)
          change(
            before.left,
            after.left,
            (from, to) => l10n.savedLeftChange(
              storeCycleLeftLabel(l10n, store),
              from,
              to,
            ),
          ),
      ];
    } else if (_incomeAllocation == IncomeAllocation.cycle) {
      title = l10n.savedIncomeBudgetToast(money(amount));
      details = [
        if (store.hasBudget)
          change(before.budget, after.budget, l10n.budgetChange),
      ];
    } else {
      title = l10n.savedIncomeSavingsToast(money(amount));
      details = [
        change(before.saved, after.saved, l10n.savingsChange),
        if (_fromBudget)
          change(
            before.left,
            after.left,
            (from, to) => l10n.savedLeftChange(l10n.savingsBudget, from, to),
          ),
        if (before.goalPercent case final from?)
          if (after.goalPercent case final to? when to != from)
            l10n.goalPercentChange(
              l10n.displayDigits('$from'),
              l10n.displayDigits('$to'),
            ),
      ];
    }
    // One change per line, as the income preview lays them out. A joining
    // dot read as a zero beside Saudi digits.
    final detail = details.whereType<String>().join('\n');
    showRecordSnackBar(
      messenger,
      store,
      title: title,
      detail: detail.isEmpty ? null : detail,
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = SobraScope.of(context);
    final l10n = AppLocalizations.of(context);
    final date = _date ?? store.today;
    final amount = l10n.readAmount(store.currency, _amountController.text);
    final goal = store.activeSavingsGoal;
    final preview = _mode == RegisterMode.income
        ? store.previewSavings(
            occurredAt: date,
            amountCentavos: amount ?? 0,
            fromBudget: _fromBudget,
          )
        : null;
    final failure = _goalMode && goal?.id != widget.goalId
        ? StoreFailure.savingsGoalChanged
        : preview?.failure;
    final beforeGoal = _isSavings && goal != null && !preview!.appliesToGoal;
    final disabled =
        _saving ||
        failure != null ||
        (_goalMode && (_source == null || amount == null));
    String money(int value) =>
        l10n.money(store.currency, value, showCode: false);
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        key: const PageStorageKey('register-scroll'),
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PixelTopBar(
                title: widget.title ?? l10n.registerTitle,
                onBack: widget.onBack,
              ),
              const SizedBox(height: 14),
              if (!_goalMode) ...[
                PixelSegmented<RegisterMode>(
                  segments: [
                    PixelSegment(
                      value: RegisterMode.expense,
                      label: l10n.registerExpense,
                      icon: Icons.remove_circle_outline,
                    ),
                    PixelSegment(
                      value: RegisterMode.income,
                      label: l10n.registerIncome,
                      icon: Icons.add_circle_outline,
                    ),
                  ],
                  selected: _mode,
                  onChanged: (value) => setState(() => _mode = value),
                ),
                const SizedBox(height: 22),
              ],
              Text(
                _goalMode ? l10n.savingsAmount : l10n.amount,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _amountController,
                focusNode: _amountFocusNode,
                keyboardType: amountKeyboardType(store.currency),
                inputFormatters: l10n.amountFormatters(store.currency),
                style: pixelText(size: 34, bold: true),
                decoration: InputDecoration(
                  hintText: l10n.displayDigits('${store.currency.symbol}0'),
                  // The hint has to sit on the same baseline as the 34px
                  // value it stands in for, not on the 14px default.
                  hintStyle: pixelText(
                    size: 34,
                    bold: true,
                    color: AppColors.muted,
                  ),
                  suffixText: l10n.currencyUnit(store.currency),
                ),
                validator: (value) =>
                    l10n.readAmount(store.currency, value ?? '') == null
                    ? l10n.registerAmountAboveZero
                    : null,
              ),
              const SizedBox(height: 22),
              if (_mode == RegisterMode.expense)
                _ExpenseFields(
                  category: _category,
                  paymentMethod: _paymentMethod,
                  onCategoryChanged: (value) =>
                      setState(() => _category = value),
                  onPaymentChanged: (value) =>
                      setState(() => _paymentMethod = value),
                )
              else if (_goalMode) ...[
                Text(
                  l10n.savingsSource,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final source in _SavingsSource.values) ...[
                  _AllocationOption(
                    key: ValueKey('savings-source-${source.name}'),
                    selected: _source == source,
                    icon: source == _SavingsSource.budget
                        ? Icons.account_balance_wallet_outlined
                        : Icons.add_card,
                    title: source == _SavingsSource.budget
                        ? l10n.savingsBudget
                        : l10n.savingsNew,
                    hint: source == _SavingsSource.budget
                        ? l10n.savingsBudgetHint
                        : l10n.savingsNewHint,
                    preview: null,
                    onTap: () => setState(() => _source = source),
                  ),
                  if (source == _SavingsSource.newIncome)
                    const SizedBox(height: 8),
                ],
                if (_source == _SavingsSource.newIncome)
                  ExpansionTile(
                    key: const PageStorageKey("savings-income-details"),
                    tilePadding: EdgeInsets.zero,
                    title: Text(
                      '${_incomeKind.label(l10n)} · ${_paymentMethod == PaymentMethod.card ? l10n.registerAccount : PaymentMethod.cash.label(l10n)}',
                      style: pixelText(size: 14, bold: true),
                    ),
                    children: [
                      PixelSegmented<IncomeKind>(
                        segments: [
                          for (final kind in const [
                            IncomeKind.extra,
                            IncomeKind.salary,
                          ])
                            PixelSegment(value: kind, label: kind.label(l10n)),
                        ],
                        selected: _incomeKind,
                        onChanged: (value) =>
                            setState(() => _incomeKind = value),
                      ),
                      const SizedBox(height: 8),
                      _PaymentSelector(
                        value: _paymentMethod,
                        accountLabel: l10n.registerAccount,
                        onChanged: (value) =>
                            setState(() => _paymentMethod = value),
                      ),
                    ],
                  ),
              ] else
                _IncomeFields(
                  kind: _incomeKind,
                  allocation: _incomeAllocation,
                  preview: _incomePreview(store, l10n, amount, preview!),
                  destination: _paymentMethod,
                  onKindChanged: (value) => setState(() => _incomeKind = value),
                  onAllocationChanged: (value) =>
                      setState(() => _incomeAllocation = value),
                  onDestinationChanged: (value) =>
                      setState(() => _paymentMethod = value),
                ),
              if (!_goalMode) ...[
                const SizedBox(height: 22),
                Text(l10n.note, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _noteController,
                  decoration: InputDecoration(
                    hintText: _mode == RegisterMode.expense
                        ? l10n.registerNoteExpenseExample
                        : l10n.registerNoteIncomeExample,
                  ),
                ),
              ],
              // Expenses only. An income has no ticket to photograph, and a
              // camera button on that tab would just be noise.
              if (_mode == RegisterMode.expense) ...[
                const SizedBox(height: 18),
                ReceiptField(
                  fileName: _receiptFileName,
                  onChanged: (value) =>
                      setState(() => _receiptFileName = value),
                ),
              ],
              if (!_goalMode) ...[
                const SizedBox(height: 18),
                Text(
                  l10n.registerDate,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
              const SizedBox(height: 8),
              PixelCard(
                key: const ValueKey('register-date'),
                elevation: PixelElevation.none,
                onTap: () => _pickDate(store),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_month, color: AppColors.blue),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        fullDate(
                          AppLocalizations.of(context),
                          _date ?? store.today,
                        ),
                        style: pixelText(size: 15, bold: true),
                      ),
                    ),
                    const Icon(Icons.expand_more),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              if (failure != null)
                Text(
                  describeStoreFailure(l10n, SobraStoreException(failure)),
                  key: const ValueKey('savings-error'),
                  style: pixelText(
                    size: 14,
                    color: AppColors.dangerInk,
                    bold: true,
                  ),
                )
              else if (beforeGoal)
                Text(
                  l10n.savingsBeforeGoal(fullDate(l10n, goal.createdAt)),
                  key: const ValueKey('savings-before-goal'),
                  style: pixelText(
                    size: 14,
                    color: AppColors.cashInk,
                    bold: true,
                  ),
                )
              else if (!_goalMode)
                Text(
                  l10n.registerNoFutureMovements,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              if (beforeGoal || failure == StoreFailure.savingsOutsideCycle)
                TextButton(
                  onPressed: () => _pickDate(store),
                  child: Text(l10n.savingsChangeDate),
                ),
              if (_goalMode &&
                  goal != null &&
                  failure == null &&
                  _source != null &&
                  amount != null)
                _GoalPreview(
                  preview: preview!,
                  fromBudget: _fromBudget,
                  amount: amount,
                ),
              const SizedBox(height: 16),
              PixelButton(
                key: const ValueKey('register-save'),
                // An income button says where the money goes. A bare "Save"
                // under the old "Save it" choice read as the same word twice.
                label: _saving
                    ? l10n.saving
                    : beforeGoal
                    ? l10n.savingsGeneral
                    : _goalMode && goal != null && amount != null
                    ? l10n.savingsSubmit(money(amount), goal.name)
                    : switch ((_mode, _incomeAllocation)) {
                        (RegisterMode.expense, _) => l10n.save,
                        (_, IncomeAllocation.cycle) => l10n.registerSaveIncome,
                        (_, IncomeAllocation.savings) => l10n.goalRecordSavings,
                      },
                icon: Icons.save,
                maxLines: 2,
                onPressed: disabled ? null : _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoalPreview extends StatelessWidget {
  const _GoalPreview({
    required this.preview,
    required this.fromBudget,
    required this.amount,
  });
  final SavingsPreview preview;
  final bool fromBudget;
  final int amount;

  @override
  Widget build(BuildContext context) {
    final store = SobraScope.of(context);
    final goal = store.activeSavingsGoal!;
    final l10n = AppLocalizations.of(context);
    String money(int value) =>
        l10n.money(store.currency, value, showCode: false);
    return Semantics(
      liveRegion: true,
      child: PixelCard(
        key: const ValueKey('goal-savings-preview'),
        color: AppColors.tealSoft,
        borderColor: AppColors.teal,
        elevation: PixelElevation.none,
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.savings_outlined, color: AppColors.tealInk),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    goal.name,
                    style: pixelText(size: 16, bold: true),
                  ),
                ),
                Text(
                  l10n.displayDigits('${preview.goalPercent}%'),
                  style: pixelText(
                    size: 18,
                    bold: true,
                    color: AppColors.tealInk,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${money(preview.goalCentavos)} / ${money(goal.targetCentavos)}',
              style: pixelText(size: 19, bold: true, color: AppColors.tealInk),
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: (preview.goalCentavos / goal.targetCentavos).clamp(
                0.0,
                1.0,
              ),
              minHeight: 9,
              color: AppColors.teal,
              backgroundColor: AppColors.surface,
            ),
            if (!preview.appliesToGoal || !preview.inCurrentCycle) ...[
              const SizedBox(height: 8),
              Text(
                preview.inCurrentCycle
                    ? l10n.savingsChange(
                        money(store.savedThisCycleCentavos),
                        money(preview.cycleCentavos),
                      )
                    : l10n.savingsOtherCycle,
                textAlign: TextAlign.center,
              ),
            ],
            if (store.hasBudget) ...[
              const Divider(height: 20),
              Text(l10n.savingsBudget, style: pixelText(size: 14, bold: true)),
              Semantics(
                label: l10n.savedLeftChange(
                  l10n.savingsBudget,
                  money(store.remainingBudgetCentavos),
                  money(preview.remainingCentavos),
                ),
                excludeSemantics: true,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        money(store.remainingBudgetCentavos),
                        style: pixelText(
                          size: 19,
                          bold: true,
                          color: AppColors.tealInk,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6),
                        child: Icon(
                          Icons.arrow_forward,
                          size: 21,
                          color: AppColors.tealInk,
                        ),
                      ),
                      Text(
                        money(preview.remainingCentavos),
                        key: const ValueKey('savings-remaining'),
                        style: pixelText(
                          size: 19,
                          bold: true,
                          color: fromBudget
                              ? AppColors.cashInk
                              : AppColors.tealInk,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Text(
                fromBudget
                    ? l10n.savingsBudgetDeduct(money(amount))
                    : l10n.savingsBudgetSame,
                textAlign: TextAlign.center,
                style: pixelText(size: 13),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ExpenseFields extends StatelessWidget {
  const _ExpenseFields({
    required this.category,
    required this.paymentMethod,
    required this.onCategoryChanged,
    required this.onPaymentChanged,
  });
  final ExpenseCategory category;
  final PaymentMethod paymentMethod;
  final ValueChanged<ExpenseCategory> onCategoryChanged;
  final ValueChanged<PaymentMethod> onPaymentChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        AppLocalizations.of(context).category,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 10),
      GridView.count(
        crossAxisCount: 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: .9,
        children: ExpenseCategory.values.map((item) {
          final selected = item == category;
          return Semantics(
            button: true,
            selected: selected,
            label: item.label(AppLocalizations.of(context)),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onCategoryChanged(item),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                decoration: BoxDecoration(
                  // Selection is always teal. Tinting the cell with its own
                  // category colour made "selected" mean ten different things.
                  color: selected ? AppColors.tealSoft : AppColors.surface,
                  border: Border.all(
                    color: selected ? AppColors.tealInk : AppColors.ink,
                    width: 2.5,
                  ),
                ),
                // Painted over the child instead of thickening the border, so
                // selecting a cell does not shift its contents by a pixel.
                foregroundDecoration: selected
                    ? BoxDecoration(
                        border: Border.all(
                          color: AppColors.tealInk,
                          width: 2.5,
                        ),
                      )
                    : null,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      categoryIcon(item),
                      color: categoryColor(item),
                      size: 27,
                    ),
                    const SizedBox(height: 7),
                    FittedBox(
                      child: Text(
                        item.label(AppLocalizations.of(context)),
                        style: pixelText(
                          size: 12,
                          bold: true,
                          color: selected ? AppColors.tealInk : AppColors.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
      const SizedBox(height: 22),
      Text(
        AppLocalizations.of(context).registerPayment,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      _PaymentSelector(value: paymentMethod, onChanged: onPaymentChanged),
      const SizedBox(height: 12),
      PixelHint(text: AppLocalizations.of(context).registerPaymentHint),
    ],
  );
}

class _IncomeFields extends StatelessWidget {
  const _IncomeFields({
    required this.kind,
    required this.allocation,
    required this.preview,
    required this.destination,
    required this.onKindChanged,
    required this.onAllocationChanged,
    required this.onDestinationChanged,
  });
  final IncomeKind kind;
  final IncomeAllocation allocation;
  final _IncomePreview preview;
  final PaymentMethod destination;
  final ValueChanged<IncomeKind> onKindChanged;
  final ValueChanged<IncomeAllocation> onAllocationChanged;
  final ValueChanged<PaymentMethod> onDestinationChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        AppLocalizations.of(context).registerIncomeKind,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      for (final option in const [IncomeKind.salary, IncomeKind.extra]) ...[
        PixelCard(
          elevation: PixelElevation.none,
          color: kind == option ? AppColors.tealSoft : AppColors.surface,
          borderColor: kind == option ? AppColors.teal : AppColors.ink,
          onTap: () => onKindChanged(option),
          child: Row(
            children: [
              Icon(
                option == IncomeKind.salary
                    ? Icons.account_balance_wallet
                    : Icons.arrow_upward,
                color: AppColors.teal,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  option.label(AppLocalizations.of(context)),
                  style: pixelText(size: 15, bold: true),
                ),
              ),
              Icon(
                kind == option
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
      const SizedBox(height: 12),
      Text(
        AppLocalizations.of(context).registerWhatToDo,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      // Two short segments ("This cycle" / "Save it") left the savings
      // choice easy to miss and its effect unstated; a reviewer's extra
      // income went to the budget by default and never showed up as
      // savings. Each choice now says what it does, and the chosen one
      // shows the figures it will move.
      _AllocationOption(
        key: const ValueKey('allocation-cycle'),
        selected: allocation == IncomeAllocation.cycle,
        icon: Icons.account_balance_wallet_outlined,
        title: AppLocalizations.of(context).registerAddToBudget,
        hint: AppLocalizations.of(context).registerAddToBudgetHint,
        preview: preview.budget,
        onTap: () => onAllocationChanged(IncomeAllocation.cycle),
      ),
      const SizedBox(height: 10),
      _AllocationOption(
        key: const ValueKey('allocation-savings'),
        selected: allocation == IncomeAllocation.savings,
        icon: Icons.savings_outlined,
        title: AppLocalizations.of(context).registerPutInSavings,
        hint: AppLocalizations.of(context).registerPutInSavingsHint,
        preview: preview.savings,
        onTap: () => onAllocationChanged(IncomeAllocation.savings),
      ),
      const SizedBox(height: 18),
      Text(
        AppLocalizations.of(context).registerReceivedIn,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      _PaymentSelector(
        value: destination,
        onChanged: onDestinationChanged,
        accountLabel: AppLocalizations.of(context).registerAccount,
      ),
    ],
  );
}

/// The before → after lines for each income choice; see
/// [_RegisterScreenState._incomePreview].
class _IncomePreview {
  const _IncomePreview({this.budget, this.savings});

  final String? budget;
  final String? savings;
}

class _AllocationOption extends StatelessWidget {
  const _AllocationOption({
    super.key,
    required this.selected,
    required this.icon,
    required this.title,
    required this.hint,
    required this.preview,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final String title;
  final String hint;
  final String? preview;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    button: true,
    child: PixelCard(
      elevation: PixelElevation.none,
      color: selected ? AppColors.tealSoft : AppColors.surface,
      borderColor: selected ? AppColors.teal : AppColors.ink,
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.teal),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: pixelText(size: 15, bold: true)),
                const SizedBox(height: 2),
                Text(
                  hint,
                  style: pixelText(
                    size: 12,
                    color: AppColors.muted,
                    height: 1.4,
                  ),
                ),
                if (selected && preview != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    preview!,
                    key: const ValueKey('allocation-preview'),
                    style: pixelText(
                      size: 13,
                      bold: true,
                      color: AppColors.tealInk,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            selected ? Icons.check_circle : Icons.radio_button_off,
            color: selected ? AppColors.teal : AppColors.ink,
          ),
        ],
      ),
    ),
  );
}

class _PaymentSelector extends StatelessWidget {
  const _PaymentSelector({
    required this.value,
    required this.onChanged,
    this.accountLabel,
  });
  final PaymentMethod value;
  final ValueChanged<PaymentMethod> onChanged;
  final String? accountLabel;
  @override
  Widget build(BuildContext context) => PixelSegmented<PaymentMethod>(
    segments: [
      PixelSegment(
        value: PaymentMethod.cash,
        label: PaymentMethod.cash.label(AppLocalizations.of(context)),
        icon: Icons.payments,
      ),
      PixelSegment(
        value: PaymentMethod.card,
        label:
            accountLabel ??
            PaymentMethod.card.label(AppLocalizations.of(context)),
        icon: Icons.account_balance,
      ),
    ],
    selected: value,
    onChanged: onChanged,
  );
}

/// The "saved" confirmation, which dismisses itself.
///
/// It owns its own lifetime so the caller can simply await it: nothing outside
/// has to reach in and pop the right route at the right moment.
class _SavedDialog extends StatefulWidget {
  const _SavedDialog({
    required this.motion,
    required this.message,
    required this.animate,
    required this.duration,
  });

  final CatMotion motion;
  final String message;
  final bool animate;
  final Duration duration;

  @override
  State<_SavedDialog> createState() => _SavedDialogState();
}

class _SavedDialogState extends State<_SavedDialog> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.duration, () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    // Let it finish; it is about to close on its own either way.
    canPop: false,
    child: Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.ink, width: 3),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: CatSprite(
                motion: widget.motion,
                width: 142,
                loop: false,
                animate: widget.animate,
                reserveMotionSpace: true,
              ),
            ),
            const SizedBox(height: 12),
            Text(widget.message, style: pixelText(size: 18, bold: true)),
          ],
        ),
      ),
    ),
  );
}

/// The figures a record can move, read before and after it is saved.
class _Figures {
  const _Figures({
    required this.left,
    required this.budget,
    required this.saved,
    required this.goalPercent,
  });

  factory _Figures.of(SobraStore store) => _Figures(
    left: store.remainingBudgetCentavos,
    budget: store.totalBudgetCentavos,
    saved: store.savedThisCycleCentavos,
    goalPercent: store.savingsGoalPercentWith(0),
  );

  final int left;
  final int budget;
  final int saved;
  final int? goalPercent;
}
