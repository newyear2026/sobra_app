import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/models/expense_entry.dart';
import 'package:sobra_app/models/income_entry.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/models/store_failure.dart';
import 'package:sobra_app/state/sobra_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SobraStore store;
  late DateTime now;
  Future<void> setup(PaySchedule schedule) async {
    SharedPreferences.setMockInitialValues({});
    now = DateTime(2026, 12, 3, 10);
    store = await SobraStore.load(now: () => now);
    await store.configureOnboarding(
      budgetCentavos: 100000,
      cashCentavos: 50000,
      schedule: schedule,
    );
    await store.completeOnboarding();
    await store.saveSavingsGoal(
      name: '여행',
      targetCentavos: 50000,
      startingCentavos: 0,
    );
    now = DateTime(2026, 12, 3, 11);
  }

  Future<IncomeEntry> save(
    int amount, {
    DateTime? date,
    bool transfer = true,
    String? goalId,
  }) => store.addIncome(
    amountCentavos: amount,
    kind: transfer ? IncomeKind.budgetTransfer : IncomeKind.extra,
    note: '',
    occurredAt: date ?? now,
    destination: PaymentMethod.cash,
    allocation: IncomeAllocation.savings,
    expectedGoalId: goalId,
  );
  Matcher fails(StoreFailure failure) => throwsA(
    isA<SobraStoreException>().having((e) => e.failure, 'reason', failure),
  );

  for (final schedule in [
    const PaySchedule.monthly(monthlyPayDay: 1),
    const PaySchedule.semiMonthly(),
    PaySchedule.biweekly(anchor: DateTime(2026, 11, 28)),
    const PaySchedule.weekly(weeklyPayDay: DateTime.monday),
    PaySchedule.irregular(irregularCycleStart: DateTime(2026, 12, 1)),
  ]) {
    test(
      '${schedule.type} preview matches both sources, before and on goal date',
      () async {
        await setup(schedule);
        final yesterday = addDays(now, -1);
        for (final (date, transfer) in [
          (yesterday, false),
          (yesterday, true),
          (now, true),
          (now, false),
        ]) {
          final preview = store.previewSavings(
            occurredAt: date,
            amountCentavos: 10000,
            fromBudget: transfer,
          );
          expect(preview.failure, isNull);
          expect(preview.appliesToGoal, date == now);
          await save(10000, date: date, transfer: transfer);
          expect(store.savingsGoalProgressCentavos, preview.goalCentavos);
          expect(store.savingsGoalPercentWith(0), preview.goalPercent);
          expect(store.savedThisCycleCentavos, preview.cycleCentavos);
          expect(store.remainingBudgetCentavos, preview.remainingCentavos);
        }
        expect(store.savingsGoalProgressCentavos, 20000);
        expect(store.savingsGoalPercentWith(0), 40);
        expect(store.savedThisCycleCentavos, 40000);
        expect(store.remainingBudgetCentavos, 80000);
        expect(store.totalSpentCentavos, 0);
        expect(store.cycleIncomes, hasLength(2));
        expect(store.expectedCashCentavos, 60000);
        expect(store.dailyAllowanceCentavos, 80000 ~/ store.daysRemaining);
        now = addDays(store.cycleEnd, 1);
        expect(store.savedThisCycleCentavos, 0);
        expect(store.savingsGoalProgressCentavos, 20000);
        expect(store.remainingBudgetCentavos, 100000);
        final prior = store.previewSavings(
          occurredAt: yesterday,
          amountCentavos: 20000,
        );
        expect(prior.inCurrentCycle, isFalse);
        expect(prior.cycleCentavos, 0);
        expect(prior.goalPercent, 40);
      },
    );
  }

  test(
    'rechecking available money inside the write prevents double allocation',
    () async {
      await setup(const PaySchedule.weekly());
      await store.addExpense(
        amountCentavos: 20000,
        category: ExpenseCategory.food,
        note: '',
        occurredAt: now,
        paymentMethod: PaymentMethod.card,
      );
      await expectLater(save(80001), fails(StoreFailure.savingsAboveBudget));
      final first = save(50000);
      final second = save(50000);
      await first;
      await expectLater(second, fails(StoreFailure.savingsAboveBudget));
      await save(30000);
      expect(store.remainingBudgetCentavos, 0);
      expect(store.totalSpentCentavos, 20000);
      expect(store.savingsGoalPercentWith(0), 100);
      expect(store.incomes, hasLength(2));
      await expectLater(
        save(1, date: addDays(store.cycleStart, -1)),
        fails(StoreFailure.savingsOutsideCycle),
      );
      await expectLater(
        save(1, goalId: 'replaced', transfer: false),
        fails(StoreFailure.savingsGoalChanged),
      );
    },
  );

  test(
    'editing, deleting, undo, backup and replacement use one transfer',
    () async {
      await setup(const PaySchedule.weekly());
      final entry = await save(20000);
      IncomeEntry resize(int amount) =>
          IncomeEntry.fromJson({...entry.toJson(), 'amountCentavos': amount});
      await expectLater(
        store.updateIncome(resize(100001)),
        fails(StoreFailure.savingsAboveBudget),
      );
      expect(store.remainingBudgetCentavos, 80000);
      await store.updateIncome(resize(30000));
      expect(store.savingsGoalProgressCentavos, 30000);
      expect(store.remainingBudgetCentavos, 70000);
      final backup = store.exportJson();
      expect(jsonDecode(backup)['schemaVersion'], 14);
      await store.deleteIncome(entry.id);
      expect(store.savingsGoalProgressCentavos, 0);
      expect(store.remainingBudgetCentavos, 100000);
      await store.restoreIncome(resize(30000));
      await store.restoreIncome(resize(30000));
      expect(store.remainingBudgetCentavos, 70000);
      await store.deleteIncome(entry.id);
      await store.importBackup(backup);
      store = await SobraStore.load(now: () => now);
      expect(store.savingsGoalProgressCentavos, 30000);
      expect(store.expectedCashCentavos, 50000);
      expect(store.remainingBudgetCentavos, 70000);
      await store.removeSavingsGoal(store.activeSavingsGoal!.id);
      await store.saveSavingsGoal(
        name: '새 목표',
        targetCentavos: 50000,
        startingCentavos: 0,
      );
      expect(store.savingsGoalProgressCentavos, 0);
      expect(store.savedThisCycleCentavos, 30000);
      expect(store.remainingBudgetCentavos, 70000);
    },
  );

  test('undo cannot reassign funds that have already been spent', () async {
    await setup(const PaySchedule.weekly());
    final entry = await save(50000);
    await store.deleteIncome(entry.id);
    await store.addExpense(
      amountCentavos: 60000,
      category: ExpenseCategory.food,
      note: '',
      occurredAt: now,
      paymentMethod: PaymentMethod.card,
    );
    await expectLater(
      store.restoreIncome(entry),
      fails(StoreFailure.savingsAboveBudget),
    );
    expect(store.remainingBudgetCentavos, 40000);
    expect(store.savedThisCycleCentavos, 0);
  });

  test(
    'closed cycle only offers unreserved surplus, even after reload and undo',
    () async {
      await setup(const PaySchedule.weekly(weeklyPayDay: DateTime.thursday));
      final start = store.cycleStart;
      final entry = await save(20000);
      now = addDays(store.cycleEnd, 1);
      await store.settleCycles();
      store = await SobraStore.load(now: () => now);
      expect(store.cycleRecords.first.resultCentavos, 80000);
      expect(store.availableGoalAllocationForCycle(start), 80000);
      final rewards = store.xpEvents.where((event) => event.cycleStart == start);
      expect(rewards, isNotEmpty);
      for (final reward in rewards) {
        expect(reward.budgetCentavos, 80000);
        expect(reward.spentCentavos, 0);
      }
      await store.allocateCycleToSavingsGoal(
        cycleStart: start,
        goalId: store.activeSavingsGoal!.id,
        amountCentavos: 80000,
      );
      expect(store.savingsGoalProgressCentavos, 100000);
      await store.deleteIncome(entry.id);
      expect(store.cycleRecords.first.resultCentavos, 100000);
      await store.restoreIncome(entry);
      expect(store.savingsGoalProgressCentavos, 100000);
      expect(store.cycleRecords.first.resultCentavos, 80000);
      expect(store.remainingBudgetCentavos, 100000);
    },
  );
}
