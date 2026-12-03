import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../l10n/labels.dart';
import '../models/xp_event.dart';
import '../state/sobra_store.dart';
import '../theme/app_theme.dart';
import 'pixel_ui.dart';

/// The snackbar that follows a saved record: what was saved, and what it did
/// to the figure it moved.
///
/// Saving used to end on Inicio with nothing pointing at the change, so a
/// reviewer whose day was already at zero saw no number move and concluded
/// the expense never came off the month. [detail] names the before and after
/// of the figure that did move — or, for a fixed payment, why none did.
///
/// A record often completes a daily mission. That notice waits behind the
/// saved dialog, and shown later it would cut this one short, so the caller
/// takes it and passes it as [mission]: its title rides along as a third
/// line and its XP on the right.
SnackBar recordSnackBar(
  BuildContext context, {
  required String title,
  String? detail,
  XpNotice? mission,
}) {
  final l10n = AppLocalizations.of(context);
  // The tab bar lives inside the Scaffold body, so a floating snackbar's
  // default slot is on top of it. Lift by the bar plus the home indicator.
  final bottom =
      kPixelBottomBarHeight + MediaQuery.paddingOf(context).bottom + 12;
  return SnackBar(
    key: const ValueKey('record-toast'),
    backgroundColor: AppColors.ink,
    behavior: SnackBarBehavior.floating,
    duration: const Duration(seconds: 4),
    margin: EdgeInsets.fromLTRB(12, 0, 12, bottom),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.zero,
      side: BorderSide(color: AppColors.ink, width: 2.5),
    ),
    content: Row(
      children: [
        const Icon(Icons.check_circle, color: Color(0xFF7FD8CE), size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: pixelText(size: 14, bold: true, color: Colors.white),
              ),
              if (detail != null) ...[
                const SizedBox(height: 2),
                Text(
                  detail,
                  style: pixelText(size: 13, color: const Color(0xFFCFE9E5)),
                ),
              ],
              if (mission != null) ...[
                const SizedBox(height: 2),
                Text(
                  xpNoticeTitle(l10n, mission),
                  style: pixelText(size: 12, color: const Color(0xFFB5BEDD)),
                ),
              ],
            ],
          ),
        ),
        if (mission != null) ...[
          const SizedBox(width: 8),
          Text(
            l10n.xpAmount(mission.xp),
            style: pixelText(
              size: 14,
              bold: true,
              color: const Color(0xFF7FD8CE),
            ),
          ),
        ],
      ],
    ),
  );
}

/// Shows [recordSnackBar] in place of whatever snackbar is up.
///
/// Built from the messenger's own context: the screen that saved may be
/// gone by now — the goal screen's form pops itself on save.
///
/// Takes a pending mission notice off [store] to show with it (see
/// [recordSnackBar]). Level-ups and closed cycles stay with the app shell,
/// which gives them screens of their own.
void showRecordSnackBar(
  ScaffoldMessengerState messenger,
  SobraStore store, {
  required String title,
  String? detail,
}) {
  final pending = store.pendingXpNotice;
  final mission =
      pending != null &&
          pending.kind == XpNoticeKind.missionCompleted &&
          pending.newLevel == null
      ? store.takePendingXpNotice()
      : null;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      recordSnackBar(
        messenger.context,
        title: title,
        detail: detail,
        mission: mission,
      ),
    );
}
