import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../l10n/labels.dart';
import '../models/cycle_record.dart';
import '../models/recurring_expense.dart';
import '../models/room_design.dart';
import '../services/app_telemetry.dart';
import '../services/native_ad_service.dart';
import '../state/sobra_store.dart';
import '../theme/app_theme.dart';
import '../widgets/cat_sprite.dart';
import '../widgets/fixed_expenses.dart';
import '../widgets/gamification_ui.dart';
import '../widgets/pixel_ui.dart';
import '../widgets/projection_pending_note.dart';
import '../widgets/room_scene.dart';
import '../widgets/room_time_of_day_builder.dart';
import '../widgets/starter_friend.dart';
import '../widgets/seasonal_costume_gift.dart';
import '../widgets/savings_goal_card.dart';
import '../widgets/sobra_native_ad.dart';
import '../widgets/transaction_row.dart';
import 'app_shell.dart';
import 'collection_screen.dart';
import 'daily_mission_screen.dart';
import 'first_expense_screen.dart';
import 'room_screen.dart';
import 'xp_history_screen.dart';

/// What stands in for the headline while no budget has been set.
///
/// It leads to Presupuesto rather than opening an amount dialog of its own:
/// that screen already asks this exact question, and one place to answer it
/// keeps the two from drifting apart.
class _BudgetQuest extends StatelessWidget {
  const _BudgetQuest({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PixelCard(
      color: AppColors.tealSoft,
      borderColor: AppColors.tealInk,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.homeFirstQuestLabel,
            style: pixelText(size: 12, bold: true, color: AppColors.tealInk),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.homeBudgetQuestBody,
            style: pixelText(size: 14, bold: true, height: 1.45),
          ),
          const SizedBox(height: 12),
          PixelButton(label: l10n.budgetSetAction, onPressed: onTap),
        ],
      ),
    );
  }
}

/// The first expense, offered again on Inicio to somebody who has none yet.
///
/// Mostly for whoever answered "Aún no he gastado" at the end of onboarding,
/// but also for installs from before the guided screen existed. It opens that
/// same guided screen rather than the register tab, so the first record is
/// asked for the same way wherever it starts.
class _FirstExpenseCard extends StatelessWidget {
  const _FirstExpenseCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final store = SobraScope.of(context);
    return PixelCard(
      color: AppColors.tealSoft,
      borderColor: AppColors.tealInk,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.firstExpenseRecordTitle,
            style: pixelText(size: 12, bold: true, color: AppColors.tealInk),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.homeFirstExpenseTitle,
            style: pixelText(size: 17, bold: true),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.homeFirstExpenseBody,
            style: pixelText(size: 13, color: AppColors.tealInk, height: 1.4),
          ),
          const SizedBox(height: 12),
          PixelButton(
            label: l10n.homeFirstExpenseAction,
            onPressed: () => showFirstExpenseGuide(
              context,
              origin: FirstExpenseOrigin.homeCard,
            ),
          ),
          const SizedBox(height: 4),
          TextButton(
            onPressed: () async {
              final saved = await guardStoreWrite(
                ScaffoldMessenger.of(context),
                l10n,
                store.snoozeFirstExpenseCard,
              );
              if (!saved) return;
              unawaited(
                AppTelemetry.instance.event(TelemetryEvent.firstExpense, {
                  'origin': FirstExpenseOrigin.homeCard,
                  'result': FirstExpenseResult.snoozed,
                }),
              );
            },
            child: Text(
              l10n.homeFirstExpenseLater,
              style: pixelText(size: 13, bold: true, color: AppColors.tealInk),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.active = true});

  final bool active;

  @override
  Widget build(BuildContext context) {
    final store = SobraScope.of(context);
    final shell = AppShellScope.of(context);
    final homeAds = HomeNativeAdScope.maybeOf(context);
    final recent = store.movements.take(3).toList();
    final hasBudget = store.hasBudget;
    // Over budget the headline stops being about today and reports the
    // cycle's own deficit, so the label and the colour follow it. Nothing is
    // over when nothing was set.
    final overCycleBudget = hasBudget && store.remainingBudgetCentavos < 0;
    // The cat still reacts to the day itself: the headline now floors at
    // zero, so it can no longer tell a spent day from an untouched one.
    // Without a budget the allowance is zero, and measuring the day against
    // it would have the cat counselling restraint about a limit nobody set.
    final onTrack =
        !hasBudget ||
        (!overCycleBudget &&
            store.spentTodayCentavos <= store.dailyAllowanceCentavos);
    final xp = store.xpProgress;
    final missions = store.dailyMissions;
    final l10n = AppLocalizations.of(context);
    final currency = store.currency;
    final textTheme = Theme.of(context).textTheme;
    final fixedDue = store.isFixedHomeCardSnoozed
        ? const <FixedOccurrence>[]
        : store.fixedDueOnHome;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        key: const PageStorageKey('home-scroll'),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            sliver: SliverList.list(
              children: [
                PixelTopBar(
                  title: l10n.appName,
                  trailing: IconButton(
                    tooltip: l10n.settingsTitle,
                    onPressed: () => shell.select(AppTab.settings),
                    icon: const Icon(Icons.settings, size: 28),
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 18),
                if (store.justClosedCycle case final closed?) ...[
                  _NewCycleCard(record: closed),
                  const SizedBox(height: 14),
                ],
                // The headline is the cycle's money, named after the pay
                // schedule. It used to be today's slice, which stops at zero
                // the moment a day runs out, and a Play review read that
                // frozen zero as expenses never coming off the month.
                Text(
                  storeCycleLeftLabel(l10n, store),
                  style: textTheme.titleSmall,
                ),
                const SizedBox(height: 4),
                if (!hasBudget) ...[
                  // The figure's place is kept rather than closed up, so the
                  // screen still reads as the one it always was and the card
                  // under it is plainly what fills the gap.
                  Text(
                    emDash,
                    style: textTheme.displayLarge?.copyWith(
                      color: AppColors.line,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _BudgetQuest(onTap: () => shell.select(AppTab.budget)),
                ] else ...[
                  FittedBox(
                    alignment: AlignmentDirectional.centerStart,
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.money(currency, store.remainingBudgetCentavos),
                      key: const ValueKey('home-cycle-left'),
                      style: textTheme.displayLarge?.copyWith(
                        color: overCycleBudget
                            ? AppColors.dangerInk
                            : AppColors.teal,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SegmentedProgress(
                    value: store.budgetProgress,
                    danger: overCycleBudget,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          overCycleBudget
                              ? l10n.homeOverBudget(
                                  l10n.money(
                                    currency,
                                    store.totalBudgetCentavos,
                                    showCode: false,
                                  ),
                                )
                              : l10n.homeBudgetSpent(
                                  l10n.money(
                                    currency,
                                    store.totalSpentCentavos,
                                    showCode: false,
                                  ),
                                  l10n.money(
                                    currency,
                                    store.totalBudgetCentavos,
                                    showCode: false,
                                  ),
                                ),
                          style: textTheme.bodySmall?.copyWith(
                            color: overCycleBudget
                                ? AppColors.dangerInk
                                : AppColors.muted,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Flexible: on a small phone under large text the two
                      // lines share the row and wrap rather than overflow.
                      Flexible(
                        child: Text(
                          l10n.homeCycleEnds(
                            shortCycleDate(l10n, store.cycleEnd),
                            l10n.daysCount(store.daysRemaining),
                          ),
                          textAlign: TextAlign.end,
                          style: textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: _TodayTile(store: store)),
                        const SizedBox(width: 10),
                        Expanded(child: _SavedTile(store: store)),
                      ],
                    ),
                  ),
                  // Over budget, the line above already is the cycle's end;
                  // a projection of the same deficit would only repeat it.
                  if (!overCycleBudget) ...[
                    const SizedBox(height: 12),
                    if (store.isProjectionReady)
                      _HomeProjection(
                        store: store,
                        onTap: () => shell.select(AppTab.budget),
                      )
                    else
                      ProjectionPendingNote(store: store),
                  ],
                  if (store.cycleFixedPaidCentavos > 0) ...[
                    const SizedBox(height: 10),
                    _FixedPaidLine(
                      amountCentavos: store.cycleFixedPaidCentavos,
                      onTap: () => shell.select(AppTab.budget),
                    ),
                  ],
                ],
                if (fixedDue.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  FixedDueCard(
                    occurrences: fixedDue,
                    onSeeAll: () => shell.select(AppTab.budget),
                  ),
                ],
                const SizedBox(height: 18),
                _HomeRoomCard(
                  active: active,
                  message: onTrack ? l10n.homeGoingWell : l10n.homeAdjustCalmly,
                  roomId: store.equippedRoomId,
                  placements: store.roomDecorationsFor(),
                  catMotion: onTrack ? CatMotion.idle : CatMotion.concern,
                  catLoop: onTrack,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const RoomScreen()),
                  ),
                ),
                const SizedBox(height: 12),
                const SavingsGoalCard(),
                if (store.canClaimSeasonalCostumes) ...[
                  const SizedBox(height: 16),
                  const SeasonalCostumeGiftBanner(),
                ],
                if (store.showsFirstExpenseCard) ...[
                  const SizedBox(height: 16),
                  const _FirstExpenseCard(),
                ],
                // Between the goals above and the level section below.
                //
                // Everything the tab exists for — the figure, the projection,
                // the room, the savings card — stays above it, and a section
                // boundary keeps a card-shaped ad from reading as one of the
                // app's own cards. The foot of the screen was the other
                // candidate: it sits past the cycle bar and the recent rows,
                // roughly three screens down, far enough that most sessions
                // would never render it, and an ad nobody sees earns nothing.
                //
                // Not before the first movement: Inicio is the screen a new
                // install opens on, and [AdMobConfig.nativeGraceDays] is zero,
                // so without this the very first thing the app ever shows
                // would have an ad in it.
                if (homeAds != null &&
                    homeAds.shouldPlace &&
                    recent.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  SobraNativeAd(
                    key: ValueKey('home-native-ad-${homeAds.visitId}'),
                    controller: homeAds,
                  ),
                ],
                const SizedBox(height: 18),
                LevelStrip(
                  level: xp.level,
                  title: xpLevelTitle(
                    l10n,
                    xp.level,
                    CharacterCatalog.resolve(store.characterId).displayName,
                  ),
                  subtitle: l10n.xpTotal(xp.totalXp),
                  currentXp: xp.currentLevelXp,
                  targetXp: xp.targetLevelXp,
                  trailingLabel: xp.isMaxLevel
                      ? l10n.xpMaxLevel
                      : l10n.xpRemaining(xp.remainingXp),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const XpHistoryScreen(),
                    ),
                  ),
                  missionLabel: l10n.dailyMissionTitle,
                  missionProgress: missions.allDone
                      ? l10n.dailyMissionAllDone
                      : l10n.dailyMissionProgress(
                          missions.completedCount,
                          missions.totalCount,
                        ),
                  missionXpLabel: missions.allDone
                      ? l10n.dailyMissionAllDone
                      : l10n.xpAmount(missions.possibleXp - missions.earnedXp),
                  missionCompletedCount: missions.completedCount,
                  onMissionTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const DailyMissionScreen(),
                    ),
                  ),
                  footer: switch (store.waitingStarter) {
                    final waiting? => StarterWaitingRow(
                      characterId: waiting.id,
                      recordedDays: store.recordedDayCount,
                      recordedToday: store.recordedToday,
                      adProgress: store.rewardedAdProgressFor(waiting.id),
                      adTarget: waiting.rewardedAdTarget!,
                      // The collection is where rewarded ads play; this only
                      // opens the starter's card there.
                      onCallWithAds: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => CollectionScreen(
                            origin: CollectionOrigin.home,
                            initialEntryId: waiting.id,
                          ),
                        ),
                      ),
                    ),
                    null => null,
                  },
                ),
                // With a budget, the cycle bar and its figures sit under the
                // headline. Without one there is no bar to fill, but days
                // remaining and what was spent are true either way.
                if (!hasBudget) ...[
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.homeCycleProgress, style: textTheme.titleSmall),
                      Text(
                        l10n.daysCount(store.daysRemaining),
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _BudgetFigure(
                    label: l10n.spent,
                    value: l10n.money(
                      currency,
                      store.totalSpentCentavos,
                      showCode: false,
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.homeRecentMovements,
                        style: textTheme.titleMedium,
                      ),
                    ),
                    if (recent.isNotEmpty)
                      TextButton(
                        onPressed: () => shell.select(AppTab.movements),
                        child: Text(l10n.homeSeeAll),
                      ),
                  ],
                ),
                if (recent.isEmpty) ...[
                  const SizedBox(height: 6),
                  PixelEmptyState(
                    icon: Icons.receipt_long_outlined,
                    title: l10n.transactionsEmptyTitle,
                    message: l10n.transactionsEmptyMessage,
                  ),
                ] else
                  ...recent.map((entry) => MovementRow(movement: entry)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Where the cycle is heading, from the budget tab's projection.
///
/// It lived at the foot of Presupuesto, under every category, and a Play
/// review asked for savings estimates the app already made. One line under
/// today's figure puts it where people look; the tap leads to the full card.
class _HomeProjection extends StatelessWidget {
  const _HomeProjection({required this.store, required this.onTap});

  final SobraStore store;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final projected = store.projectedRemainderCentavos;
    final amount = l10n.money(store.currency, projected.abs(), showCode: false);
    return PixelCard(
      elevation: PixelElevation.none,
      color: AppColors.cashSoft,
      borderColor: AppColors.cashInk,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      onTap: onTap,
      child: Row(
        children: [
          const Icon(Icons.savings_outlined, color: AppColors.cashInk),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeProjectionLead(shortCycleDate(l10n, store.cycleEnd)),
                  style: pixelText(size: 12, color: AppColors.cashInk),
                ),
                const SizedBox(height: 2),
                Text(
                  projected >= 0
                      ? l10n.homeProjectionLeft(amount)
                      : l10n.homeProjectionShort(amount),
                  style: pixelText(
                    size: 16,
                    bold: true,
                    color: projected >= 0
                        ? AppColors.tealInk
                        : AppColors.dangerInk,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.cashInk),
        ],
      ),
    );
  }
}

/// What can still be spent today, beside the cycle's figure.
///
/// The headline moved to the cycle, but the daily slice is still how the
/// app paces a cycle, so it keeps a tile of its own. A spent day says when
/// the money comes back rather than sitting at zero.
class _TodayTile extends StatelessWidget {
  const _TodayTile({required this.store});

  final SobraStore store;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = store.currency;
    String money(int centavos) =>
        l10n.money(currency, centavos, showCode: false);
    // Over budget [SobraStore.todayRemainingCentavos] carries the cycle's
    // deficit, which the headline already shows; the day itself has nothing.
    final left = store.remainingBudgetCentavos < 0
        ? 0
        : store.todayRemainingCentavos;
    final limit = money(store.dailyAllowanceCentavos);
    final tomorrow = store.tomorrowAllowanceCentavos;
    final note = switch (left) {
      > 0 when store.spentTodayCentavos > 0 => l10n.homeTodayLimitSpent(
        limit,
        money(store.spentTodayCentavos),
      ),
      > 0 => l10n.homeTodayLimitOnly(limit),
      _ when tomorrow == null => l10n.homeTodayLastDay,
      _ when tomorrow > 0 => l10n.homeTodayRefill(money(tomorrow)),
      _ => l10n.homeTodayLimitSpent(limit, money(store.spentTodayCentavos)),
    };
    return _HomeTile(
      key: const ValueKey('home-today-tile'),
      title: l10n.homeTodayTile,
      value: money(left),
      note: note,
      ink: AppColors.cashInk,
      fill: AppColors.cashSoft,
    );
  }
}

/// Income put into savings this cycle, and the goal it fills.
///
/// Savings never touch the budget, so before this they showed up nowhere on
/// Inicio, and a reviewer who put extra income aside concluded it had not
/// been added to their savings at all.
class _SavedTile extends StatelessWidget {
  const _SavedTile({required this.store});

  final SobraStore store;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final percent = store.savingsGoalPercentWith(0);
    return _HomeTile(
      key: const ValueKey('home-saved-tile'),
      title: l10n.homeSavedTile,
      value: l10n.money(
        store.currency,
        store.savedThisCycleCentavos,
        showCode: false,
      ),
      note: percent != null
          ? l10n.homeSavedGoal(l10n.displayDigits('$percent'))
          : store.transferredThisCycleCentavos > 0
          ? l10n.homeSavedBothSources
          : l10n.homeSavedHint,
      ink: AppColors.tealInk,
      fill: AppColors.tealSoft,
    );
  }
}

class _HomeTile extends StatelessWidget {
  const _HomeTile({
    super.key,
    required this.title,
    required this.value,
    required this.note,
    required this.ink,
    required this.fill,
  });

  final String title;
  final String value;
  final String note;
  final Color ink;
  final Color fill;

  @override
  Widget build(BuildContext context) {
    return PixelCard(
      elevation: PixelElevation.none,
      color: fill,
      borderColor: ink,
      padding: const EdgeInsets.fromLTRB(11, 9, 11, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: pixelText(size: 12, bold: true, color: ink)),
          const SizedBox(height: 2),
          FittedBox(
            alignment: AlignmentDirectional.centerStart,
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: pixelText(size: 26, bold: true, color: ink),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            note,
            style: pixelText(size: 12, color: AppColors.muted, height: 1.35),
          ),
        ],
      ),
    );
  }
}

/// Fixed payments made this cycle, which never move the figures above.
///
/// Paying rent is meant to leave the budget alone, but with nothing on screen
/// recording it, a payment that changed no number looked like one that was
/// never saved.
class _FixedPaidLine extends StatelessWidget {
  const _FixedPaidLine({required this.amountCentavos, required this.onTap});

  final int amountCentavos;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final store = SobraScope.of(context);
    return PixelCard(
      key: const ValueKey('home-fixed-paid'),
      elevation: PixelElevation.none,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      onTap: onTap,
      child: Row(
        children: [
          const Icon(Icons.push_pin_outlined, color: AppColors.violet),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.homeFixedPaid(
                l10n.money(store.currency, amountCentavos, showCode: false),
              ),
              style: pixelText(size: 13, bold: true),
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.muted),
        ],
      ),
    );
  }
}

/// How the cycle that just closed ended, on the first day of the next one.
///
/// The headline refills to the whole budget overnight. Without a word about
/// the cycle before, that jump looks like the old expenses disappearing.
class _NewCycleCard extends StatelessWidget {
  const _NewCycleCard({required this.record});

  final CycleRecord record;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final store = SobraScope.of(context);
    final result = record.resultCentavos;
    final amount = l10n.money(store.currency, result.abs(), showCode: false);
    return PixelCard(
      key: const ValueKey('home-new-cycle'),
      elevation: PixelElevation.none,
      color: AppColors.tealSoft,
      borderColor: AppColors.tealInk,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.homeNewCycleTitle,
            style: pixelText(size: 15, bold: true, color: AppColors.tealInk),
          ),
          const SizedBox(height: 3),
          Text(
            result >= 0
                ? l10n.homeNewCycleLeft(amount)
                : l10n.homeNewCycleOver(amount),
            style: pixelText(size: 13, height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _HomeRoomCard extends StatelessWidget {
  const _HomeRoomCard({
    required this.active,
    required this.message,
    required this.roomId,
    required this.placements,
    required this.catMotion,
    required this.catLoop,
    required this.onTap,
  });

  final bool active;

  final String message;
  final String roomId;
  final Map<RoomSlot, String> placements;
  final CatMotion catMotion;
  final bool catLoop;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      label: l10n.roomOpen,
      child: PixelCard(
        padding: EdgeInsets.zero,
        elevation: PixelElevation.none,
        onTap: onTap,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              child: Row(
                children: [
                  const Icon(Icons.home, color: AppColors.ink, size: 24),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.roomTitle,
                      style: pixelText(size: 16, bold: true),
                    ),
                  ),
                  Text(
                    l10n.roomDecorate,
                    style: pixelText(
                      size: 13,
                      bold: true,
                      color: AppColors.tealInk,
                    ),
                  ),
                  const SizedBox(width: 3),
                  const Icon(Icons.chevron_right, color: AppColors.ink),
                ],
              ),
            ),
            const Divider(height: 2.5, thickness: 2.5, color: AppColors.ink),
            AspectRatio(
              aspectRatio: 1,
              child: DecoratedBox(
                position: DecorationPosition.foreground,
                decoration: const BoxDecoration(
                  border: Border(
                    left: BorderSide(color: AppColors.ink, width: 2.5),
                    right: BorderSide(color: AppColors.ink, width: 2.5),
                    bottom: BorderSide(color: AppColors.ink, width: 2.5),
                  ),
                ),
                // The same light as the room it opens, so tapping through
                // does not turn day into night.
                child: RoomTimeOfDayBuilder(
                  builder: (context, phase) => RoomScene(
                    variant: RoomSceneVariant.preview,
                    animateItems: active,
                    roomId: roomId,
                    placements: placements,
                    message: message,
                    catMotion: catMotion,
                    catLoop: catLoop,
                    timeOfDay: phase,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What was spent, under the cycle line of a budget-less Inicio.
///
/// The label stays quiet and the number takes the ink, so it reads at a
/// glance without dropping under the minimum legible size.
class _BudgetFigure extends StatelessWidget {
  const _BudgetFigure({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: pixelText(size: 12, color: AppColors.muted),
          ),
          TextSpan(text: value, style: pixelText(size: 12, bold: true)),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
