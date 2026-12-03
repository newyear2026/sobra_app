import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/income_entry.dart';
import '../models/savings_goal.dart';
import '../services/goal_product_import.dart';
import '../state/sobra_store.dart';
import '../theme/app_theme.dart';
import '../widgets/goal_product_thumbnail.dart';
import '../widgets/pixel_ui.dart';
import 'completed_savings_goals_screen.dart';
import 'goal_item_editor.dart';
import 'goal_purchase_screen.dart';
import 'register_screen.dart';
import 'savings_goal_screen.dart';
import 'transactions_screen.dart';

/// One shared fund, with ordered items. Editing the plan and recording a real
/// purchase are separate actions; opening a shop never creates an expense.
class SavingsGoalDetailsScreen extends StatefulWidget {
  const SavingsGoalDetailsScreen({
    super.key,
    required this.goalId,
    this.importProduct,
  });
  final String goalId;
  final GoalProductLoader? importProduct;
  @override
  State<SavingsGoalDetailsScreen> createState() =>
      _SavingsGoalDetailsScreenState();
}

class _SavingsGoalDetailsScreenState extends State<SavingsGoalDetailsScreen> {
  final _scroll = ScrollController();
  bool _busy = false;
  bool _ordering = false;
  String? _notice;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<bool> _write(Future<void> Function() action) async {
    if (_busy) return false;
    setState(() => _busy = true);
    final saved = await guardStoreWrite(
      ScaffoldMessenger.of(context),
      AppLocalizations.of(context),
      action,
    );
    if (mounted) setState(() => _busy = false);
    return saved;
  }

  Future<void> _editItem(SavingsGoal goal, [SavingsGoalItem? item]) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context);
    if (item == null && goal.editableItems.length >= 100) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.goalItemsLimit)));
      return;
    }
    final edited = await showGoalItemEditor(
      context,
      item: item,
      goalTotalCentavos: goal.targetCentavos,
      importProduct: widget.importProduct,
    );
    if (edited == null || !mounted) return;
    final store = SobraScope.of(context);
    await _write(
      () => store.saveSavingsGoalItem(
        goalId: goal.id,
        item: edited,
        adding: item == null,
      ),
    );
  }

  Future<void> _remove(SavingsGoal goal, SavingsGoalItem item) async {
    final l10n = AppLocalizations.of(context);
    final yes = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.goalItemRemoveTitle),
        content: Text(l10n.goalItemRemoveBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    final store = SobraScope.of(context);
    await _write(() => store.removeSavingsGoalItem(goal.id, item.id));
  }

  Future<void> _purchase(SavingsGoal goal, SavingsGoalItem item) async {
    final result = await Navigator.push<GoalPurchaseResult>(
      context,
      MaterialPageRoute(
        builder: (_) => GoalPurchaseScreen(
          goal: goal,
          item: item,
          readPrice: widget.importProduct,
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(
      () => _notice = AppLocalizations.of(
        context,
      ).goalItemsPurchaseSaved(item.name),
    );
    if (_scroll.hasClients) {
      await _scroll.animateTo(
        0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _openShop(String url) async {
    final uri = safeGoalUrl(url);
    if (uri == null) return;
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    } on Object {
      /* Offer a visible failure without changing the plan. */
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).goalBrowserLoadFailed),
        ),
      );
    }
  }

  Future<void> _editGoal(SavingsGoal goal) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => SavingsGoalScreen(existing: goal)),
    );
    if (mounted &&
        SobraScope.of(context).activeSavingsGoal?.id != widget.goalId) {
      Navigator.pop(context);
    }
  }

  void _ledger() => Navigator.push<void>(
    context,
    MaterialPageRoute(
      builder: (_) => Scaffold(
        backgroundColor: AppColors.surface,
        body: TransactionsScreen(goalId: widget.goalId, showBackButton: true),
      ),
    ),
  );

  Future<void> _reorder(
    SavingsGoal goal,
    List<SavingsGoalItem> pending,
    int oldIndex,
    int newIndex,
  ) async {
    if (_busy) return;
    if (newIndex > oldIndex) newIndex--;
    final changed = pending.toList();
    changed.insert(newIndex, changed.removeAt(oldIndex));
    final ids = [
      ...changed.map((item) => item.id),
      ...goal.items.where((item) => item.isPurchased).map((item) => item.id),
    ];
    final store = SobraScope.of(context);
    await _write(() => store.reorderSavingsGoalItems(goal.id, ids));
  }

  Future<void> _recordSavings() => Navigator.of(context).push<void>(
    MaterialPageRoute(
      builder: (context) => Scaffold(
        backgroundColor: AppColors.surface,
        body: RegisterScreen(
          title: AppLocalizations.of(context).goalRecordSavings,
          onBack: () => Navigator.of(context).pop(),
          lockMode: true,
          initialMode: RegisterMode.income,
          initialIncomeAllocation: IncomeAllocation.savings,
          onSaved: () => Navigator.of(context).pop(),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final store = SobraScope.of(context);
    final goal = store.activeSavingsGoal;
    final l10n = AppLocalizations.of(context);
    if (goal == null || goal.id != widget.goalId) {
      return Scaffold(
        body: SafeArea(
          child: PixelTopBar(
            title: l10n.goalTitle,
            onBack: () => Navigator.pop(context),
          ),
        ),
      );
    }
    String money(int amount) =>
        l10n.money(store.currency, amount, showCode: false);
    final funded = store.savingsGoalProgressCentavos;
    final spent = goal.purchasedCentavos;
    final pending = goal.editableItems
        .where((item) => !item.isPurchased)
        .toList();
    final bought = goal.items.where((item) => item.isPurchased).toList();
    final ratio = (funded / goal.targetCentavos).clamp(0.0, 1.0);
    final date = goal.targetDate;
    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListView(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                children: [
                  PixelTopBar(
                    title: l10n.goalTitle,
                    onBack: _busy ? null : () => Navigator.pop(context),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          key: const ValueKey('goal-history'),
                          tooltip: l10n.goalCompletedHistory,
                          onPressed: _busy
                              ? null
                              : () => Navigator.push<void>(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const CompletedSavingsGoalsScreen(),
                                  ),
                                ),
                          icon: const Icon(Icons.history),
                        ),
                        IconButton(
                          key: const ValueKey('goal-edit-plan'),
                          tooltip: l10n.goalEdit,
                          onPressed: _busy ? null : () => _editGoal(goal),
                          icon: const Icon(Icons.edit_outlined),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (_notice != null) ...[
                    PixelHint(text: _notice!),
                    const SizedBox(height: 12),
                  ],
                  PixelCard(
                    key: ValueKey(
                      store.isSavingsGoalComplete
                          ? 'goal-completed-status'
                          : 'goal-items-summary',
                    ),
                    color: AppColors.tealSoft,
                    elevation: PixelElevation.none,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(goal.name, style: pixelText(size: 21, bold: true)),
                        const SizedBox(height: 12),
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 12,
                          runSpacing: 6,
                          children: [
                            Text(
                              '${money(funded)} / ${l10n.money(store.currency, goal.targetCentavos)}',
                              style: pixelText(size: 16, bold: true),
                            ),
                            Text(
                              '${(ratio * 100).floor()}%',
                              style: pixelText(
                                size: 17,
                                bold: true,
                                color: AppColors.tealInk,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        LinearProgressIndicator(
                          value: ratio,
                          minHeight: 12,
                          color: AppColors.teal,
                          backgroundColor: AppColors.surface,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.goalItemsCount(goal.editableItems.length),
                          style: pixelText(size: 13, color: AppColors.tealInk),
                        ),
                        if (date != null && funded < goal.targetCentavos) ...[
                          const SizedBox(height: 6),
                          Text(
                            l10n.goalCardPerCycle(
                              MaterialLocalizations.of(
                                context,
                              ).formatMediumDate(date),
                              money(
                                ((goal.targetCentavos - funded) /
                                        store.payCyclesThrough(date))
                                    .ceil(),
                              ),
                            ),
                            style: pixelText(
                              size: 13,
                              color: AppColors.tealInk,
                            ),
                          ),
                        ],
                        if (spent > 0) ...[
                          const SizedBox(height: 8),
                          Text(
                            l10n.goalItemsProgressHint,
                            style: pixelText(size: 13, color: AppColors.muted),
                          ),
                          const Divider(height: 24),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _fund(
                                  l10n.goalItemsRemainingFunds,
                                  money(store.savingsGoalAvailableCentavos),
                                  true,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _fund(
                                  l10n.goalItemsSpent,
                                  money(spent),
                                  false,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  // Recording savings lived only at the foot of the edit
                  // form, behind the pencil, so this screen had no way to
                  // put money into the goal it shows.
                  if (!store.isSavingsGoalComplete) ...[
                    const SizedBox(height: 14),
                    PixelButton(
                      key: const ValueKey('goal-record-savings'),
                      label: l10n.goalRecordSavings,
                      icon: Icons.add,
                      onPressed: _busy ? null : _recordSavings,
                      maxLines: 2,
                    ),
                  ],
                  const SizedBox(height: 20),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    children: [
                      Text(
                        l10n.goalItemsTitle,
                        style: pixelText(size: 17, bold: true),
                      ),
                      if (pending.length > 1)
                        TextButton(
                          onPressed: _busy
                              ? null
                              : () => setState(() => _ordering = !_ordering),
                          child: Text(l10n.goalItemsOrder),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ReorderableListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    buildDefaultDragHandles: false,
                    itemCount: pending.length,
                    onReorder: (oldIndex, newIndex) =>
                        _reorder(goal, pending, oldIndex, newIndex),
                    itemBuilder: (context, index) => Padding(
                      key: ValueKey(pending[index].id),
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _item(goal, pending[index], index, pending),
                    ),
                  ),
                  if (bought.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    ExpansionTile(
                      key: const ValueKey('goal-purchased-items'),
                      title: Text(
                        l10n.goalItemsPurchasedCount(bought.length),
                        style: pixelText(size: 16, bold: true),
                      ),
                      leading: const Icon(
                        Icons.check_circle,
                        color: AppColors.tealInk,
                      ),
                      backgroundColor: AppColors.tealSoft,
                      collapsedBackgroundColor: AppColors.tealSoft,
                      children: [
                        for (final item in bought)
                          ListTile(
                            leading: GoalProductThumbnail(url: item.imageUrl),
                            title: Text(
                              item.name,
                              style: pixelText(size: 14, bold: true),
                            ),
                            subtitle: Text(
                              '${money(item.purchaseCentavos!)} · ${MaterialLocalizations.of(context).formatShortDate(item.purchasedAt!)}',
                              style: pixelText(size: 13),
                            ),
                            trailing: IconButton(
                              tooltip: l10n.goalItemsViewLedger,
                              icon: const Icon(Icons.receipt_long_outlined),
                              onPressed: _ledger,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    PixelButton(
                      key: const ValueKey('goal-view-ledger'),
                      label: l10n.goalItemsViewLedger,
                      variant: PixelButtonVariant.secondary,
                      onPressed: _ledger,
                      maxLines: 2,
                    ),
                  ],
                  const SizedBox(height: 12),
                  PixelButton(
                    key: const ValueKey('goal-add-item'),
                    label: l10n.goalItemAdd,
                    icon: Icons.add,
                    variant: PixelButtonVariant.secondary,
                    onPressed: _busy ? null : () => _editItem(goal),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 12),
                  PixelHint(text: l10n.goalItemsOrderHint),
                  if (store.isSavingsGoalComplete) ...[
                    const SizedBox(height: 14),
                    PixelButton(
                      key: const ValueKey('goal-new'),
                      label: l10n.goalNewGoal,
                      maxLines: 2,
                      onPressed: _busy || !store.isSavingsGoalComplete
                          ? null
                          : () async {
                              await Navigator.push<void>(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => SavingsGoalScreen(
                                    replacingCompletedGoalId: goal.id,
                                    initialStartingCentavos: pending.isEmpty
                                        ? store.savingsGoalAvailableCentavos
                                        : null,
                                  ),
                                ),
                              );
                              if (context.mounted &&
                                  store.activeSavingsGoal?.id != goal.id) {
                                Navigator.pop(context);
                              }
                            },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _fund(String label, String value, bool remaining) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: pixelText(size: 13, bold: true)),
      const SizedBox(height: 6),
      Text(
        value,
        style: pixelText(
          size: 22,
          bold: true,
          color: remaining ? AppColors.tealInk : AppColors.ink,
        ),
      ),
    ],
  );

  Widget _item(
    SavingsGoal goal,
    SavingsGoalItem item,
    int index,
    List<SavingsGoalItem> pending,
  ) {
    final l10n = AppLocalizations.of(context);
    final store = SobraScope.of(context);
    String money(int amount) =>
        l10n.money(store.currency, amount, showCode: false);
    final allocated = store.savingsGoalItemAllocatedCentavos(item.id);
    final ready = allocated >= item.targetCentavos;
    return PixelCard(
      elevation: PixelElevation.none,
      color: ready ? AppColors.tealSoft : AppColors.surface,
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (goal.items.length > 1)
                ReorderableDragStartListener(
                  index: index,
                  enabled: !_busy,
                  child: const SizedBox(
                    width: 24,
                    height: 48,
                    child: Icon(
                      Icons.drag_indicator,
                      size: 20,
                      color: AppColors.muted,
                    ),
                  ),
                ),
              GoalProductThumbnail(
                url: item.imageUrl,
                size: 44,
                icon: item.productUrl == null
                    ? Icons.edit_note
                    : Icons.shopping_bag_outlined,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 4,
                      children: [
                        Text(item.name, style: pixelText(size: 15, bold: true)),
                        Text(
                          money(item.targetCentavos),
                          style: pixelText(size: 14, bold: true),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.merchantName ??
                          (item.productUrl == null
                              ? l10n.goalItemsManual
                              : Uri.parse(item.productUrl!).host),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: pixelText(size: 13, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                enabled: !_busy,
                tooltip: l10n.edit,
                onSelected: (value) {
                  if (value == 'edit') {
                    _editItem(goal, item);
                  } else if (value == 'purchase') {
                    _purchase(goal, item);
                  } else {
                    _remove(goal, item);
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(value: 'edit', child: Text(l10n.edit)),
                  if (!ready && store.savingsGoalAvailableCentavos > 0)
                    PopupMenuItem(
                      value: 'purchase',
                      child: Text(l10n.goalItemRecord),
                    ),
                  if (goal.items.length > 1)
                    PopupMenuItem(value: 'delete', child: Text(l10n.delete)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (ready)
            Text(
              l10n.goalItemReady,
              style: pixelText(size: 14, bold: true, color: AppColors.tealInk),
            )
          else if (allocated == 0)
            Text(
              l10n.goalItemWaiting,
              style: pixelText(size: 13, color: AppColors.muted),
            )
          else ...[
            LinearProgressIndicator(
              value: allocated / item.targetCentavos,
              color: AppColors.teal,
              backgroundColor: AppColors.line,
              minHeight: 5,
            ),
            const SizedBox(height: 6),
            Text(
              '${money(allocated)} · ${l10n.goalItemShort(money(item.targetCentavos - allocated))}',
              style: pixelText(size: 13, color: AppColors.tealInk),
            ),
          ],
          if (ready || item.productUrl != null) ...[
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              alignment: WrapAlignment.end,
              children: [
                if (item.productUrl != null)
                  TextButton.icon(
                    onPressed: _busy ? null : () => _openShop(item.productUrl!),
                    icon: const Icon(Icons.open_in_new, size: 16),
                    label: Text(l10n.goalItemView),
                  ),
                if (ready)
                  FilledButton(
                    onPressed: _busy ? null : () => _purchase(goal, item),
                    key: ValueKey('goal-buy-${item.id}'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.teal,
                      shape: const RoundedRectangleBorder(),
                    ),
                    child: Text(l10n.goalItemRecord),
                  ),
              ],
            ),
          ],
          if (_ordering)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  tooltip: l10n.goalItemMoveUp,
                  onPressed: _busy || index == 0
                      ? null
                      : () => _reorder(goal, pending, index, index - 1),
                  icon: const Icon(Icons.arrow_upward),
                ),
                IconButton(
                  tooltip: l10n.goalItemMoveDown,
                  onPressed: _busy || index == pending.length - 1
                      ? null
                      : () => _reorder(goal, pending, index, index + 2),
                  icon: const Icon(Icons.arrow_downward),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
