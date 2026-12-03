import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/data/catalog_preview_data.dart';
import 'package:sobra_app/l10n/generated/app_localizations.dart';
import 'package:sobra_app/models/expense_entry.dart';
import 'package:sobra_app/models/income_entry.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/services/daily_reminder.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/widgets/cat_sprite.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.sobra.app/daily_reminder');
  final ko = lookupAppLocalizations(const Locale('ko'));
  final es = lookupAppLocalizations(const Locale('es'));
  final now = DateTime(2026, 11, 23, 19);

  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() {
    DailyReminder.resetForTesting();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  Future<SobraStore> started() async {
    final store = await SobraStore.load(now: () => now);
    await store.configureOnboarding(
      budgetCentavos: 500000,
      schedule: const PaySchedule.semiMonthly(),
    );
    await store.completeOnboarding();
    return store;
  }

  test(
    'onboarding gate and all selected characters use real valid frames',
    () async {
      final store = await SobraStore.load(now: () => now);
      expect(dailyReminderSnapshot(store, ko)['ready'], false);
      await store.completeOnboarding();
      for (final character in CharacterCatalog.all.values) {
        await store.grantCatalogEntry(character.id);
        await store.equipCharacter(
          CatalogPreviewData.all.firstWhere((e) => e.id == character.id),
        );
        final snapshot = dailyReminderSnapshot(store, ko);
        expect(snapshot['ready'], true);
        expect(snapshot['characterId'], character.id);
        expect(snapshot['iconAsset'], contains('/${character.id}/processing-'));
        final source = snapshot['iconSource'] as List<double>;
        expect(source[0], inInclusiveRange(0, 1 - source[2] + 0.00001));
        expect(source[2], greaterThan(0));
      }
    },
  );

  test(
    'today income or expense suppresses today; backdated records do not',
    () async {
      final store = await started();
      await store.addExpense(
        amountCentavos: 100,
        category: ExpenseCategory.food,
        note: 'private note',
        occurredAt: DateTime(2026, 11, 22),
        paymentMethod: PaymentMethod.cash,
      );
      expect(dailyReminderSnapshot(store, ko)['recordedDays'], ['2026-11-22']);
      final expense = await store.addExpense(
        amountCentavos: 100,
        category: ExpenseCategory.food,
        note: 'private note',
        occurredAt: now,
        paymentMethod: PaymentMethod.cash,
      );
      expect(dailyReminderSnapshot(store, ko)['recordedDays'], [
        '2026-11-22',
        '2026-11-23',
      ]);
      await store.deleteExpense(expense.id);
      expect(dailyReminderSnapshot(store, ko)['recordedDays'], ['2026-11-22']);
      await store.addIncome(
        amountCentavos: 100,
        kind: IncomeKind.extra,
        note: '',
        occurredAt: now,
        destination: PaymentMethod.cash,
        allocation: IncomeAllocation.cycle,
      );
      final snapshot = dailyReminderSnapshot(store, ko);
      expect(snapshot['recordedDays'], ['2026-11-22', '2026-11-23']);
      expect(snapshot.toString(), isNot(contains('private note')));
      expect(snapshot.keys.any((key) => key.contains('amount')), false);
    },
  );

  test(
    'store changes and locale changes update native pending content',
    () async {
      final calls = <MethodCall>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            return call.method == 'isEnabled' ? true : null;
          });
      final store = await started();
      DailyReminder.localize(ko);
      await DailyReminder.initialize(store);
      await store.grantCatalogEntry('rabbit');
      await store.equipCharacter(
        CatalogPreviewData.all.firstWhere((e) => e.id == 'rabbit'),
      );
      await Future<void>.delayed(Duration.zero);
      expect((calls.last.arguments as Map)['characterId'], 'rabbit');
      DailyReminder.localize(es);
      await Future<void>.delayed(Duration.zero);
      expect((calls.last.arguments as Map)['title'], es.dailyReminderTitle);
    },
  );

  test(
    'permission is offered once, denial does not keep asking, opt-out persists',
    () async {
      var wanted = true;
      var requests = 0;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            switch (call.method) {
              case 'isEnabled':
                return false;
              case 'isWanted':
                return wanted;
              case 'setEnabled':
                wanted = call.arguments as bool;
                requests++;
                return false;
              default:
                return null;
            }
          });
      await DailyReminder.initialize(await started());
      await DailyReminder.applyDefaultOnce();
      await DailyReminder.applyDefaultOnce();
      expect(requests, 1);
      await DailyReminder.setEnabled(false);
      await DailyReminder.applyDefaultOnce();
      expect(wanted, false);
      expect(requests, 2);
    },
  );

  test('unsupported platform is non-fatal', () async {
    await DailyReminder.initialize(await started());
    DailyReminder.localize(ko);
    await DailyReminder.applyDefaultOnce();
    expect(DailyReminder.enabled.value, false);
    expect(await DailyReminder.setEnabled(true), false);
  });
}
