// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get exitAppTitle => 'アプリを終了しますか？';

  @override
  String get exitAppBody => 'またお会いしましょう。';

  @override
  String get exitAppAction => '終了';

  @override
  String get startupTagline => '小さな記録が\nこつこつ積み重なる';

  @override
  String get startupLoading => '読み込み中…';

  @override
  String get startupFailed => 'アプリを起動できませんでした。\nもう一度お試しください。';

  @override
  String get categoryFood => '食費';

  @override
  String get categoryTransport => '交通';

  @override
  String get categoryShopping => '買い物';

  @override
  String get categoryHome => '住まい';

  @override
  String get categoryServices => '公共料金';

  @override
  String get categoryHealth => '健康';

  @override
  String get categoryEducation => '学び';

  @override
  String get categoryEntertainment => '娯楽';

  @override
  String get categoryPets => 'ペット';

  @override
  String get categoryOther => 'その他';

  @override
  String get incomeKindSalary => 'いつもの給料';

  @override
  String get incomeKindExtra => '臨時収入';

  @override
  String get incomeKindCash => '現金の収入';

  @override
  String get incomeKindRefund => '返金';

  @override
  String get incomeAllocationCycle => '今のサイクル';

  @override
  String get incomeAllocationSavings => '貯金';

  @override
  String get payCycleSemiMonthly => '月2回';

  @override
  String get payCycleBiweekly => '14日ごと';

  @override
  String get payCycleMonthly => '毎月';

  @override
  String get payCycleWeekly => '毎週';

  @override
  String get payCycleIrregular => '決まった日なし';

  @override
  String get cashResolutionExpense => 'わかった支出';

  @override
  String get cashResolutionIncome => '現金の収入';

  @override
  String get cashResolutionTransfer => '口座間の移動';

  @override
  String get cashResolutionCorrection => '数え直し';

  @override
  String get cashResolutionPending => '未確認の差額';

  @override
  String get paymentMethodCash => '現金';

  @override
  String get paymentMethodCard => 'カード';

  @override
  String get movementPending => '未確認';

  @override
  String get movementCashCount => '現金チェック';

  @override
  String get xpCashCountTitle => '現金チェック';

  @override
  String get xpCashCountDetail => '今週はじめてのXP付きチェック';

  @override
  String get xpCycleInGreenSemiMonthly => '半月を黒字で終えました';

  @override
  String get xpCycleInGreenMonthly => '1か月を黒字で終えました';

  @override
  String get xpCycleInGreenWeekly => '1週間を黒字で終えました';

  @override
  String get xpCycleInGreenGeneric => 'サイクルを黒字で終えました';

  @override
  String get xpCycleInGreenDetail => '締めたときの予算の結果';

  @override
  String xpDaysUnderDailyLimitTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '上限以下の日が$count日',
    );
    return '$_temp0';
  }

  @override
  String get xpDaysUnderDailyLimitDetail => '締めたときに1回だけ計算';

  @override
  String get xpFirstSuccessfulCycleTitle => 'はじめての黒字サイクル';

  @override
  String get xpFirstSuccessfulCycleDetail => '1回かぎりのボーナス';

  @override
  String xpLevelTitle1(String name) {
    return '駆け出しの$name';
  }

  @override
  String xpLevelTitle2(String name) {
    return '節約家の$name';
  }

  @override
  String xpLevelTitle3(String name) {
    return '計算上手な$name';
  }

  @override
  String xpLevelTitle4(String name) {
    return '守り手の$name';
  }

  @override
  String xpLevelTitle5(String name) {
    return '達人の$name';
  }

  @override
  String xpLevelTitle6(String name) {
    return '熟練の$name';
  }

  @override
  String xpLevelTitle7(String name) {
    return '策士の$name';
  }

  @override
  String xpLevelTitle8(String name) {
    return '豊かな$name';
  }

  @override
  String xpLevelTitle9(String name) {
    return '賢者の$name';
  }

  @override
  String xpLevelTitle10(String name) {
    return '伝説の$name';
  }

  @override
  String xpNoticeCyclesClosedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countつのサイクルを締めました',
    );
    return '$_temp0';
  }

  @override
  String get xpNoticeCyclesClosedDetail => 'XPは自動で加算されました。';

  @override
  String get xpNoticeCashCountTitle => '現金チェックを保存しました';

  @override
  String get xpNoticeCashCountDetail => '今週はじめてのXP付きチェックです。';

  @override
  String xpLevelUpTitle(int level) {
    return 'レベル$level！';
  }

  @override
  String get xpLevelUpContinue => '続ける';

  @override
  String xpLevelUpItemsUnlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新しいアイテムが$count個解放されました！',
    );
    return '$_temp0';
  }

  @override
  String get dailyMissionTitle => '今日のミッション';

  @override
  String get dailyMissionResetHint => '毎日0時に入れ替わります。持ち越しはありません。';

  @override
  String dailyMissionProgress(int done, int total) {
    return '$total個中$done個クリア';
  }

  @override
  String get dailyMissionAllDone => '全部クリア';

  @override
  String get dailyMissionRecordTitle => '今日1件記録する';

  @override
  String get dailyMissionRecordHint => '支出でも収入でもOK';

  @override
  String get dailyMissionSameDayTitle => 'その日のうちに記録';

  @override
  String get dailyMissionSameDayHint => '使った日と記録した日が同じ';

  @override
  String get dailyMissionBudgetTitle => '予算を見る';

  @override
  String get dailyMissionBudgetHint => '予算タブを開く';

  @override
  String get dailyMissionNoteTitle => 'メモを付ける';

  @override
  String get dailyMissionNoteHint => 'メモ付きの記録を1件';

  @override
  String get dailyMissionReceiptTitle => 'レシートを残す';

  @override
  String get dailyMissionReceiptHint => '支出に写真を添付';

  @override
  String get dailyMissionThreeTodayTitle => '今日3件記録する';

  @override
  String dailyMissionThreeTodayHint(int count) {
    return '今日の日付の記録が$count件';
  }

  @override
  String get dailyMissionDone => 'クリア';

  @override
  String get dailyMissionPending => '未達成';

  @override
  String dailyMissionReadyAt(String time) {
    return 'クリア · $time';
  }

  @override
  String dailyMissionBoardSummary(
    int done,
    int total,
    int earned,
    int possible,
  ) {
    return '$total個中$done個クリア · 今日+$possible XP中+$earned XP';
  }

  @override
  String get dailyMissionXpDetail => 'ミッションクリア';

  @override
  String get xpRuleDailyMission => '1日1回。0時にリセット';

  @override
  String xpNoticeMissionTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ミッションを$count個クリア',
    );
    return '$_temp0';
  }

  @override
  String get xpNoticeMissionDetail => '今日の習慣にXPを加算しました。';

  @override
  String get storeFailureGeneric => '変更を保存できませんでした。もう一度お試しください。';

  @override
  String get storeFailureBudgetBelowCycleIncome =>
      '合計は、このサイクルにすでに割り当てた収入より多くしてください。';

  @override
  String get storeFailureFutureMovement => '未来の日付では記録できません。';

  @override
  String get storeFailureRestoreFailed => 'バックアップを復元できませんでした。';

  @override
  String get storeFailureOriginalNotKept => '元のファイルを残せませんでした。';

  @override
  String get storeFailureBackupNotSaved => 'バックアップを保存できませんでした。';

  @override
  String get storeFailureSaveFailed => 'データを保存できませんでした。';

  @override
  String get monthAbbr1 => '1月';

  @override
  String get monthAbbr2 => '2月';

  @override
  String get monthAbbr3 => '3月';

  @override
  String get monthAbbr4 => '4月';

  @override
  String get monthAbbr5 => '5月';

  @override
  String get monthAbbr6 => '6月';

  @override
  String get monthAbbr7 => '7月';

  @override
  String get monthAbbr8 => '8月';

  @override
  String get monthAbbr9 => '9月';

  @override
  String get monthAbbr10 => '10月';

  @override
  String get monthAbbr11 => '11月';

  @override
  String get monthAbbr12 => '12月';

  @override
  String dateShort(String day, String month) {
    return '$month$day日';
  }

  @override
  String dateFull(String day, String month, String year) {
    return '$year年$month$day日';
  }

  @override
  String get back => '戻る';

  @override
  String get reduceMotion => '動きを減らす';

  @override
  String get catMotionIdle => 'ネコがのんびり休んでいます';

  @override
  String get catMotionWalk => 'ネコが歩いています';

  @override
  String get catMotionCalculate => 'ネコが計算しています';

  @override
  String get catMotionSaving => 'ネコが貯金箱に小銭を入れています';

  @override
  String get catMotionCelebrate => 'ネコがお祝いしています';

  @override
  String get catMotionConcern => 'ネコが予算を心配しています';

  @override
  String get characterRoleIdle => 'キャラクターがのんびり休んでいます';

  @override
  String get characterRoleActivity => 'キャラクターが動いています';

  @override
  String get characterRoleProcessing => 'キャラクターが計算しています';

  @override
  String get characterRolePositive => 'キャラクターがうれしそうです';

  @override
  String get characterRoleSuccess => 'キャラクターがお祝いしています';

  @override
  String get characterRoleWarning => 'キャラクターが心配そうです';

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String get cancel => 'キャンセル';

  @override
  String get tabHome => 'ホーム';

  @override
  String get tabMovements => '履歴';

  @override
  String get tabRegister => '記録';

  @override
  String get tabBudget => '予算';

  @override
  String get tabSettings => 'マイページ';

  @override
  String get collectionTitle => 'コレクション';

  @override
  String get collectionSettingsValue => '見る';

  @override
  String get collectionCharacters => 'キャラクター';

  @override
  String get collectionItems => 'アイテム';

  @override
  String collectionLevel(int level) {
    return 'レベル$level';
  }

  @override
  String collectionOwnedCount(int owned, int total) {
    return '$total個中$owned個';
  }

  @override
  String get collectionCharactersHint => '仲間を集めよう';

  @override
  String get collectionItemsHint => 'お部屋に置くものを集めよう';

  @override
  String get collectionRooms => 'お部屋';

  @override
  String get collectionRoomsHint => '一緒に暮らすお部屋を選ぼう';

  @override
  String collectionCharacterPlaceholder(int number) {
    return 'キャラクター$number';
  }

  @override
  String collectionItemPlaceholder(int number) {
    return 'アイテム$number';
  }

  @override
  String get collectionEquipped => '使用中';

  @override
  String get collectionOwned => '入手済み';

  @override
  String get collectionPlaceIt => '置く';

  @override
  String get collectionBuy => '購入';

  @override
  String get collectionPricePending => '価格を確認中';

  @override
  String get collectionWatchAd => '広告を見る';

  @override
  String get collectionAdLoading => '準備中';

  @override
  String collectionAdProgressLine(int progress, int target) {
    return '$progress/$target';
  }

  @override
  String collectionAdUnlockDaily(int progress, int target) {
    return 'リワード広告を見る · $progress/$target · 1日1回';
  }

  @override
  String get collectionAdUnavailable => '広告なし';

  @override
  String get collectionAdRetry => '再試行';

  @override
  String get collectionAdDailyCap => '今日の上限';

  @override
  String get collectionAdTomorrow => '続きは明日';

  @override
  String collectionUnlockedNotice(String name) {
    return '$nameが仲間になりました！';
  }

  @override
  String collectionRoomUnlockedNotice(String name) {
    return '$nameに引っ越せるようになりました！';
  }

  @override
  String get collectionAdDismissedNotice => '最後まで見るとカウントされます。';

  @override
  String get collectionPackOnly => 'パック';

  @override
  String get collectionPackUnlock => '「Michiの仲間たち」パックに入っています。単品では売っていません。';

  @override
  String get collectionSeePack => 'パックを見る';

  @override
  String get packFriendNames => 'Tranqui、Lana、Bandi';

  @override
  String get packIncludes => '内容';

  @override
  String get packFriendsLine => 'お部屋の仲間3体';

  @override
  String get packNoAdsLine => '通常の広告なし';

  @override
  String get packOnceLine => '一度の購入でずっと';

  @override
  String packBuy(String price) {
    return '購入 · $price';
  }

  @override
  String get collectionAlsoInPack => '「Michiの仲間たち」パックにも入っています';

  @override
  String packAlreadyOwned(String names) {
    return 'すでに持っている仲間：$names。パックの価格は変わりません。';
  }

  @override
  String get collectionGiftOnly => 'ギフト';

  @override
  String get collectionGiftUnlock => '特別なプレゼントです。販売はしていません。';

  @override
  String collectionAdProgress(int progress, int target) {
    return '広告 $progress/$target';
  }

  @override
  String get collectionHowToGet => '入手方法';

  @override
  String get collectionAlreadyOwned => 'もうコレクションに入っています。';

  @override
  String get collectionIncludedUnlock => '最初から入っています。';

  @override
  String collectionPurchaseUnlock(String price) {
    return '買い切り · $price';
  }

  @override
  String collectionAdUnlock(int progress, int target) {
    return 'リワード広告を見る · $progress/$target';
  }

  @override
  String collectionLevelUnlock(int level) {
    return 'レベル$levelで解放されます。';
  }

  @override
  String get collectionStorePricePending => 'ストア価格';

  @override
  String get collectionPreviewActionNotice => '購入と広告はこのあとの段階でつながります。';

  @override
  String get roomTitle => 'マイルーム';

  @override
  String get roomOpen => 'マイルームを開く';

  @override
  String get roomDecorate => '模様替え';

  @override
  String get roomDecorateTitle => '模様替え';

  @override
  String get roomDone => '完了';

  @override
  String get roomThemeCasaClara => 'Casa clara';

  @override
  String get roomThemeCasaJardin => '庭のある家';

  @override
  String get roomThemeCasaDePlaya => '海辺の家';

  @override
  String get roomThemeCasaTorre => 'タワーの部屋';

  @override
  String get roomThemeCasaMontana => '山の別荘';

  @override
  String get roomThemeCasaInvernadero => '温室の部屋';

  @override
  String get roomChooseTheme => 'お部屋の雰囲気を選んでください。';

  @override
  String get roomCatReaction => '今日もよくがんばりました！';

  @override
  String get roomInstruction => 'アイテムを選んで、置きたい場所をタップしてください。';

  @override
  String get roomCategoryRooms => 'お部屋';

  @override
  String get roomCategoryFurniture => '家具';

  @override
  String get roomCategoryWallFloor => '壁と床';

  @override
  String get roomCategoryProps => '小物';

  @override
  String get roomCategoryCharacters => 'キャラクター';

  @override
  String get roomCharacterInstruction => '一緒にいる仲間を選んでください。';

  @override
  String get roomMoreInCollection => 'コレクションでもっと見る';

  @override
  String get roomDefaultRug => 'ラベンダーのラグ';

  @override
  String get roomFloorLamp => '緑のランプ';

  @override
  String get roomTablePlant => '卓上の植物';

  @override
  String get roomWallFrame => '壁の絵';

  @override
  String get roomRattanChair => 'ラタンチェア';

  @override
  String get roomStandingLamp => 'フロアランプ';

  @override
  String get roomWallClock => '壁掛け時計';

  @override
  String get roomLowCabinet => 'ローキャビネット';

  @override
  String get roomSlimBookcase => 'スリム本棚';

  @override
  String get roomRoundSideTable => '丸いサイドテーブル';

  @override
  String get roomPetBed => 'ペットベッド';

  @override
  String get roomSavingsJar => '貯金ビン';

  @override
  String get roomWallShelf => 'ウォールシェルフ';

  @override
  String get roomShelfBooks => '本';

  @override
  String get roomTrailingPlant => 'つる植物';

  @override
  String get roomTerracottaPouf => 'テラコッタのスツール';

  @override
  String get roomBlueCreamRug => '青とクリームのラグ';

  @override
  String get roomCloudRug => '雲のラグ';

  @override
  String get roomLaunchSofa => 'ベルベットソファ';

  @override
  String get roomLaunchTv => 'おはなしテレビ';

  @override
  String get roomIvorySofa => 'アイボリーソファ';

  @override
  String get roomBronzeLanternLamp => 'ブロンズのランタンランプ';

  @override
  String get launchGiftTitle => 'リリース記念プレゼントが届きました！';

  @override
  String get launchGiftBody => '期間内にSobritaを始めたあなたに、ソファとテレビをプレゼントします。';

  @override
  String get launchGiftGoToRoom => '部屋に置く';

  @override
  String get launchGiftLater => 'あとで';

  @override
  String get roomSuggestCabinet => '左の壁ぎわに置きましょう。光っている場所をタップ。';

  @override
  String get roomSuggestPetBed => '仲間の左下に置きましょう。光っている場所をタップ。';

  @override
  String get roomSuggestSavingsJar =>
      '貯金びんは収納棚、サイドテーブル、壁の棚の上に置けます。先に置き場所を用意してください。';

  @override
  String get roomSuggestTablePlant =>
      '鉢植えは収納棚、サイドテーブル、壁の棚の上に置けます。先に置き場所を用意してください。';

  @override
  String get roomSuggestShelfProps => '先に収納棚、本棚、または壁の棚を置き、その上に小物を飾ってください。';

  @override
  String get roomSuggestDeskLamp =>
      'ランプは収納棚、サイドテーブル、壁の棚の上に置けます。先に置き場所を用意してください。';

  @override
  String get roomSuggestWallShelf => '空いている壁に掛けましょう。光っている場所をタップ。';

  @override
  String get roomSuggestPouf => '右側でお部屋のバランスを。光っている場所をタップ。';

  @override
  String get roomSuggestBlueRug => '仲間の足元に敷きましょう。光っている場所をタップ。';

  @override
  String get roomSaved => 'お部屋を保存しました。';

  @override
  String get roomPlaced => '配置済み';

  @override
  String get roomSurfaceWall => '壁';

  @override
  String get roomSurfaceFloor => '床';

  @override
  String get roomSurfaceTabletop => 'テーブル';

  @override
  String get roomSurfaceRug => 'ラグ';

  @override
  String roomSlotLabel(String surface, int number) {
    return '$surfaceの$number番';
  }

  @override
  String roomPickWall(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '壁に置ける場所が$countか所あります。置きたい場所をタップ。',
      one: '壁に置ける場所が1か所あります。タップして掛けましょう。',
    );
    return '$_temp0';
  }

  @override
  String roomPickFloor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '床に置ける場所が$countか所あります。置きたい場所をタップ。',
      one: '床に置ける場所が1か所あります。タップして置きましょう。',
    );
    return '$_temp0';
  }

  @override
  String roomPickTabletop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'テーブルに置ける場所が$countか所あります。置きたい場所をタップ。',
      one: 'テーブルに置ける場所が1か所あります。タップして置きましょう。',
    );
    return '$_temp0';
  }

  @override
  String roomPickRug(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ラグを敷ける場所が$countか所あります。置きたい場所をタップ。',
      one: 'ラグを敷ける場所が1か所あります。タップして敷きましょう。',
    );
    return '$_temp0';
  }

  @override
  String roomPickAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '置ける場所が$countか所あります。置きたい場所をタップ。',
      one: '置ける場所が1か所あります。タップして置きましょう。',
    );
    return '$_temp0';
  }

  @override
  String get roomMoveOrRemove => '別の場所をタップすると移動、同じ場所をタップすると片づけます。';

  @override
  String get roomTapToRemove => 'もう一度同じ場所をタップすると片づけます。';

  @override
  String get xpHistoryTitle => 'これまでの成長';

  @override
  String xpTotal(int count) {
    return '合計$count XP';
  }

  @override
  String get xpMaxLevel => '最高レベル';

  @override
  String xpRemaining(int count) {
    return 'あと$count XP';
  }

  @override
  String get xpHistoryHint => 'XPは自動で加算されます。アプリを閉じても、理由と計算は1行ずつ残ります。';

  @override
  String get xpHistoryEmptyTitle => 'まだXPはありません';

  @override
  String get xpHistoryEmptyMessage => '週はじめての現金チェックとサイクルの締めがここに表示されます。';

  @override
  String xpAmount(int count) {
    return '+$count XP';
  }

  @override
  String get xpSeeCalculation => '計算を見る';

  @override
  String get xpCalculationTitle => '計算のしかた';

  @override
  String get xpDetailCycle => 'サイクル';

  @override
  String get xpDetailBudget => '予算';

  @override
  String get xpDetailSpent => '支出';

  @override
  String get xpDetailResult => '結果';

  @override
  String get xpDetailRule => 'ルール';

  @override
  String get xpDetailCredited => '加算XP';

  @override
  String get xpRuleCashCount => '週1回まで';

  @override
  String xpRuleCycleInGreen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日分に換算した報酬',
    );
    return '$_temp0';
  }

  @override
  String xpRuleDaysUnderDailyLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日 × 5 XP',
    );
    return '$_temp0';
  }

  @override
  String get xpRuleFirstSuccessfulCycle => '1回かぎりの50 XPボーナス';

  @override
  String get recoveryNotYet => 'まだデータを復元できていません。';

  @override
  String get recoveryStartFreshQuestion => '最初からやり直しますか？';

  @override
  String get recoveryStartFreshBody => '新しいデータを作る前に、元のファイルのコピーを残します。';

  @override
  String get recoveryStartFresh => '最初からやり直す';

  @override
  String get recoveryTitle => 'データを読み込めませんでした';

  @override
  String get recoveryOriginalKept => '元のファイルはそのまま残っています。置き換えも削除もしていません。';

  @override
  String get recoveryOptions => 'もう一度試すか、バックアップを使うか、ファイルを書き出して保管できます。';

  @override
  String get recoveryRetrying => 'もう一度試しています…';

  @override
  String get recoveryRetry => 'もう一度試す';

  @override
  String get recoveryUseBackup => 'バックアップを使う';

  @override
  String get recoveryExport => 'ファイルを書き出す';

  @override
  String get recoveryExported => '元のファイルをコピーしました。';

  @override
  String get settingsTitle => 'マイSobrita';

  @override
  String get settingsLanguage => '言語';

  @override
  String currencyChangeTitle(String code) {
    return '$codeに切り替えますか？';
  }

  @override
  String currencyChangeBody(String example, String converted) {
    return '金額は換算されません。$exampleは$convertedのままで、表示の単位だけが変わります。';
  }

  @override
  String get currencyChangeConfirm => '単位を変える';

  @override
  String get currencyRegionAmericas => '南北アメリカ';

  @override
  String get currencyRegionEurope => 'ヨーロッパ';

  @override
  String get currencyRegionMiddleEast => '中東';

  @override
  String get currencyAed => 'UAEディルハム';

  @override
  String get currencySar => 'サウジアラビア・リヤル';

  @override
  String get currencyRegionAsiaPacific => 'アジア・オセアニア';

  @override
  String get settingsCurrency => '通貨';

  @override
  String get settingsBudgetCycle => 'サイクル';

  @override
  String get settingsCountDay => 'チェックの日';

  @override
  String get settingsReduceMotionHint => 'スマホ側で設定されていれば自動でオンになります。';

  @override
  String get settingsQuickEntry => 'クイック記録';

  @override
  String get settingsQuickEntryHint => 'ロック画面に収入と支出を表示します。';

  @override
  String get quickEntryQuestion => '何を記録しますか？';

  @override
  String get quickEntryDenied => 'クイック記録を使うには、Sobritaの通知を許可してください。';

  @override
  String get widgetTodayLeft => '今日の残り';

  @override
  String get widgetCycleBalance => '残高';

  @override
  String get widgetOpenApp => 'Sobritaを開く';

  @override
  String get widgetRegisterExpense => '支出を記録';

  @override
  String get settingsBackup => 'データのバックアップ';

  @override
  String get settingsCopy => 'コピー';

  @override
  String get settingsBackupCopied => 'バックアップをクリップボードにコピーしました。';

  @override
  String get settingsBackupCopyFailed => 'バックアップをコピーできませんでした。もう一度お試しください。';

  @override
  String get settingsRestorePurchases => '購入を復元';

  @override
  String get settingsAccount => 'Googleアカウント';

  @override
  String get settingsAccountConnect => '連携する';

  @override
  String get settingsRestore => '復元';

  @override
  String get purchaseRestored => '完了しました。購入が元に戻りました。';

  @override
  String get purchaseFailureStoreUnavailable => 'ストアに接続できません。しばらくしてからお試しください。';

  @override
  String get purchaseFailureRejected => '購入を完了できませんでした。料金はかかっていません。';

  @override
  String get purchaseFailureDeliveryNotSaved =>
      '購入は届きましたが、保存できませんでした。次にSobritaを開いたときに反映されます。';

  @override
  String get purchaseFailureNothingToRestore => 'このアカウントには購入が見つかりませんでした。';

  @override
  String get collectionPurchasing => '購入中…';

  @override
  String get settingsXpPreview => 'XPプレビュー';

  @override
  String get settingsDesign => 'デザイン';

  @override
  String get settingsStorageNote => 'データはこの端末に保存されます。アカウントがなくてもSobritaを使えます。';

  @override
  String get settingsSectionShop => 'ショップ';

  @override
  String get settingsPackName => 'Michiの仲間たち';

  @override
  String get settingsPackHint => 'Tranqui、Lana、Bandi。通常の広告もなくなります。';

  @override
  String get settingsOwned => '購入済み';

  @override
  String get settingsShopRestoreNote => '購入はストアのアカウントに残ります。再インストール後も復元できます。';

  @override
  String get settlementTitle => '今回のサイクルの締め';

  @override
  String get settlementSpent => '使った額';

  @override
  String get settlementLeft => '残った額';

  @override
  String get settlementOver => 'オーバー';

  @override
  String get settlementAverage => '1日平均';

  @override
  String get settlementContinue => '完了';

  @override
  String get settlementCtaTitle => '特別な飾りをもらいに行こう';

  @override
  String get settlementCtaAction => 'コレクションを見る';

  @override
  String get settingsSectionBudget => '予算';

  @override
  String get settingsSectionScreen => '表示';

  @override
  String get settingsSectionData => 'データ';

  @override
  String get settingsSectionPrivacy => 'プライバシー';

  @override
  String get settingsAdPrivacy => '広告のプライバシー';

  @override
  String get settingsAdPrivacyValue => '管理';

  @override
  String get settingsAdPrivacyFailed => 'プライバシー設定を開けませんでした。もう一度お試しください。';

  @override
  String get settingsSectionDesign => 'デザイン';

  @override
  String settingsProfileStats(int movements, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      movements,
      locale: localeName,
      other: '記録$movements件',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sobritaと$days日目',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get languageAutomatic => '自動';

  @override
  String get languageAutomaticHint => 'スマホの設定に合わせる';

  @override
  String get transactionsTitle => '履歴';

  @override
  String get dailySpendTitle => '日ごとの支出';

  @override
  String dailySpendLimit(String amount) {
    return '1日$amount';
  }

  @override
  String dailySpendCycleTotal(String amount) {
    return '今のサイクル $amount';
  }

  @override
  String get dailyIncomeTitle => '日ごとの収入';

  @override
  String dailyIncomeCycleTotal(String amount) {
    return '今のサイクル $amount';
  }

  @override
  String get transactionsEmptyTitle => 'まだ記録がありません';

  @override
  String get transactionsEmptyMessage => '最初の支出を記録すると、サイクルのまとめがここに出ます。';

  @override
  String get transactionsEmptyExpensesTitle => 'まだ支出がありません';

  @override
  String get transactionsEmptyExpensesMessage => '支出を記録すると、日ごとの流れがここに出ます。';

  @override
  String get transactionsEmptyIncomesTitle => 'まだ収入がありません';

  @override
  String get transactionsEmptyIncomesMessage => '収入を記録すると、日ごとの流れがここに出ます。';

  @override
  String get transactionsExpensePinned =>
      'この支出は現金チェックから作られました。直すにはもう一度数えてください。';

  @override
  String get transactionsIncomePinned => 'この収入は現金チェックから作られました。直すにはもう一度数えてください。';

  @override
  String get transactionsExpenseDeleted => '支出を削除しました。';

  @override
  String get transactionsIncomeDeleted => '収入を削除しました。';

  @override
  String get undo => '元に戻す';

  @override
  String get edit => '編集';

  @override
  String get delete => '削除';

  @override
  String get identifyDifference => '差額を確認';

  @override
  String get editMovement => '記録を編集';

  @override
  String get editIncome => '収入を編集';

  @override
  String get editPaidDate => '支払った日';

  @override
  String editFixedOccurrence(String date) {
    return '$date分の支払いとして残ります。';
  }

  @override
  String get amount => '金額';

  @override
  String get editPendingHint => '金額は現金チェックから来ています。カテゴリーとメモは変更できます。';

  @override
  String get category => 'カテゴリー';

  @override
  String get note => 'メモ';

  @override
  String get noteExample => '例：ラーメン';

  @override
  String get replacesPendingHint => '未確認の調整と置き換わります。支出は増えません。';

  @override
  String get saveWithoutDuplicating => '重複させずに保存';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get save => '保存';

  @override
  String get budget => '予算';

  @override
  String get spent => '支出';

  @override
  String get appName => 'Sobrita';

  @override
  String get homeCycleBalance => 'サイクルの残高';

  @override
  String get homeTodayLeft => '今日使えるお金';

  @override
  String homeOverBudget(String budget) {
    return 'このサイクルの予算$budgetをオーバーしました';
  }

  @override
  String get homeFirstQuestLabel => '最初のクエスト';

  @override
  String get homeBudgetQuestBody => '予算を決めると、1日に使える額を計算します。';

  @override
  String get homeCycleProgress => 'サイクルの進み具合';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String get homeCashEstimated => '手元の現金（推定）';

  @override
  String get homeCashUnset => '現金は未設定';

  @override
  String homeLastCount(String amount) {
    return '前回のチェック：$amount';
  }

  @override
  String get homeFirstCountHint => 'まずは現金を数えてみましょう。';

  @override
  String get homeRecentMovements => '最近の記録';

  @override
  String get homeSeeAll => 'すべて見る';

  @override
  String get homeGoingWell => 'いい調子';

  @override
  String get homeAdjustCalmly => '落ち着いて調整しよう';

  @override
  String get budgetTitle => '予算';

  @override
  String get budgetCycleTotal => 'サイクルの合計';

  @override
  String get budgetTotal => '予算の合計';

  @override
  String get budgetNotSetTitle => 'まだ予算がありません';

  @override
  String get budgetNotSetBody => '予算を決めると、1日に使える額を計算します。';

  @override
  String get budgetSetAction => '予算を決める';

  @override
  String budgetTooLow(String allocated) {
    return '合計は、このサイクルにすでに割り当てた収入（$allocated）より多くしてください。';
  }

  @override
  String budgetSpentShare(int percent) {
    return '予算の$percent%';
  }

  @override
  String budgetRingSpent(String amount) {
    return '支出 $amount';
  }

  @override
  String budgetRingLeft(String amount) {
    return '残り $amount';
  }

  @override
  String budgetCategoryShare(int percent) {
    return '$percent%';
  }

  @override
  String get cycleHistoryTitle => 'これまでのサイクル';

  @override
  String cycleHistorySummary(int green, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total回中$green回が黒字',
    );
    return '$_temp0';
  }

  @override
  String cycleHistoryAmounts(String budget, String spent) {
    return '予算 $budget · 支出 $spent';
  }

  @override
  String get cycleHistoryEmpty => 'まだ締めたサイクルはありません。';

  @override
  String cycleHistoryAverage(String amount) {
    return '1日平均 $amount';
  }

  @override
  String get cycleHistoryAveragePending => '1日平均 · 集計中';

  @override
  String get budgetChangedTitle => '予算を変更しました';

  @override
  String get budgetChangedBody =>
      'カテゴリーごとの上限はどうしますか？比例で調整すると、どれも同じ割合で変わるので、配分はそのままです。';

  @override
  String get budgetKeepLimits => 'そのままにする';

  @override
  String get budgetScaleLimits => '比例で調整する';

  @override
  String get budgetByCategory => 'カテゴリー別の予算';

  @override
  String budgetCategoryLimit(String category) {
    return '$categoryの上限';
  }

  @override
  String budgetSpentOfLimit(String spent, String limit) {
    return '$spent / $limit';
  }

  @override
  String get budgetProjection => '締めの見込み';

  @override
  String get budgetEstimatedLeft => '残りそうな額';

  @override
  String budgetProjectionBasis(String amount) {
    return 'これまでどおり1日$amountずつ使うと、これだけ残ります。';
  }

  @override
  String get budgetSavedThisCycle => '今回の周期で貯金に回したお金';

  @override
  String get budgetClosedCyclesResult => 'これまでの周期で残したお金';

  @override
  String homeProjectionLead(String date) {
    return 'このペースなら$dateの締めに';
  }

  @override
  String homeProjectionLeft(String amount) {
    return '$amount残ります';
  }

  @override
  String homeProjectionShort(String amount) {
    return '$amount足りません';
  }

  @override
  String get continueLabel => '続ける';

  @override
  String get saving => '保存中…';

  @override
  String dayOfMonth(int day) {
    return '$day日';
  }

  @override
  String get weekdayMonday => '月曜日';

  @override
  String get weekdayTuesday => '火曜日';

  @override
  String get weekdayWednesday => '水曜日';

  @override
  String get weekdayThursday => '木曜日';

  @override
  String get weekdayFriday => '金曜日';

  @override
  String get weekdaySaturday => '土曜日';

  @override
  String get weekdaySunday => '日曜日';

  @override
  String get weekdayShortMonday => '月';

  @override
  String get weekdayShortTuesday => '火';

  @override
  String get weekdayShortWednesday => '水';

  @override
  String get weekdayShortThursday => '木';

  @override
  String get weekdayShortFriday => '金';

  @override
  String get weekdayShortSaturday => '土';

  @override
  String get weekdayShortSunday => '日';

  @override
  String get registerTitle => '記録';

  @override
  String get registerExpense => '支出';

  @override
  String get registerIncome => '収入';

  @override
  String get registerAmountAboveZero => '0より大きい金額を入力してください。';

  @override
  String get registerNoFutureMovements => '未来の日付では記録できません。';

  @override
  String get registerDate => '日付';

  @override
  String get registerNoteExpenseExample => '例：駅前のパン屋';

  @override
  String get registerNoteIncomeExample => '例：金曜のチップ';

  @override
  String get receiptTitle => 'レシート';

  @override
  String get receiptAdd => 'レシートを追加';

  @override
  String get receiptCamera => 'カメラ';

  @override
  String get receiptGallery => 'ギャラリー';

  @override
  String get receiptChange => '差し替え';

  @override
  String get receiptRemove => '外す';

  @override
  String get receiptHint => '何に使ったか思い出せるように写真を残しましょう。';

  @override
  String get receiptAttached => 'レシート添付済み';

  @override
  String get receiptView => 'レシートを見る';

  @override
  String get receiptClose => '閉じる';

  @override
  String get receiptMissing => '写真はもうこの端末にありません。';

  @override
  String get receiptFailed => '写真を保存できませんでした。';

  @override
  String get receiptBackupNote => 'バックアップと書き出しファイルにレシートの写真は含まれません。';

  @override
  String get csvExportTooltip => '履歴を書き出す';

  @override
  String get exportFormatTitle => '形式を選ぶ';

  @override
  String get exportAllHistory => 'すべての履歴を書き出します。';

  @override
  String get exportCsvTitle => 'CSV (.csv)';

  @override
  String get exportCsvDescription => '他のアプリへの取り込みに。数値の認識は地域設定によって変わります。';

  @override
  String get exportExcelTitle => 'Excel (.xlsx)';

  @override
  String get exportExcelDescription => 'Excel・Google Sheetsですぐに計算できます。';

  @override
  String get csvExportPreparing => '準備中…';

  @override
  String get releaseNote1018Export =>
      '履歴をCSVまたはExcelで書き出せます。履歴またはマイSobritaからどうぞ。';

  @override
  String get releaseNote1019Goal => '新機能「目標」。買いたいもののリンクを貼って、毎サイクルの残りを貯められます。';

  @override
  String get releaseNote1019Bought => '買ったら「目標のお金で買った」で記録。今日のお金と予算は変わりません。';

  @override
  String get settingsCsvExport => '履歴を書き出す';

  @override
  String get settingsCsvExportValue => '共有';

  @override
  String get csvExportEmpty => '書き出せる記録はまだありません。';

  @override
  String get csvExportFailed => '共有画面を開けませんでした。もう一度お試しください。';

  @override
  String get csvHeaderDate => '日付';

  @override
  String get csvHeaderTime => '時刻';

  @override
  String get csvHeaderType => '種類';

  @override
  String get csvHeaderCategory => 'カテゴリー';

  @override
  String get csvHeaderNote => 'メモ';

  @override
  String get csvHeaderPayment => '支払い';

  @override
  String get csvHeaderAmount => '金額';

  @override
  String get csvHeaderCurrency => '通貨';

  @override
  String get csvTypeExpense => '支出';

  @override
  String get csvTypeFixedExpense => '固定費';

  @override
  String get csvTypeIncome => '収入';

  @override
  String get registerPayment => '支払い方法';

  @override
  String get registerPaymentHint => '現金は手元の現金から引かれます。カードは引かれません。';

  @override
  String get registerIncomeKind => '収入の種類';

  @override
  String get registerWhatToDo => 'どうしますか？';

  @override
  String get registerThisCycle => '予算に追加';

  @override
  String get registerSaveIt => '貯金する';

  @override
  String get registerReceivedIn => '受け取り方法';

  @override
  String get registerAccount => '口座';

  @override
  String get registerReconcileQuestion => 'この支出で差額の説明がつきますか？';

  @override
  String registerReconcileBody(String amount) {
    return '前回のチェックで$amountの差額が残っています。同じ支出なら、二重に数えずにひも付けます。';
  }

  @override
  String get registerReconcileNo => 'いいえ、別の支出';

  @override
  String get registerReconcileYes => 'はい、ひも付ける';

  @override
  String get registerDifferenceReconciled => '差額を解消しました';

  @override
  String get registerExpenseSaved => '支出を保存しました';

  @override
  String get registerIncomeSaved => '収入を保存しました';

  @override
  String get cashCountTitle => '現金チェック';

  @override
  String get cashCountPickWhatHappened => '差額の理由を選んでください。';

  @override
  String get cashCountSavedWithoutDuplicates => '重複なしで保存しました。';

  @override
  String get cashCountPrompt => '今手元にある現金だけを数えてください。';

  @override
  String get cashCountNoneYet => 'まだチェックしていません';

  @override
  String get cashCountResultPending => '数えた額を入力すると結果が出ます。';

  @override
  String get cashCountBaselineHint => 'ここがスタート地点になります。収入としては記録されません。';

  @override
  String get cashCountExpected => '予想';

  @override
  String get cashCountCounted => '実際';

  @override
  String get cashCountBalanced => 'ぴったり合っています';

  @override
  String cashCountShort(String amount) {
    return '$amount足りません';
  }

  @override
  String cashCountExtra(String amount) {
    return '$amount多いです';
  }

  @override
  String get cashCountWhatHappened => '何がありましたか？';

  @override
  String get cashCountHelperExpense => '記録していない支出でした。';

  @override
  String get cashCountHelperIncome => '新しく受け取ったお金でした。';

  @override
  String get cashCountHelperTransferOut => '預けたか、別の口座に移しました。';

  @override
  String get cashCountHelperTransferIn => '引き出したか、別の口座から移しました。';

  @override
  String get cashCountHelperCorrection => '前回の数え間違いでした。';

  @override
  String get cashCountHelperPending => 'あとで決める。';

  @override
  String get cashCountSingleExpenseHint => '支出が1件作られます。もう一度記録する必要はありません。';

  @override
  String get cashCountNoteTipExample => '例：チップ';

  @override
  String get cashCountWhatToDoWithMoney => 'このお金をどうしますか？';

  @override
  String get cashCountSaveFirst => '最初のチェックを保存';

  @override
  String get cashCountSave => 'チェックを保存';

  @override
  String get cycleTitle => 'サイクル';

  @override
  String get cycleCurrent => '今のサイクル';

  @override
  String get cycleInProgress => '進行中';

  @override
  String get cycleUnchanged => '変わりません';

  @override
  String get cycleNewFrequency => '新しい周期';

  @override
  String get cycleFirstPay => '最初の給料日';

  @override
  String get cyclePayDay => '給料日';

  @override
  String get cycleNext => '次のサイクル';

  @override
  String cycleChangeAppliesRepeating(int days) {
    return '変更は次のサイクルから適用され、その後は$days日ごとにくり返します。';
  }

  @override
  String get cycleChangeApplies => '変更は次のサイクルから適用されます。';

  @override
  String get cycleSaveChange => '変更を保存';

  @override
  String cycleShortFirst(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日',
    );
    return '最初のサイクルは$_temp0だけなので、その日数分の予算になります。';
  }

  @override
  String get cycleBudgetTitle => '予算はサイクルごとです';

  @override
  String cycleBudgetBody(String current, String suggested) {
    return '今はサイクルごとに$currentです。新しい頻度では、サイクルごとに約$suggestedにすると同じペースで使えます。変更は次のサイクルから適用されます。';
  }

  @override
  String cycleBudgetUse(String amount) {
    return '$amountにする';
  }

  @override
  String cycleBudgetKeep(String amount) {
    return '$amountのまま';
  }

  @override
  String get onboardingBudgetAboveZero => '0より大きい予算を入力してください。';

  @override
  String get onboardingCashOrSkip => '現金の額を入力するか、「あとで」を選んでください。';

  @override
  String get prologueRainNoEnd => '雨はやみそうになかった。';

  @override
  String get prologueRentPaid => '家賃は払ってある。口座に残ったお金で、次の給料日までやりくりしなければならない。';

  @override
  String get prologueSoundAtDoor => 'ドアのそばで何かが動いた。';

  @override
  String get prologueGoLook => '見に行く';

  @override
  String get prologueWetTracks => '濡れた足あとが二列、床を横切っていた。';

  @override
  String get prologueShelter => '雨がやむまで、いさせてください。';

  @override
  String get prologueItSpoke => '……しゃべった。';

  @override
  String get prologueReplySurprised => '今、しゃべった？';

  @override
  String get prologueReplyTowel => '（だまってタオルを持ってくる）';

  @override
  String get prologueEarnKeep => 'お世話になるからには、何かしないと。数字はまかせてください。';

  @override
  String get prologueAskSchedule => 'まずは、お金はいつ入ってきますか？';

  @override
  String get prologueAskPayday => '給料日はいつですか？最初の日だけ教えてくれれば、あとは数えます。';

  @override
  String prologueAskBudget(int days) {
    return '次の給料日まであと$days日。いくら使うつもりですか？';
  }

  @override
  String get prologueSkipIsFine => '飛ばしても大丈夫。家に着いたらまた聞きますね。';

  @override
  String get prologueSkip => '飛ばす';

  @override
  String get prologueDriedOff => '体をふいて、ふたりとも落ち着いた。外はまだ雨だった。';

  @override
  String get prologueWhoSits => 'だれがそばにいる？';

  @override
  String get prologueMichiTrait => '物静か。\n数字に強い。';

  @override
  String get prologuePoodleTrait => '元気いっぱい。\n面倒見がいい。';

  @override
  String get prologueSchnauzerTrait => '思慮深い。\n見守り役。';

  @override
  String get prologueLockedName => '???';

  @override
  String get prologueLockedTrait => '元気いっぱい。\n面倒見がいい。';

  @override
  String get prologueLockedSoon => 'イラスト準備中';

  @override
  String get prologueLiveTogether => '一緒に暮らす';

  @override
  String prologueOtherWaits(String name) {
    return '$nameは恥ずかしがってドアのそばに残りました。記録した日が3日になると来てくれます。広告2回ですぐ呼ぶこともできます。';
  }

  @override
  String homeStarterWaiting(String name) {
    return '$nameがドアのそばで待っています';
  }

  @override
  String homeStarterDays(int target) {
    return '記録した日が$target日で来てくれます';
  }

  @override
  String homeStarterCallNow(int target, int progress) {
    return '広告$target回ですぐ呼ぶ · $progress/$target';
  }

  @override
  String starterArrivalKicker(int days) {
    return '記録した日 $days日';
  }

  @override
  String starterArrivalTitle(String name) {
    return '$nameが来てくれました！';
  }

  @override
  String get starterArrivalLine => '「毎日つけてるの、見てたよ。ぼくも手伝いたい！」';

  @override
  String starterArrivalKeep(String name) {
    return '今は$nameといっしょに';
  }

  @override
  String starterArrivalSwitch(String name) {
    return '$nameと暮らす';
  }

  @override
  String collectionStarterUnlock(
    int days,
    int daysTarget,
    int ads,
    int adsTarget,
  ) {
    return '記録した日 $days/$daysTarget日、または広告 $ads/$adsTarget回。先に届いたほうで来てくれます。';
  }

  @override
  String prologueGreeting(String name) {
    return '$nameといいます。ドアを開けてくれてありがとう。';
  }

  @override
  String get onboardingStart => 'はじめる';

  @override
  String get onboardingTagline => 'お金のこと、気楽に。';

  @override
  String get onboardingPromise => '今日いくら使えるか、お知らせします。';

  @override
  String get onboardingNoAccount => 'アカウント不要。データはあなたのスマホに残ります。';

  @override
  String get onboardingHowPaid => 'お金はどう入ってきますか？';

  @override
  String get onboardingHowPaidHint => '予算の日付がこれで決まります。';

  @override
  String get onboardingCycleHelperSemiMonthly => '月に2回：15日と月末。';

  @override
  String get onboardingCycleHelperMonthly => '月に1回。';

  @override
  String get onboardingCycleHelperWeekly => '毎週。';

  @override
  String get onboardingCycleHelperIrregular => '収入の日が決まっていない。';

  @override
  String get onboardingPlanWithoutFixedDate => '日付を決めずに計画する';

  @override
  String get onboardingWhichDayPaid => 'お金が入るのは何日ですか？';

  @override
  String get onboardingSecondPayEndOfMonth => '2回目 · 月末';

  @override
  String get onboardingHowManyDays => '何日分の計画にしますか？';

  @override
  String get onboardingCyclePreview => 'サイクルはこうなります';

  @override
  String onboardingRepeatsEvery(int days) {
    return '終わったら、次の$days日間が自動で始まります。';
  }

  @override
  String get onboardingShortMonthsNote => '日数の少ない月は日付が自動で調整されます。';

  @override
  String get onboardingBudgetQuestion => 'このサイクルで\nいくら使いますか？';

  @override
  String get onboardingBudgetLater => 'あとでホームから決められます。';

  @override
  String get onboardingNotNow => 'あとで';

  @override
  String get onboardingCashQuestion => '今日、手元に現金は\nいくらありますか？';

  @override
  String get onboardingCashOptional => 'あとで数えるなら空欄のままで大丈夫です。';

  @override
  String get onboardingCashIsBaseline => '収入ではなく、最初の現金チェックになります。';

  @override
  String onboardingSettledIn(String name) {
    return '雨がやんだ。$nameはあなたのとなりに落ち着いた。';
  }

  @override
  String get onboardingFirstQuests => '最初のクエスト';

  @override
  String get onboardingWaitingInActivity => '履歴で待っています';

  @override
  String get onboardingGoHome => 'ホームへ';

  @override
  String get onboardingPlanReady => '計画ができました';

  @override
  String get onboardingCanSpendToday => '今日使えるお金';

  @override
  String onboardingStepOf(int step, int total) {
    return '$step / $total';
  }

  @override
  String progressPercent(int percent) {
    return '進み具合 $percentパーセント';
  }

  @override
  String stepOf(int step, int total) {
    return 'ステップ$step / $total';
  }

  @override
  String xpOfTarget(int current, int target) {
    return '$current / $target XP';
  }

  @override
  String get xpCycleInGreenBiweekly => '2週間を黒字で終えました';

  @override
  String get onboardingCycleHelperBiweekly => '前回の給料日から2週間ごと。';

  @override
  String get cycleLastPayday => '前回の給料日';

  @override
  String get onboardingWhenLastPaid => '前回の給料日はいつでしたか？';

  @override
  String get onboardingBiweeklyNeedsDate => '前回の給料日を選んでください。';

  @override
  String get pickDate => '日付を選ぶ';

  @override
  String movementSubtitle(String first, String second) {
    return '$first · $second';
  }

  @override
  String get settingsSectionAbout => 'このアプリについて';

  @override
  String get settingsReleaseNotes => '新機能';

  @override
  String get settingsVersion => 'バージョン';

  @override
  String get settingsVersionUnknown => '—';

  @override
  String get releaseNotesTitle => '新機能';

  @override
  String get releaseNotesCurrent => '現在';

  @override
  String releaseNotesRetention(int count) {
    return '直近$countバージョン分を残しています。';
  }

  @override
  String get updateAvailableTitle => '新しいバージョンがあります';

  @override
  String get updateAvailableBody => 'アップデートして最新のSobritaを使いましょう。';

  @override
  String updateCurrentVersion(String version) {
    return '今のバージョン：v$version';
  }

  @override
  String get updateAction => 'アップデート';

  @override
  String get updateLater => 'あとで';

  @override
  String get updateBannerMessage => '新しいバージョンがあります';

  @override
  String get updateBannerDismiss => 'お知らせを閉じる';

  @override
  String get updateStoreFailed => 'Google Playを開けませんでした。';

  @override
  String get settingsCheckUpdate => 'アップデートを確認';

  @override
  String get settingsCheckUpdateBusy => '確認中…';

  @override
  String get settingsCheckUpdateUpToDate => '最新のバージョンです。';

  @override
  String get settingsRateApp => 'Sobritaを評価する';

  @override
  String get settingsOurApps => 'おすすめアプリ';

  @override
  String get ourAppsIntro => 'Sobritaチームが作ったアプリです。';

  @override
  String get ourAppsOpen => 'Google Playで見る';

  @override
  String get ourAppsMultiCalKind => '電卓';

  @override
  String get ourAppsMultiCalBlurb => '電卓、チップ、年齢、単位換算をひとつに。レシートを撮るだけで割り勘できます。';

  @override
  String get ourAppsLoopetKind => 'ルーティン管理';

  @override
  String get ourAppsLoopetBlurb => '24時間をひとつの円に。今やるルーティンと次のルーティンがひと目でわかります。';

  @override
  String get releaseAnnouncementViewAll => 'すべて見る';

  @override
  String get releaseAnnouncementDone => 'OK';

  @override
  String get releaseAnnouncementDontShowAgain => '今後表示しない';

  @override
  String get settingsReleaseNotesUnread => '未読の新機能';

  @override
  String get fixedSectionTitle => '固定費';

  @override
  String fixedSectionMonth(String month) {
    return '$month · 毎日の予算とは別';
  }

  @override
  String fixedPaidOfTotal(String paid, String total) {
    return '$total中$paid支払い済み';
  }

  @override
  String get fixedAdd => '固定費を追加';

  @override
  String get fixedEmptyBody => '家賃、スマホ代、電気代。一度登録すれば、支払い日にお知らせします。毎日の予算は変わりません。';

  @override
  String get fixedFrequencyWeekly => '毎週';

  @override
  String get fixedFrequencySemiMonthly => '月2回';

  @override
  String get fixedFrequencyMonthly => '毎月';

  @override
  String get fixedFrequencyBimonthly => '2か月ごと';

  @override
  String get fixedStatusPaid => '支払い済み';

  @override
  String get fixedStatusTomorrow => '明日';

  @override
  String get fixedStatusOverdue => '期限切れ';

  @override
  String fixedApprox(String amount) {
    return '約$amount';
  }

  @override
  String get fixedFormNewTitle => '新しい固定費';

  @override
  String get fixedFormEditTitle => '固定費を編集';

  @override
  String get fixedName => '名前';

  @override
  String get fixedNameHint => '家賃、スマホ代、電気代…';

  @override
  String get fixedNameRequired => '名前を入れてください';

  @override
  String get fixedHowOften => 'どのくらいの頻度？';

  @override
  String get fixedNextDue => '次の支払い';

  @override
  String fixedThenDates(String dates) {
    return 'その後：$dates…';
  }

  @override
  String get fixedVariable => '毎回金額が変わる';

  @override
  String get fixedVariableHint => '前回払った額を目安にします。';

  @override
  String get fixedFormNote => '毎日の予算は変わりません。予算は固定費を払ったあとに残るお金です。';

  @override
  String get fixedSave => '固定費を保存';

  @override
  String get fixedDelete => '固定費を削除';

  @override
  String fixedDeleteTitle(String name) {
    return '$nameを削除しますか？';
  }

  @override
  String get fixedDeleteBody => '記録済みの支払いは履歴に残ります。';

  @override
  String get fixedDueToday => '今日が支払い日';

  @override
  String get fixedDueTomorrow => '明日が支払い日';

  @override
  String fixedDueOn(String date) {
    return '支払い日：$date';
  }

  @override
  String fixedWasDue(String date) {
    return '支払い日は$dateでした';
  }

  @override
  String get fixedHowMuch => 'いくら払いましたか？';

  @override
  String fixedLastTime(String amount) {
    return '前回：$amount';
  }

  @override
  String fixedCashChange(String from, String to) {
    return '手元の現金（推定）：$fromから$toに';
  }

  @override
  String fixedPaidWith(String method) {
    return '$methodで支払い';
  }

  @override
  String get fixedChange => '変更';

  @override
  String get fixedMarkPaid => '払いました';

  @override
  String get fixedNotYet => 'まだ';

  @override
  String get fixedBillOnly => '請求書が届いただけ';

  @override
  String fixedBillSaved(String amount) {
    return '了解です。$amountの予定にしておきます。';
  }

  @override
  String fixedPaymentSaved(String name) {
    return '$nameを記録しました。';
  }

  @override
  String get fixedHomeLabel => '固定費';

  @override
  String fixedHomeMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '確認が必要な固定費が$count件',
    );
    return '$_temp0';
  }

  @override
  String get fixedHomeSee => '見る';

  @override
  String get fixedIntroTitle => '予算は、固定費を除いた使えるお金です';

  @override
  String fixedIntroBody(String budget, String name) {
    return '固定費を足しても毎日の予算は減りません。$budgetに「$name」が含まれていたなら、予算を下げましょう。';
  }

  @override
  String get fixedIntroKeep => 'このままでいい';

  @override
  String get fixedIntroAdjust => '予算を調整';

  @override
  String get fixedBadge => '固定';

  @override
  String get fixedNothingThisMonth => '今月の支払いはありません。';

  @override
  String get fixedReminderLabel => 'リマインダー';

  @override
  String get fixedReminderNone => '通知しない';

  @override
  String get fixedReminderSameDay => '当日';

  @override
  String get fixedReminderDayBefore => '1日前';

  @override
  String get fixedReminderThreeDaysBefore => '3日前';

  @override
  String get fixedReminderHint => '朝9:00にお知らせします。';

  @override
  String get fixedReminderBlocked => 'Sobritaの通知がオフなので、お知らせできません。';

  @override
  String fixedReminderTitleToday(String name) {
    return '今日は$nameの支払い日です';
  }

  @override
  String fixedReminderTitleTomorrow(String name) {
    return '明日は$nameの支払い日です';
  }

  @override
  String fixedReminderTitleInDays(String name, int days) {
    return '$nameの支払いまであと$days日';
  }

  @override
  String fixedReminderBody(String amount, String method) {
    return '$amount · $method。払ったらSobritaで記録しましょう。';
  }

  @override
  String get backupImportTitle => 'バックアップを読み込む';

  @override
  String get backupImportHint => 'SobritaからコピーしたJSONバックアップを貼り付けてください。';

  @override
  String get backupPaste => 'バックアップを貼り付け';

  @override
  String get backupPreview => '内容を確認';

  @override
  String get backupReplaceWarning =>
      'このバックアップで現在の記録と設定を置き換えます。続行する前に現在のデータを保存します。';

  @override
  String backupSummary(int expenses, int incomes, int fixed) {
    return '支出$expenses件 · 収入$incomes件 · 固定費$fixed件';
  }

  @override
  String get backupRestore => 'このバックアップを復元';

  @override
  String get backupImportSuccess => 'バックアップを復元しました。';

  @override
  String get backupInvalid => '有効なSobritaのバックアップではありません。全文をコピーしたか確認してください。';

  @override
  String get backupNewer => 'このバックアップには新しいバージョンのSobritaが必要です。先にアプリを更新してください。';

  @override
  String get backupPurchaseNote => '購入した商品は、同じストアアカウントで「購入を復元」から復元できます。';

  @override
  String get shopRetry => '価格を再読み込み';

  @override
  String get shopLoading => '価格を読み込み中…';

  @override
  String get shopRefreshed => '価格を更新しました。';

  @override
  String get shopRetryFailed => '価格を読み込めませんでした。接続を確認して再試行してください。';

  @override
  String get backupPrevious => '読み込み前のデータを確認';

  @override
  String get settingsShareApp => '友だちにSobritaを紹介';

  @override
  String get shareAction => '共有';

  @override
  String get settlementShareTitle => '友だちに自慢する';

  @override
  String get settlementShareHint => 'リンクでSobritaを紹介';

  @override
  String get shareMessageSettlement =>
      '今回のサイクルはお金が残ったよ。Sobritaで猫と一緒に家計簿をつけてる。無料だよ:';

  @override
  String get shareMessageSettings => '猫と一緒に家計簿をつけられるアプリだよ。無料:';

  @override
  String firstExpenseStepOf(int step, int total) {
    return 'はじめての支出 · $step/$total';
  }

  @override
  String get firstExpenseDoneStep => 'はじめての支出';

  @override
  String get firstExpenseAmountQuestion => 'いくら使いましたか？';

  @override
  String get firstExpenseAmountHint => '今日払ったものをひとつ思い出してください。';

  @override
  String get firstExpenseAmountLater => 'あとで変更できます。';

  @override
  String get firstExpenseNotYet => 'まだ使っていません';

  @override
  String get firstExpenseWhatQuestion => '何に使いましたか？';

  @override
  String get firstExpensePaymentQuestion => 'どうやって払いましたか？';

  @override
  String get firstExpenseSave => '支出を保存';

  @override
  String get firstExpenseDoneTitle => 'できました！';

  @override
  String get firstExpenseDoneBody => '記録しました。';

  @override
  String get firstExpenseRecordTitle => 'はじめての記録';

  @override
  String firstExpenseStarterNote(String name) {
    return '今日の分はもう数えています。記録する日ごとに$nameが近づきます。';
  }

  @override
  String get homeFirstExpenseTitle => '支出ひとつで始めましょう。';

  @override
  String get homeFirstExpenseBody => '今日払ったものを記録してみましょう。';

  @override
  String get homeFirstExpenseAction => '支出を記録する';

  @override
  String get homeFirstExpenseLater => 'あとで';

  @override
  String get costumeChange => '衣装を変える';

  @override
  String costumeCurrent(String name) {
    return '現在の衣装：$name';
  }

  @override
  String costumeSheetTitle(String character) {
    return '$characterの衣装';
  }

  @override
  String get costumeDefault => 'いつもの姿';

  @override
  String get costumePermanent => 'ずっと使える';

  @override
  String get costumeApply => 'この衣装を着せる';

  @override
  String get costumeCanReturn => 'いつでも元の姿に戻せます。';

  @override
  String get costumeNoExpiry => '受け取った衣装はイベント後も残ります。';

  @override
  String costumeOwnedCount(int count) {
    return '$count着所持';
  }

  @override
  String costumeDescription(String character, String costume) {
    return '$costumeの衣装の$character';
  }

  @override
  String get releaseTourChristmasOffer =>
      '2026年11月30日から12月31日まで、クリスマス衣装13着を広告の視聴なしでまとめて無料で受け取れます。';

  @override
  String get releaseTourChristmasHomeTitle => 'ミルをクリスマスの装いに';

  @override
  String releaseTourChristmasChoose(String action) {
    return 'コレクションで仲間にしたキャラクターを選び、「$action」をタップします。';
  }

  @override
  String releaseTourChristmasWear(String action) {
    return '好きな衣装を選んで「$action」をタップします。';
  }

  @override
  String get releaseTourChristmasHome => 'ホームでも、仲間が新しい衣装で動く姿を楽しめます。';

  @override
  String get christmasGiftTitle => 'クリスマスの衣装プレゼント';

  @override
  String get christmasGiftClaim => 'クリスマス衣装を無料で受け取る';

  @override
  String get costumeSanta => 'サンタ';

  @override
  String get costumeHollyBeret => 'ヒイラギのリースとベレー帽';

  @override
  String get costumeNutcracker => 'くるみ割り人形';

  @override
  String get costumeChristmasPresent => 'クリスマスプレゼント';

  @override
  String get costumeReindeer => '赤鼻のトナカイ';

  @override
  String get costumeChristmasTree => 'クリスマスツリー';

  @override
  String get costumeGiftElf => 'プレゼントの妖精';

  @override
  String get costumeChristmasPost => 'クリスマスの郵便屋さん';

  @override
  String get costumeSnowFairy => '雪の結晶の妖精';

  @override
  String get costumeCaroler => '聖歌隊';

  @override
  String get costumeCocoaSweater => 'ココア色のセーター';

  @override
  String get costumeSnowman => '小さな雪だるま';

  @override
  String get costumeStarlight => 'クリスマスの星明かり';

  @override
  String get seasonalGiftTitle => '季節のプレゼント';

  @override
  String get seasonalGiftBody => '仲間にしているキャラクターの衣装を先にご紹介。';

  @override
  String get seasonalGiftView => 'プレゼントを見る';

  @override
  String get seasonalGiftClaim => '仲間のハロウィン衣装を受け取る';

  @override
  String seasonalGiftDeadline(String date) {
    return '$dateまで無料で受け取れます';
  }

  @override
  String get seasonalGiftKeeps => '受け取った衣装はずっと使えます。';

  @override
  String get seasonalGiftLockedCharacters => 'これから仲間にするキャラクターの衣装も保管されます。';

  @override
  String get seasonalGiftReceived => '衣装を受け取りました！';

  @override
  String get seasonalGiftWardrobe => '模様替えで着せてみる';

  @override
  String get seasonalGiftClosed => 'プレゼントの受取期間は終了しました。';

  @override
  String get seasonalGiftPreview => '仲間に届いた衣装';

  @override
  String get seasonalGiftReady => '今すぐ着せられます';

  @override
  String seasonalGiftStorageTitle(int count) {
    return '全$count着の衣装をずっと保管';
  }

  @override
  String get seasonalGiftLastDayTitle => '今日がプレゼントの最終日です';

  @override
  String seasonalGiftLastDayBody(int count) {
    return '今日中に衣装$count着を無料で受け取れます。受け取った衣装はずっと使えます。';
  }

  @override
  String get costumeDracula => 'ドラキュラ';

  @override
  String get costumeFrankenstein => 'フランケンシュタイン';

  @override
  String get costumeWerewolf => 'オオカミ男';

  @override
  String get costumePumpkin => 'カボチャの妖精';

  @override
  String get costumeMummy => 'ミイラ';

  @override
  String get costumeCatrina => 'カトリーナ';

  @override
  String get costumeGhostPirate => '幽霊の海賊';

  @override
  String get costumeSwampMonster => '沼のモンスター';

  @override
  String get costumeMoonWitch => '月の魔女';

  @override
  String get costumeCalaveraMusician => 'カラベラの音楽家';

  @override
  String get costumeScarecrow => 'かかし';

  @override
  String get costumeLittleGhost => '小さな幽霊';

  @override
  String get goalTitle => '目標';

  @override
  String get goalEmptyPrompt => '何のために貯めたいですか？';

  @override
  String get goalCreate => '目標を作る';

  @override
  String get goalEdit => '目標を編集';

  @override
  String get goalNameLabel => '目標の名前';

  @override
  String get goalNameHint => '例：新しいスニーカー';

  @override
  String get goalNameRequired => '目標の名前を60文字以内で入力してください。';

  @override
  String get goalTargetAmount => '目標金額';

  @override
  String get goalTargetAmountInvalid => '0より大きい金額を入力してください。';

  @override
  String get goalStartingAmount => 'すでに貯めた金額';

  @override
  String get goalStartingHint => '生活費とは別に取ってあるお金だけを入力してください。';

  @override
  String get goalStartingAmountInvalid => '0以上の金額を入力してください。';

  @override
  String get goalOptionalPlan => '貯蓄プラン（任意）';

  @override
  String get goalTargetDate => '目標日';

  @override
  String get goalDateUnset => '後で設定';

  @override
  String get goalDateClear => '日付を消す';

  @override
  String get goalProductLink => '商品リンク';

  @override
  String get goalProductLinkHint => '商品リンクを貼り付けてください';

  @override
  String get goalPasteLink => 'リンクを貼り付け';

  @override
  String get goalOpenProduct => '商品ページを見る';

  @override
  String get goalImportFromLink => 'リンクから情報を取得';

  @override
  String get goalManualEntry => '手入力する';

  @override
  String get goalPhotoRemove => '写真を削除';

  @override
  String get goalPriceReview =>
      '取得した写真と金額を確認してください。送料などを含めて金額を変更できます。価格は自動更新されません。';

  @override
  String goalCurrencyMismatch(String currency) {
    return '商品の価格は$currencyです。アプリの通貨で目標金額を入力してください。';
  }

  @override
  String get goalSaved => '目標を保存しました';

  @override
  String get goalSave => '目標を保存';

  @override
  String get goalDelete => '目標を削除';

  @override
  String get goalDeleteTitle => 'この目標を削除しますか？';

  @override
  String get goalDeleteBody => '目標だけを削除します。収入・支出の記録は残ります。';

  @override
  String goalRemaining(String amount) {
    return 'あと$amountで達成';
  }

  @override
  String get goalReached => '目標を達成しました！';

  @override
  String get goalRecordSavings => '貯蓄を記録';

  @override
  String get goalProgressExplanation =>
      '開始金額、目標作成後に記録した貯金、サイクル終了時に確認した金額を合計します。実際の送金は行われません。';

  @override
  String get goalBrowserTitle => '商品を確認';

  @override
  String get goalBrowserInstructions =>
      '商品を開いて、下のボタンを押してください。ショップから認証を求められた場合は、ご自身で完了してください。';

  @override
  String get goalBrowserRead => '商品情報を読み取る';

  @override
  String get goalBrowserManual => '手入力で続ける';

  @override
  String get goalBrowserLoading => 'ショップを開いています…';

  @override
  String get goalBrowserLoadFailed => 'ページを開けませんでした。もう一度試すか、情報を手入力してください。';

  @override
  String get goalBrowserRetry => 'もう一度試す';

  @override
  String get goalBrowserVerification =>
      'ショップから認証を求められています。ご自身で完了し、商品が表示されたらもう一度情報を読み取ってください。';

  @override
  String get goalBrowserNoProduct =>
      '商品情報をはっきり確認できませんでした。商品ページでもう一度試すか、手入力してください。';

  @override
  String get goalBrowserUnsupported => 'この端末ではアプリ内でショップを開けません。商品情報を手入力できます。';

  @override
  String get goalInvalidLink => 'https://で始まる正しい商品リンクを貼り付けてください。';

  @override
  String get goalChooseType => 'どんな目標を作りますか？';

  @override
  String get goalAmountType => '金額の目標';

  @override
  String get goalAmountTypeDescription => '緊急時の備えや旅行資金など、好きな金額を目指して貯めます。';

  @override
  String get goalProductType => '買いたいもの';

  @override
  String get goalProductTypeDescription => '商品リンクから写真と価格を取り込めます。';

  @override
  String get goalChangeType => '目標の種類を変更';

  @override
  String get goalAmountNameHint => '例：緊急時の備え、旅行資金';

  @override
  String get goalAmountIntro => '写真やリンクは不要です。名前と目標金額だけを入力してください。';

  @override
  String get goalCyclePopupTitle => '今回のサイクルの締め';

  @override
  String goalCycleLeftover(String amount) {
    return '$amount残りました！';
  }

  @override
  String goalCycleApplyTo(String name) {
    return '「$name」のために貯めますか？';
  }

  @override
  String get goalCurrentAmount => '現在貯めた金額';

  @override
  String get goalAfterAmount => '追加後の金額';

  @override
  String goalAllocateAll(String amount) {
    return '$amountを全額貯める';
  }

  @override
  String goalAllocateAmount(String amount) {
    return '$amountを目標に追加';
  }

  @override
  String get goalChangeAmount => '金額を変更';

  @override
  String get goalLater => 'あとで';

  @override
  String get goalAllocationNotice => '目標の記録に反映されます。実際の送金は行われません。';

  @override
  String get goalNoGoalInvitation => 'このお金で最初の目標を始めませんか？';

  @override
  String get goalNoGoalExamples => '緊急用資金・旅行・欲しいもの';

  @override
  String get goalCreateAndAllocate => '目標を作って貯める';

  @override
  String get goalCreateThenConfirm => '目標を作成した後、貯める金額を確認して反映します。';

  @override
  String get goalAllocationAmount => '今回貯める金額';

  @override
  String goalAllocationMaximum(String amount) {
    return '$amountまで記録できます';
  }

  @override
  String goalAllocationInvalid(String amount) {
    return '0より大きく、$amount以下の金額を入力してください。';
  }

  @override
  String goalAllocationSaved(String amount) {
    return '目標に$amountを追加しました';
  }

  @override
  String get goalAllocateFromCycle => '目標のために貯める';

  @override
  String goalCycleAllocated(String amount) {
    return '目標に記録した金額：$amount';
  }

  @override
  String get goalCompleted => '達成済み';

  @override
  String get goalCompletionTitle => '目標達成';

  @override
  String goalCompletionHeadline(String name) {
    return '「$name」の目標を達成しました！';
  }

  @override
  String get goalCompletionBody => 'こつこつ積み重ねて達成できました。';

  @override
  String get goalNewGoal => '新しい目標を作る';

  @override
  String get goalCompletionKept => '達成した目標は履歴に残ります。';

  @override
  String get goalCompletedHistory => '達成した目標';

  @override
  String goalCompletedOn(String date) {
    return '$dateに達成';
  }

  @override
  String get goalNoCompletedHistory => 'まだ達成した目標はありません。';

  @override
  String get goalCycleUnavailable => 'このサイクルには貯められる残額がありません。';

  @override
  String get goalNextGoalInvitation => '残ったお金で次の目標を始めませんか？';

  @override
  String goalCardDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'あと$days日',
      zero: '今日',
    );
    return '$_temp0';
  }

  @override
  String goalCardUntil(String date, String amount) {
    return '$dateまであと$amount';
  }

  @override
  String goalCardDatePassed(String date, String amount) {
    return '$dateを過ぎました · あと$amount';
  }

  @override
  String goalCardPerCycle(String date, String amount) {
    return '$dateまで周期ごとに$amount';
  }

  @override
  String get goalPurchaseAction => '目標で買いました';

  @override
  String get goalPurchaseTitle => '目標のお金で買った';

  @override
  String get goalPurchaseAmount => '支払った金額';

  @override
  String goalPurchaseAmountHelper(String amount) {
    return '$amountまで（貯めた金額）';
  }

  @override
  String get goalPurchaseRefreshPrice => 'リンクから今日の価格を読む';

  @override
  String goalPurchasePriceRead(String amount) {
    return '今日の価格：$amount';
  }

  @override
  String get goalPurchasePriceMissing => '価格が見つかりません。入力してください。';

  @override
  String get goalPurchaseSaved => '目標に貯めたお金';

  @override
  String get goalPurchaseLeft => '残るお金';

  @override
  String get goalPurchaseOutsideBudget => '貯めたお金で買ったので、今日の残りと今回の周期の予算は変わりません。';

  @override
  String goalPurchaseTooMuch(String amount) {
    return '貯めたのは$amountです。超えた分は通常の支出として記録してください。';
  }

  @override
  String get goalPurchaseConfirm => '記録して目標を終える';

  @override
  String get goalPurchaseConfirmNext => '記録して残りで次の目標へ';

  @override
  String goalPurchaseRecorded(String name) {
    return '購入を記録しました：$name';
  }

  @override
  String get goalPurchaseBadge => '目標';

  @override
  String get csvTypeGoalPurchase => '目標での購入';

  @override
  String goalCompletedPurchased(String amount) {
    return '$amountで購入';
  }

  @override
  String get goalCycleDetails => '締めの結果を詳しく見る';

  @override
  String get goalItemsType => '複数の買いたいもの';

  @override
  String get goalItemsDescription => 'ひとつの目標で複数の買い物に備えます。';

  @override
  String get goalItemsTitle => '買うもの';

  @override
  String get goalItemAdd => '追加';

  @override
  String get goalItemName => '名前';

  @override
  String get goalItemPrice => '予定金額';

  @override
  String get goalItemsOrder => '順番を変更';

  @override
  String get goalItemsOrderHint => '上のものから順番に貯めます。';

  @override
  String get goalItemReady => '購入可能';

  @override
  String get goalItemWaiting => '待機中';

  @override
  String get goalItemPurchased => '購入済み';

  @override
  String get goalItemView => '商品を見る';

  @override
  String get goalItemRecord => '購入を記録';

  @override
  String get goalItemsRemainingFunds => '残りの目標資金';

  @override
  String get goalItemsSpent => '購入した金額';

  @override
  String get goalItemsProgressHint => '進捗には購入済みの金額も含まれます。';

  @override
  String get goalItemsLedgerHint =>
      '目標の支出として記録します。今日の生活費と今期の予算は変わりません。再入力は不要です。';

  @override
  String get goalItemsViewLedger => '取引を見る';

  @override
  String get goalItemsManual => '金額を直接入力';

  @override
  String get goalItemRemoveTitle => 'この項目を削除しますか？';

  @override
  String get goalItemRemoveBody => '目標額が変わります。貯めたお金は目標に残ります。';

  @override
  String goalItemsCount(int count) {
    return '$count個';
  }

  @override
  String goalItemsPurchasedCount(int count) {
    return '$count個購入済み';
  }

  @override
  String goalItemShort(String amount) {
    return 'あと$amount';
  }

  @override
  String goalItemsTotal(String amount) {
    return '目標合計: $amount';
  }

  @override
  String get goalItemsAddRequired => 'ひとつ以上追加してください。';

  @override
  String goalItemsPurchaseSaved(String name) {
    return '購入を記録しました: $name';
  }

  @override
  String goalItemsOriginalPrice(String amount) {
    return '予定金額: $amount';
  }

  @override
  String get goalItemsPurchaseConfirm => '購入を記録する';

  @override
  String get goalItemsLimit => '目標ごとに100個までです。';

  @override
  String get goalItemMoveUp => '上へ';

  @override
  String get goalItemMoveDown => '下へ';

  @override
  String get releaseNote1020Goals =>
      'ひとつの目標に複数のアイテムを追加して、順番や購入履歴、残りの金額を確認できるようになりました。';

  @override
  String get releaseNote1020Companion =>
      'ウーパールーパーと雲のラグが登場。それぞれ広告を2回見ると、ずっと使えます。';

  @override
  String get releaseNote1022Cycle =>
      'ホームでは、今月・この半月・今週の残りを最初に表示します。今日使えるお金は別に表示します。';

  @override
  String get releaseNote1022Saved =>
      '支出や収入を保存すると、お金がどう変わったかを表示します。収入は予算に追加するか貯金するかを選べます。';

  @override
  String get releaseTourExpenseTitle => '支出を記録すると\n残りの金額がわかります';

  @override
  String get releaseTourCoffee => 'コーヒー代';

  @override
  String get releaseTourExpenseHint => '保存するとすぐに残高を確認できます。';

  @override
  String get releaseTourSavingsTitle => 'どのお金から貯めるか\n選べます';

  @override
  String releaseTourSavingsExample(String amount) {
    return '例 · $amountを貯めるとき';
  }

  @override
  String get releaseTourUnchanged => '生活費はそのまま';

  @override
  String get releaseTourMoneyDone => 'わかりました';

  @override
  String get releaseTourGoalsTitle => 'ほしいものを\nひとつの目標に';

  @override
  String get releaseTourGoalsOrder => 'アイテムを追加して順番を決めよう';

  @override
  String get releaseTourGoalsTrack => '購入履歴と残りの金額を確認しよう';

  @override
  String get releaseTourGoalsHint => 'マイ目標からアイテムを追加してみよう';

  @override
  String get releaseTourCompanionTitle => '新しい仲間と\nお部屋を飾ろう';

  @override
  String get releaseTourAxolotl => 'ウーパールーパー · 新しいキャラクター';

  @override
  String get releaseTourCloudRug => '雲のラグ · 新しいインテリア';

  @override
  String get releaseTourUnlockHint => 'それぞれ広告を2回見ると、ずっと使えます';

  @override
  String get releaseTourHeadphones => 'ヘッドホン';

  @override
  String get releaseTourBook => '本';

  @override
  String get releaseTourBag => 'リュック';

  @override
  String get releaseTourNext => '次へ';

  @override
  String get releaseTourView => '画像で見る';

  @override
  String releaseTourPage(int page, int total) {
    return '$totalページ中$pageページ';
  }

  @override
  String get dailyReminderTitle => '今日はどんな一日だった？';

  @override
  String get dailyReminderBody => '使ったお金を一緒に記録しようか？';

  @override
  String get dailyReminderEncouragement => 'ひとつ記録するだけで十分だよ';

  @override
  String get dailyReminderRecord => '今日の記録をつける';

  @override
  String get dailyReminderLater => 'あとで';

  @override
  String get settingsDailyReminder => '夜の記録リマインダー';

  @override
  String get settingsDailyReminderHint => '端末の時刻で毎日20:30。すでに記録した日は通知しません。';

  @override
  String get dailyReminderDenied => '端末の設定でSobritaの通知を許可してください。';

  @override
  String get homeLeftMonthly => '今月の残り';

  @override
  String get homeLeftSemiMonthly => 'この半月の残り';

  @override
  String get homeLeftBiweekly => 'この2週間の残り';

  @override
  String get homeLeftWeekly => '今週の残り';

  @override
  String homeLeftUntil(String date) {
    return '$dateまでの残り';
  }

  @override
  String get homeLeftShortMonthly => '今月';

  @override
  String get homeLeftShortSemiMonthly => 'この半月';

  @override
  String get homeLeftShortBiweekly => 'この2週間';

  @override
  String get homeLeftShortWeekly => '今週';

  @override
  String homeLeftShortUntil(String date) {
    return '$dateまで';
  }

  @override
  String homeBudgetSpent(String spent, String budget) {
    return '予算$budgetのうち$spent使用';
  }

  @override
  String homeCycleEnds(String date, String days) {
    return '$dateまで・$days';
  }

  @override
  String get homeTodayTile => '今日使えるお金';

  @override
  String homeTodayLimitSpent(String limit, String spent) {
    return '今日の上限$limit・$spent使用';
  }

  @override
  String homeTodayLimitOnly(String limit) {
    return '今日の上限$limit';
  }

  @override
  String homeTodayRefill(String amount) {
    return '明日は$amountに戻ります';
  }

  @override
  String get homeTodayLastDay => '今日がサイクル最終日です';

  @override
  String get homeSavedTile => '今回の貯金';

  @override
  String homeSavedGoal(String percent) {
    return '目標の$percent%';
  }

  @override
  String get homeSavedHint => '貯金に回した収入';

  @override
  String get homeSavedBothSources => '今のサイクルで貯めたお金';

  @override
  String homeProjectionPending(String date) {
    return '締めの見込みは$dateから表示します';
  }

  @override
  String get homeProjectionPendingWhy => 'もう少し記録がたまると正確になります。';

  @override
  String homeFixedPaid(String amount) {
    return '今回払った固定費 $amount';
  }

  @override
  String get homeNewCycleTitle => '新しいサイクルが始まりました';

  @override
  String homeNewCycleLeft(String amount) {
    return '前回は$amount残して締めました。';
  }

  @override
  String homeNewCycleOver(String amount) {
    return '前回は予算を$amount超えて締めました。';
  }

  @override
  String savedExpenseToast(String amount) {
    return '支出$amountを記録しました';
  }

  @override
  String savedLeftChange(String label, String from, String to) {
    return '$label $fromから$toに';
  }

  @override
  String savedFixedSame(String amount) {
    return '固定費なので残り($amount)は変わりません';
  }

  @override
  String savedIncomeBudgetToast(String amount) {
    return '予算に$amountを追加しました';
  }

  @override
  String savedIncomeSavingsToast(String amount) {
    return '$amountを貯金しました';
  }

  @override
  String budgetChange(String from, String to) {
    return '予算 $fromから$toに';
  }

  @override
  String savingsChange(String from, String to) {
    return '今回の貯金 $fromから$toに';
  }

  @override
  String goalPercentChange(String from, String to) {
    return '目標 $from%から$to%に';
  }

  @override
  String get registerAddToBudget => '予算に追加';

  @override
  String get registerAddToBudgetHint => '今回使えるお金が増えます';

  @override
  String get registerPutInSavings => '貯金する';

  @override
  String get registerPutInSavingsHint => '予算はそのまま、貯金にたまります';

  @override
  String get registerSaveIncome => '収入を記録';

  @override
  String goalStartingSuggest(String amount) {
    return '今回すでに貯金した$amountを入れる';
  }

  @override
  String get savingsAmount => '貯金額';

  @override
  String get savingsSource => 'どこから貯金しますか？';

  @override
  String get savingsNew => '新しく受け取ったお金';

  @override
  String get savingsNewHint => 'まだ記録していない収入です。';

  @override
  String get savingsBudget => '残りの生活費';

  @override
  String get savingsBudgetHint => 'すでに予算に含まれているお金です。';

  @override
  String get savingsBudgetTransfer => '生活費からの貯金';

  @override
  String get savingsAboveBudget => '残りの生活費を超える金額は貯金できません。';

  @override
  String get savingsOutsideCycle => '生活費から貯金するには、今のサイクル内の日付を選んでください。';

  @override
  String get savingsGoalChanged => '目標が変更されました。目標画面から開き直してください。';

  @override
  String savingsBeforeGoal(String date) {
    return '目標の作成日（$date）より前のため、目標には反映されません。';
  }

  @override
  String get savingsGeneral => '通常の貯金としてのみ記録';

  @override
  String get savingsChangeDate => '日付を変更';

  @override
  String savingsSubmit(String amount, String goal) {
    return '「$goal」に$amountを貯金';
  }

  @override
  String get savingsBudgetSame => '生活費は変わりません。';

  @override
  String savingsBudgetDeduct(String amount) {
    return '生活費が$amount減ります。';
  }

  @override
  String get savingsOtherCycle => '別のサイクルの記録のため、今のサイクルの貯金額は変わりません。';
}
