// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get exitAppTitle => 'App schließen?';

  @override
  String get exitAppBody => 'Bis zum nächsten Mal.';

  @override
  String get exitAppAction => 'Beenden';

  @override
  String get startupTagline => 'Kleine Einträge,\nSchritt für Schritt.';

  @override
  String get startupLoading => 'Wird geladen…';

  @override
  String get startupFailed =>
      'Sobrita konnte nicht geöffnet werden.\nBitte versuche es erneut.';

  @override
  String get categoryFood => 'Essen';

  @override
  String get categoryTransport => 'Verkehr';

  @override
  String get categoryShopping => 'Einkäufe';

  @override
  String get categoryHome => 'Zuhause';

  @override
  String get categoryServices => 'Rechnungen';

  @override
  String get categoryHealth => 'Gesundheit';

  @override
  String get categoryEducation => 'Bildung';

  @override
  String get categoryEntertainment => 'Freizeit';

  @override
  String get categoryPets => 'Haustiere';

  @override
  String get categoryOther => 'Sonstiges';

  @override
  String get incomeKindSalary => 'Mein normales Gehalt';

  @override
  String get incomeKindExtra => 'Extra-Einnahme';

  @override
  String get incomeKindCash => 'Bareinnahme';

  @override
  String get incomeKindRefund => 'Erstattung';

  @override
  String get incomeAllocationCycle => 'Dieser Zyklus';

  @override
  String get incomeAllocationSavings => 'Sparen';

  @override
  String get payCycleSemiMonthly => 'Zweimal im Monat';

  @override
  String get payCycleBiweekly => 'Alle 14 Tage';

  @override
  String get payCycleMonthly => 'Monatlich';

  @override
  String get payCycleWeekly => 'Wöchentlich';

  @override
  String get payCycleIrregular => 'Kein festes Datum';

  @override
  String get cashResolutionExpense => 'Ausgabe gefunden';

  @override
  String get cashResolutionIncome => 'Bareinnahme';

  @override
  String get cashResolutionTransfer => 'Zwischen Konten verschoben';

  @override
  String get cashResolutionCorrection => 'Zählkorrektur';

  @override
  String get cashResolutionPending => 'Differenz offen';

  @override
  String get paymentMethodCash => 'Bar';

  @override
  String get paymentMethodCard => 'Karte';

  @override
  String get movementPending => 'Offen';

  @override
  String get movementCashCount => 'Kassensturz';

  @override
  String get xpCashCountTitle => 'Kassensturz';

  @override
  String get xpCashCountDetail => 'Erster Kassensturz mit XP diese Woche';

  @override
  String get xpCycleInGreenSemiMonthly =>
      'Du hast den halben Monat im Plus abgeschlossen';

  @override
  String get xpCycleInGreenMonthly => 'Du hast den Monat im Plus abgeschlossen';

  @override
  String get xpCycleInGreenWeekly => 'Du hast die Woche im Plus abgeschlossen';

  @override
  String get xpCycleInGreenGeneric =>
      'Du hast den Zyklus im Plus abgeschlossen';

  @override
  String get xpCycleInGreenDetail => 'So stand das Budget am Ende';

  @override
  String xpDaysUnderDailyLimitTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage unter deinem Limit',
      one: '$count Tag unter deinem Limit',
    );
    return '$_temp0';
  }

  @override
  String get xpDaysUnderDailyLimitDetail => 'Einmal berechnet, beim Abschluss';

  @override
  String get xpFirstSuccessfulCycleTitle => 'Erster Zyklus im Plus';

  @override
  String get xpFirstSuccessfulCycleDetail => 'Einmaliger Bonus';

  @override
  String xpLevelTitle1(String name) {
    return 'Entdecker $name';
  }

  @override
  String xpLevelTitle2(String name) {
    return 'Sparfuchs $name';
  }

  @override
  String xpLevelTitle3(String name) {
    return 'Rechenprofi $name';
  }

  @override
  String xpLevelTitle4(String name) {
    return 'Hüter $name';
  }

  @override
  String xpLevelTitle5(String name) {
    return 'Meister $name';
  }

  @override
  String xpLevelTitle6(String name) {
    return 'Experte $name';
  }

  @override
  String xpLevelTitle7(String name) {
    return 'Stratege $name';
  }

  @override
  String xpLevelTitle8(String name) {
    return 'Schatzmeister $name';
  }

  @override
  String xpLevelTitle9(String name) {
    return 'Weiser $name';
  }

  @override
  String xpLevelTitle10(String name) {
    return 'Legende $name';
  }

  @override
  String xpNoticeCyclesClosedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zyklen abgeschlossen',
      one: 'Zyklus abgeschlossen',
    );
    return '$_temp0';
  }

  @override
  String get xpNoticeCyclesClosedDetail => 'XP automatisch gutgeschrieben.';

  @override
  String get xpNoticeCashCountTitle => 'Kassensturz gespeichert';

  @override
  String get xpNoticeCashCountDetail =>
      'Erster Kassensturz mit XP diese Woche.';

  @override
  String xpLevelUpTitle(int level) {
    return 'LEVEL $level!';
  }

  @override
  String get xpLevelUpContinue => 'Weiter';

  @override
  String xpLevelUpItemsUnlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Objekte freigeschaltet!',
      one: 'Neues Objekt freigeschaltet!',
    );
    return '$_temp0';
  }

  @override
  String get dailyMissionTitle => 'Heutige Mission';

  @override
  String get dailyMissionResetHint =>
      'Sie wechseln um Mitternacht. Sie sammeln sich nicht an.';

  @override
  String dailyMissionProgress(int done, int total) {
    return '$done von $total erledigt';
  }

  @override
  String get dailyMissionAllDone => 'Alles erledigt';

  @override
  String get dailyMissionRecordTitle => 'Trag heute etwas ein';

  @override
  String get dailyMissionRecordHint => 'Eine Ausgabe oder eine Einnahme';

  @override
  String get dailyMissionSameDayTitle => 'Am selben Tag eintragen';

  @override
  String get dailyMissionSameDayHint => 'Ausgabe und Eintrag, beide heute';

  @override
  String get dailyMissionBudgetTitle => 'Schau dein Budget an';

  @override
  String get dailyMissionBudgetHint => 'Öffne den Tab Budget';

  @override
  String get dailyMissionNoteTitle => 'Füg eine Notiz hinzu';

  @override
  String get dailyMissionNoteHint => 'Ein Eintrag mit Notiz';

  @override
  String get dailyMissionReceiptTitle => 'Heb einen Beleg auf';

  @override
  String get dailyMissionReceiptHint => 'Häng das Foto an eine Ausgabe';

  @override
  String get dailyMissionThreeTodayTitle => 'Heute drei eintragen';

  @override
  String dailyMissionThreeTodayHint(int count) {
    return '$count Einträge mit heutigem Datum';
  }

  @override
  String get dailyMissionDone => 'Erledigt';

  @override
  String get dailyMissionPending => 'Offen';

  @override
  String dailyMissionReadyAt(String time) {
    return 'Erledigt · $time';
  }

  @override
  String dailyMissionBoardSummary(
    int done,
    int total,
    int earned,
    int possible,
  ) {
    return '$done von $total erledigt · +$earned XP von +$possible XP heute';
  }

  @override
  String get dailyMissionXpDetail => 'Mission erledigt';

  @override
  String get xpRuleDailyMission =>
      'Einmal am Tag; um Mitternacht geht es von vorn los';

  @override
  String xpNoticeMissionTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Missionen erledigt',
      one: 'Mission erledigt',
    );
    return '$_temp0';
  }

  @override
  String get xpNoticeMissionDetail => 'XP für die Gewohnheit von heute.';

  @override
  String get storeFailureGeneric =>
      'Die Änderung konnte nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String get storeFailureBudgetBelowCycleIncome =>
      'Der Betrag muss höher sein als die Einnahmen, die diesem Zyklus schon zugeteilt sind.';

  @override
  String get storeFailureFutureMovement =>
      'Du kannst nichts mit einem Datum in der Zukunft eintragen.';

  @override
  String get storeFailureRestoreFailed =>
      'Die Sicherung konnte nicht wiederhergestellt werden.';

  @override
  String get storeFailureOriginalNotKept =>
      'Die Originaldatei konnte nicht behalten werden.';

  @override
  String get storeFailureBackupNotSaved =>
      'Die Sicherung konnte nicht gespeichert werden.';

  @override
  String get storeFailureSaveFailed =>
      'Deine Daten konnten nicht gespeichert werden.';

  @override
  String get monthAbbr1 => 'Jan';

  @override
  String get monthAbbr2 => 'Feb';

  @override
  String get monthAbbr3 => 'Mär';

  @override
  String get monthAbbr4 => 'Apr';

  @override
  String get monthAbbr5 => 'Mai';

  @override
  String get monthAbbr6 => 'Jun';

  @override
  String get monthAbbr7 => 'Jul';

  @override
  String get monthAbbr8 => 'Aug';

  @override
  String get monthAbbr9 => 'Sep';

  @override
  String get monthAbbr10 => 'Okt';

  @override
  String get monthAbbr11 => 'Nov';

  @override
  String get monthAbbr12 => 'Dez';

  @override
  String dateShort(String day, String month) {
    return '$day. $month';
  }

  @override
  String dateFull(String day, String month, String year) {
    return '$day. $month $year';
  }

  @override
  String get back => 'Zurück';

  @override
  String get reduceMotion => 'Bewegung reduzieren';

  @override
  String get catMotionIdle => 'Die Katze ruht sich aus';

  @override
  String get catMotionWalk => 'Die Katze läuft';

  @override
  String get catMotionCalculate => 'Die Katze rechnet';

  @override
  String get catMotionSaving => 'Die Katze wirft Münzen ins Sparschwein';

  @override
  String get catMotionCelebrate => 'Die Katze feiert';

  @override
  String get catMotionConcern => 'Die Katze sorgt sich ums Budget';

  @override
  String get characterRoleIdle => 'Die Figur ruht sich aus';

  @override
  String get characterRoleActivity => 'Die Figur bewegt sich';

  @override
  String get characterRoleProcessing => 'Die Figur rechnet';

  @override
  String get characterRolePositive => 'Die Figur zeigt eine gute Veränderung';

  @override
  String get characterRoleSuccess => 'Die Figur feiert';

  @override
  String get characterRoleWarning => 'Die Figur wirkt besorgt';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get tabHome => 'Start';

  @override
  String get tabMovements => 'Verlauf';

  @override
  String get tabRegister => 'Neu';

  @override
  String get tabBudget => 'Budget';

  @override
  String get tabSettings => 'Profil';

  @override
  String get collectionTitle => 'Sammlung';

  @override
  String get collectionSettingsValue => 'Ansehen';

  @override
  String get collectionCharacters => 'Figuren';

  @override
  String get collectionItems => 'Objekte';

  @override
  String collectionLevel(int level) {
    return 'LEVEL $level';
  }

  @override
  String collectionOwnedCount(int owned, int total) {
    return '$owned von $total';
  }

  @override
  String get collectionCharactersHint => 'Sammle deine Begleiter';

  @override
  String get collectionItemsHint => 'Sammle, was in dein Zuhause gehört';

  @override
  String get collectionRooms => 'Zimmer';

  @override
  String get collectionRoomsHint => 'Wähle, wo dein Begleiter wohnt';

  @override
  String collectionCharacterPlaceholder(int number) {
    return 'Figur $number';
  }

  @override
  String collectionItemPlaceholder(int number) {
    return 'Objekt $number';
  }

  @override
  String get collectionEquipped => 'AKTIV';

  @override
  String get collectionOwned => 'DEINS';

  @override
  String get collectionPlaceIt => 'Platzieren';

  @override
  String get collectionBuy => 'KAUFEN';

  @override
  String get collectionPricePending => 'PREIS WIRD GELADEN';

  @override
  String get collectionWatchAd => 'WERBUNG';

  @override
  String get collectionAdLoading => 'LÄDT';

  @override
  String collectionAdProgressLine(int progress, int target) {
    return '$progress/$target';
  }

  @override
  String collectionAdUnlockDaily(int progress, int target) {
    return 'Belohnungswerbung ansehen · $progress/$target · eine pro Tag';
  }

  @override
  String get collectionAdUnavailable => 'KEINE WERBUNG';

  @override
  String get collectionAdRetry => 'ERNEUT VERSUCHEN';

  @override
  String get collectionAdDailyCap => 'LIMIT HEUTE';

  @override
  String get collectionAdTomorrow => 'MORGEN WEITER';

  @override
  String collectionUnlockedNotice(String name) {
    return '$name gehört dir!';
  }

  @override
  String collectionRoomUnlockedNotice(String name) {
    return 'Du kannst jetzt in $name einziehen!';
  }

  @override
  String get collectionAdDismissedNotice =>
      'Schau die Werbung ganz, damit sie zählt.';

  @override
  String get collectionPackOnly => 'PAKET';

  @override
  String get collectionPackUnlock =>
      'Kommt im Paket „Michis Freunde“. Nicht einzeln erhältlich.';

  @override
  String get collectionSeePack => 'PAKET ANSEHEN';

  @override
  String get packFriendNames => 'Tranqui, Lana und Bandi';

  @override
  String get packIncludes => 'ENTHÄLT';

  @override
  String get packFriendsLine => '3 Freunde für dein Zimmer';

  @override
  String get packNoAdsLine => 'Keine allgemeine Werbung';

  @override
  String get packOnceLine => 'Einmal zahlen, für immer';

  @override
  String packBuy(String price) {
    return 'KAUFEN · $price';
  }

  @override
  String get collectionAlsoInPack => 'Auch im Paket „Michis Freunde“';

  @override
  String packAlreadyOwned(String names) {
    return '$names hast du schon. Das Paket kostet gleich viel.';
  }

  @override
  String get collectionGiftOnly => 'GESCHENK';

  @override
  String get collectionGiftUnlock => 'Ein besonderes Geschenk. Nicht käuflich.';

  @override
  String collectionAdProgress(int progress, int target) {
    return 'WERBUNG $progress/$target';
  }

  @override
  String get collectionHowToGet => 'SO BEKOMMST DU ES';

  @override
  String get collectionAlreadyOwned => 'Schon Teil deiner Sammlung.';

  @override
  String get collectionIncludedUnlock => 'Von Anfang an dabei.';

  @override
  String collectionPurchaseUnlock(String price) {
    return 'Einmalkauf · $price';
  }

  @override
  String collectionAdUnlock(int progress, int target) {
    return 'Belohnungswerbung ansehen · $progress/$target';
  }

  @override
  String collectionLevelUnlock(int level) {
    return 'Wird ab Level $level freigeschaltet.';
  }

  @override
  String get collectionStorePricePending => 'Store-Preis';

  @override
  String get collectionPreviewActionNotice =>
      'Käufe und Werbung werden später angebunden.';

  @override
  String get roomTitle => 'Mein Zuhause';

  @override
  String get roomOpen => 'Mein Zuhause öffnen';

  @override
  String get roomDecorate => 'Einrichten';

  @override
  String get roomDecorateTitle => 'Einrichten';

  @override
  String get roomDone => 'Fertig';

  @override
  String get roomThemeCasaClara => 'Casa clara';

  @override
  String get roomThemeCasaJardin => 'Gartenhaus';

  @override
  String get roomThemeCasaDePlaya => 'Strandhaus';

  @override
  String get roomThemeCasaTorre => 'Panorama-Apartment';

  @override
  String get roomThemeCasaMontana => 'Berghütte';

  @override
  String get roomThemeCasaInvernadero => 'Wintergarten';

  @override
  String get roomChooseTheme => 'Wähl den Stil deines Zuhauses.';

  @override
  String get roomCatReaction => 'Das hast du heute toll gemacht!';

  @override
  String get roomInstruction => 'Wähl ein Objekt und tippe, wo es hin soll.';

  @override
  String get roomCategoryRooms => 'Zimmer';

  @override
  String get roomCategoryFurniture => 'Möbel';

  @override
  String get roomCategoryWallFloor => 'Wand & Boden';

  @override
  String get roomCategoryProps => 'Deko';

  @override
  String get roomCategoryCharacters => 'Figuren';

  @override
  String get roomCharacterInstruction => 'Wähl, wer dir Gesellschaft leistet.';

  @override
  String get roomMoreInCollection => 'Mehr in der Sammlung';

  @override
  String get roomDefaultRug => 'Lavendelteppich';

  @override
  String get roomFloorLamp => 'Grüne Lampe';

  @override
  String get roomTablePlant => 'Tischpflanze';

  @override
  String get roomWallFrame => 'Wandbild';

  @override
  String get roomRattanChair => 'Rattansessel';

  @override
  String get roomStandingLamp => 'Stehlampe';

  @override
  String get roomWallClock => 'Wanduhr';

  @override
  String get roomLowCabinet => 'Sideboard';

  @override
  String get roomSlimBookcase => 'Schmales Bücherregal';

  @override
  String get roomRoundSideTable => 'Runder Beistelltisch';

  @override
  String get roomPetBed => 'Tierbett';

  @override
  String get roomSavingsJar => 'Sparglas';

  @override
  String get roomWallShelf => 'Wandregal';

  @override
  String get roomShelfBooks => 'Bücher';

  @override
  String get roomTrailingPlant => 'Hängepflanze';

  @override
  String get roomTerracottaPouf => 'Terrakotta-Pouf';

  @override
  String get roomBlueCreamRug => 'Blau-cremefarbener Teppich';

  @override
  String get roomCloudRug => 'Wolkenteppich';

  @override
  String get roomLaunchSofa => 'Samtsofa';

  @override
  String get roomLaunchTv => 'Geschichten-TV';

  @override
  String get roomIvorySofa => 'Elfenbeinfarbenes Sofa';

  @override
  String get roomBronzeLanternLamp => 'Bronze-Laternenlampe';

  @override
  String get launchGiftTitle => 'Dein Startgeschenk ist da!';

  @override
  String get launchGiftBody =>
      'Du hast Sobrita rechtzeitig gestartet. Sofa und Fernseher gehören dir.';

  @override
  String get launchGiftGoToRoom => 'In mein Zuhause stellen';

  @override
  String get launchGiftLater => 'Später';

  @override
  String get roomSuggestCabinet =>
      'Stell es an die linke Wand. Tippe auf die markierte Stelle.';

  @override
  String get roomSuggestPetBed =>
      'Stell es links neben deinen Begleiter. Tippe auf die markierte Stelle.';

  @override
  String get roomSuggestSavingsJar =>
      'Stell das Sparglas auf den Schrank, Beistelltisch oder das Wandregal. Stelle die Ablage zuerst auf.';

  @override
  String get roomSuggestTablePlant =>
      'Stell die Pflanze auf den Schrank, Beistelltisch oder das Wandregal. Stelle die Ablage zuerst auf.';

  @override
  String get roomSuggestShelfProps =>
      'Stelle zuerst einen Schrank, ein Bücherregal oder ein Wandregal auf und lege den Gegenstand darauf.';

  @override
  String get roomSuggestDeskLamp =>
      'Stell die Lampe auf den Schrank, Beistelltisch oder das Wandregal. Stelle die Ablage zuerst auf.';

  @override
  String get roomSuggestWallShelf =>
      'Häng es an eine freie Wand. Tippe auf eine markierte Stelle.';

  @override
  String get roomSuggestPouf =>
      'Gleich das Zimmer rechts aus. Tippe auf die markierte Stelle.';

  @override
  String get roomSuggestBlueRug =>
      'Leg ihn unter deinen Begleiter. Tippe auf die markierte Stelle.';

  @override
  String get roomSaved => 'Dein Zuhause wurde gespeichert.';

  @override
  String get roomPlaced => 'Platziert';

  @override
  String get roomSurfaceWall => 'Wand';

  @override
  String get roomSurfaceFloor => 'Boden';

  @override
  String get roomSurfaceTabletop => 'Tisch';

  @override
  String get roomSurfaceRug => 'Teppich';

  @override
  String roomSlotLabel(String surface, int number) {
    return '$surface, Platz $number';
  }

  @override
  String roomPickWall(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'An der Wand sind $count Plätze. Tippe, wo es hin soll.',
      one: 'An der Wand ist ein Platz. Tippe darauf, um es aufzuhängen.',
    );
    return '$_temp0';
  }

  @override
  String roomPickFloor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auf dem Boden sind $count Plätze. Tippe, wo es hin soll.',
      one: 'Auf dem Boden ist ein Platz. Tippe darauf, um es hinzustellen.',
    );
    return '$_temp0';
  }

  @override
  String roomPickTabletop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auf dem Tisch sind $count Plätze. Tippe, wo es hin soll.',
      one: 'Auf dem Tisch ist ein Platz. Tippe darauf, um es hinzustellen.',
    );
    return '$_temp0';
  }

  @override
  String roomPickRug(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Es gibt $count Plätze für einen Teppich. Tippe, wo er hin soll.',
      one:
          'Es gibt einen Platz für einen Teppich. Tippe darauf, um ihn hinzulegen.',
    );
    return '$_temp0';
  }

  @override
  String roomPickAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Es gibt $count passende Plätze. Tippe, wo es hin soll.',
      one: 'Es gibt einen passenden Platz. Tippe darauf, um es hinzustellen.',
    );
    return '$_temp0';
  }

  @override
  String get roomMoveOrRemove =>
      'Tippe auf einen anderen Platz, um es zu verschieben, oder auf seinen, um es wegzunehmen.';

  @override
  String get roomTapToRemove =>
      'Tippe noch einmal auf seinen Platz, um es wegzunehmen.';

  @override
  String get xpHistoryTitle => 'Dein Fortschritt';

  @override
  String xpTotal(int count) {
    return '$count XP insgesamt';
  }

  @override
  String get xpMaxLevel => 'Höchstes Level';

  @override
  String xpRemaining(int count) {
    return 'Noch $count XP';
  }

  @override
  String get xpHistoryHint =>
      'XP werden automatisch gutgeschrieben. Jede Zeile behält den Grund und die Rechnung, auch wenn du die App schließt.';

  @override
  String get xpHistoryEmptyTitle => 'Noch keine XP';

  @override
  String get xpHistoryEmptyMessage =>
      'Dein erster Kassensturz der Woche und der Abschluss deines Zyklus erscheinen hier.';

  @override
  String xpAmount(int count) {
    return '+$count XP';
  }

  @override
  String get xpSeeCalculation => 'Rechnung ansehen';

  @override
  String get xpCalculationTitle => 'So wurde gerechnet';

  @override
  String get xpDetailCycle => 'Zyklus';

  @override
  String get xpDetailBudget => 'Budget';

  @override
  String get xpDetailSpent => 'Ausgegeben';

  @override
  String get xpDetailResult => 'Ergebnis';

  @override
  String get xpDetailRule => 'Regel';

  @override
  String get xpDetailCredited => 'XP gutgeschrieben';

  @override
  String get xpRuleCashCount => 'Höchstens einmal pro Woche';

  @override
  String xpRuleCycleInGreen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Belohnung auf $count Tage umgerechnet',
      one: 'Belohnung auf $count Tag umgerechnet',
    );
    return '$_temp0';
  }

  @override
  String xpRuleDaysUnderDailyLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage × 5 XP',
      one: '$count Tag × 5 XP',
    );
    return '$_temp0';
  }

  @override
  String get xpRuleFirstSuccessfulCycle => 'Einmaliger Bonus von 50 XP';

  @override
  String get recoveryNotYet =>
      'Deine Daten konnten noch nicht wiederhergestellt werden.';

  @override
  String get recoveryStartFreshQuestion => 'Neu anfangen?';

  @override
  String get recoveryStartFreshBody =>
      'Wir behalten eine Kopie der Originaldatei, bevor neue Daten angelegt werden.';

  @override
  String get recoveryStartFresh => 'Neu anfangen';

  @override
  String get recoveryTitle => 'Deine Daten konnten nicht gelesen werden';

  @override
  String get recoveryOriginalKept =>
      'Die Originaldatei ist noch gespeichert. Wir haben nichts ersetzt oder gelöscht.';

  @override
  String get recoveryOptions =>
      'Du kannst es erneut versuchen, die Sicherung nutzen oder die Datei exportieren, um sie aufzubewahren.';

  @override
  String get recoveryRetrying => 'Neuer Versuch…';

  @override
  String get recoveryRetry => 'Erneut versuchen';

  @override
  String get recoveryUseBackup => 'Sicherung nutzen';

  @override
  String get recoveryExport => 'Datei exportieren';

  @override
  String get recoveryExported => 'Originaldatei kopiert.';

  @override
  String get settingsTitle => 'Mein Sobrita';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String currencyChangeTitle(String code) {
    return 'Zu $code wechseln?';
  }

  @override
  String currencyChangeBody(String example, String converted) {
    return 'Deine Beträge werden nicht umgerechnet: $example bleibt $converted. Nur die Bezeichnung ändert sich.';
  }

  @override
  String get currencyChangeConfirm => 'Bezeichnung ändern';

  @override
  String get currencyRegionAmericas => 'Amerika';

  @override
  String get currencyRegionEurope => 'Europa';

  @override
  String get currencyRegionMiddleEast => 'Naher Osten';

  @override
  String get currencyAed => 'VAE-Dirham';

  @override
  String get currencySar => 'Saudi-Riyal';

  @override
  String get currencyRegionAsiaPacific => 'Asien und Ozeanien';

  @override
  String get settingsCurrency => 'Währung';

  @override
  String get settingsBudgetCycle => 'Zyklus';

  @override
  String get settingsCountDay => 'Zähltag';

  @override
  String get settingsReduceMotionHint =>
      'Schaltet sich selbst ein, wenn dein Handy es schon verlangt.';

  @override
  String get settingsQuickEntry => 'Schnelleintrag';

  @override
  String get settingsQuickEntryHint =>
      'Zeigt Einnahme und Ausgabe auf dem Sperrbildschirm.';

  @override
  String get quickEntryQuestion => 'Was möchtest du eintragen?';

  @override
  String get quickEntryDenied =>
      'Erlaube Mitteilungen von Sobrita, um den Schnelleintrag einzuschalten.';

  @override
  String get widgetTodayLeft => 'Heute übrig';

  @override
  String get widgetCycleBalance => 'Saldo';

  @override
  String get widgetOpenApp => 'Sobrita öffnen';

  @override
  String get widgetRegisterExpense => 'Ausgabe eintragen';

  @override
  String get settingsBackup => 'Datensicherung';

  @override
  String get settingsCopy => 'Kopieren';

  @override
  String get settingsBackupCopied => 'Sicherung in die Zwischenablage kopiert.';

  @override
  String get settingsBackupCopyFailed =>
      'Die Sicherung konnte nicht kopiert werden. Versuch es noch einmal.';

  @override
  String get settingsRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get settingsAccount => 'Google-Konto';

  @override
  String get settingsAccountConnect => 'Verbinden';

  @override
  String get settingsRestore => 'Wiederherstellen';

  @override
  String get purchaseRestored => 'Fertig. Deine Käufe sind wieder da.';

  @override
  String get purchaseFailureStoreUnavailable =>
      'Der Store ist gerade nicht erreichbar. Versuch es später noch einmal.';

  @override
  String get purchaseFailureRejected =>
      'Der Kauf konnte nicht abgeschlossen werden. Dir wurde nichts berechnet.';

  @override
  String get purchaseFailureDeliveryNotSaved =>
      'Dein Kauf ist angekommen, konnte aber nicht gespeichert werden. Er wird beim nächsten Öffnen von Sobrita angewendet.';

  @override
  String get purchaseFailureNothingToRestore =>
      'Auf diesem Konto wurden keine Käufe gefunden.';

  @override
  String get collectionPurchasing => 'KAUFE…';

  @override
  String get settingsXpPreview => 'XP-Vorschau';

  @override
  String get settingsDesign => 'Design';

  @override
  String get settingsStorageNote =>
      'Deine Daten bleiben auf diesem Gerät. Du brauchst kein Konto, um Sobrita zu nutzen.';

  @override
  String get settingsSectionShop => 'Shop';

  @override
  String get settingsPackName => 'Michis Freunde';

  @override
  String get settingsPackHint =>
      'Tranqui, Lana und Bandi. Entfernt auch die allgemeine Werbung.';

  @override
  String get settingsOwned => 'Gekauft';

  @override
  String get settingsShopRestoreNote =>
      'Käufe bleiben bei deinem Store-Konto. Nach einer Neuinstallation kannst du sie wiederherstellen.';

  @override
  String get settlementTitle => 'Abschluss dieses Zyklus';

  @override
  String get settlementSpent => 'Ausgegeben';

  @override
  String get settlementLeft => 'Übrig';

  @override
  String get settlementOver => 'Drüber';

  @override
  String get settlementAverage => 'Tagesdurchschnitt';

  @override
  String get settlementContinue => 'Fertig';

  @override
  String get settlementCtaTitle => 'Hol dir eine besondere Deko';

  @override
  String get settlementCtaAction => 'Sammlung öffnen';

  @override
  String get settingsSectionBudget => 'Budget';

  @override
  String get settingsSectionScreen => 'Anzeige';

  @override
  String get settingsSectionData => 'Daten';

  @override
  String get settingsSectionPrivacy => 'Datenschutz';

  @override
  String get settingsAdPrivacy => 'Werbe-Datenschutz';

  @override
  String get settingsAdPrivacyValue => 'Verwalten';

  @override
  String get settingsAdPrivacyFailed =>
      'Die Datenschutzoptionen konnten nicht geöffnet werden. Versuch es noch einmal.';

  @override
  String get settingsSectionDesign => 'Design';

  @override
  String settingsProfileStats(int movements, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      movements,
      locale: localeName,
      other: '$movements Einträge',
      one: '1 Eintrag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage mit Sobrita',
      one: '1 Tag mit Sobrita',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get languageAutomatic => 'Automatisch';

  @override
  String get languageAutomaticHint => 'Wie dein Handy';

  @override
  String get transactionsTitle => 'Verlauf';

  @override
  String get dailySpendTitle => 'Ausgaben pro Tag';

  @override
  String dailySpendLimit(String amount) {
    return '$amount pro Tag';
  }

  @override
  String dailySpendCycleTotal(String amount) {
    return 'Dieser Zyklus $amount';
  }

  @override
  String get dailyIncomeTitle => 'Einnahmen pro Tag';

  @override
  String dailyIncomeCycleTotal(String amount) {
    return 'Dieser Zyklus $amount';
  }

  @override
  String get transactionsEmptyTitle => 'Noch nichts hier';

  @override
  String get transactionsEmptyMessage =>
      'Trag deine erste Ausgabe ein, dann erscheint hier die Übersicht des Zyklus.';

  @override
  String get transactionsEmptyExpensesTitle => 'Noch keine Ausgaben';

  @override
  String get transactionsEmptyExpensesMessage =>
      'Trag eine Ausgabe ein, dann siehst du hier Tag für Tag.';

  @override
  String get transactionsEmptyIncomesTitle => 'Noch keine Einnahmen';

  @override
  String get transactionsEmptyIncomesMessage =>
      'Trag eine Einnahme ein, dann siehst du hier Tag für Tag.';

  @override
  String get transactionsExpensePinned =>
      'Diese Ausgabe stammt aus einem Kassensturz. Zähl neu, um sie zu korrigieren.';

  @override
  String get transactionsIncomePinned =>
      'Diese Einnahme stammt aus einem Kassensturz. Zähl neu, um sie zu korrigieren.';

  @override
  String get transactionsExpenseDeleted => 'Ausgabe gelöscht.';

  @override
  String get transactionsIncomeDeleted => 'Einnahme gelöscht.';

  @override
  String get undo => 'Rückgängig';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get delete => 'Löschen';

  @override
  String get identifyDifference => 'Differenz klären';

  @override
  String get editMovement => 'Eintrag bearbeiten';

  @override
  String get editIncome => 'Einnahme bearbeiten';

  @override
  String get editPaidDate => 'Bezahlt am';

  @override
  String editFixedOccurrence(String date) {
    return 'Zählt weiter als Zahlung für den $date.';
  }

  @override
  String get amount => 'Betrag';

  @override
  String get editPendingHint =>
      'Der Betrag stammt aus deinem Kassensturz. Kategorie und Notiz kannst du trotzdem ändern.';

  @override
  String get category => 'Kategorie';

  @override
  String get note => 'Notiz';

  @override
  String get noteExample => 'z. B. Döner';

  @override
  String get replacesPendingHint =>
      'Das ersetzt die offene Korrektur. Es kommt keine weitere Ausgabe dazu.';

  @override
  String get saveWithoutDuplicating => 'Ohne Duplikat speichern';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get save => 'Speichern';

  @override
  String get budget => 'Budget';

  @override
  String get spent => 'Ausgegeben';

  @override
  String get appName => 'Sobrita';

  @override
  String get homeCycleBalance => 'Saldo des Zyklus';

  @override
  String get homeTodayLeft => 'Heute hast du noch';

  @override
  String homeOverBudget(String budget) {
    return 'Du hast das Budget von $budget in diesem Zyklus überschritten';
  }

  @override
  String get homeFirstQuestLabel => 'Erste Quest';

  @override
  String get homeBudgetQuestBody =>
      'Leg ein Budget fest, und ich rechne aus, wie viel du pro Tag ausgeben kannst.';

  @override
  String get homeCycleProgress => 'Fortschritt des Zyklus';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '$count Tag',
    );
    return '$_temp0';
  }

  @override
  String get homeCashEstimated => 'Geschätztes Bargeld';

  @override
  String get homeCashUnset => 'Bargeld nicht eingerichtet';

  @override
  String homeLastCount(String amount) {
    return 'Letzte Zählung: $amount';
  }

  @override
  String get homeFirstCountHint => 'Mach zum Start einen ersten Kassensturz.';

  @override
  String get homeRecentMovements => 'Letzte Einträge';

  @override
  String get homeSeeAll => 'Alle';

  @override
  String get homeGoingWell => 'Läuft gut';

  @override
  String get homeAdjustCalmly => 'Ganz ruhig nachjustieren';

  @override
  String get budgetTitle => 'Budget';

  @override
  String get budgetCycleTotal => 'Summe des Zyklus';

  @override
  String get budgetTotal => 'Gesamtbudget';

  @override
  String get budgetNotSetTitle => 'Noch kein Budget';

  @override
  String get budgetNotSetBody =>
      'Leg eins fest, und wir rechnen aus, wie viel du pro Tag ausgeben kannst.';

  @override
  String get budgetSetAction => 'Budget festlegen';

  @override
  String budgetTooLow(String allocated) {
    return 'Der Betrag muss höher sein als die Einnahmen, die diesem Zyklus schon zugeteilt sind ($allocated).';
  }

  @override
  String budgetSpentShare(int percent) {
    return '$percent % des Budgets';
  }

  @override
  String budgetRingSpent(String amount) {
    return 'Ausgegeben $amount';
  }

  @override
  String budgetRingLeft(String amount) {
    return '$amount übrig';
  }

  @override
  String budgetCategoryShare(int percent) {
    return '$percent %';
  }

  @override
  String get cycleHistoryTitle => 'Frühere Zyklen';

  @override
  String cycleHistorySummary(int green, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$green von $total Zyklen im Plus',
      one: '$green von $total Zyklus im Plus',
    );
    return '$_temp0';
  }

  @override
  String cycleHistoryAmounts(String budget, String spent) {
    return 'Budget $budget · Ausgegeben $spent';
  }

  @override
  String get cycleHistoryEmpty => 'Noch kein Zyklus abgeschlossen.';

  @override
  String cycleHistoryAverage(String amount) {
    return 'Tagesdurchschnitt $amount';
  }

  @override
  String get cycleHistoryAveragePending =>
      'Tagesdurchschnitt · wird noch ermittelt';

  @override
  String get budgetChangedTitle => 'Du hast dein Budget geändert';

  @override
  String get budgetChangedBody =>
      'Was machen wir mit den Kategorie-Limits? Beim Anpassen ändert sich jedes im gleichen Verhältnis, deine Aufteilung bleibt also deine.';

  @override
  String get budgetKeepLimits => 'Behalten';

  @override
  String get budgetScaleLimits => 'Anteilig anpassen';

  @override
  String get budgetByCategory => 'Budget nach Kategorie';

  @override
  String budgetCategoryLimit(String category) {
    return 'Limit für $category';
  }

  @override
  String budgetSpentOfLimit(String spent, String limit) {
    return '$spent / $limit';
  }

  @override
  String get budgetProjection => 'Prognose zum Abschluss';

  @override
  String get budgetEstimatedLeft => 'Was dir übrig bleiben sollte';

  @override
  String budgetProjectionBasis(String amount) {
    return 'Gibst du wie bisher $amount am Tag aus, bleibt so viel.';
  }

  @override
  String get budgetSavedThisCycle => 'In diesem Zyklus gespart';

  @override
  String get budgetClosedCyclesResult => 'In früheren Zyklen übrig';

  @override
  String homeProjectionLead(String date) {
    return 'In diesem Tempo zum Abschluss am $date';
  }

  @override
  String homeProjectionLeft(String amount) {
    return 'bleiben dir $amount';
  }

  @override
  String homeProjectionShort(String amount) {
    return 'fehlen dir $amount';
  }

  @override
  String get continueLabel => 'Weiter';

  @override
  String get saving => 'Speichert…';

  @override
  String dayOfMonth(int day) {
    return 'Tag $day';
  }

  @override
  String get weekdayMonday => 'Montag';

  @override
  String get weekdayTuesday => 'Dienstag';

  @override
  String get weekdayWednesday => 'Mittwoch';

  @override
  String get weekdayThursday => 'Donnerstag';

  @override
  String get weekdayFriday => 'Freitag';

  @override
  String get weekdaySaturday => 'Samstag';

  @override
  String get weekdaySunday => 'Sonntag';

  @override
  String get weekdayShortMonday => 'Mo';

  @override
  String get weekdayShortTuesday => 'Di';

  @override
  String get weekdayShortWednesday => 'Mi';

  @override
  String get weekdayShortThursday => 'Do';

  @override
  String get weekdayShortFriday => 'Fr';

  @override
  String get weekdayShortSaturday => 'Sa';

  @override
  String get weekdayShortSunday => 'So';

  @override
  String get registerTitle => 'Neu';

  @override
  String get registerExpense => 'Ausgabe';

  @override
  String get registerIncome => 'Einnahme';

  @override
  String get registerAmountAboveZero => 'Gib einen Betrag über null ein.';

  @override
  String get registerNoFutureMovements =>
      'Du kannst nichts mit einem Datum in der Zukunft eintragen.';

  @override
  String get registerDate => 'Datum';

  @override
  String get registerNoteExpenseExample => 'z. B. Bäckerei Müller';

  @override
  String get registerNoteIncomeExample => 'z. B. Trinkgeld vom Freitag';

  @override
  String get receiptTitle => 'Beleg';

  @override
  String get receiptAdd => 'Beleg hinzufügen';

  @override
  String get receiptCamera => 'Kamera';

  @override
  String get receiptGallery => 'Galerie';

  @override
  String get receiptChange => 'Ersetzen';

  @override
  String get receiptRemove => 'Entfernen';

  @override
  String get receiptHint => 'Ein Foto, damit du weißt, was diese Ausgabe war.';

  @override
  String get receiptAttached => 'Beleg angehängt';

  @override
  String get receiptView => 'Beleg ansehen';

  @override
  String get receiptClose => 'Schließen';

  @override
  String get receiptMissing => 'Das Foto ist nicht mehr auf diesem Gerät.';

  @override
  String get receiptFailed => 'Das Foto konnte nicht gespeichert werden.';

  @override
  String get receiptBackupNote =>
      'Sicherungen und Exporte enthalten keine Belegfotos.';

  @override
  String get csvExportTooltip => 'Verlauf exportieren';

  @override
  String get exportFormatTitle => 'Format wählen';

  @override
  String get exportAllHistory => 'Der gesamte Verlauf wird exportiert.';

  @override
  String get exportCsvTitle => 'CSV (.csv)';

  @override
  String get exportCsvDescription =>
      'Zum Import in andere Apps. Die Zahlenerkennung hängt von den Regionseinstellungen ab.';

  @override
  String get exportExcelTitle => 'Excel (.xlsx)';

  @override
  String get exportExcelDescription =>
      'Direkt in Excel und Google Sheets rechnen.';

  @override
  String get csvExportPreparing => 'Vorbereiten…';

  @override
  String get releaseNote1018Export =>
      'Exportiere deinen Verlauf als CSV oder Excel – im Verlauf oder unter Mein Sobrita.';

  @override
  String get releaseNote1019Goal =>
      'Neu: Mein Ziel. Füge den Link zu etwas ein, das du kaufen möchtest, und leg den Rest jedes Zyklus dafür zurück.';

  @override
  String get releaseNote1019Bought =>
      'Wenn du es kaufst, nutze „Mit meinem Ziel gekauft“: Dein Geld für heute und dein Budget bleiben gleich.';

  @override
  String get settingsCsvExport => 'Verlauf exportieren';

  @override
  String get settingsCsvExportValue => 'Teilen';

  @override
  String get csvExportEmpty => 'Noch nichts zum Exportieren.';

  @override
  String get csvExportFailed =>
      'Teilen konnte nicht geöffnet werden. Versuch es noch einmal.';

  @override
  String get csvHeaderDate => 'Datum';

  @override
  String get csvHeaderTime => 'Uhrzeit';

  @override
  String get csvHeaderType => 'Art';

  @override
  String get csvHeaderCategory => 'Kategorie';

  @override
  String get csvHeaderNote => 'Notiz';

  @override
  String get csvHeaderPayment => 'Zahlung';

  @override
  String get csvHeaderAmount => 'Betrag';

  @override
  String get csvHeaderCurrency => 'Währung';

  @override
  String get csvTypeExpense => 'Ausgabe';

  @override
  String get csvTypeFixedExpense => 'Fixkosten';

  @override
  String get csvTypeIncome => 'Einnahme';

  @override
  String get registerPayment => 'Zahlung';

  @override
  String get registerPaymentHint =>
      'Bargeld wird von deiner Zählung abgezogen. Karte nicht.';

  @override
  String get registerIncomeKind => 'Art der Einnahme';

  @override
  String get registerWhatToDo => 'Was möchtest du tun?';

  @override
  String get registerThisCycle => 'Ins Budget';

  @override
  String get registerSaveIt => 'Ins Ersparte';

  @override
  String get registerReceivedIn => 'Erhalten als';

  @override
  String get registerAccount => 'Konto';

  @override
  String get registerReconcileQuestion =>
      'Erklärt diese Ausgabe die Differenz?';

  @override
  String registerReconcileBody(String amount) {
    return 'Aus deinem letzten Kassensturz sind $amount offen. Wenn es dieselbe Ausgabe ist, gleichen wir sie ab, ohne doppelt zu zählen.';
  }

  @override
  String get registerReconcileNo => 'Nein, sie ist neu';

  @override
  String get registerReconcileYes => 'Ja, abgleichen';

  @override
  String get registerDifferenceReconciled => 'Differenz abgeglichen';

  @override
  String get registerExpenseSaved => 'Ausgabe gespeichert';

  @override
  String get registerIncomeSaved => 'Einnahme gespeichert';

  @override
  String get cashCountTitle => 'Kassensturz';

  @override
  String get cashCountPickWhatHappened =>
      'Wähl, was mit der Differenz passiert ist.';

  @override
  String get cashCountSavedWithoutDuplicates =>
      'Kassensturz gespeichert, nichts doppelt.';

  @override
  String get cashCountPrompt => 'Zähl nur das Bargeld, das du gerade hast.';

  @override
  String get cashCountNoneYet => 'Noch keine Zählung';

  @override
  String get cashCountResultPending =>
      'Das Ergebnis erscheint, sobald du die Zählung eingibst.';

  @override
  String get cashCountBaselineHint =>
      'Das wird dein Ausgangspunkt. Es wird nicht als Einnahme erfasst.';

  @override
  String get cashCountExpected => 'Erwartet';

  @override
  String get cashCountCounted => 'Gezählt';

  @override
  String get cashCountBalanced => 'Alles stimmt';

  @override
  String cashCountShort(String amount) {
    return '$amount fehlen';
  }

  @override
  String cashCountExtra(String amount) {
    return '$amount zu viel';
  }

  @override
  String get cashCountWhatHappened => 'Was ist passiert?';

  @override
  String get cashCountHelperExpense =>
      'Es war eine Ausgabe, die du nicht eingetragen hattest.';

  @override
  String get cashCountHelperIncome =>
      'Es war neues Geld, das du bekommen hast.';

  @override
  String get cashCountHelperTransferOut =>
      'Du hast es eingezahlt oder auf ein anderes Konto verschoben.';

  @override
  String get cashCountHelperTransferIn =>
      'Du hast es abgehoben oder von einem anderen Konto geholt.';

  @override
  String get cashCountHelperCorrection => 'Die letzte Zählung war falsch.';

  @override
  String get cashCountHelperPending => 'Später entscheiden.';

  @override
  String get cashCountSingleExpenseHint =>
      'Das legt eine einzige Ausgabe an. Du musst sie nicht noch einmal eintragen.';

  @override
  String get cashCountNoteTipExample => 'z. B. Trinkgeld';

  @override
  String get cashCountWhatToDoWithMoney => 'Was machen wir mit diesem Geld?';

  @override
  String get cashCountSaveFirst => 'Ersten Kassensturz speichern';

  @override
  String get cashCountSave => 'Kassensturz speichern';

  @override
  String get cycleTitle => 'Dein Zyklus';

  @override
  String get cycleCurrent => 'Aktueller Zyklus';

  @override
  String get cycleInProgress => 'Läuft';

  @override
  String get cycleUnchanged => 'Bleibt gleich';

  @override
  String get cycleNewFrequency => 'Neuer Rhythmus';

  @override
  String get cycleFirstPay => 'Erster Zahltag';

  @override
  String get cyclePayDay => 'Zahltag';

  @override
  String get cycleNext => 'Nächster Zyklus';

  @override
  String cycleChangeAppliesRepeating(int days) {
    return 'Die Änderung gilt ab dem nächsten Zyklus und wiederholt sich danach alle $days Tage.';
  }

  @override
  String get cycleChangeApplies => 'Die Änderung gilt ab dem nächsten Zyklus.';

  @override
  String get cycleSaveChange => 'Änderung speichern';

  @override
  String cycleShortFirst(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'nur $days Tage',
      one: 'nur 1 Tag',
    );
    return 'Der erste Zyklus dauert $_temp0, deshalb bekommt er seinen Anteil am Budget.';
  }

  @override
  String get cycleBudgetTitle => 'Dein Budget gilt pro Zyklus';

  @override
  String cycleBudgetBody(String current, String suggested) {
    return 'Im Moment sind es $current pro Zyklus. Mit dem neuen Rhythmus halten etwa $suggested pro Zyklus das gleiche Ausgabentempo. Die Änderung gilt ab dem nächsten Zyklus.';
  }

  @override
  String cycleBudgetUse(String amount) {
    return '$amount verwenden';
  }

  @override
  String cycleBudgetKeep(String amount) {
    return '$amount behalten';
  }

  @override
  String get onboardingBudgetAboveZero => 'Gib ein Budget über null ein.';

  @override
  String get onboardingCashOrSkip =>
      'Gib dein Bargeld ein oder wähl „Jetzt nicht“.';

  @override
  String get prologueRainNoEnd => 'Der Regen wollte einfach nicht aufhören.';

  @override
  String get prologueRentPaid =>
      'Die Miete war bezahlt, und was auf dem Konto lag, musste bis zum Zahltag reichen.';

  @override
  String get prologueSoundAtDoor => 'An der Tür regte sich etwas.';

  @override
  String get prologueGoLook => 'Nachsehen';

  @override
  String get prologueWetTracks =>
      'Zwei Reihen nasser Pfotenabdrücke zogen sich über den Boden.';

  @override
  String get prologueShelter => 'Lass uns den Regen abwarten.';

  @override
  String get prologueItSpoke => '…es sprach.';

  @override
  String get prologueReplySurprised => 'Hast du gerade geredet?';

  @override
  String get prologueReplyTowel => '(du holst wortlos ein Handtuch)';

  @override
  String get prologueEarnKeep =>
      'Ich sollte mich nützlich machen. Ich kümmere mich um die Zahlen.';

  @override
  String get prologueAskSchedule => 'Also, zuerst: Wann kommt Geld rein?';

  @override
  String get prologueAskPayday =>
      'An welchem Tag bekommst du Geld? Sag mir den ersten, den Rest zähle ich.';

  @override
  String prologueAskBudget(int days) {
    return 'Noch $days Tage bis zum nächsten Zahltag. Wie viel willst du ausgeben?';
  }

  @override
  String get prologueSkipIsFine =>
      'Du kannst es überspringen. Ich frage zu Hause noch mal.';

  @override
  String get prologueSkip => 'Überspringen';

  @override
  String get prologueDriedOff =>
      'Abgetrocknet kamen beide zur Ruhe. Draußen regnete es noch.';

  @override
  String get prologueWhoSits => 'Wer sitzt bei dir?';

  @override
  String get prologueMichiTrait => 'Ruhig.\nGut mit Zahlen.';

  @override
  String get prologuePoodleTrait => 'Voller Energie.\nPasst auf dich auf.';

  @override
  String get prologueSchnauzerTrait => 'Nachdenklich.\nHält Wache.';

  @override
  String get prologueLockedName => '???';

  @override
  String get prologueLockedTrait => 'Voller Energie.\nPasst auf dich auf.';

  @override
  String get prologueLockedSoon => 'Bild folgt';

  @override
  String get prologueLiveTogether => 'Sie dürfen bleiben';

  @override
  String prologueOtherWaits(String name) {
    return '$name ist schüchtern an der Tür geblieben. Kommt nach 3 Tagen mit Einträgen, oder sofort mit 2 Werbespots.';
  }

  @override
  String homeStarterWaiting(String name) {
    return '$name wartet an der Tür';
  }

  @override
  String homeStarterDays(int target) {
    return 'Kommt nach $target Tagen mit Einträgen';
  }

  @override
  String homeStarterCallNow(int target, int progress) {
    return 'Mit $target Werbespots rufen · $progress/$target';
  }

  @override
  String starterArrivalKicker(int days) {
    return '$days Tage mit Einträgen';
  }

  @override
  String starterArrivalTitle(String name) {
    return '$name ist herübergekommen!';
  }

  @override
  String get starterArrivalLine =>
      '„Ich hab gesehen, wie du jeden Tag notierst. Ich will auch helfen.“';

  @override
  String starterArrivalKeep(String name) {
    return 'Bei $name bleiben';
  }

  @override
  String starterArrivalSwitch(String name) {
    return 'Mit $name wohnen';
  }

  @override
  String collectionStarterUnlock(
    int days,
    int daysTarget,
    int ads,
    int adsTarget,
  ) {
    return '$days/$daysTarget Tage mit Einträgen oder $ads/$adsTarget Werbespots. Was zuerst kommt.';
  }

  @override
  String prologueGreeting(String name) {
    return 'Ich bin $name. Danke, dass du aufgemacht hast.';
  }

  @override
  String get onboardingStart => 'Los geht\'s';

  @override
  String get onboardingTagline => 'Dein Geld, ganz ohne Druck.';

  @override
  String get onboardingPromise =>
      'Wir sagen dir, wie viel du heute ausgeben kannst.';

  @override
  String get onboardingNoAccount => 'Kein Konto. Deine Daten bleiben bei dir.';

  @override
  String get onboardingHowPaid => 'Wie bekommst du dein Geld?';

  @override
  String get onboardingHowPaidHint => 'Das legt die Daten deines Budgets fest.';

  @override
  String get onboardingCycleHelperSemiMonthly =>
      'Zwei Zahltage im Monat: der 15. und der letzte Tag.';

  @override
  String get onboardingCycleHelperMonthly => 'Ein Zahltag im Monat.';

  @override
  String get onboardingCycleHelperWeekly => 'Jede Woche.';

  @override
  String get onboardingCycleHelperIrregular =>
      'Mein Einkommen hat kein festes Datum.';

  @override
  String get onboardingPlanWithoutFixedDate => 'Ohne festes Datum planen';

  @override
  String get onboardingWhichDayPaid => 'An welchem Tag bekommst du Geld?';

  @override
  String get onboardingSecondPayEndOfMonth => 'Zweiter Zahltag · Monatsende';

  @override
  String get onboardingHowManyDays => 'Für wie viele Tage willst du planen?';

  @override
  String get onboardingCyclePreview => 'So sähe dein Zyklus aus';

  @override
  String onboardingRepeatsEvery(int days) {
    return 'Wenn er endet, beginnt von selbst ein neuer Abschnitt von $days Tagen.';
  }

  @override
  String get onboardingShortMonthsNote =>
      'In kurzen Monaten passen sich die Daten selbst an.';

  @override
  String get onboardingBudgetQuestion =>
      'Wie viel willst du\nin diesem Zyklus ausgeben?';

  @override
  String get onboardingBudgetLater =>
      'Du kannst es später auf dem Startbildschirm festlegen.';

  @override
  String get onboardingNotNow => 'Jetzt nicht';

  @override
  String get onboardingCashQuestion => 'Wie viel Bargeld\nhast du heute?';

  @override
  String get onboardingCashOptional =>
      'Lass es leer, wenn du lieber später zählst.';

  @override
  String get onboardingCashIsBaseline =>
      'Das wird dein erster Kassensturz, keine Einnahme.';

  @override
  String onboardingSettledIn(String name) {
    return 'Der Regen hörte auf. $name machte es sich neben dir gemütlich.';
  }

  @override
  String get onboardingFirstQuests => 'Deine ersten Quests';

  @override
  String get onboardingWaitingInActivity => 'Wartet im Verlauf auf dich';

  @override
  String get onboardingGoHome => 'Zum Start';

  @override
  String get onboardingPlanReady => 'Dein Plan steht';

  @override
  String get onboardingCanSpendToday => 'Heute kannst du ausgeben';

  @override
  String onboardingStepOf(int step, int total) {
    return '$step von $total';
  }

  @override
  String progressPercent(int percent) {
    return 'Fortschritt $percent Prozent';
  }

  @override
  String stepOf(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String xpOfTarget(int current, int target) {
    return '$current / $target XP';
  }

  @override
  String get xpCycleInGreenBiweekly =>
      'Du hast die zwei Wochen im Plus abgeschlossen';

  @override
  String get onboardingCycleHelperBiweekly =>
      'Alle zwei Wochen, ab meinem letzten Zahltag.';

  @override
  String get cycleLastPayday => 'Letzter Zahltag';

  @override
  String get onboardingWhenLastPaid => 'Wann war dein letzter Zahltag?';

  @override
  String get onboardingBiweeklyNeedsDate =>
      'Wähl den Tag deines letzten Zahltags.';

  @override
  String get pickDate => 'Datum wählen';

  @override
  String movementSubtitle(String first, String second) {
    return '$first · $second';
  }

  @override
  String get settingsSectionAbout => 'Info';

  @override
  String get settingsReleaseNotes => 'Neuigkeiten';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsVersionUnknown => '—';

  @override
  String get releaseNotesTitle => 'Neuigkeiten';

  @override
  String get releaseNotesCurrent => 'Aktuell';

  @override
  String releaseNotesRetention(int count) {
    return 'Wir behalten die letzten $count Versionen.';
  }

  @override
  String get updateAvailableTitle => 'Es gibt eine neue Version';

  @override
  String get updateAvailableBody =>
      'Aktualisiere, um das neueste Sobrita zu bekommen.';

  @override
  String updateCurrentVersion(String version) {
    return 'Deine Version: v$version';
  }

  @override
  String get updateAction => 'Aktualisieren';

  @override
  String get updateLater => 'Jetzt nicht';

  @override
  String get updateBannerMessage => 'Neue Version verfügbar';

  @override
  String get updateBannerDismiss => 'Hinweis schließen';

  @override
  String get updateStoreFailed => 'Google Play konnte nicht geöffnet werden.';

  @override
  String get settingsCheckUpdate => 'Nach Updates suchen';

  @override
  String get settingsCheckUpdateBusy => 'Suche…';

  @override
  String get settingsCheckUpdateUpToDate => 'Du bist auf dem neuesten Stand.';

  @override
  String get settingsRateApp => 'Sobrita bewerten';

  @override
  String get settingsOurApps => 'Empfohlene Apps';

  @override
  String get ourAppsIntro => 'Vom Sobrita-Team gemacht.';

  @override
  String get ourAppsOpen => 'Bei Google Play ansehen';

  @override
  String get ourAppsMultiCalKind => 'Rechner';

  @override
  String get ourAppsMultiCalBlurb =>
      'Rechner, Trinkgeld, Alter und Einheiten. Teil jede Rechnung mit einem Foto vom Beleg.';

  @override
  String get ourAppsLoopetKind => 'Routinen';

  @override
  String get ourAppsLoopetBlurb =>
      'Dein ganzer Tag in einem Kreis. Sieh, welche Routine jetzt dran ist und was als Nächstes kommt.';

  @override
  String get releaseAnnouncementViewAll => 'Alle ansehen';

  @override
  String get releaseAnnouncementDone => 'Fertig';

  @override
  String get releaseAnnouncementDontShowAgain => 'Nicht mehr anzeigen';

  @override
  String get settingsReleaseNotesUnread => 'Ungelesene Neuigkeiten';

  @override
  String get fixedSectionTitle => 'Fixkosten';

  @override
  String fixedSectionMonth(String month) {
    return '$month · getrennt vom Tagesbetrag';
  }

  @override
  String fixedPaidOfTotal(String paid, String total) {
    return 'Bezahlt $paid von $total';
  }

  @override
  String get fixedAdd => 'Fixkosten hinzufügen';

  @override
  String get fixedEmptyBody =>
      'Miete, Handy, Strom: einmal eintragen, und ich erinnere dich, wenn sie fällig sind. Deinen Tagesbetrag ändern sie nicht.';

  @override
  String get fixedFrequencyWeekly => 'Jede Woche';

  @override
  String get fixedFrequencySemiMonthly => 'Zweimal im Monat';

  @override
  String get fixedFrequencyMonthly => 'Jeden Monat';

  @override
  String get fixedFrequencyBimonthly => 'Alle 2 Monate';

  @override
  String get fixedStatusPaid => 'Bezahlt';

  @override
  String get fixedStatusTomorrow => 'Morgen';

  @override
  String get fixedStatusOverdue => 'Überfällig';

  @override
  String fixedApprox(String amount) {
    return 'ca. $amount';
  }

  @override
  String get fixedFormNewTitle => 'Neue Fixkosten';

  @override
  String get fixedFormEditTitle => 'Fixkosten bearbeiten';

  @override
  String get fixedName => 'Name';

  @override
  String get fixedNameHint => 'Miete, Handy, Strom…';

  @override
  String get fixedNameRequired => 'Gib einen Namen ein';

  @override
  String get fixedHowOften => 'Wie oft?';

  @override
  String get fixedNextDue => 'Nächste Zahlung';

  @override
  String fixedThenDates(String dates) {
    return 'Danach: $dates…';
  }

  @override
  String get fixedVariable => 'Der Betrag ändert sich jedes Mal';

  @override
  String get fixedVariableHint =>
      'Ich nehme deine letzte Zahlung als Schätzung.';

  @override
  String get fixedFormNote =>
      'Dein Tagesbetrag bleibt gleich: Dein Budget ist das, was nach den Fixkosten übrig bleibt.';

  @override
  String get fixedSave => 'Fixkosten speichern';

  @override
  String get fixedDelete => 'Fixkosten löschen';

  @override
  String fixedDeleteTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get fixedDeleteBody =>
      'Zahlungen, die du schon eingetragen hast, bleiben im Verlauf.';

  @override
  String get fixedDueToday => 'Heute fällig';

  @override
  String get fixedDueTomorrow => 'Morgen fällig';

  @override
  String fixedDueOn(String date) {
    return 'Fällig am $date';
  }

  @override
  String fixedWasDue(String date) {
    return 'War fällig am $date';
  }

  @override
  String get fixedHowMuch => 'Wie viel hast du bezahlt?';

  @override
  String fixedLastTime(String amount) {
    return 'Letztes Mal: $amount';
  }

  @override
  String fixedCashChange(String from, String to) {
    return 'Geschätztes Bargeld: von $from auf $to';
  }

  @override
  String fixedPaidWith(String method) {
    return 'Bezahlt mit $method';
  }

  @override
  String get fixedChange => 'Ändern';

  @override
  String get fixedMarkPaid => 'Ist bezahlt';

  @override
  String get fixedNotYet => 'Noch nicht';

  @override
  String get fixedBillOnly => 'Nur die Rechnung kam';

  @override
  String fixedBillSaved(String amount) {
    return 'Alles klar, ich rechne mit $amount.';
  }

  @override
  String fixedPaymentSaved(String name) {
    return '$name eingetragen.';
  }

  @override
  String get fixedHomeLabel => 'Fixkosten';

  @override
  String fixedHomeMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count feste Zahlungen zu prüfen',
      one: '1 feste Zahlung zu prüfen',
    );
    return '$_temp0';
  }

  @override
  String get fixedHomeSee => 'Ansehen';

  @override
  String get fixedIntroTitle => 'Dein Budget ist zum Ausgeben, ohne Fixkosten';

  @override
  String fixedIntroBody(String budget, String name) {
    return 'Fixkosten senken deinen Tagesbetrag nicht. Wenn deine $budget „$name“ schon enthielten, senk lieber das Budget.';
  }

  @override
  String get fixedIntroKeep => 'Passt so';

  @override
  String get fixedIntroAdjust => 'Budget anpassen';

  @override
  String get fixedBadge => 'Fix';

  @override
  String get fixedNothingThisMonth => 'Diesen Monat ist nichts fällig.';

  @override
  String get fixedReminderLabel => 'Erinnerung';

  @override
  String get fixedReminderNone => 'Keine Erinnerung';

  @override
  String get fixedReminderSameDay => 'Am selben Tag';

  @override
  String get fixedReminderDayBefore => '1 Tag vorher';

  @override
  String get fixedReminderThreeDaysBefore => '3 Tage vorher';

  @override
  String get fixedReminderHint => 'Ich erinnere dich um 9:00 Uhr morgens.';

  @override
  String get fixedReminderBlocked =>
      'Die Mitteilungen von Sobrita sind aus, deshalb kann ich dich nicht erinnern.';

  @override
  String fixedReminderTitleToday(String name) {
    return '$name ist heute fällig';
  }

  @override
  String fixedReminderTitleTomorrow(String name) {
    return '$name ist morgen fällig';
  }

  @override
  String fixedReminderTitleInDays(String name, int days) {
    return '$name ist in $days Tagen fällig';
  }

  @override
  String fixedReminderBody(String amount, String method) {
    return '$amount · $method. Markier es in Sobrita als bezahlt, sobald du zahlst.';
  }

  @override
  String get backupImportTitle => 'Sicherung importieren';

  @override
  String get backupImportHint =>
      'Füge hier die JSON-Sicherung ein, die du aus Sobrita kopiert hast.';

  @override
  String get backupPaste => 'Sicherung einfügen';

  @override
  String get backupPreview => 'Sicherung prüfen';

  @override
  String get backupReplaceWarning =>
      'Diese Sicherung ersetzt deine aktuellen Einträge und Einstellungen. Zuvor speichern wir eine Kopie deiner aktuellen Daten.';

  @override
  String backupSummary(int expenses, int incomes, int fixed) {
    return '$expenses Ausgaben · $incomes Einnahmen · $fixed Fixkosten';
  }

  @override
  String get backupRestore => 'Diese Sicherung wiederherstellen';

  @override
  String get backupImportSuccess => 'Sicherung wiederhergestellt.';

  @override
  String get backupInvalid =>
      'Dies ist keine gültige Sobrita-Sicherung. Prüfe, ob du den gesamten Text kopiert hast.';

  @override
  String get backupNewer =>
      'Diese Sicherung benötigt eine neuere Version von Sobrita. Aktualisiere zuerst die App.';

  @override
  String get backupPurchaseNote =>
      'Stelle Käufe über Käufe wiederherstellen mit demselben Store-Konto wieder her.';

  @override
  String get shopRetry => 'Preise neu laden';

  @override
  String get shopLoading => 'Preise werden geladen…';

  @override
  String get shopRefreshed => 'Preise aktualisiert.';

  @override
  String get shopRetryFailed =>
      'Preise konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get backupPrevious => 'Daten vor dem Import prüfen';

  @override
  String get settingsShareApp => 'Sobrita weiterempfehlen';

  @override
  String get shareAction => 'Teilen';

  @override
  String get settlementShareTitle => 'Einem Freund zeigen';

  @override
  String get settlementShareHint => 'Teile Sobrita per Link';

  @override
  String get shareMessageSettlement =>
      'Diesen Zyklus ist Geld übrig geblieben. Ich notiere meine Ausgaben mit einer kleinen Katze in Sobrita, kostenlos:';

  @override
  String get shareMessageSettings =>
      'Schau dir diese App an: Ausgaben notieren mit einer kleinen Katze. Kostenlos:';

  @override
  String firstExpenseStepOf(int step, int total) {
    return 'Deine erste Ausgabe · $step von $total';
  }

  @override
  String get firstExpenseDoneStep => 'Deine erste Ausgabe';

  @override
  String get firstExpenseAmountQuestion => 'Wie viel hast du ausgegeben?';

  @override
  String get firstExpenseAmountHint =>
      'Denk an etwas, das du heute bezahlt hast.';

  @override
  String get firstExpenseAmountLater => 'Du kannst es später ändern.';

  @override
  String get firstExpenseNotYet => 'Ich habe noch nichts ausgegeben';

  @override
  String get firstExpenseWhatQuestion => 'Wofür war es?';

  @override
  String get firstExpensePaymentQuestion => 'Wie hast du bezahlt?';

  @override
  String get firstExpenseSave => 'Ausgabe speichern';

  @override
  String get firstExpenseDoneTitle => 'Fertig!';

  @override
  String get firstExpenseDoneBody => 'Ist notiert.';

  @override
  String get firstExpenseRecordTitle => 'Dein erster Eintrag';

  @override
  String firstExpenseStarterNote(String name) {
    return 'Heute zählt schon. Mit jedem Tag, an dem du etwas notierst, kommt $name näher.';
  }

  @override
  String get homeFirstExpenseTitle => 'Eine Ausgabe, und los geht’s.';

  @override
  String get homeFirstExpenseBody =>
      'Notiere etwas, das du heute bezahlt hast.';

  @override
  String get homeFirstExpenseAction => 'Ausgabe erfassen';

  @override
  String get homeFirstExpenseLater => 'Nicht jetzt';

  @override
  String get costumeChange => 'Kostüm wechseln';

  @override
  String costumeCurrent(String name) {
    return 'Aktuelles Kostüm: $name';
  }

  @override
  String costumeSheetTitle(String character) {
    return 'Kostüme für $character';
  }

  @override
  String get costumeDefault => 'Original';

  @override
  String get costumePermanent => 'Dauerhaft';

  @override
  String get costumeApply => 'Dieses Kostüm anziehen';

  @override
  String get costumeCanReturn =>
      'Du kannst jederzeit zum Original zurückwechseln.';

  @override
  String get costumeNoExpiry =>
      'Erhaltene Kostüme bleiben in deiner Garderobe.';

  @override
  String costumeOwnedCount(int count) {
    return '$count verfügbar';
  }

  @override
  String costumeDescription(String character, String costume) {
    return '$character, $costume';
  }

  @override
  String get releaseTourChristmasOffer =>
      'Vom 30. November bis 31. Dezember 2026 kannst du alle 13 Weihnachtskostüme auf einmal kostenlos und ohne Werbung abholen.';

  @override
  String get releaseTourChristmasHomeTitle => 'Mirus Weihnachtskostüm';

  @override
  String releaseTourChristmasChoose(String action) {
    return 'Wähle in der Sammlung einen deiner Freunde und tippe auf „$action“.';
  }

  @override
  String releaseTourChristmasWear(String action) {
    return 'Wähle ein Kostüm und tippe auf „$action“.';
  }

  @override
  String get releaseTourChristmasHome =>
      'Auf der Startseite bewegt sich dein Freund im neuen Kostüm.';

  @override
  String get christmasGiftTitle => 'Ein Weihnachtsgeschenk';

  @override
  String get christmasGiftClaim => 'Weihnachtsoutfits kostenlos abholen';

  @override
  String get costumeSanta => 'Weihnachtsmann';

  @override
  String get costumeHollyBeret => 'Stechpalmenkranz und Baskenmütze';

  @override
  String get costumeNutcracker => 'Nussknacker';

  @override
  String get costumeChristmasPresent => 'Weihnachtsgeschenk';

  @override
  String get costumeReindeer => 'Rentier mit roter Nase';

  @override
  String get costumeChristmasTree => 'Weihnachtsbaum';

  @override
  String get costumeGiftElf => 'Geschenkewichtel';

  @override
  String get costumeChristmasPost => 'Weihnachtspostbote';

  @override
  String get costumeSnowFairy => 'Schneeflockenfee';

  @override
  String get costumeCaroler => 'Weihnachtschor';

  @override
  String get costumeCocoaSweater => 'Kakaobrauner Pullover';

  @override
  String get costumeSnowman => 'Kleiner Schneemann';

  @override
  String get costumeStarlight => 'Weihnachtsstern';

  @override
  String get seasonalGiftTitle => 'Ein saisonales Geschenk';

  @override
  String get seasonalGiftBody =>
      'Zuerst siehst du die Outfits deiner freigeschalteten Freunde.';

  @override
  String get seasonalGiftView => 'Geschenk ansehen';

  @override
  String get seasonalGiftClaim => 'Halloween-Outfits meiner Freunde holen';

  @override
  String seasonalGiftDeadline(String date) {
    return 'Bis $date kostenlos abholen';
  }

  @override
  String get seasonalGiftKeeps => 'Einmal erhalten, gehören sie dir dauerhaft.';

  @override
  String get seasonalGiftLockedCharacters =>
      'Auch Outfits für Freunde, die du später bekommst, bleiben gespeichert.';

  @override
  String get seasonalGiftReceived => 'Deine Kostüme sind gespeichert!';

  @override
  String get seasonalGiftWardrobe => 'Beim Einrichten anprobieren';

  @override
  String get seasonalGiftClosed =>
      'Der Zeitraum zum Abholen dieses Geschenks ist vorbei.';

  @override
  String get seasonalGiftPreview => 'Outfits für deine Freunde';

  @override
  String get seasonalGiftReady => 'Jetzt anziehbar';

  @override
  String seasonalGiftStorageTitle(int count) {
    return 'Alle $count Outfits dauerhaft behalten';
  }

  @override
  String get seasonalGiftLastDayTitle =>
      'Heute ist der letzte Tag des Geschenks';

  @override
  String seasonalGiftLastDayBody(int count) {
    return 'Hol dir alle $count Kostüme kostenlos bis Mitternacht. Einmal erhalten, gehören sie dir dauerhaft.';
  }

  @override
  String get costumeDracula => 'Dracula';

  @override
  String get costumeFrankenstein => 'Frankenstein';

  @override
  String get costumeWerewolf => 'Werwolf';

  @override
  String get costumePumpkin => 'Kürbisgeist';

  @override
  String get costumeMummy => 'Mumie';

  @override
  String get costumeCatrina => 'Catrina';

  @override
  String get costumeGhostPirate => 'Geisterpirat';

  @override
  String get costumeSwampMonster => 'Sumpfmonster';

  @override
  String get costumeMoonWitch => 'Mondhexe';

  @override
  String get costumeCalaveraMusician => 'Calavera-Musiker';

  @override
  String get costumeScarecrow => 'Vogelscheuche';

  @override
  String get costumeLittleGhost => 'Kleines Gespenst';

  @override
  String get goalTitle => 'Mein Ziel';

  @override
  String get goalEmptyPrompt => 'Wofür möchtest du sparen?';

  @override
  String get goalCreate => 'Ziel erstellen';

  @override
  String get goalEdit => 'Ziel bearbeiten';

  @override
  String get goalNameLabel => 'Name des Ziels';

  @override
  String get goalNameHint => 'Z. B. Neue Turnschuhe';

  @override
  String get goalNameRequired =>
      'Gib einen Namen mit höchstens 60 Zeichen ein.';

  @override
  String get goalTargetAmount => 'Zielbetrag';

  @override
  String get goalTargetAmountInvalid => 'Gib einen Betrag größer als null ein.';

  @override
  String get goalStartingAmount => 'Schon gespart';

  @override
  String get goalStartingHint =>
      'Gib nur Geld an, das du bereits von deinen Alltagsausgaben getrennt zurückgelegt hast.';

  @override
  String get goalStartingAmountInvalid =>
      'Gib null oder einen positiven Betrag ein.';

  @override
  String get goalOptionalPlan => 'Sparplan (optional)';

  @override
  String get goalTargetDate => 'Zieldatum';

  @override
  String get goalDateUnset => 'Später festlegen';

  @override
  String get goalDateClear => 'Datum löschen';

  @override
  String get goalProductLink => 'Produktlink';

  @override
  String get goalProductLinkHint => 'Füge einen Produktlink ein';

  @override
  String get goalPasteLink => 'Link einfügen';

  @override
  String get goalOpenProduct => 'Produkt ansehen';

  @override
  String get goalImportFromLink => 'Daten aus dem Link laden';

  @override
  String get goalManualEntry => 'Manuell eingeben';

  @override
  String get goalPhotoRemove => 'Foto entfernen';

  @override
  String get goalPriceReview =>
      'Prüfe das importierte Foto und den Betrag. Du kannst Versandkosten einrechnen und den Betrag anpassen. Der Preis wird nicht automatisch aktualisiert.';

  @override
  String goalCurrencyMismatch(String currency) {
    return 'Der Produktpreis ist in $currency. Gib den Zielbetrag in der Währung der App ein.';
  }

  @override
  String get goalSaved => 'Ziel gespeichert';

  @override
  String get goalSave => 'Ziel speichern';

  @override
  String get goalDelete => 'Ziel löschen';

  @override
  String get goalDeleteTitle => 'Dieses Ziel löschen?';

  @override
  String get goalDeleteBody =>
      'Nur das Ziel wird gelöscht. Deine erfassten Einnahmen und Ausgaben bleiben erhalten.';

  @override
  String goalRemaining(String amount) {
    return 'Noch $amount bis zum Ziel';
  }

  @override
  String get goalReached => 'Ziel erreicht!';

  @override
  String get goalRecordSavings => 'Ersparnis erfassen';

  @override
  String get goalProgressExplanation =>
      'Der Startbetrag, die seit Erstellung des Ziels erfassten Ersparnisse und bestätigte Beträge aus abgeschlossenen Zeiträumen zählen zum Ziel. Es wird kein Geld überwiesen.';

  @override
  String get goalBrowserTitle => 'Produkt prüfen';

  @override
  String get goalBrowserInstructions =>
      'Öffne das Produkt und tippe auf den Button unten. Falls der Shop eine Sicherheitsprüfung verlangt, führe sie selbst durch.';

  @override
  String get goalBrowserRead => 'Produktdaten lesen';

  @override
  String get goalBrowserManual => 'Manuell fortfahren';

  @override
  String get goalBrowserLoading => 'Shop wird geöffnet…';

  @override
  String get goalBrowserLoadFailed =>
      'Die Seite konnte nicht geöffnet werden. Versuche es erneut oder gib die Daten manuell ein.';

  @override
  String get goalBrowserRetry => 'Erneut versuchen';

  @override
  String get goalBrowserVerification =>
      'Der Shop verlangt eine Sicherheitsprüfung. Führe sie selbst durch und lies die Daten erneut, sobald das Produkt angezeigt wird.';

  @override
  String get goalBrowserNoProduct =>
      'Es wurden keine eindeutigen Produktdaten gefunden. Versuche es auf der Produktseite erneut oder gib sie manuell ein.';

  @override
  String get goalBrowserUnsupported =>
      'Auf diesem Gerät lässt sich der Shop nicht in der App öffnen. Du kannst die Daten manuell eingeben.';

  @override
  String get goalInvalidLink =>
      'Füge einen gültigen Produktlink ein, der mit https:// beginnt.';

  @override
  String get goalChooseType => 'Was für ein Ziel möchtest du anlegen?';

  @override
  String get goalAmountType => 'Sparbetrag';

  @override
  String get goalAmountTypeDescription =>
      'Spare einen Betrag deiner Wahl, etwa für einen Notgroschen oder eine Reise.';

  @override
  String get goalProductType => 'Etwas kaufen';

  @override
  String get goalProductTypeDescription =>
      'Übernimm Foto und Preis über einen Produktlink.';

  @override
  String get goalChangeType => 'Zielart ändern';

  @override
  String get goalAmountNameHint => 'Z. B. Notgroschen, Reisekasse';

  @override
  String get goalAmountIntro =>
      'Gib einfach einen Namen und den Zielbetrag ein. Ein Foto oder Link ist nicht nötig.';

  @override
  String get goalCyclePopupTitle => 'Abschluss dieses Zyklus';

  @override
  String goalCycleLeftover(String amount) {
    return 'Du hast $amount übrig!';
  }

  @override
  String goalCycleApplyTo(String name) {
    return 'Für „$name“ zurücklegen?';
  }

  @override
  String get goalCurrentAmount => 'Bisher gespart';

  @override
  String get goalAfterAmount => 'Nach dem Hinzufügen';

  @override
  String goalAllocateAll(String amount) {
    return 'Alle $amount zurücklegen';
  }

  @override
  String goalAllocateAmount(String amount) {
    return '$amount zum Ziel hinzufügen';
  }

  @override
  String get goalChangeAmount => 'Betrag ändern';

  @override
  String get goalLater => 'Später';

  @override
  String get goalAllocationNotice =>
      'Der Betrag wird für dein Ziel erfasst. Es wird kein Geld überwiesen.';

  @override
  String get goalNoGoalInvitation =>
      'Mit diesem Geld dein erstes Sparziel starten?';

  @override
  String get goalNoGoalExamples => 'Notgroschen · Reisen · Ein Wunschkauf';

  @override
  String get goalCreateAndAllocate => 'Ziel erstellen und sparen';

  @override
  String get goalCreateThenConfirm =>
      'Erstelle dein Ziel und bestätige dann den Sparbetrag.';

  @override
  String get goalAllocationAmount => 'Jetzt zurücklegen';

  @override
  String goalAllocationMaximum(String amount) {
    return 'Du kannst bis zu $amount erfassen';
  }

  @override
  String goalAllocationInvalid(String amount) {
    return 'Gib einen Betrag größer als null und höchstens $amount ein.';
  }

  @override
  String goalAllocationSaved(String amount) {
    return '$amount zu deinem Ziel hinzugefügt';
  }

  @override
  String get goalAllocateFromCycle => 'Für mein Ziel sparen';

  @override
  String goalCycleAllocated(String amount) {
    return 'Für dein Ziel erfasst: $amount';
  }

  @override
  String get goalCompleted => 'Erreicht';

  @override
  String get goalCompletionTitle => 'Ziel erreicht';

  @override
  String goalCompletionHeadline(String name) {
    return 'Du hast dein Ziel „$name“ erreicht!';
  }

  @override
  String get goalCompletionBody => 'Du hast es geschafft, Schritt für Schritt.';

  @override
  String get goalNewGoal => 'Neues Ziel erstellen';

  @override
  String get goalCompletionKept =>
      'Dein erreichtes Ziel bleibt im Verlauf gespeichert.';

  @override
  String get goalCompletedHistory => 'Erreichte Ziele';

  @override
  String goalCompletedOn(String date) {
    return 'Am $date erreicht';
  }

  @override
  String get goalNoCompletedHistory => 'Noch keine erreichten Ziele.';

  @override
  String get goalCycleUnavailable =>
      'Aus diesem Zyklus ist kein Geld mehr zum Sparen übrig.';

  @override
  String get goalNextGoalInvitation =>
      'Mit dem übrigen Geld dein nächstes Ziel starten?';

  @override
  String goalCardDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage',
      one: '1 Tag',
      zero: 'Heute',
    );
    return '$_temp0';
  }

  @override
  String goalCardUntil(String date, String amount) {
    return 'Noch $amount bis $date';
  }

  @override
  String goalCardDatePassed(String date, String amount) {
    return '$date ist vorbei · noch $amount';
  }

  @override
  String goalCardPerCycle(String date, String amount) {
    return '$amount pro Zyklus bis $date';
  }

  @override
  String get goalPurchaseAction => 'Ich hab\'s gekauft';

  @override
  String get goalPurchaseTitle => 'Mit meinem Ziel gekauft';

  @override
  String get goalPurchaseAmount => 'Was du bezahlt hast';

  @override
  String goalPurchaseAmountHelper(String amount) {
    return 'Bis $amount, was du gespart hast';
  }

  @override
  String get goalPurchaseRefreshPrice => 'Heutigen Preis aus dem Link lesen';

  @override
  String goalPurchasePriceRead(String amount) {
    return 'Heutiger Preis: $amount';
  }

  @override
  String get goalPurchasePriceMissing =>
      'Kein Preis gefunden. Gib ihn selbst ein.';

  @override
  String get goalPurchaseSaved => 'Was du gespart hast';

  @override
  String get goalPurchaseLeft => 'Übrig';

  @override
  String get goalPurchaseOutsideBudget =>
      'Bezahlt mit Erspartem: Das Geld für heute und das Budget des Zyklus bleiben gleich.';

  @override
  String goalPurchaseTooMuch(String amount) {
    return 'Du hast $amount gespart. Trag alles darüber als normale Ausgabe ein.';
  }

  @override
  String get goalPurchaseConfirm => 'Eintragen und Ziel abschließen';

  @override
  String get goalPurchaseConfirmNext =>
      'Eintragen und mit dem Rest ein neues Ziel starten';

  @override
  String goalPurchaseRecorded(String name) {
    return 'Kauf eingetragen: $name';
  }

  @override
  String get goalPurchaseBadge => 'Ziel';

  @override
  String get csvTypeGoalPurchase => 'Zielkauf';

  @override
  String goalCompletedPurchased(String amount) {
    return 'Gekauft für $amount';
  }

  @override
  String get goalCycleDetails => 'Ganzen Abschluss ansehen';

  @override
  String get goalItemsType => 'Mehrere Dinge';

  @override
  String get goalItemsDescription => 'Spare für mehrere Käufe in einem Ziel.';

  @override
  String get goalItemsTitle => 'Geplante Käufe';

  @override
  String get goalItemAdd => 'Artikel hinzufügen';

  @override
  String get goalItemName => 'Name';

  @override
  String get goalItemPrice => 'Geplanter Preis';

  @override
  String get goalItemsOrder => 'Reihenfolge ändern';

  @override
  String get goalItemsOrderHint =>
      'Das Geld füllt die Artikel von oben nach unten.';

  @override
  String get goalItemReady => 'Kauf möglich';

  @override
  String get goalItemWaiting => 'Wartet';

  @override
  String get goalItemPurchased => 'Gekauft';

  @override
  String get goalItemView => 'Produkt ansehen';

  @override
  String get goalItemRecord => 'Kauf eintragen';

  @override
  String get goalItemsRemainingFunds => 'Verbleibendes Zielgeld';

  @override
  String get goalItemsSpent => 'Bereits ausgegeben';

  @override
  String get goalItemsProgressHint =>
      'Der Fortschritt enthält bereits gekaufte Artikel.';

  @override
  String get goalItemsLedgerHint =>
      'Wird als Zielausgabe erfasst. Tages- und Zyklusbudget bleiben gleich. Nicht erneut eintragen.';

  @override
  String get goalItemsViewLedger => 'Buchungen ansehen';

  @override
  String get goalItemsManual => 'Manueller Betrag';

  @override
  String get goalItemRemoveTitle => 'Diesen Artikel entfernen?';

  @override
  String get goalItemRemoveBody =>
      'Die Zielsumme ändert sich. Das Ersparte bleibt im Ziel.';

  @override
  String goalItemsCount(int count) {
    return '$count Artikel';
  }

  @override
  String goalItemsPurchasedCount(int count) {
    return '$count gekauft';
  }

  @override
  String goalItemShort(String amount) {
    return 'Noch $amount';
  }

  @override
  String goalItemsTotal(String amount) {
    return 'Zielsumme: $amount';
  }

  @override
  String get goalItemsAddRequired => 'Füge mindestens einen Artikel hinzu.';

  @override
  String goalItemsPurchaseSaved(String name) {
    return 'Kauf erfasst: $name';
  }

  @override
  String goalItemsOriginalPrice(String amount) {
    return 'Geplanter Preis: $amount';
  }

  @override
  String get goalItemsPurchaseConfirm => 'Kauf speichern';

  @override
  String get goalItemsLimit => 'Maximal 100 Artikel pro Ziel.';

  @override
  String get goalItemMoveUp => 'Nach oben';

  @override
  String get goalItemMoveDown => 'Nach unten';

  @override
  String get releaseNote1020Goals =>
      'Füge mehrere Artikel zu einem Sparziel hinzu, lege die Reihenfolge fest und behalte Käufe und Restbetrag im Blick.';

  @override
  String get releaseNote1020Companion =>
      'Neu dabei: Axolotl und Wolkenteppich. Sieh dir für jeden 2 Werbevideos an und schalte ihn dauerhaft frei.';

  @override
  String get releaseNote1022Cycle =>
      'Start zeigt jetzt zuerst, was dir im Monat, im halben Monat oder in der Woche übrig bleibt. Was du heute ausgeben kannst, steht extra.';

  @override
  String get releaseNote1022Saved =>
      'Beim Speichern einer Ausgabe oder Einnahme siehst du, wie sich dein Geld verändert hat. Einnahmen gehen ins Budget oder ins Ersparte – du entscheidest.';

  @override
  String get releaseTourExpenseTitle =>
      'Nach jeder Ausgabe\nsiehst du den Rest';

  @override
  String get releaseTourCoffee => 'Ein Kaffee';

  @override
  String get releaseTourExpenseHint =>
      'Direkt nach dem Speichern siehst du, wie viel übrig ist.';

  @override
  String get releaseTourSavingsTitle => 'Wähle, wovon du\nsparen möchtest';

  @override
  String releaseTourSavingsExample(String amount) {
    return 'Beispiel · Du sparst $amount';
  }

  @override
  String get releaseTourUnchanged => 'Budget bleibt gleich';

  @override
  String get releaseTourMoneyDone => 'Verstanden';

  @override
  String get releaseTourGoalsTitle =>
      'Alles, was du möchtest,\nin einem Sparziel';

  @override
  String get releaseTourGoalsOrder =>
      'Artikel hinzufügen und Reihenfolge wählen';

  @override
  String get releaseTourGoalsTrack => 'Käufe und Restbetrag im Blick behalten';

  @override
  String get releaseTourGoalsHint => 'Füge unter Mein Ziel einen Artikel hinzu';

  @override
  String get releaseTourCompanionTitle =>
      'Ein neuer Freund,\nein gemütliches Zimmer';

  @override
  String get releaseTourAxolotl => 'Axolotl · Neuer Charakter';

  @override
  String get releaseTourCloudRug => 'Wolkenteppich · Neue Dekoration';

  @override
  String get releaseTourUnlockHint =>
      'Jeweils mit 2 Werbevideos dauerhaft freischalten';

  @override
  String get releaseTourHeadphones => 'Kopfhörer';

  @override
  String get releaseTourBook => 'Buch';

  @override
  String get releaseTourBag => 'Rucksack';

  @override
  String get releaseTourNext => 'Weiter';

  @override
  String get releaseTourView => 'Update in Bildern ansehen';

  @override
  String releaseTourPage(int page, int total) {
    return 'Seite $page von $total';
  }

  @override
  String get dailyReminderTitle => 'Wie war dein Tag?';

  @override
  String get dailyReminderBody => 'Halten wir deine Ausgaben fest?';

  @override
  String get dailyReminderEncouragement => 'Ein kleiner Eintrag genügt.';

  @override
  String get dailyReminderRecord => 'Heute eintragen';

  @override
  String get dailyReminderLater => 'Später';

  @override
  String get settingsDailyReminder => 'Abendliche Erinnerung';

  @override
  String get settingsDailyReminderHint =>
      'Um 20:30 Uhr Ortszeit. Entfällt, wenn du heute schon etwas eingetragen hast.';

  @override
  String get dailyReminderDenied =>
      'Erlaube Sobrita-Mitteilungen in den Einstellungen deines Handys.';

  @override
  String get homeLeftMonthly => 'Übrig diesen Monat';

  @override
  String get homeLeftSemiMonthly => 'Übrig diesen halben Monat';

  @override
  String get homeLeftBiweekly => 'Übrig diese zwei Wochen';

  @override
  String get homeLeftWeekly => 'Übrig diese Woche';

  @override
  String homeLeftUntil(String date) {
    return 'Übrig bis $date';
  }

  @override
  String get homeLeftShortMonthly => 'Dieser Monat';

  @override
  String get homeLeftShortSemiMonthly => 'Halber Monat';

  @override
  String get homeLeftShortBiweekly => 'Zwei Wochen';

  @override
  String get homeLeftShortWeekly => 'Diese Woche';

  @override
  String homeLeftShortUntil(String date) {
    return 'Bis $date';
  }

  @override
  String homeBudgetSpent(String spent, String budget) {
    return '$spent von $budget ausgegeben';
  }

  @override
  String homeCycleEnds(String date, String days) {
    return 'Bis $date · $days';
  }

  @override
  String get homeTodayTile => 'Heute kannst du ausgeben';

  @override
  String homeTodayLimitSpent(String limit, String spent) {
    return 'Limit heute $limit · $spent ausgegeben';
  }

  @override
  String homeTodayLimitOnly(String limit) {
    return 'Limit heute $limit';
  }

  @override
  String homeTodayRefill(String amount) {
    return 'Morgen wieder $amount';
  }

  @override
  String get homeTodayLastDay => 'Der Zyklus endet heute';

  @override
  String get homeSavedTile => 'Gespart in diesem Zyklus';

  @override
  String homeSavedGoal(String percent) {
    return '$percent % deines Ziels';
  }

  @override
  String get homeSavedHint => 'Zurückgelegte Einnahmen';

  @override
  String get homeSavedBothSources => 'In diesem Zeitraum gespart';

  @override
  String homeProjectionPending(String date) {
    return 'Deine Prognose zum Zyklusende gibt es ab $date';
  }

  @override
  String get homeProjectionPendingWhy =>
      'Ein paar Tage mehr Einträge machen sie fair.';

  @override
  String homeFixedPaid(String amount) {
    return 'Fixkosten in diesem Zyklus bezahlt: $amount';
  }

  @override
  String get homeNewCycleTitle => 'Ein neuer Zyklus hat begonnen';

  @override
  String homeNewCycleLeft(String amount) {
    return 'Der letzte endete mit $amount übrig.';
  }

  @override
  String homeNewCycleOver(String amount) {
    return 'Der letzte endete $amount über dem Budget.';
  }

  @override
  String savedExpenseToast(String amount) {
    return 'Ausgabe von $amount erfasst';
  }

  @override
  String savedLeftChange(String label, String from, String to) {
    return '$label: von $from auf $to';
  }

  @override
  String savedFixedSame(String amount) {
    return 'Das sind Fixkosten: Was dir bleibt ($amount), ändert sich nicht';
  }

  @override
  String savedIncomeBudgetToast(String amount) {
    return '$amount zum Budget hinzugefügt';
  }

  @override
  String savedIncomeSavingsToast(String amount) {
    return '$amount gespart';
  }

  @override
  String budgetChange(String from, String to) {
    return 'Budget: von $from auf $to';
  }

  @override
  String savingsChange(String from, String to) {
    return 'Gespart im Zyklus: von $from auf $to';
  }

  @override
  String goalPercentChange(String from, String to) {
    return 'Ziel: von $from % auf $to %';
  }

  @override
  String get registerAddToBudget => 'Zum Budget hinzufügen';

  @override
  String get registerAddToBudgetHint => 'Mehr zum Ausgeben in diesem Zyklus';

  @override
  String get registerPutInSavings => 'Sparen';

  @override
  String get registerPutInSavingsHint =>
      'Dein Budget bleibt gleich; es geht ins Ersparte';

  @override
  String get registerSaveIncome => 'Einnahme erfassen';

  @override
  String goalStartingSuggest(String amount) {
    return 'Was du in diesem Zyklus schon gespart hast ($amount) hinzufügen';
  }

  @override
  String get savingsAmount => 'Sparbetrag';

  @override
  String get savingsSource => 'Woher kommt das Geld?';

  @override
  String get savingsNew => 'Neue Einnahme';

  @override
  String get savingsNewHint => 'Geld, das du noch nicht erfasst hast.';

  @override
  String get savingsBudget => 'Restbudget';

  @override
  String get savingsBudgetHint => 'Geld, das schon im Budget ist.';

  @override
  String get savingsBudgetTransfer => 'Ersparnis aus dem Budget';

  @override
  String get savingsAboveBudget =>
      'Du kannst nur das verfügbare Restbudget zurücklegen.';

  @override
  String get savingsOutsideCycle =>
      'Wähle zum Sparen aus dem Budget ein Datum im aktuellen Zeitraum.';

  @override
  String get savingsGoalChanged =>
      'Dein Ziel hat sich geändert. Öffne es erneut unter Mein Ziel.';

  @override
  String savingsBeforeGoal(String date) {
    return 'Das Datum liegt vor der Erstellung des Ziels ($date). Der Betrag zählt nicht zum Ziel.';
  }

  @override
  String get savingsGeneral => 'Ohne Zuordnung zum Ziel sparen';

  @override
  String get savingsChangeDate => 'Datum ändern';

  @override
  String savingsSubmit(String amount, String goal) {
    return '$amount für $goal sparen';
  }

  @override
  String get savingsBudgetSame => 'Das Budget bleibt gleich.';

  @override
  String savingsBudgetDeduct(String amount) {
    return 'Dein Restbudget sinkt um $amount.';
  }

  @override
  String get savingsOtherCycle =>
      'Der Eintrag liegt in einem anderen Zeitraum. Der aktuelle Sparbetrag bleibt gleich.';
}
