import '../l10n/generated/app_localizations.dart';
import '../models/character_costume.dart';

/// How many shipped versions the notes screen keeps.
///
/// Every version retained here costs one ARB string per line in *every*
/// locale, and nobody running v1.4 opens the screen to read what changed in
/// v1.1. So adding a release means dropping the oldest entry below and
/// deleting its keys from every ARB file — not appending and moving on.
/// `release_notes_test.dart` fails the build if this slips.
const releaseNoteRetention = 5;

/// One shipped version and what changed in it.
///
/// The lines are functions rather than strings because the notes have to read
/// in the locale the screen is built in, and gen-l10n hands out typed getters
/// rather than a map this could look a key up in.
/// A picture across the top of the announcement card, for a release tied to
/// a season. Pictures carry no words, so one drawing serves every locale.
enum ReleaseNoteArt {
  /// Buen Fin and Black Friday: a goal bought on sale.
  saleNight,
}

/// Illustrated feature pages. Unlike seasonal art, these do not expire.
enum ReleaseHighlight {
  expenseBalance('assets/events/update-expense-1022.webp'),
  savingsSources('assets/events/update-savings-1022.webp'),
  goalItems('assets/events/update-goals-2026.png'),
  companionAndRug('assets/events/update-companion-2026.png'),
  christmasGift('assets/events/christmas-gift-2026.webp'),
  christmasHome('assets/events/christmas-home-2026.webp');

  const ReleaseHighlight(this.asset);
  final String asset;

  bool get isMoneyExample => this == expenseBalance || this == savingsSources;
}

class ReleaseNote {
  ReleaseNote({
    required this.version,
    required this.releasedOn,
    required this.lines,
    this.giftCampaign,
    this.art,
    this.artShownThrough,
    this.highlights = const [],
  }) : assert((art == null) == (artShownThrough == null));

  /// Matches `pubspec.yaml`'s version without the build number, because that
  /// is what [AppVersion.version] reports and what marks the current card.
  final String version;

  final DateTime releasedOn;
  final List<String Function(AppLocalizations)> lines;
  final List<ReleaseHighlight> highlights;

  /// Whether the release brought the seasonal costume gift. Its card shows
  /// the costumes and, while the gift can still be claimed, opens it.
  final CostumeCampaign? giftCampaign;

  final ReleaseNoteArt? art;

  /// The last day [art] is drawn. A season's picture on a card read in
  /// January would date the release, so after this the card goes plain.
  final DateTime? artShownThrough;

  /// Whether [art] belongs on a card opened at [now].
  bool showsArtOn(DateTime now) {
    final through = artShownThrough;
    if (art == null || through == null) return false;
    final today = DateTime(now.year, now.month, now.day);
    return !today.isAfter(DateTime(through.year, through.month, through.day));
  }
}

final christmasReleaseNote = ReleaseNote(
  version: '1.0.21',
  releasedOn: DateTime(2026, 11, 30),
  giftCampaign: CostumeCampaign.christmas,
  highlights: const [
    ReleaseHighlight.christmasGift,
    ReleaseHighlight.christmasHome,
  ],
  lines: [
    (l10n) => l10n.releaseTourChristmasOffer,
    (l10n) => l10n.releaseTourChristmasHome,
  ],
);

/// What changed in each shipped version, newest first.
///
/// Only versions that actually reached users belong here, and only changes a
/// reader would notice. A release whose whole diff is internal — ad
/// eligibility, build plumbing — ships without an entry and announces
/// nothing, which is what [ReleaseAnnouncements] reads a missing note as.
final releaseNotes = <ReleaseNote>[
  // Answers a Play review that read today's figure stopping at zero as
  // expenses never coming off the month.
  ReleaseNote(
    version: '1.0.22',
    releasedOn: DateTime(2026, 12, 3),
    highlights: [
      ReleaseHighlight.expenseBalance,
      ReleaseHighlight.savingsSources,
    ],
    lines: [
      (l10n) => l10n.releaseNote1022Cycle,
      (l10n) => l10n.releaseNote1022Saved,
    ],
  ),
  christmasReleaseNote,
  ReleaseNote(
    version: '1.0.20',
    releasedOn: DateTime(2026, 11, 17),
    highlights: [ReleaseHighlight.goalItems, ReleaseHighlight.companionAndRug],
    lines: [
      (l10n) => l10n.releaseNote1020Goals,
      (l10n) => l10n.releaseNote1020Companion,
    ],
  ),
  ReleaseNote(
    version: '1.0.19',
    releasedOn: DateTime(2026, 11, 11),
    // Through Cyber Monday, the Monday after Black Friday.
    art: ReleaseNoteArt.saleNight,
    artShownThrough: DateTime(2026, 11, 30),
    lines: [
      (l10n) => l10n.releaseNote1019Goal,
      (l10n) => l10n.releaseNote1019Bought,
    ],
  ),
  ReleaseNote(
    version: '1.0.18',
    releasedOn: DateTime(2026, 11, 9),
    lines: [(l10n) => l10n.releaseNote1018Export],
  ),
];
