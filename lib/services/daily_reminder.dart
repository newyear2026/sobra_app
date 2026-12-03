import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/generated/app_localizations.dart';
import '../state/sobra_store.dart';
import '../widgets/cat_sprite.dart';

String _dayKey(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';

/// Android keeps one recurring local-time alarm, even while Flutter is closed.
/// Only dates (never amounts or notes), localized copy and sprite coordinates
/// leave the ledger. Future-dated records also suppress their own day's nudge.
@visibleForTesting
Map<String, Object> dailyReminderSnapshot(
  SobraStore store,
  AppLocalizations l10n,
) {
  final character = CharacterCatalog.resolve(store.characterId);
  final motion = character.motionFor(CharacterMotionRole.processing);
  final recordedDays = {
    for (final entry in store.transactions)
      if (!entry.isPendingCashAdjustment) _dayKey(entry.occurredAt),
    for (final entry in store.incomes) _dayKey(entry.occurredAt),
  }.toList()..sort();
  return {
    'ready': store.hasCompletedOnboarding,
    'recordedDays': recordedDays,
    'characterId': character.id,
    'characterDescription': character.displayName,
    'iconAsset': character.assetFor(CharacterMotionRole.processing),
    'iconSource': [
      motion.playbackSpec.posterFrame / motion.frameCount,
      0.0,
      1 / motion.frameCount,
      1.0,
    ],
    'title': l10n.dailyReminderTitle,
    'body': l10n.dailyReminderBody,
    'encouragement': l10n.dailyReminderEncouragement,
    'record': l10n.dailyReminderRecord,
    'later': l10n.dailyReminderLater,
  };
}

abstract final class DailyReminder {
  static const _channel = MethodChannel('com.sobra.app/daily_reminder');
  static const _offeredKey = 'sobra_daily_reminder_permission_offered';
  static final enabled = ValueNotifier<bool>(false);
  static SobraStore? _store;
  static AppLocalizations? _l10n;
  static Map<String, Object>? _pushed;

  static Future<void> initialize(SobraStore store) async {
    _store?.removeListener(_onStoreChanged);
    _store = store..addListener(_onStoreChanged);
    _pushed = null;
    await refresh();
  }

  static void localize(AppLocalizations l10n) {
    if (identical(l10n, _l10n)) return;
    _l10n = l10n;
    unawaited(_sync());
  }

  static void _onStoreChanged() => unawaited(_sync());

  /// Reconcile OS permission/channel changes when returning from Settings.
  static Future<void> refresh() async {
    try {
      enabled.value = await _channel.invokeMethod<bool>('isEnabled') ?? false;
      await _sync(force: true);
    } on Object {
      enabled.value = false;
    }
  }

  /// A one-time permission offer after onboarding. A denial is never retried
  /// automatically, and turning the reminder off remains an explicit choice.
  static Future<void> applyDefaultOnce() async {
    if (_store?.hasCompletedOnboarding != true) return;
    try {
      final preferences = await SharedPreferences.getInstance();
      if (preferences.getBool(_offeredKey) == true) return;
      final wanted = await _channel.invokeMethod<bool>('isWanted') ?? false;
      if (!wanted) return;
      await preferences.setBool(_offeredKey, true);
      await setEnabled(true);
    } on Object {
      // Unsupported platforms must not interrupt onboarding.
    }
  }

  static Future<bool> setEnabled(bool value) async {
    try {
      enabled.value =
          await _channel.invokeMethod<bool>('setEnabled', value) ?? false;
      await _sync(force: true);
      return enabled.value == value;
    } on Object {
      return false;
    }
  }

  static Future<void> _sync({bool force = false}) async {
    final store = _store;
    final l10n = _l10n;
    if (store == null || l10n == null) return;
    final snapshot = dailyReminderSnapshot(store, l10n);
    if (!force && _sameSnapshot(_pushed, snapshot)) return;
    _pushed = snapshot;
    try {
      await _channel.invokeMethod<void>('update', snapshot);
    } on Object {
      if (identical(_pushed, snapshot)) _pushed = null;
    }
  }

  static bool _sameSnapshot(Map<String, Object>? a, Map<String, Object> b) =>
      a != null &&
      b.entries.every((entry) {
        final value = entry.value;
        return value is List
            ? listEquals(a[entry.key] as List?, value)
            : a[entry.key] == value;
      });

  @visibleForTesting
  static void resetForTesting() {
    _store?.removeListener(_onStoreChanged);
    _store = null;
    _l10n = null;
    _pushed = null;
    enabled.value = false;
  }
}
