import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../l10n/labels.dart';
import '../state/sobra_store.dart';
import '../theme/app_theme.dart';
import 'pixel_ui.dart';

/// What stands where the projection goes until the cycle is far enough in.
///
/// See [SobraStore.projectionReadyDay]: a projection from a day or two of
/// records is mostly noise, and a red "you'll be short" on the second day of
/// the month read to one reviewer as the app miscounting. The note keeps the
/// place and says when the estimate arrives instead.
class ProjectionPendingNote extends StatelessWidget {
  const ProjectionPendingNote({super.key, required this.store});

  final SobraStore store;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PixelCard(
      key: const ValueKey('projection-pending'),
      elevation: PixelElevation.none,
      color: AppColors.paperLight,
      borderColor: AppColors.line,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      child: Row(
        children: [
          const Icon(Icons.insights_outlined, color: AppColors.muted),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeProjectionPending(
                    shortCycleDate(l10n, store.projectionReadyDate),
                  ),
                  style: pixelText(size: 13, bold: true, color: AppColors.ink),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.homeProjectionPendingWhy,
                  style: pixelText(size: 12, color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
