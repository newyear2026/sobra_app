import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/release_notes.dart';
import '../l10n/generated/app_localizations.dart';
import '../theme/app_theme.dart';
import 'pixel_ui.dart';
import 'release_money_example.dart';

/// Shared by the once-per-update announcement and its Settings replay.
/// Images contain no words; even the illustrated product labels use l10n.
class ReleaseHighlightsDialog extends StatefulWidget {
  const ReleaseHighlightsDialog({
    super.key,
    required this.note,
    this.onViewGift,
    this.reminderPreference,
  });

  final ReleaseNote note;
  final VoidCallback? onViewGift;
  final Widget? reminderPreference;

  @override
  State<ReleaseHighlightsDialog> createState() =>
      _ReleaseHighlightsDialogState();
}

class _ReleaseHighlightsDialogState extends State<ReleaseHighlightsDialog> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int page) {
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpToPage(page);
    } else {
      _controller.animateToPage(
        page,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final count = widget.note.highlights.length;
    final moneyTour =
        widget.note.highlights.firstOrNull?.isMoneyExample ?? false;
    final isLast = _page == count - 1;
    final actionLabel = switch ((
      isLast,
      widget.onViewGift != null,
      moneyTour,
    )) {
      (false, _, _) => l10n.releaseTourNext,
      (true, true, _) => l10n.seasonalGiftView,
      (true, false, true) => l10n.releaseTourMoneyDone,
      _ => l10n.releaseAnnouncementDone,
    };
    void advance() {
      if (isLast) {
        if (widget.onViewGift case final viewGift?) {
          viewGift();
        } else {
          Navigator.of(context).pop();
        }
      } else {
        _goTo(_page + 1);
      }
    }

    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final version = Text(
      'v${widget.note.version}',
      style: pixelText(
        size: moneyTour ? 15 : 13,
        bold: true,
        color: AppColors.tealInk,
      ),
    );
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: moneyTour ? 10 : 16,
        vertical: 24,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 440,
          maxHeight: moneyTour ? 784 : 740,
        ),
        child: PixelCard(
          elevation: PixelElevation.hero,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.releaseNotesTitle,
                          style: pixelText(
                            size: moneyTour ? 22 : 20,
                            bold: true,
                          ),
                        ),
                        if (largeText) version,
                      ],
                    ),
                  ),
                  if (!largeText) ...[const SizedBox(width: 6), version],
                  IconButton(
                    key: const ValueKey('release-tour-close'),
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: AppColors.ink),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Expanded(
                child: PageView.builder(
                  key: const ValueKey('release-tour-pages'),
                  controller: _controller,
                  itemCount: count,
                  onPageChanged: (page) => setState(() => _page = page),
                  itemBuilder: (context, index) =>
                      _HighlightPage(highlight: widget.note.highlights[index]),
                ),
              ),
              Semantics(
                liveRegion: true,
                label: l10n.releaseTourPage(_page + 1, count),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var index = 0; index < count; index++)
                      Semantics(
                        selected: index == _page,
                        child: IconButton(
                          key: ValueKey('release-tour-dot-$index'),
                          tooltip: l10n.releaseTourPage(index + 1, count),
                          onPressed: () => _goTo(index),
                          iconSize: 13,
                          icon: Icon(
                            index == _page
                                ? Icons.circle
                                : Icons.circle_outlined,
                            color: AppColors.teal,
                          ),
                        ),
                      ),
                    ExcludeSemantics(
                      child: Text(
                        '${_page + 1} / $count',
                        key: const ValueKey('release-tour-page-count'),
                        style: pixelText(size: 15, bold: true),
                      ),
                    ),
                  ],
                ),
              ),
              ?widget.reminderPreference,
              // Keep the action separate from the dialog's title and live
              // page count in TalkBack, with one label and button-sized bounds.
              Semantics(
                key: const ValueKey('release-tour-action-semantics'),
                container: true,
                excludeSemantics: true,
                button: true,
                label: actionLabel,
                onTap: advance,
                child: PixelButton(
                  key: const ValueKey('release-tour-next'),
                  label: actionLabel,
                  maxLines: 2,
                  onPressed: advance,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightPage extends StatelessWidget {
  const _HighlightPage({required this.highlight});

  final ReleaseHighlight highlight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (title, lines, hint) = switch (highlight) {
      ReleaseHighlight.expenseBalance => (
        l10n.releaseTourExpenseTitle,
        const <String>[],
        l10n.releaseTourExpenseHint,
      ),
      ReleaseHighlight.savingsSources => (
        l10n.releaseTourSavingsTitle,
        const <String>[],
        l10n.goalRecordSavings,
      ),
      ReleaseHighlight.goalItems => (
        l10n.releaseTourGoalsTitle,
        [l10n.releaseTourGoalsOrder, l10n.releaseTourGoalsTrack],
        l10n.releaseTourGoalsHint,
      ),
      ReleaseHighlight.companionAndRug => (
        l10n.releaseTourCompanionTitle,
        [l10n.releaseTourAxolotl, l10n.releaseTourCloudRug],
        l10n.releaseTourUnlockHint,
      ),
      ReleaseHighlight.christmasGift => (
        l10n.christmasGiftTitle,
        [l10n.releaseTourChristmasOffer, l10n.seasonalGiftKeeps],
        l10n.seasonalGiftLockedCharacters,
      ),
      ReleaseHighlight.christmasHome => (
        l10n.releaseTourChristmasHomeTitle,
        [
          l10n.releaseTourChristmasChoose(l10n.costumeChange),
          l10n.releaseTourChristmasWear(l10n.costumeApply),
        ],
        l10n.releaseTourChristmasHome,
      ),
    };
    return SingleChildScrollView(
      key: PageStorageKey(highlight),
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: pixelText(
              size: l10n.localeName == 'ko'
                  ? (highlight.isMoneyExample ? 35 : 30)
                  : 25,
              bold: true,
              height: highlight.isMoneyExample ? 1.2 : 1.3,
            ),
          ),
          const SizedBox(height: 14),
          if (highlight.isMoneyExample)
            ReleaseMoneyExample(highlight: highlight)
          else ...[
            _HighlightArt(highlight: highlight),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: AppColors.tealSoft.withValues(alpha: 0.6),
                border: Border.all(color: AppColors.tealInk, width: 2),
              ),
              child: Column(
                children: [
                  for (final (index, line) in lines.indexed) ...[
                    if (index > 0)
                      const Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.tealInk,
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.chevron_right,
                            color: AppColors.tealInk,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              line,
                              style: pixelText(
                                size: 17,
                                bold: true,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
          const SizedBox(height: 10),
          ColoredBox(
            color: AppColors.tealSoft,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: highlight.isMoneyExample ? 9 : 12,
              ),
              child: DefaultTextStyle(
                textAlign: TextAlign.center,
                style: pixelText(
                  size: highlight.isMoneyExample ? 19 : 16,
                  bold: true,
                  color: AppColors.tealInk,
                  height: 1.4,
                ),
                child: highlight == ReleaseHighlight.savingsSources
                    ? Wrap(
                        key: const ValueKey('release-tour-goal-path'),
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 6,
                        children: [
                          Text(l10n.goalTitle),
                          const Icon(
                            Icons.arrow_forward,
                            size: 20,
                            color: AppColors.tealInk,
                          ),
                          Text(hint),
                        ],
                      )
                    : Text(hint),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HighlightArt extends StatelessWidget {
  const _HighlightArt({required this.highlight});

  final ReleaseHighlight highlight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final goals = highlight == ReleaseHighlight.goalItems;
    // The labels are decorative examples, not controls. Their coordinates
    // follow the artwork; all functional text outside the picture scales.
    return ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: 1.5,
        child: LayoutBuilder(
          builder: (context, constraints) {
            Widget label(String text, double x, double y, double w, double h) =>
                Positioned(
                  left: constraints.maxWidth * x,
                  top: constraints.maxHeight * y,
                  width: constraints.maxWidth * w,
                  height: constraints.maxHeight * h,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      text,
                      textScaler: TextScaler.noScaling,
                      style: pixelText(
                        size: math.max(13, constraints.maxWidth * .045),
                        bold: true,
                      ),
                    ),
                  ),
                );
            return Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  highlight.asset,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.medium,
                ),
                if (goals) ...[
                  label(l10n.goalTitle, .52, .145, .27, .08),
                  label(l10n.releaseTourHeadphones, .60, .295, .21, .07),
                  label(l10n.releaseTourBook, .60, .445, .21, .07),
                  label(l10n.releaseTourBag, .60, .60, .20, .07),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
