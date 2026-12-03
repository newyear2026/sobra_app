// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get exitAppTitle => 'هل تريد إغلاق التطبيق؟';

  @override
  String get exitAppBody => 'نراك قريبًا.';

  @override
  String get exitAppAction => 'خروج';

  @override
  String get startupTagline => 'قيود صغيرة،\nوتقدّم كل يوم.';

  @override
  String get startupLoading => 'جارٍ التحميل…';

  @override
  String get startupFailed => 'تعذّر فتح Sobrita.\nحاول مجددًا.';

  @override
  String get categoryFood => 'الطعام';

  @override
  String get categoryTransport => 'المواصلات';

  @override
  String get categoryShopping => 'التسوّق';

  @override
  String get categoryHome => 'المنزل';

  @override
  String get categoryServices => 'الفواتير';

  @override
  String get categoryHealth => 'الصحة';

  @override
  String get categoryEducation => 'التعليم';

  @override
  String get categoryEntertainment => 'الترفيه';

  @override
  String get categoryPets => 'الحيوانات الأليفة';

  @override
  String get categoryOther => 'أخرى';

  @override
  String get incomeKindSalary => 'راتبي المعتاد';

  @override
  String get incomeKindExtra => 'دخل إضافي';

  @override
  String get incomeKindCash => 'دخل نقدي';

  @override
  String get incomeKindRefund => 'مبلغ مسترد';

  @override
  String get incomeAllocationCycle => 'هذه الدورة';

  @override
  String get incomeAllocationSavings => 'المدخرات';

  @override
  String get payCycleSemiMonthly => 'مرتين في الشهر';

  @override
  String get payCycleBiweekly => 'كل أسبوعين';

  @override
  String get payCycleMonthly => 'شهريًا';

  @override
  String get payCycleWeekly => 'أسبوعيًا';

  @override
  String get payCycleIrregular => 'دون موعد ثابت';

  @override
  String get cashResolutionExpense => 'مصروف تذكّرته';

  @override
  String get cashResolutionIncome => 'دخل نقدي';

  @override
  String get cashResolutionTransfer => 'تحويل بين الحسابات';

  @override
  String get cashResolutionCorrection => 'تصحيح العدّ';

  @override
  String get cashResolutionPending => 'فرق يحتاج إلى مراجعة';

  @override
  String get paymentMethodCash => 'نقدًا';

  @override
  String get paymentMethodCard => 'بطاقة';

  @override
  String get movementPending => 'معلّق';

  @override
  String get movementCashCount => 'جرد النقد';

  @override
  String get xpCashCountTitle => 'جرد النقد';

  @override
  String get xpCashCountDetail => 'أول جرد يمنحك نقاط خبرة هذا الأسبوع';

  @override
  String get xpCycleInGreenSemiMonthly => 'أنهيت نصف الشهر بفائض';

  @override
  String get xpCycleInGreenMonthly => 'أنهيت الشهر بفائض';

  @override
  String get xpCycleInGreenWeekly => 'أنهيت الأسبوع بفائض';

  @override
  String get xpCycleInGreenGeneric => 'أنهيت الدورة بفائض';

  @override
  String get xpCycleInGreenDetail => 'نتيجة الميزانية عند الإقفال';

  @override
  String xpDaysUnderDailyLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'أيام ضمن الحد اليومي: $countString';
  }

  @override
  String get xpDaysUnderDailyLimitDetail => 'يُحسب مرة واحدة عند الإقفال';

  @override
  String get xpFirstSuccessfulCycleTitle => 'أول دورة بفائض';

  @override
  String get xpFirstSuccessfulCycleDetail => 'مكافأة لمرة واحدة';

  @override
  String xpLevelTitle1(String name) {
    return '$name الفضولي';
  }

  @override
  String xpLevelTitle2(String name) {
    return '$name المدّخر';
  }

  @override
  String xpLevelTitle3(String name) {
    return '$name المحاسب';
  }

  @override
  String xpLevelTitle4(String name) {
    return '$name الحارس';
  }

  @override
  String xpLevelTitle5(String name) {
    return '$name المتمكّن';
  }

  @override
  String xpLevelTitle6(String name) {
    return '$name الخبير';
  }

  @override
  String xpLevelTitle7(String name) {
    return '$name المخطّط';
  }

  @override
  String xpLevelTitle8(String name) {
    return '$name المزدهر';
  }

  @override
  String xpLevelTitle9(String name) {
    return '$name الحكيم';
  }

  @override
  String xpLevelTitle10(String name) {
    return '$name الأسطوري';
  }

  @override
  String xpNoticeCyclesClosedTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'الدورات المُقفلة: $countString';
  }

  @override
  String get xpNoticeCyclesClosedDetail => 'أُضيفت نقاط الخبرة تلقائيًا.';

  @override
  String get xpNoticeCashCountTitle => 'حُفظ جرد النقد';

  @override
  String get xpNoticeCashCountDetail => 'أول جرد يمنحك نقاط خبرة هذا الأسبوع.';

  @override
  String xpLevelUpTitle(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'المستوى $levelString!';
  }

  @override
  String get xpLevelUpContinue => 'متابعة';

  @override
  String xpLevelUpItemsUnlocked(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'عناصر جديدة متاحة: $countString';
  }

  @override
  String get dailyMissionTitle => 'مهمة اليوم';

  @override
  String get dailyMissionResetHint => 'تتجدّد عند منتصف الليل ولا تتراكم.';

  @override
  String dailyMissionProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'اكتمل $doneString من $totalString';
  }

  @override
  String get dailyMissionAllDone => 'اكتملت المهام';

  @override
  String get dailyMissionRecordTitle => 'سجّل حركة اليوم';

  @override
  String get dailyMissionRecordHint => 'مصروف واحد أو دخل واحد';

  @override
  String get dailyMissionSameDayTitle => 'سجّلها في يومها';

  @override
  String get dailyMissionSameDayHint => 'سجّل الحركة في اليوم الذي حدثت فيه';

  @override
  String get dailyMissionBudgetTitle => 'راجع ميزانيتك';

  @override
  String get dailyMissionBudgetHint => 'افتح تبويب الميزانية';

  @override
  String get dailyMissionNoteTitle => 'أضف ملاحظة';

  @override
  String get dailyMissionNoteHint => 'حركة واحدة مع ملاحظة';

  @override
  String get dailyMissionReceiptTitle => 'احتفظ بإيصال';

  @override
  String get dailyMissionReceiptHint => 'أرفق صورة الإيصال بالمصروف';

  @override
  String get dailyMissionThreeTodayTitle => 'سجّل ثلاث حركات اليوم';

  @override
  String dailyMissionThreeTodayHint(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'عدد الحركات بتاريخ اليوم: $countString';
  }

  @override
  String get dailyMissionDone => 'مكتملة';

  @override
  String get dailyMissionPending => 'لم تكتمل';

  @override
  String dailyMissionReadyAt(String time) {
    return 'اكتملت، $time';
  }

  @override
  String dailyMissionBoardSummary(
    int done,
    int total,
    int earned,
    int possible,
  ) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);
    final intl.NumberFormat earnedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String earnedString = earnedNumberFormat.format(earned);
    final intl.NumberFormat possibleNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String possibleString = possibleNumberFormat.format(possible);

    return 'اكتمل $doneString من $totalString، كسبت $earnedString من $possibleString نقطة خبرة اليوم';
  }

  @override
  String get dailyMissionXpDetail => 'مهمة مكتملة';

  @override
  String get xpRuleDailyMission => 'مرة في اليوم، وتتجدّد عند منتصف الليل';

  @override
  String xpNoticeMissionTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'المهام المكتملة: $countString';
  }

  @override
  String get xpNoticeMissionDetail => 'أُضيفت نقاط خبرة لمواظبتك اليوم.';

  @override
  String get storeFailureGeneric => 'تعذّر حفظ التغيير. حاول مجددًا.';

  @override
  String get storeFailureBudgetBelowCycleIncome =>
      'يجب أن يتجاوز المجموع الدخل المخصّص لهذه الدورة.';

  @override
  String get storeFailureFutureMovement => 'لا يمكن تسجيل حركة بتاريخ مستقبلي.';

  @override
  String get storeFailureRestoreFailed => 'تعذّرت استعادة النسخة الاحتياطية.';

  @override
  String get storeFailureOriginalNotKept => 'تعذّر الاحتفاظ بالملف الأصلي.';

  @override
  String get storeFailureBackupNotSaved => 'تعذّر حفظ النسخة الاحتياطية.';

  @override
  String get storeFailureSaveFailed => 'تعذّر حفظ بياناتك.';

  @override
  String get monthAbbr1 => 'يناير';

  @override
  String get monthAbbr2 => 'فبراير';

  @override
  String get monthAbbr3 => 'مارس';

  @override
  String get monthAbbr4 => 'أبريل';

  @override
  String get monthAbbr5 => 'مايو';

  @override
  String get monthAbbr6 => 'يونيو';

  @override
  String get monthAbbr7 => 'يوليو';

  @override
  String get monthAbbr8 => 'أغسطس';

  @override
  String get monthAbbr9 => 'سبتمبر';

  @override
  String get monthAbbr10 => 'أكتوبر';

  @override
  String get monthAbbr11 => 'نوفمبر';

  @override
  String get monthAbbr12 => 'ديسمبر';

  @override
  String dateShort(String day, String month) {
    return '$day $month';
  }

  @override
  String dateFull(String day, String month, String year) {
    return '$day $month $year';
  }

  @override
  String get back => 'رجوع';

  @override
  String get reduceMotion => 'تقليل الحركة';

  @override
  String get catMotionIdle => 'تستريح القطة بهدوء';

  @override
  String get catMotionWalk => 'تتمشّى القطة';

  @override
  String get catMotionCalculate => 'تحسب القطة المبلغ';

  @override
  String get catMotionSaving => 'تضع القطة النقود في الحصّالة';

  @override
  String get catMotionCelebrate => 'تحتفل القطة';

  @override
  String get catMotionConcern => 'تبدو القطة قلقة بشأن الميزانية';

  @override
  String get characterRoleIdle => 'يستريح الرفيق بهدوء';

  @override
  String get characterRoleActivity => 'يتحرّك الرفيق';

  @override
  String get characterRoleProcessing => 'يحسب الرفيق المبلغ';

  @override
  String get characterRolePositive => 'يشعر الرفيق بتحسّن';

  @override
  String get characterRoleSuccess => 'يحتفل الرفيق';

  @override
  String get characterRoleWarning => 'يبدو الرفيق قلقًا';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String get cancel => 'إلغاء';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabMovements => 'السجل';

  @override
  String get tabRegister => 'إضافة';

  @override
  String get tabBudget => 'الميزانية';

  @override
  String get tabSettings => 'حسابي';

  @override
  String get collectionTitle => 'المجموعة';

  @override
  String get collectionSettingsValue => 'عرض';

  @override
  String get collectionCharacters => 'الرفاق';

  @override
  String get collectionItems => 'العناصر';

  @override
  String collectionLevel(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'المستوى $levelString';
  }

  @override
  String collectionOwnedCount(int owned, int total) {
    final intl.NumberFormat ownedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String ownedString = ownedNumberFormat.format(owned);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$ownedString من $totalString';
  }

  @override
  String get collectionCharactersHint => 'اجمع رفاقك';

  @override
  String get collectionItemsHint => 'اجمع ما تود وضعه في غرفتك';

  @override
  String get collectionRooms => 'الغرف';

  @override
  String get collectionRoomsHint => 'اختر مكان إقامة رفيقك';

  @override
  String collectionCharacterPlaceholder(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'الشخصية $numberString';
  }

  @override
  String collectionItemPlaceholder(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'عنصر $numberString';
  }

  @override
  String get collectionEquipped => 'مُجهّز';

  @override
  String get collectionOwned => 'مملوك';

  @override
  String get collectionPlaceIt => 'وضعه في الغرفة';

  @override
  String get collectionBuy => 'شراء';

  @override
  String get collectionPricePending => 'جارٍ التحقق من السعر';

  @override
  String get collectionWatchAd => 'مشاهدة إعلان';

  @override
  String get collectionAdLoading => 'جارٍ التحميل';

  @override
  String collectionAdProgressLine(int progress, int target) {
    final intl.NumberFormat progressNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String progressString = progressNumberFormat.format(progress);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return '$progressString/$targetString';
  }

  @override
  String collectionAdUnlockDaily(int progress, int target) {
    final intl.NumberFormat progressNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String progressString = progressNumberFormat.format(progress);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return 'شاهد إعلانات بمكافأة، $progressString/$targetString، إعلان واحد يوميًا';
  }

  @override
  String get collectionAdUnavailable => 'لا تتوفر إعلانات الآن';

  @override
  String get collectionAdRetry => 'حاول مجددًا';

  @override
  String get collectionAdDailyCap => 'بلغت حد اليوم';

  @override
  String get collectionAdTomorrow => 'تابع غدًا';

  @override
  String collectionUnlockedNotice(String name) {
    return 'أصبح $name لك!';
  }

  @override
  String collectionRoomUnlockedNotice(String name) {
    return 'يمكنك الانتقال إلى $name الآن!';
  }

  @override
  String get collectionAdDismissedNotice => 'شاهد الإعلان كاملًا ليُحتسب.';

  @override
  String get collectionPackOnly => 'حزمة';

  @override
  String get collectionPackUnlock =>
      'ضمن حزمة أصدقاء ميتشي. يُباع مع الحزمة فقط.';

  @override
  String get collectionSeePack => 'عرض الحزمة';

  @override
  String get packFriendNames => 'ترانكي ولانا وباندي';

  @override
  String get packIncludes => 'تتضمن';

  @override
  String get packFriendsLine => 'ثلاثة أصدقاء لغرفتك';

  @override
  String get packNoAdsLine => 'دون إعلانات عادية';

  @override
  String get packOnceLine => 'دفعة واحدة وتبقى لك';

  @override
  String packBuy(String price) {
    return 'شراء، $price';
  }

  @override
  String get collectionAlsoInPack => 'متاح أيضًا ضمن حزمة أصدقاء ميتشي';

  @override
  String packAlreadyOwned(String names) {
    return 'تملك بالفعل $names. يبقى سعر الحزمة كما هو.';
  }

  @override
  String get collectionGiftOnly => 'هدية';

  @override
  String get collectionGiftUnlock => 'هدية خاصة لا تُباع.';

  @override
  String collectionAdProgress(int progress, int target) {
    final intl.NumberFormat progressNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String progressString = progressNumberFormat.format(progress);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return 'إعلان $progressString/$targetString';
  }

  @override
  String get collectionHowToGet => 'طريقة الحصول عليه';

  @override
  String get collectionAlreadyOwned => 'موجود بالفعل في مجموعتك.';

  @override
  String get collectionIncludedUnlock => 'متاح منذ البداية.';

  @override
  String collectionPurchaseUnlock(String price) {
    return 'شراء لمرة واحدة، $price';
  }

  @override
  String collectionAdUnlock(int progress, int target) {
    final intl.NumberFormat progressNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String progressString = progressNumberFormat.format(progress);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return 'شاهد إعلانات بمكافأة، $progressString/$targetString';
  }

  @override
  String collectionLevelUnlock(int level) {
    final intl.NumberFormat levelNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String levelString = levelNumberFormat.format(level);

    return 'يتاح عند المستوى $levelString.';
  }

  @override
  String get collectionStorePricePending => 'سعر المتجر';

  @override
  String get collectionPreviewActionNotice =>
      'ستتوفر المشتريات والإعلانات في مرحلة لاحقة.';

  @override
  String get roomTitle => 'غرفتي';

  @override
  String get roomOpen => 'فتح غرفتي';

  @override
  String get roomDecorate => 'تزيين';

  @override
  String get roomDecorateTitle => 'تزيين';

  @override
  String get roomDone => 'تم';

  @override
  String get roomThemeCasaClara => 'البيت المشرق';

  @override
  String get roomThemeCasaJardin => 'بيت الحديقة';

  @override
  String get roomThemeCasaDePlaya => 'بيت الشاطئ';

  @override
  String get roomThemeCasaTorre => 'شقة البرج';

  @override
  String get roomThemeCasaMontana => 'شاليه الجبل';

  @override
  String get roomThemeCasaInvernadero => 'الحديقة الزجاجية';

  @override
  String get roomChooseTheme => 'اختر طابع غرفتك.';

  @override
  String get roomCatReaction => 'أحسنت اليوم!';

  @override
  String get roomInstruction => 'اختر عنصرًا ثم اضغط على مكان وضعه.';

  @override
  String get roomCategoryRooms => 'الغرفة';

  @override
  String get roomCategoryFurniture => 'الأثاث';

  @override
  String get roomCategoryWallFloor => 'الجدران والأرضية';

  @override
  String get roomCategoryProps => 'الزينة';

  @override
  String get roomCategoryCharacters => 'الرفاق';

  @override
  String get roomCharacterInstruction => 'اختر من يرافقك.';

  @override
  String get roomMoreInCollection => 'المزيد في المجموعة';

  @override
  String get roomDefaultRug => 'سجادة خزامية';

  @override
  String get roomFloorLamp => 'مصباح أخضر';

  @override
  String get roomTablePlant => 'نبتة للطاولة';

  @override
  String get roomWallFrame => 'لوحة جدارية';

  @override
  String get roomRattanChair => 'كرسي خيزران';

  @override
  String get roomStandingLamp => 'مصباح أرضي';

  @override
  String get roomWallClock => 'ساعة حائط';

  @override
  String get roomLowCabinet => 'خزانة منخفضة';

  @override
  String get roomSlimBookcase => 'مكتبة رفيعة';

  @override
  String get roomRoundSideTable => 'طاولة جانبية مستديرة';

  @override
  String get roomPetBed => 'سرير للحيوان الأليف';

  @override
  String get roomSavingsJar => 'مرطبان الادخار';

  @override
  String get roomWallShelf => 'رف جداري';

  @override
  String get roomShelfBooks => 'كتب';

  @override
  String get roomTrailingPlant => 'نبتة متدلية';

  @override
  String get roomTerracottaPouf => 'مقعد بلون الطين';

  @override
  String get roomBlueCreamRug => 'سجادة زرقاء وكريمية';

  @override
  String get roomCloudRug => 'سجادة الغيوم';

  @override
  String get roomLaunchSofa => 'أريكة مخملية';

  @override
  String get roomLaunchTv => 'تلفاز الحكايات';

  @override
  String get roomIvorySofa => 'أريكة عاجية';

  @override
  String get roomBronzeLanternLamp => 'مصباح فانوس برونزي';

  @override
  String get launchGiftTitle => 'هدية الإطلاق بانتظارك!';

  @override
  String get launchGiftBody =>
      'انضممت إلى Sobrita في الوقت المناسب. الأريكة والتلفاز لك.';

  @override
  String get launchGiftGoToRoom => 'وضعهما في بيتي';

  @override
  String get launchGiftLater => 'لاحقًا';

  @override
  String get roomSuggestCabinet =>
      'ضعه قرب الجدار الأيسر. اضغط على الموضع المضيء.';

  @override
  String get roomSuggestPetBed =>
      'ضعه أسفل رفيقك إلى اليسار. اضغط على الموضع المضيء.';

  @override
  String get roomSuggestSavingsJar =>
      'ضع المرطبان على خزانة أو طاولة جانبية أو رف جداري. أضف أحدها أولًا إذا لزم الأمر.';

  @override
  String get roomSuggestTablePlant =>
      'ضع النبتة على خزانة أو طاولة جانبية أو رف جداري. أضف أحدها أولًا إذا لزم الأمر.';

  @override
  String get roomSuggestShelfProps =>
      'ضع خزانة أو مكتبة أو رفًا جداريًا أولًا، ثم ضع الزينة عليه.';

  @override
  String get roomSuggestDeskLamp =>
      'ضع المصباح على خزانة أو طاولة جانبية أو رف جداري. أضف أحدها أولًا إذا لزم الأمر.';

  @override
  String get roomSuggestWallShelf => 'علّقه على جدار فارغ. اضغط على موضع مضيء.';

  @override
  String get roomSuggestPouf =>
      'ضعه إلى اليمين ليتوازن توزيع الغرفة. اضغط على الموضع المضيء.';

  @override
  String get roomSuggestBlueRug => 'افرشها تحت رفيقك. اضغط على الموضع المضيء.';

  @override
  String get roomSaved => 'حُفظت غرفتك.';

  @override
  String get roomPlaced => 'في الغرفة';

  @override
  String get roomSurfaceWall => 'الجدار';

  @override
  String get roomSurfaceFloor => 'الأرضية';

  @override
  String get roomSurfaceTabletop => 'الطاولة';

  @override
  String get roomSurfaceRug => 'السجادة';

  @override
  String roomSlotLabel(String surface, int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '$surface، الموضع $numberString';
  }

  @override
  String roomPickWall(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'المواضع المتاحة على الجدار: $countString. اضغط حيث تريد تعليقه.';
  }

  @override
  String roomPickFloor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'المواضع المتاحة على الأرضية: $countString. اضغط حيث تريد وضعه.';
  }

  @override
  String roomPickTabletop(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'المواضع المتاحة على الطاولة: $countString. اضغط حيث تريد وضعه.';
  }

  @override
  String roomPickRug(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'المواضع المتاحة للسجادة: $countString. اضغط حيث تريد فرشها.';
  }

  @override
  String roomPickAny(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'المواضع المتاحة: $countString. اضغط حيث تريد وضعه.';
  }

  @override
  String get roomMoveOrRemove =>
      'اضغط على موضع آخر لنقله أو على موضعه لإزالته.';

  @override
  String get roomTapToRemove => 'اضغط على موضعه مرة أخرى لإزالته.';

  @override
  String get xpHistoryTitle => 'تقدّمك';

  @override
  String xpTotal(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'إجمالي نقاط الخبرة: $countString';
  }

  @override
  String get xpMaxLevel => 'أعلى مستوى';

  @override
  String xpRemaining(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'نقاط الخبرة المتبقية: $countString';
  }

  @override
  String get xpHistoryHint =>
      'تُضاف نقاط الخبرة تلقائيًا. يُحفظ سبب كل مكافأة وطريقة حسابها حتى بعد إغلاق التطبيق.';

  @override
  String get xpHistoryEmptyTitle => 'لا توجد نقاط خبرة بعد';

  @override
  String get xpHistoryEmptyMessage =>
      'سيظهر هنا أول جرد نقدي في الأسبوع ونتيجة إقفال الدورة.';

  @override
  String xpAmount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString نقطة خبرة';
  }

  @override
  String get xpSeeCalculation => 'عرض الحساب';

  @override
  String get xpCalculationTitle => 'طريقة الحساب';

  @override
  String get xpDetailCycle => 'الدورة';

  @override
  String get xpDetailBudget => 'الميزانية';

  @override
  String get xpDetailSpent => 'المصروف';

  @override
  String get xpDetailResult => 'النتيجة';

  @override
  String get xpDetailRule => 'القاعدة';

  @override
  String get xpDetailCredited => 'الخبرة المكتسبة';

  @override
  String get xpRuleCashCount => 'مرة واحدة أسبوعيًا كحد أقصى';

  @override
  String xpRuleCycleInGreen(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'تتناسب المكافأة مع عدد الأيام: $countString';
  }

  @override
  String xpRuleDaysUnderDailyLimit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'عدد الأيام ($countString) × 5 نقاط خبرة';
  }

  @override
  String get xpRuleFirstSuccessfulCycle => 'مكافأة 50 نقطة خبرة لمرة واحدة';

  @override
  String get recoveryNotYet => 'لم نتمكن من استعادة بياناتك بعد.';

  @override
  String get recoveryStartFreshQuestion => 'هل تريد البدء من جديد؟';

  @override
  String get recoveryStartFreshBody =>
      'سنحتفظ بنسخة من الملف الأصلي قبل إنشاء بيانات جديدة.';

  @override
  String get recoveryStartFresh => 'البدء من جديد';

  @override
  String get recoveryTitle => 'تعذّرت قراءة بياناتك';

  @override
  String get recoveryOriginalKept => 'الملف الأصلي محفوظ كما هو.';

  @override
  String get recoveryOptions =>
      'يمكنك المحاولة مجددًا أو استخدام النسخة الاحتياطية أو تصدير الملف للاحتفاظ به.';

  @override
  String get recoveryRetrying => 'جارٍ إعادة المحاولة…';

  @override
  String get recoveryRetry => 'إعادة المحاولة';

  @override
  String get recoveryUseBackup => 'استخدام النسخة الاحتياطية';

  @override
  String get recoveryExport => 'تصدير الملف';

  @override
  String get recoveryExported => 'نُسخ الملف الأصلي.';

  @override
  String get settingsTitle => 'حسابي في Sobrita';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String currencyChangeTitle(String code) {
    return 'هل تريد تغيير العملة إلى $code؟';
  }

  @override
  String currencyChangeBody(String example, String converted) {
    return 'تتغير تسمية العملة فقط. يبقى المبلغ نفسه: سيظهر $example بالصيغة $converted.';
  }

  @override
  String get currencyChangeConfirm => 'تغيير العملة';

  @override
  String get currencyRegionAmericas => 'الأمريكتان';

  @override
  String get currencyRegionEurope => 'أوروبا';

  @override
  String get currencyRegionMiddleEast => 'الشرق الأوسط';

  @override
  String get currencyAed => 'درهم إماراتي';

  @override
  String get currencySar => 'ريال سعودي';

  @override
  String get currencyRegionAsiaPacific => 'آسيا وأوقيانوسيا';

  @override
  String get settingsCurrency => 'العملة';

  @override
  String get settingsBudgetCycle => 'دورة الميزانية';

  @override
  String get settingsCountDay => 'يوم جرد النقد';

  @override
  String get settingsReduceMotionHint =>
      'يُفعّل تلقائيًا إذا كان تقليل الحركة مفعّلًا على هاتفك.';

  @override
  String get settingsQuickEntry => 'تسجيل سريع';

  @override
  String get settingsQuickEntryHint =>
      'يعرض زري الدخل والمصروف على شاشة القفل.';

  @override
  String get quickEntryQuestion => 'ماذا تريد أن تضيف؟';

  @override
  String get quickEntryDenied => 'اسمح بإشعارات Sobrita لتفعيل التسجيل السريع.';

  @override
  String get widgetTodayLeft => 'المتبقي اليوم';

  @override
  String get widgetCycleBalance => 'الرصيد';

  @override
  String get widgetOpenApp => 'فتح Sobrita';

  @override
  String get widgetRegisterExpense => 'إضافة مصروف';

  @override
  String get settingsBackup => 'نسخ البيانات احتياطيًا';

  @override
  String get settingsCopy => 'نسخ';

  @override
  String get settingsBackupCopied => 'نُسخت النسخة الاحتياطية إلى الحافظة.';

  @override
  String get settingsBackupCopyFailed => 'تعذّر نسخ البيانات. حاول مجددًا.';

  @override
  String get settingsRestorePurchases => 'استعادة المشتريات';

  @override
  String get settingsAccount => 'حساب Google';

  @override
  String get settingsAccountConnect => 'ربط';

  @override
  String get settingsRestore => 'استعادة';

  @override
  String get purchaseRestored => 'تمت استعادة مشترياتك.';

  @override
  String get purchaseFailureStoreUnavailable =>
      'المتجر غير متاح حاليًا. حاول لاحقًا.';

  @override
  String get purchaseFailureRejected => 'تعذّر إتمام الشراء. لم يُخصم أي مبلغ.';

  @override
  String get purchaseFailureDeliveryNotSaved =>
      'تم الشراء وتعذّر حفظه. سيُضاف عند فتح Sobrita في المرة القادمة.';

  @override
  String get purchaseFailureNothingToRestore =>
      'لم نعثر على مشتريات في هذا الحساب.';

  @override
  String get collectionPurchasing => 'جارٍ الشراء…';

  @override
  String get settingsXpPreview => 'معاينة الخبرة';

  @override
  String get settingsDesign => 'التصميم';

  @override
  String get settingsStorageNote =>
      'تُحفظ بياناتك على هذا الجهاز. يمكنك استخدام Sobrita دون حساب.';

  @override
  String get settingsSectionShop => 'المتجر';

  @override
  String get settingsPackName => 'أصدقاء ميتشي';

  @override
  String get settingsPackHint =>
      'ترانكي ولانا وباندي، مع إزالة الإعلانات العادية.';

  @override
  String get settingsOwned => 'مملوك';

  @override
  String get settingsShopRestoreNote =>
      'ترتبط المشتريات بحسابك في المتجر ويمكن استعادتها بعد إعادة التثبيت.';

  @override
  String get settlementTitle => 'إقفال هذه الدورة';

  @override
  String get settlementSpent => 'المصروف';

  @override
  String get settlementLeft => 'الفائض';

  @override
  String get settlementOver => 'التجاوز';

  @override
  String get settlementAverage => 'المتوسط اليومي';

  @override
  String get settlementContinue => 'تم';

  @override
  String get settlementCtaTitle => 'احصل على زينة مميزة';

  @override
  String get settlementCtaAction => 'فتح المجموعة';

  @override
  String get settingsSectionBudget => 'الميزانية';

  @override
  String get settingsSectionScreen => 'العرض';

  @override
  String get settingsSectionData => 'البيانات';

  @override
  String get settingsSectionPrivacy => 'الخصوصية';

  @override
  String get settingsAdPrivacy => 'خيارات خصوصية الإعلانات';

  @override
  String get settingsAdPrivacyValue => 'إدارة';

  @override
  String get settingsAdPrivacyFailed =>
      'تعذّر فتح خيارات خصوصية الإعلانات. حاول مجددًا.';

  @override
  String get settingsSectionDesign => 'التصميم';

  @override
  String settingsProfileStats(int movements, int days) {
    final intl.NumberFormat movementsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String movementsString = movementsNumberFormat.format(movements);
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'عدد الحركات: $movementsString، أيامك مع Sobrita: $daysString';
  }

  @override
  String get languageAutomatic => 'تلقائي';

  @override
  String get languageAutomaticHint => 'حسب لغة الهاتف';

  @override
  String get transactionsTitle => 'السجل';

  @override
  String get dailySpendTitle => 'الإنفاق اليومي';

  @override
  String dailySpendLimit(String amount) {
    return '$amount يوميًا';
  }

  @override
  String dailySpendCycleTotal(String amount) {
    return 'هذه الدورة: $amount';
  }

  @override
  String get dailyIncomeTitle => 'الدخل اليومي';

  @override
  String dailyIncomeCycleTotal(String amount) {
    return 'هذه الدورة: $amount';
  }

  @override
  String get transactionsEmptyTitle => 'لا توجد حركات بعد';

  @override
  String get transactionsEmptyMessage =>
      'أضف أول مصروف ليظهر ملخّص الدورة هنا.';

  @override
  String get transactionsEmptyExpensesTitle => 'لا توجد مصروفات بعد';

  @override
  String get transactionsEmptyExpensesMessage =>
      'أضف مصروفًا ليظهر الإنفاق حسب اليوم هنا.';

  @override
  String get transactionsEmptyIncomesTitle => 'لا يوجد دخل بعد';

  @override
  String get transactionsEmptyIncomesMessage =>
      'أضف دخلًا ليظهر الدخل حسب اليوم هنا.';

  @override
  String get transactionsExpensePinned =>
      'سُجّل هذا المصروف من جرد النقد. أعد الجرد لتصحيحه.';

  @override
  String get transactionsIncomePinned =>
      'سُجّل هذا الدخل من جرد النقد. أعد الجرد لتصحيحه.';

  @override
  String get transactionsExpenseDeleted => 'حُذف المصروف.';

  @override
  String get transactionsIncomeDeleted => 'حُذف الدخل.';

  @override
  String get undo => 'تراجع';

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get identifyDifference => 'تسوية الفرق';

  @override
  String get editMovement => 'تعديل الحركة';

  @override
  String get editIncome => 'تعديل الدخل';

  @override
  String get editPaidDate => 'تاريخ الدفع';

  @override
  String editFixedOccurrence(String date) {
    return 'ستبقى هذه دفعة $date.';
  }

  @override
  String get amount => 'المبلغ';

  @override
  String get editPendingHint =>
      'المبلغ مأخوذ من جرد النقد. يمكنك تغيير الفئة والملاحظة.';

  @override
  String get category => 'الفئة';

  @override
  String get note => 'ملاحظة';

  @override
  String get noteExample => 'مثلًا: قهوة';

  @override
  String get replacesPendingHint =>
      'يحلّ هذا محل التسوية المعلّقة دون إضافة مصروف آخر.';

  @override
  String get saveWithoutDuplicating => 'الحفظ دون تكرار';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get save => 'حفظ';

  @override
  String get budget => 'الميزانية';

  @override
  String get spent => 'المصروف';

  @override
  String get appName => 'Sobrita';

  @override
  String get homeCycleBalance => 'رصيد الدورة';

  @override
  String get homeTodayLeft => 'المتاح لك اليوم';

  @override
  String homeOverBudget(String budget) {
    return 'تجاوزت ميزانية هذه الدورة البالغة $budget';
  }

  @override
  String get homeFirstQuestLabel => 'مهمتك الأولى';

  @override
  String get homeBudgetQuestBody =>
      'حدّد ميزانيتك لأحسب لك ما يمكنك إنفاقه يوميًا.';

  @override
  String get homeCycleProgress => 'تقدّم الدورة';

  @override
  String daysCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString يومًا',
      few: '$countString أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '0 يوم',
    );
    return '$_temp0';
  }

  @override
  String get homeCashEstimated => 'النقد المقدّر';

  @override
  String get homeCashUnset => 'لم يُحدّد النقد بعد';

  @override
  String homeLastCount(String amount) {
    return 'آخر جرد: $amount';
  }

  @override
  String get homeFirstCountHint => 'ابدأ بجرد النقد لأول مرة.';

  @override
  String get homeRecentMovements => 'أحدث الحركات';

  @override
  String get homeSeeAll => 'عرض الكل';

  @override
  String get homeGoingWell => 'الأمور تسير جيدًا';

  @override
  String get homeAdjustCalmly => 'لنضبط الميزانية بهدوء';

  @override
  String get budgetTitle => 'الميزانية';

  @override
  String get budgetCycleTotal => 'إجمالي الدورة';

  @override
  String get budgetTotal => 'الميزانية الكلية';

  @override
  String get budgetNotSetTitle => 'لا توجد ميزانية بعد';

  @override
  String get budgetNotSetBody => 'حدّد ميزانيتك لنحسب ما يمكنك إنفاقه يوميًا.';

  @override
  String get budgetSetAction => 'تحديد الميزانية';

  @override
  String budgetTooLow(String allocated) {
    return 'يجب أن يتجاوز المجموع الدخل المخصّص لهذه الدورة ($allocated).';
  }

  @override
  String budgetSpentShare(int percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return '$percentString٪ من الميزانية';
  }

  @override
  String budgetRingSpent(String amount) {
    return 'أنفقت $amount';
  }

  @override
  String budgetRingLeft(String amount) {
    return 'المتبقي $amount';
  }

  @override
  String budgetCategoryShare(int percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return '$percentString٪';
  }

  @override
  String get cycleHistoryTitle => 'الدورات السابقة';

  @override
  String cycleHistorySummary(int green, int total) {
    final intl.NumberFormat greenNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String greenString = greenNumberFormat.format(green);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'الدورات التي انتهت بفائض: $greenString من $totalString';
  }

  @override
  String cycleHistoryAmounts(String budget, String spent) {
    return 'الميزانية $budget، المصروف $spent';
  }

  @override
  String get cycleHistoryEmpty => 'لم تُقفل أي دورة بعد.';

  @override
  String cycleHistoryAverage(String amount) {
    return 'المتوسط اليومي $amount';
  }

  @override
  String get cycleHistoryAveragePending => 'المتوسط اليومي، نجمع البيانات';

  @override
  String get budgetChangedTitle => 'عدّلت ميزانيتك';

  @override
  String get budgetChangedBody =>
      'ماذا تريد أن تفعل بحدود الفئات؟ يمكن تعديلها بالنسبة نفسها للحفاظ على توزيع ميزانيتك.';

  @override
  String get budgetKeepLimits => 'إبقاء الحدود';

  @override
  String get budgetScaleLimits => 'تعديلها بالتناسب';

  @override
  String get budgetByCategory => 'الميزانية حسب الفئة';

  @override
  String budgetCategoryLimit(String category) {
    return 'حدّ $category';
  }

  @override
  String budgetSpentOfLimit(String spent, String limit) {
    return '$spent / $limit';
  }

  @override
  String get budgetProjection => 'التوقع عند الإقفال';

  @override
  String get budgetEstimatedLeft => 'المبلغ المتوقع أن يتبقى';

  @override
  String budgetProjectionBasis(String amount) {
    return 'هذا ما سيتبقى إذا واصلت إنفاق $amount يوميًا.';
  }

  @override
  String get budgetSavedThisCycle => 'المبلغ المدّخر هذه الدورة';

  @override
  String get budgetClosedCyclesResult => 'الفائض من الدورات السابقة';

  @override
  String homeProjectionLead(String date) {
    return 'بهذا المعدل، بحلول $date';
  }

  @override
  String homeProjectionLeft(String amount) {
    return 'سيتبقى لديك $amount';
  }

  @override
  String homeProjectionShort(String amount) {
    return 'سينقصك $amount';
  }

  @override
  String get continueLabel => 'متابعة';

  @override
  String get saving => 'جارٍ الحفظ…';

  @override
  String dayOfMonth(int day) {
    final intl.NumberFormat dayNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dayString = dayNumberFormat.format(day);

    return 'يوم $dayString';
  }

  @override
  String get weekdayMonday => 'الاثنين';

  @override
  String get weekdayTuesday => 'الثلاثاء';

  @override
  String get weekdayWednesday => 'الأربعاء';

  @override
  String get weekdayThursday => 'الخميس';

  @override
  String get weekdayFriday => 'الجمعة';

  @override
  String get weekdaySaturday => 'السبت';

  @override
  String get weekdaySunday => 'الأحد';

  @override
  String get weekdayShortMonday => 'اثن';

  @override
  String get weekdayShortTuesday => 'ثلا';

  @override
  String get weekdayShortWednesday => 'أرب';

  @override
  String get weekdayShortThursday => 'خمي';

  @override
  String get weekdayShortFriday => 'جمع';

  @override
  String get weekdayShortSaturday => 'سبت';

  @override
  String get weekdayShortSunday => 'أحد';

  @override
  String get registerTitle => 'إضافة';

  @override
  String get registerExpense => 'مصروف';

  @override
  String get registerIncome => 'دخل';

  @override
  String get registerAmountAboveZero => 'أدخل مبلغًا أكبر من صفر.';

  @override
  String get registerNoFutureMovements => 'لا يمكن إضافة حركة بتاريخ مستقبلي.';

  @override
  String get registerDate => 'التاريخ';

  @override
  String get registerNoteExpenseExample => 'مثلًا: مقهى الحي';

  @override
  String get registerNoteIncomeExample => 'مثلًا: إكرامية الجمعة';

  @override
  String get receiptTitle => 'الإيصال';

  @override
  String get receiptAdd => 'إضافة إيصال';

  @override
  String get receiptCamera => 'الكاميرا';

  @override
  String get receiptGallery => 'الصور';

  @override
  String get receiptChange => 'استبدال';

  @override
  String get receiptRemove => 'إزالة';

  @override
  String get receiptHint => 'صورة تُذكّرك بتفاصيل المصروف.';

  @override
  String get receiptAttached => 'أُرفق الإيصال';

  @override
  String get receiptView => 'عرض الإيصال';

  @override
  String get receiptClose => 'إغلاق';

  @override
  String get receiptMissing => 'لم تعد الصورة موجودة على هذا الجهاز.';

  @override
  String get receiptFailed => 'تعذّر حفظ الصورة.';

  @override
  String get receiptBackupNote =>
      'لا تتضمن النسخ الاحتياطية والملفات المصدّرة صور الإيصالات.';

  @override
  String get csvExportTooltip => 'تصدير السجل';

  @override
  String get exportFormatTitle => 'اختر صيغة';

  @override
  String get exportAllHistory => 'يتضمن التصدير السجل كاملًا.';

  @override
  String get exportCsvTitle => 'CSV (.csv)';

  @override
  String get exportCsvDescription =>
      'للاستيراد في تطبيقات أخرى. تعتمد قراءة الأرقام على الإعدادات الإقليمية.';

  @override
  String get exportExcelTitle => 'Excel (.xlsx)';

  @override
  String get exportExcelDescription =>
      'جاهز للحسابات في Excel وجداول بيانات Google.';

  @override
  String get csvExportPreparing => 'جارٍ التحضير…';

  @override
  String get releaseNote1018Export =>
      'صدّر حركاتك بصيغة CSV أو Excel من السجل أو حسابي.';

  @override
  String get releaseNote1019Goal =>
      'ميزة جديدة: هدفي. الصق رابط ما تود شراءه وادّخر له فائض كل دورة.';

  @override
  String get releaseNote1019Bought =>
      'عند الشراء، اختر «اشتريته من مدخرات هدفي» ليبقى مبلغ اليوم وميزانيتك كما هما.';

  @override
  String get settingsCsvExport => 'تصدير السجل';

  @override
  String get settingsCsvExportValue => 'مشاركة';

  @override
  String get csvExportEmpty => 'لا توجد حركات لتصديرها بعد.';

  @override
  String get csvExportFailed => 'تعذّر فتح نافذة المشاركة. حاول مجددًا.';

  @override
  String get csvHeaderDate => 'التاريخ';

  @override
  String get csvHeaderTime => 'الوقت';

  @override
  String get csvHeaderType => 'النوع';

  @override
  String get csvHeaderCategory => 'الفئة';

  @override
  String get csvHeaderNote => 'ملاحظة';

  @override
  String get csvHeaderPayment => 'وسيلة الدفع';

  @override
  String get csvHeaderAmount => 'المبلغ';

  @override
  String get csvHeaderCurrency => 'العملة';

  @override
  String get csvTypeExpense => 'مصروف';

  @override
  String get csvTypeFixedExpense => 'مصروف ثابت';

  @override
  String get csvTypeIncome => 'دخل';

  @override
  String get registerPayment => 'وسيلة الدفع';

  @override
  String get registerPaymentHint =>
      'الدفع النقدي يُخصم من رصيد النقد. الدفع بالبطاقة لا يؤثر فيه.';

  @override
  String get registerIncomeKind => 'نوع الدخل';

  @override
  String get registerWhatToDo => 'ماذا تريد أن تفعل بالمبلغ؟';

  @override
  String get registerThisCycle => 'إلى الميزانية';

  @override
  String get registerSaveIt => 'إلى المدخرات';

  @override
  String get registerReceivedIn => 'أين استلمته؟';

  @override
  String get registerAccount => 'الحساب';

  @override
  String get registerReconcileQuestion => 'هل يفسّر هذا المصروف الفرق؟';

  @override
  String registerReconcileBody(String amount) {
    return 'لديك فرق معلّق بقيمة $amount من آخر جرد. إذا كان هو المصروف نفسه، يمكن مطابقته دون تكراره.';
  }

  @override
  String get registerReconcileNo => 'لا، هذا مصروف جديد';

  @override
  String get registerReconcileYes => 'نعم، طابِقه';

  @override
  String get registerDifferenceReconciled => 'تمت تسوية الفرق';

  @override
  String get registerExpenseSaved => 'حُفظ المصروف';

  @override
  String get registerIncomeSaved => 'حُفظ الدخل';

  @override
  String get cashCountTitle => 'جرد النقد';

  @override
  String get cashCountPickWhatHappened => 'اختر سبب الفرق.';

  @override
  String get cashCountSavedWithoutDuplicates => 'حُفظ الجرد دون تكرار أي حركة.';

  @override
  String get cashCountPrompt => 'عُدّ النقود الموجودة معك الآن فقط.';

  @override
  String get cashCountNoneYet => 'لم يُسجّل جرد بعد';

  @override
  String get cashCountResultPending => 'ستظهر النتيجة عند إدخال المبلغ.';

  @override
  String get cashCountBaselineHint =>
      'سيكون هذا رصيد البداية، ولن يُسجّل كدخل.';

  @override
  String get cashCountExpected => 'المبلغ المتوقع';

  @override
  String get cashCountCounted => 'المبلغ الذي عددته';

  @override
  String get cashCountBalanced => 'المبلغان متطابقان';

  @override
  String cashCountShort(String amount) {
    return 'عجز قدره $amount';
  }

  @override
  String cashCountExtra(String amount) {
    return 'زيادة قدرها $amount';
  }

  @override
  String get cashCountWhatHappened => 'ماذا حدث؟';

  @override
  String get cashCountHelperExpense => 'كان مصروفًا لم تسجّله.';

  @override
  String get cashCountHelperIncome => 'كان مبلغًا جديدًا استلمته.';

  @override
  String get cashCountHelperTransferOut => 'أودعته أو نقلته إلى حساب آخر.';

  @override
  String get cashCountHelperTransferIn => 'سحبته أو نقلته من حساب آخر.';

  @override
  String get cashCountHelperCorrection => 'كان الجرد السابق غير دقيق.';

  @override
  String get cashCountHelperPending => 'سأقرّر لاحقًا.';

  @override
  String get cashCountSingleExpenseHint =>
      'سيُسجّل مصروف واحد ولن تحتاج إلى إضافته مجددًا.';

  @override
  String get cashCountNoteTipExample => 'مثلًا: إكرامية';

  @override
  String get cashCountWhatToDoWithMoney => 'ماذا نفعل بهذا المبلغ؟';

  @override
  String get cashCountSaveFirst => 'حفظ الجرد الأول';

  @override
  String get cashCountSave => 'حفظ الجرد';

  @override
  String get cycleTitle => 'دورتك';

  @override
  String get cycleCurrent => 'الدورة الحالية';

  @override
  String get cycleInProgress => 'جارية';

  @override
  String get cycleUnchanged => 'ستبقى كما هي';

  @override
  String get cycleNewFrequency => 'التكرار الجديد';

  @override
  String get cycleFirstPay => 'أول يوم راتب';

  @override
  String get cyclePayDay => 'يوم الراتب';

  @override
  String get cycleNext => 'الدورة المقبلة';

  @override
  String cycleChangeAppliesRepeating(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'يسري التغيير من الدورة المقبلة، ثم تتجدّد كل $daysString يومًا.';
  }

  @override
  String get cycleChangeApplies => 'يسري التغيير من الدورة المقبلة.';

  @override
  String get cycleSaveChange => 'حفظ التغيير';

  @override
  String cycleShortFirst(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'مدة الدورة الأولى بالأيام: $daysString فقط، لذلك تُخصّص لها حصة متناسبة من الميزانية.';
  }

  @override
  String get cycleBudgetTitle => 'ميزانيتك محددة لكل دورة';

  @override
  String cycleBudgetBody(String current, String suggested) {
    return 'الميزانية حاليًا $current لكل دورة. مع التكرار الجديد، يحافظ مبلغ يقارب $suggested على وتيرة الإنفاق نفسها. يسري التغيير من الدورة المقبلة.';
  }

  @override
  String cycleBudgetUse(String amount) {
    return 'استخدام $amount';
  }

  @override
  String cycleBudgetKeep(String amount) {
    return 'الإبقاء على $amount';
  }

  @override
  String get onboardingBudgetAboveZero => 'أدخل ميزانية أكبر من صفر.';

  @override
  String get onboardingCashOrSkip => 'أدخل المبلغ النقدي أو اختر «ليس الآن».';

  @override
  String get prologueRainNoEnd => 'لم يبدُ أن المطر سيتوقف.';

  @override
  String get prologueRentPaid =>
      'دُفع الإيجار، وكان لا بدّ أن يكفي ما تبقّى في الحساب حتى موعد الراتب.';

  @override
  String get prologueSoundAtDoor => 'تحرّك شيء عند الباب.';

  @override
  String get prologueGoLook => 'ألقِ نظرة';

  @override
  String get prologueWetTracks =>
      'امتدّ صفّان من آثار الأقدام المبتلّة على الأرض.';

  @override
  String get prologueShelter => 'دعنا نبقى حتى يتوقف المطر.';

  @override
  String get prologueItSpoke => '… لقد تكلّم!';

  @override
  String get prologueReplySurprised => 'هل تكلّمت للتو؟';

  @override
  String get prologueReplyTowel => '(تُحضر منشفة بصمت)';

  @override
  String get prologueEarnKeep => 'سأساعدك مقابل استضافتي. اترك لي الحسابات.';

  @override
  String get prologueAskSchedule => 'لنبدأ: متى يصلك الدخل؟';

  @override
  String get prologueAskPayday =>
      'في أي يوم تتقاضى راتبك؟ أخبرني بالموعد الأول وسأحسب البقية.';

  @override
  String prologueAskBudget(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'عدد الأيام حتى الراتب المقبل: $daysString. كم تنوي أن تنفق؟';
  }

  @override
  String get prologueSkipIsFine =>
      'يمكنك تخطّي هذه الخطوة. سأسألك مجددًا عندما نصل إلى البيت.';

  @override
  String get prologueSkip => 'تخطّي';

  @override
  String get prologueDriedOff =>
      'جفّ الرفيقان واستقرّا في البيت. وظلّ المطر يهطل في الخارج.';

  @override
  String get prologueWhoSits => 'من سيجلس بجانبك؟';

  @override
  String get prologueMichiTrait => 'هادئ.\nبارع في الحساب.';

  @override
  String get prologuePoodleTrait => 'مفعم بالحيوية.\nيعتني بك.';

  @override
  String get prologueSchnauzerTrait => 'متأنٍّ.\nيبقى متيقظًا.';

  @override
  String get prologueLockedName => '؟؟؟';

  @override
  String get prologueLockedTrait => 'مفعم بالحيوية.\nيعتني بك.';

  @override
  String get prologueLockedSoon => 'الرسمة قريبًا';

  @override
  String get prologueLiveTogether => 'يمكنهما البقاء';

  @override
  String prologueOtherWaits(String name) {
    return 'بقي $name خجولًا عند الباب. سينضم إليك بعد التسجيل في ثلاثة أيام، أو الآن بمشاهدة إعلانين.';
  }

  @override
  String homeStarterWaiting(String name) {
    return 'ينتظر $name عند الباب';
  }

  @override
  String homeStarterDays(int target) {
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return 'ينضم إليك بعد التسجيل في $targetString أيام';
  }

  @override
  String homeStarterCallNow(int target, int progress) {
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);
    final intl.NumberFormat progressNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String progressString = progressNumberFormat.format(progress);

    return 'نادِه الآن بمشاهدة $targetString من الإعلانات، $progressString/$targetString';
  }

  @override
  String starterArrivalKicker(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'أيام التسجيل: $daysString';
  }

  @override
  String starterArrivalTitle(String name) {
    return 'انضم إليك $name!';
  }

  @override
  String get starterArrivalLine =>
      '«رأيتك تسجّل كل يوم. أريد أن أساعدك أيضًا».';

  @override
  String starterArrivalKeep(String name) {
    return 'البقاء مع $name';
  }

  @override
  String starterArrivalSwitch(String name) {
    return 'العيش مع $name';
  }

  @override
  String collectionStarterUnlock(
    int days,
    int daysTarget,
    int ads,
    int adsTarget,
  ) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);
    final intl.NumberFormat daysTargetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String daysTargetString = daysTargetNumberFormat.format(daysTarget);
    final intl.NumberFormat adsNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String adsString = adsNumberFormat.format(ads);
    final intl.NumberFormat adsTargetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String adsTargetString = adsTargetNumberFormat.format(adsTarget);

    return 'أيام التسجيل: $daysString/$daysTargetString، أو الإعلانات: $adsString/$adsTargetString. يكفي أن تكمل أحدهما.';
  }

  @override
  String prologueGreeting(String name) {
    return 'أنا $name. شكرًا لأنك فتحت الباب.';
  }

  @override
  String get onboardingStart => 'ابدأ';

  @override
  String get onboardingTagline => 'أموالك، بلا ضغط.';

  @override
  String get onboardingPromise => 'نحسب لك كم يمكنك أن تنفق اليوم.';

  @override
  String get onboardingNoAccount => 'دون حساب. بياناتك تبقى معك.';

  @override
  String get onboardingHowPaid => 'متى تتقاضى دخلك؟';

  @override
  String get onboardingHowPaidHint => 'يحدّد ذلك تواريخ دورتك المالية.';

  @override
  String get onboardingCycleHelperSemiMonthly =>
      'موعدان شهريًا: يوم 15 وآخر يوم من الشهر.';

  @override
  String get onboardingCycleHelperMonthly => 'موعد راتب واحد في الشهر.';

  @override
  String get onboardingCycleHelperWeekly => 'كل أسبوع.';

  @override
  String get onboardingCycleHelperIrregular => 'لا موعد ثابت لدخلي.';

  @override
  String get onboardingPlanWithoutFixedDate => 'التخطيط دون موعد ثابت';

  @override
  String get onboardingWhichDayPaid => 'في أي يوم تتقاضى راتبك؟';

  @override
  String get onboardingSecondPayEndOfMonth => 'الدفعة الثانية، نهاية الشهر';

  @override
  String get onboardingHowManyDays => 'لكم يومًا تود التخطيط؟';

  @override
  String get onboardingCyclePreview => 'هكذا ستبدو دورتك';

  @override
  String onboardingRepeatsEvery(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'عند انتهائها، تبدأ تلقائيًا فترة أخرى مدتها $daysString يومًا.';
  }

  @override
  String get onboardingShortMonthsNote =>
      'تُعدّل التواريخ تلقائيًا في الأشهر القصيرة.';

  @override
  String get onboardingBudgetQuestion => 'كم تود أن تنفق\nفي هذه الدورة؟';

  @override
  String get onboardingBudgetLater => 'يمكنك تحديد المبلغ لاحقًا من الرئيسية.';

  @override
  String get onboardingNotNow => 'ليس الآن';

  @override
  String get onboardingCashQuestion => 'كم تحمل اليوم\nمن النقود؟';

  @override
  String get onboardingCashOptional =>
      'اتركه فارغًا إذا كنت تفضّل الجرد لاحقًا.';

  @override
  String get onboardingCashIsBaseline => 'هذا أول جرد للنقد، ولن يُسجّل كدخل.';

  @override
  String onboardingSettledIn(String name) {
    return 'توقّف المطر وجلس $name بجانبك.';
  }

  @override
  String get onboardingFirstQuests => 'مهامك الأولى';

  @override
  String get onboardingWaitingInActivity => 'بانتظارك في السجل';

  @override
  String get onboardingGoHome => 'إلى الرئيسية';

  @override
  String get onboardingPlanReady => 'خطتك جاهزة';

  @override
  String get onboardingCanSpendToday => 'يمكنك أن تنفق اليوم';

  @override
  String onboardingStepOf(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$stepString من $totalString';
  }

  @override
  String progressPercent(int percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'نسبة التقدّم $percentString بالمئة';
  }

  @override
  String stepOf(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'الخطوة $stepString من $totalString';
  }

  @override
  String xpOfTarget(int current, int target) {
    final intl.NumberFormat currentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat targetNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String targetString = targetNumberFormat.format(target);

    return 'نقاط الخبرة: $currentString / $targetString';
  }

  @override
  String get xpCycleInGreenBiweekly => 'أنهيت الأسبوعين بفائض';

  @override
  String get onboardingCycleHelperBiweekly => 'كل أسبوعين بدءًا من آخر راتب.';

  @override
  String get cycleLastPayday => 'آخر راتب';

  @override
  String get onboardingWhenLastPaid => 'متى تقاضيت آخر راتب؟';

  @override
  String get onboardingBiweeklyNeedsDate => 'اختر تاريخ آخر راتب.';

  @override
  String get pickDate => 'اختيار تاريخ';

  @override
  String movementSubtitle(String first, String second) {
    return '$first، $second';
  }

  @override
  String get settingsSectionAbout => 'عن التطبيق';

  @override
  String get settingsReleaseNotes => 'ما الجديد؟';

  @override
  String get settingsVersion => 'الإصدار';

  @override
  String get settingsVersionUnknown => '—';

  @override
  String get releaseNotesTitle => 'ما الجديد؟';

  @override
  String get releaseNotesCurrent => 'الحالي';

  @override
  String releaseNotesRetention(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'نعرض آخر $countString إصدارات.';
  }

  @override
  String get updateAvailableTitle => 'إصدار جديد متاح';

  @override
  String get updateAvailableBody => 'حدّث Sobrita للحصول على آخر إصدار.';

  @override
  String updateCurrentVersion(String version) {
    return 'إصدارك: $version';
  }

  @override
  String get updateAction => 'تحديث';

  @override
  String get updateLater => 'ليس الآن';

  @override
  String get updateBannerMessage => 'يتوفر تحديث';

  @override
  String get updateBannerDismiss => 'إخفاء الإشعار';

  @override
  String get updateStoreFailed => 'تعذّر فتح Google Play.';

  @override
  String get settingsCheckUpdate => 'البحث عن تحديث';

  @override
  String get settingsCheckUpdateBusy => 'جارٍ التحقق…';

  @override
  String get settingsCheckUpdateUpToDate => 'لديك أحدث إصدار.';

  @override
  String get settingsRateApp => 'قيّم Sobrita';

  @override
  String get settingsOurApps => 'تطبيقات موصى بها';

  @override
  String get ourAppsIntro => 'من فريق Sobrita.';

  @override
  String get ourAppsOpen => 'عرض في Google Play';

  @override
  String get ourAppsMultiCalKind => 'آلة حاسبة';

  @override
  String get ourAppsMultiCalBlurb =>
      'احسب الإكرامية والعمر وحوّل الوحدات. قسّم الفاتورة من صورة واحدة.';

  @override
  String get ourAppsLoopetKind => 'العادات اليومية';

  @override
  String get ourAppsLoopetBlurb =>
      'يومك كله في دائرة واحدة. تعرّف على عادتك الحالية وما يليها.';

  @override
  String get releaseAnnouncementViewAll => 'عرض الكل';

  @override
  String get releaseAnnouncementDone => 'تم';

  @override
  String get releaseAnnouncementDontShowAgain => 'عدم العرض مجددًا';

  @override
  String get settingsReleaseNotesUnread => 'ملاحظات إصدار لم تُقرأ';

  @override
  String get fixedSectionTitle => 'المصروفات الثابتة';

  @override
  String fixedSectionMonth(String month) {
    return '$month، منفصلة عن مبلغك اليومي';
  }

  @override
  String fixedPaidOfTotal(String paid, String total) {
    return 'المدفوع $paid من $total';
  }

  @override
  String get fixedAdd => 'إضافة مصروف ثابت';

  @override
  String get fixedEmptyBody =>
      'أضف الإيجار والهاتف والكهرباء مرة واحدة، وسأذكّرك عند الاستحقاق. لن يتغير مبلغك اليومي.';

  @override
  String get fixedFrequencyWeekly => 'كل أسبوع';

  @override
  String get fixedFrequencySemiMonthly => 'مرتين في الشهر';

  @override
  String get fixedFrequencyMonthly => 'كل شهر';

  @override
  String get fixedFrequencyBimonthly => 'كل شهرين';

  @override
  String get fixedStatusPaid => 'مدفوع';

  @override
  String get fixedStatusTomorrow => 'غدًا';

  @override
  String get fixedStatusOverdue => 'متأخر';

  @override
  String fixedApprox(String amount) {
    return 'نحو $amount';
  }

  @override
  String get fixedFormNewTitle => 'مصروف ثابت جديد';

  @override
  String get fixedFormEditTitle => 'تعديل المصروف الثابت';

  @override
  String get fixedName => 'الاسم';

  @override
  String get fixedNameHint => 'الإيجار، الهاتف، الكهرباء…';

  @override
  String get fixedNameRequired => 'أدخل اسمًا له';

  @override
  String get fixedHowOften => 'كم مرة يتكرّر؟';

  @override
  String get fixedNextDue => 'الدفعة المقبلة';

  @override
  String fixedThenDates(String dates) {
    return 'ثم: $dates…';
  }

  @override
  String get fixedVariable => 'يختلف المبلغ في كل مرة';

  @override
  String get fixedVariableHint => 'سأقدّر المبلغ حسب آخر دفعة.';

  @override
  String get fixedFormNote =>
      'سيبقى مبلغك اليومي كما هو. ميزانيتك هي ما يتبقى بعد المصروفات الثابتة.';

  @override
  String get fixedSave => 'حفظ المصروف الثابت';

  @override
  String get fixedDelete => 'حذف المصروف الثابت';

  @override
  String fixedDeleteTitle(String name) {
    return 'هل تريد حذف $name؟';
  }

  @override
  String get fixedDeleteBody => 'تبقى الدفعات المسجّلة في السجل.';

  @override
  String get fixedDueToday => 'مستحق اليوم';

  @override
  String get fixedDueTomorrow => 'مستحق غدًا';

  @override
  String fixedDueOn(String date) {
    return 'يستحق في $date';
  }

  @override
  String fixedWasDue(String date) {
    return 'كان مستحقًا في $date';
  }

  @override
  String get fixedHowMuch => 'كم دفعت؟';

  @override
  String fixedLastTime(String amount) {
    return 'آخر دفعة: $amount';
  }

  @override
  String fixedCashChange(String from, String to) {
    return 'النقد المقدّر: من $from إلى $to';
  }

  @override
  String fixedPaidWith(String method) {
    return 'وسيلة الدفع: $method';
  }

  @override
  String get fixedChange => 'تغيير';

  @override
  String get fixedMarkPaid => 'دفعته';

  @override
  String get fixedNotYet => 'ليس بعد';

  @override
  String get fixedBillOnly => 'وصلتني الفاتورة للتو';

  @override
  String fixedBillSaved(String amount) {
    return 'حسنًا، المبلغ المتوقع $amount.';
  }

  @override
  String fixedPaymentSaved(String name) {
    return 'سُجّل $name.';
  }

  @override
  String get fixedHomeLabel => 'مصروف ثابت';

  @override
  String fixedHomeMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'دفعات ثابتة تحتاج للمراجعة: $countString';
  }

  @override
  String get fixedHomeSee => 'عرض';

  @override
  String get fixedIntroTitle => 'ميزانيتك للإنفاق بعد المصروفات الثابتة';

  @override
  String fixedIntroBody(String budget, String name) {
    return 'لا تُخصم المصروفات الثابتة من مبلغك اليومي. إذا كانت ميزانية $budget تتضمن «$name»، فخفّض الميزانية.';
  }

  @override
  String get fixedIntroKeep => 'إبقاؤها كما هي';

  @override
  String get fixedIntroAdjust => 'تعديل الميزانية';

  @override
  String get fixedBadge => 'ثابت';

  @override
  String get fixedNothingThisMonth => 'لا دفعات مستحقة هذا الشهر.';

  @override
  String get fixedReminderLabel => 'تذكير';

  @override
  String get fixedReminderNone => 'دون تذكير';

  @override
  String get fixedReminderSameDay => 'يوم الاستحقاق';

  @override
  String get fixedReminderDayBefore => 'قبل يوم';

  @override
  String get fixedReminderThreeDaysBefore => 'قبل ثلاثة أيام';

  @override
  String get fixedReminderHint => 'سأذكّرك في التاسعة صباحًا.';

  @override
  String get fixedReminderBlocked =>
      'إشعارات Sobrita متوقفة، لذا لا يمكنني تذكيرك.';

  @override
  String fixedReminderTitleToday(String name) {
    return 'يستحق $name اليوم';
  }

  @override
  String fixedReminderTitleTomorrow(String name) {
    return 'يستحق $name غدًا';
  }

  @override
  String fixedReminderTitleInDays(String name, int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    return 'الأيام المتبقية لاستحقاق $name: $daysString';
  }

  @override
  String fixedReminderBody(String amount, String method) {
    return '$amount، $method. سجّل الدفعة في Sobrita بعد تسديدها.';
  }

  @override
  String get backupImportTitle => 'استيراد نسخة احتياطية';

  @override
  String get backupImportHint => 'الصق هنا نسخة JSON التي نسختها من Sobrita.';

  @override
  String get backupPaste => 'لصق النسخة الاحتياطية';

  @override
  String get backupPreview => 'معاينة النسخة';

  @override
  String get backupReplaceWarning =>
      'ستحل هذه النسخة محل سجلاتك وإعداداتك الحالية. سنحفظ نسخة من بياناتك الحالية قبل المتابعة.';

  @override
  String backupSummary(int expenses, int incomes, int fixed) {
    final intl.NumberFormat expensesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String expensesString = expensesNumberFormat.format(expenses);
    final intl.NumberFormat incomesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String incomesString = incomesNumberFormat.format(incomes);
    final intl.NumberFormat fixedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String fixedString = fixedNumberFormat.format(fixed);

    return 'المصروفات: $expensesString، قيود الدخل: $incomesString، المصروفات الثابتة: $fixedString';
  }

  @override
  String get backupRestore => 'استعادة هذه النسخة';

  @override
  String get backupImportSuccess => 'تمت الاستعادة.';

  @override
  String get backupInvalid =>
      'هذه النسخة غير صالحة. تأكّد من نسخ النص كاملًا من Sobrita.';

  @override
  String get backupNewer =>
      'تحتاج هذه النسخة إلى إصدار أحدث من Sobrita. حدّث التطبيق أولًا.';

  @override
  String get backupPurchaseNote =>
      'لاستعادة مشترياتك، اختر «استعادة المشتريات» باستخدام حساب المتجر نفسه.';

  @override
  String get shopRetry => 'إعادة تحميل الأسعار';

  @override
  String get shopLoading => 'جارٍ تحميل الأسعار…';

  @override
  String get shopRefreshed => 'تم تحديث الأسعار.';

  @override
  String get shopRetryFailed =>
      'تعذّر تحميل الأسعار. تحقّق من اتصالك وحاول مجددًا.';

  @override
  String get backupPrevious => 'مراجعة بيانات ما قبل الاستيراد';

  @override
  String get settingsShareApp => 'عرّف صديقًا على Sobrita';

  @override
  String get shareAction => 'مشاركة';

  @override
  String get settlementShareTitle => 'أخبر صديقًا';

  @override
  String get settlementShareHint => 'مشاركة رابط Sobrita';

  @override
  String get shareMessageSettlement =>
      'تبقّى معي بعض المال هذه الدورة. أتابع مصروفاتي مع قطة صغيرة في Sobrita مجانًا:';

  @override
  String get shareMessageSettings =>
      'جرّب تسجيل مصروفاتك مع قطة صغيرة في هذا التطبيق المجاني:';

  @override
  String firstExpenseStepOf(int step, int total) {
    final intl.NumberFormat stepNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String stepString = stepNumberFormat.format(step);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'أول مصروف، $stepString من $totalString';
  }

  @override
  String get firstExpenseDoneStep => 'أول مصروف لك';

  @override
  String get firstExpenseAmountQuestion => 'كم أنفقت؟';

  @override
  String get firstExpenseAmountHint => 'تذكّر شيئًا دفعت ثمنه اليوم.';

  @override
  String get firstExpenseAmountLater => 'يمكنك تعديله لاحقًا.';

  @override
  String get firstExpenseNotYet => 'لم أنفق شيئًا بعد';

  @override
  String get firstExpenseWhatQuestion => 'على ماذا أنفقت؟';

  @override
  String get firstExpensePaymentQuestion => 'كيف دفعت؟';

  @override
  String get firstExpenseSave => 'حفظ المصروف';

  @override
  String get firstExpenseDoneTitle => 'تم!';

  @override
  String get firstExpenseDoneBody => 'سجّلناه.';

  @override
  String get firstExpenseRecordTitle => 'أول حركة لك';

  @override
  String firstExpenseStarterNote(String name) {
    return 'يُحتسب اليوم من الآن. كل يوم تسجّل فيه يقترب $name أكثر.';
  }

  @override
  String get homeFirstExpenseTitle => 'لنبدأ بمصروف واحد.';

  @override
  String get homeFirstExpenseBody => 'سجّل شيئًا دفعت ثمنه اليوم.';

  @override
  String get homeFirstExpenseAction => 'تسجيل مصروف';

  @override
  String get homeFirstExpenseLater => 'ليس الآن';

  @override
  String get costumeChange => 'تغيير الزي';

  @override
  String costumeCurrent(String name) {
    return 'الزي الحالي: $name';
  }

  @override
  String costumeSheetTitle(String character) {
    return 'أزياء $character';
  }

  @override
  String get costumeDefault => 'الأصلي';

  @override
  String get costumePermanent => 'الاحتفاظ به دائمًا';

  @override
  String get costumeApply => 'ارتداء هذا الزي';

  @override
  String get costumeCanReturn => 'يمكنك العودة إلى الزي الأصلي في أي وقت.';

  @override
  String get costumeNoExpiry => 'تبقى الأزياء التي تحصل عليها في خزانتك.';

  @override
  String costumeOwnedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'الأزياء المتاحة: $countString';
  }

  @override
  String costumeDescription(String character, String costume) {
    return '$character، $costume';
  }

  @override
  String get releaseTourChristmasOffer =>
      'من 30 نوفمبر إلى 31 ديسمبر 2026، احصل على أزياء عيد الميلاد الثلاثة عشر معًا مجانًا ودون إعلانات.';

  @override
  String get releaseTourChristmasHomeTitle => 'ألبِس ميرو زي عيد الميلاد';

  @override
  String releaseTourChristmasChoose(String action) {
    return 'اختر رفيقًا تملكه من المجموعة ثم اضغط على «$action».';
  }

  @override
  String releaseTourChristmasWear(String action) {
    return 'اختر زيًا ثم اضغط على «$action».';
  }

  @override
  String get releaseTourChristmasHome =>
      'شاهد رفيقك يتحرّك في البيت بزيّه الجديد.';

  @override
  String get christmasGiftTitle => 'هدية أزياء عيد الميلاد';

  @override
  String get christmasGiftClaim => 'الحصول على أزياء عيد الميلاد مجانًا';

  @override
  String get costumeSanta => 'بابا نويل';

  @override
  String get costumeHollyBeret => 'إكليل شتوي وقبعة بيريه';

  @override
  String get costumeNutcracker => 'كسارة البندق';

  @override
  String get costumeChristmasPresent => 'هدية عيد الميلاد';

  @override
  String get costumeReindeer => 'الرنّة ذات الأنف الأحمر';

  @override
  String get costumeChristmasTree => 'شجرة عيد الميلاد';

  @override
  String get costumeGiftElf => 'قزم الهدايا';

  @override
  String get costumeChristmasPost => 'ساعي بريد عيد الميلاد';

  @override
  String get costumeSnowFairy => 'جنيّة الثلج';

  @override
  String get costumeCaroler => 'منشد عيد الميلاد';

  @override
  String get costumeCocoaSweater => 'كنزة الكاكاو';

  @override
  String get costumeSnowman => 'رجل الثلج الصغير';

  @override
  String get costumeStarlight => 'نجمة عيد الميلاد';

  @override
  String get seasonalGiftTitle => 'هدية موسمية';

  @override
  String get seasonalGiftBody => 'شاهد أولًا أزياء الرفاق الذين تملكهم.';

  @override
  String get seasonalGiftView => 'عرض الهدية';

  @override
  String get seasonalGiftClaim => 'الحصول على أزياء الهالوين لرفاقي';

  @override
  String seasonalGiftDeadline(String date) {
    return 'هدية مجانية حتى $date';
  }

  @override
  String get seasonalGiftKeeps => 'بمجرد استلامها تصبح لك دائمًا.';

  @override
  String get seasonalGiftLockedCharacters =>
      'تُحفظ أيضًا أزياء الرفاق الذين ستحصل عليهم لاحقًا.';

  @override
  String get seasonalGiftReceived => 'حُفظت أزياؤك!';

  @override
  String get seasonalGiftWardrobe => 'جرّبها في تزيين الغرفة';

  @override
  String get seasonalGiftClosed => 'انتهت فترة استلام هذه الهدية.';

  @override
  String get seasonalGiftPreview => 'أزياء لرفاقك';

  @override
  String get seasonalGiftReady => 'جاهزة للارتداء الآن';

  @override
  String seasonalGiftStorageTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'احتفظ بكل الأزياء وعددها $countString';
  }

  @override
  String get seasonalGiftLastDayTitle => 'اليوم آخر موعد لاستلام الهدية';

  @override
  String seasonalGiftLastDayBody(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'احصل على الأزياء كلها وعددها $countString مجانًا قبل منتصف الليل. ستبقى لك دائمًا.';
  }

  @override
  String get costumeDracula => 'دراكولا';

  @override
  String get costumeFrankenstein => 'فرانكنشتاين';

  @override
  String get costumeWerewolf => 'المستذئب';

  @override
  String get costumePumpkin => 'روح اليقطين';

  @override
  String get costumeMummy => 'المومياء';

  @override
  String get costumeCatrina => 'كاترينا';

  @override
  String get costumeGhostPirate => 'القرصان الشبح';

  @override
  String get costumeSwampMonster => 'وحش المستنقع';

  @override
  String get costumeMoonWitch => 'ساحرة القمر';

  @override
  String get costumeCalaveraMusician => 'عازف كالافيرا';

  @override
  String get costumeScarecrow => 'فزّاعة';

  @override
  String get costumeLittleGhost => 'شبح صغير';

  @override
  String get goalTitle => 'هدفي';

  @override
  String get goalEmptyPrompt => 'لأي شيء تود أن تدّخر؟';

  @override
  String get goalCreate => 'إنشاء هدف';

  @override
  String get goalEdit => 'تعديل الهدف';

  @override
  String get goalNameLabel => 'اسم الهدف';

  @override
  String get goalNameHint => 'مثلًا: حذاء رياضي جديد';

  @override
  String get goalNameRequired => 'أدخل اسمًا لا يتجاوز 60 حرفًا.';

  @override
  String get goalTargetAmount => 'المبلغ المستهدف';

  @override
  String get goalTargetAmountInvalid => 'أدخل مبلغًا أكبر من صفر.';

  @override
  String get goalStartingAmount => 'ما ادّخرته بالفعل';

  @override
  String get goalStartingHint =>
      'أدخل فقط المبلغ الذي خصّصته للادخار بعيدًا عن الإنفاق اليومي.';

  @override
  String get goalStartingAmountInvalid => 'أدخل صفرًا أو مبلغًا موجبًا.';

  @override
  String get goalOptionalPlan => 'خطة الادخار (اختياري)';

  @override
  String get goalTargetDate => 'التاريخ المستهدف';

  @override
  String get goalDateUnset => 'التحديد لاحقًا';

  @override
  String get goalDateClear => 'إزالة التاريخ';

  @override
  String get goalProductLink => 'رابط المنتج';

  @override
  String get goalProductLinkHint => 'الصق رابط المنتج';

  @override
  String get goalPasteLink => 'لصق الرابط';

  @override
  String get goalOpenProduct => 'عرض المنتج';

  @override
  String get goalImportFromLink => 'جلب التفاصيل من الرابط';

  @override
  String get goalManualEntry => 'الإدخال يدويًا';

  @override
  String get goalPhotoRemove => 'إزالة الصورة';

  @override
  String get goalPriceReview =>
      'راجع الصورة والمبلغ. يمكنك إضافة تكلفة الشحن وتعديل المبلغ. لا يتحدّث السعر تلقائيًا.';

  @override
  String goalCurrencyMismatch(String currency) {
    return 'سعر المنتج بعملة $currency. أدخل المبلغ المستهدف بعملة التطبيق.';
  }

  @override
  String get goalSaved => 'حُفظ الهدف';

  @override
  String get goalSave => 'حفظ الهدف';

  @override
  String get goalDelete => 'حذف الهدف';

  @override
  String get goalDeleteTitle => 'حذف هذا الهدف؟';

  @override
  String get goalDeleteBody => 'سيُحذف الهدف فقط وستبقى سجلات دخلك ومصروفاتك.';

  @override
  String goalRemaining(String amount) {
    return 'المتبقي $amount';
  }

  @override
  String get goalReached => 'حقّقت هدفك!';

  @override
  String get goalRecordSavings => 'تسجيل مدخرات';

  @override
  String get goalProgressExplanation =>
      'يُحتسب مبلغ البداية والمدخرات المسجّلة منذ إنشاء الهدف والمبالغ التي أكّدتها عند إقفال الدورات. لا تُحوّل أي أموال.';

  @override
  String get goalBrowserTitle => 'التحقق من المنتج';

  @override
  String get goalBrowserInstructions =>
      'افتح المنتج ثم اضغط على الزر أدناه. إذا طلب المتجر إثبات الهوية فأكمل التحقق بنفسك.';

  @override
  String get goalBrowserRead => 'قراءة تفاصيل المنتج';

  @override
  String get goalBrowserManual => 'المتابعة يدويًا';

  @override
  String get goalBrowserLoading => 'جارٍ تحميل المتجر…';

  @override
  String get goalBrowserLoadFailed =>
      'تعذّر فتح الصفحة. حاول مجددًا أو أدخل البيانات يدويًا.';

  @override
  String get goalBrowserRetry => 'حاول مجددًا';

  @override
  String get goalBrowserVerification =>
      'يطلب المتجر التحقق. أكمل الخطوات بنفسك ثم أعد قراءة التفاصيل بعد ظهور المنتج.';

  @override
  String get goalBrowserNoProduct =>
      'لم نجد تفاصيل واضحة للمنتج. حاول من صفحة المنتج أو أدخلها يدويًا.';

  @override
  String get goalBrowserUnsupported =>
      'لا يمكن لهذا الجهاز فتح المتجر داخل التطبيق. يمكنك إدخال التفاصيل يدويًا.';

  @override
  String get goalInvalidLink => 'الصق رابط منتج صالحًا يبدأ بـ https://.';

  @override
  String get goalChooseType => 'ما نوع الهدف الذي تود إنشاءه؟';

  @override
  String get goalAmountType => 'ادّخار مبلغ';

  @override
  String get goalAmountTypeDescription =>
      'ادّخر للطوارئ أو لرحلة أو لأي هدف تختاره.';

  @override
  String get goalProductType => 'شراء منتج';

  @override
  String get goalProductTypeDescription => 'اجلب الصورة والسعر من رابط المنتج.';

  @override
  String get goalChangeType => 'تغيير نوع الهدف';

  @override
  String get goalAmountNameHint => 'مثلًا: صندوق طوارئ، مدخرات السفر';

  @override
  String get goalAmountIntro =>
      'يكفي إدخال الاسم والمبلغ المستهدف، دون صورة أو رابط.';

  @override
  String get goalCyclePopupTitle => 'إقفال هذه الدورة';

  @override
  String goalCycleLeftover(String amount) {
    return 'تبقّى لديك $amount!';
  }

  @override
  String goalCycleApplyTo(String name) {
    return 'هل تريد ادّخاره لهدف «$name»؟';
  }

  @override
  String get goalCurrentAmount => 'ما ادّخرته حتى الآن';

  @override
  String get goalAfterAmount => 'بعد الإضافة';

  @override
  String goalAllocateAll(String amount) {
    return 'ادّخار كامل المبلغ $amount';
  }

  @override
  String goalAllocateAmount(String amount) {
    return 'إضافة $amount إلى الهدف';
  }

  @override
  String get goalChangeAmount => 'تغيير المبلغ';

  @override
  String get goalLater => 'لاحقًا';

  @override
  String get goalAllocationNotice => 'سيُحدّث رصيد الهدف دون تحويل أموال.';

  @override
  String get goalNoGoalInvitation => 'تود بدء هدفك الأول بهذا المبلغ؟';

  @override
  String get goalNoGoalExamples => 'الطوارئ، السفر، شراء منتج';

  @override
  String get goalCreateAndAllocate => 'إنشاء هدف والادّخار';

  @override
  String get goalCreateThenConfirm =>
      'بعد إنشاء الهدف، أكّد المبلغ الذي تود إضافته.';

  @override
  String get goalAllocationAmount => 'المبلغ المراد ادّخاره الآن';

  @override
  String goalAllocationMaximum(String amount) {
    return 'يمكنك تسجيل مبلغ يصل إلى $amount';
  }

  @override
  String goalAllocationInvalid(String amount) {
    return 'أدخل مبلغًا أكبر من صفر ولا يتجاوز $amount.';
  }

  @override
  String goalAllocationSaved(String amount) {
    return 'أُضيف $amount إلى هدفك';
  }

  @override
  String get goalAllocateFromCycle => 'الادّخار للهدف';

  @override
  String goalCycleAllocated(String amount) {
    return 'المبلغ المسجّل للهدف: $amount';
  }

  @override
  String get goalCompleted => 'مكتمل';

  @override
  String get goalCompletionTitle => 'تحقّق الهدف';

  @override
  String goalCompletionHeadline(String name) {
    return 'حقّقت هدف «$name»!';
  }

  @override
  String get goalCompletionBody => 'وصلت إلى هدفك، خطوة ادّخار تلو الأخرى.';

  @override
  String get goalNewGoal => 'إنشاء هدف جديد';

  @override
  String get goalCompletionKept => 'يبقى هدفك المكتمل محفوظًا في السجل.';

  @override
  String get goalCompletedHistory => 'الأهداف المكتملة';

  @override
  String goalCompletedOn(String date) {
    return 'تحقّق في $date';
  }

  @override
  String get goalNoCompletedHistory => 'لا توجد أهداف مكتملة بعد.';

  @override
  String get goalCycleUnavailable => 'لا يوجد فائض لادّخاره من هذه الدورة.';

  @override
  String get goalNextGoalInvitation => 'هل تبدأ هدفك المقبل بالمبلغ المتبقي؟';

  @override
  String goalCardDaysLeft(int days) {
    final intl.NumberFormat daysNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String daysString = daysNumberFormat.format(days);

    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$daysString يومًا',
      few: '$daysString أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: 'اليوم',
    );
    return '$_temp0';
  }

  @override
  String goalCardUntil(String date, String amount) {
    return 'المتبقي $amount حتى $date';
  }

  @override
  String goalCardDatePassed(String date, String amount) {
    return 'مضى $date، المتبقي $amount';
  }

  @override
  String goalCardPerCycle(String date, String amount) {
    return '$amount لكل دورة حتى $date';
  }

  @override
  String get goalPurchaseAction => 'اشتريته';

  @override
  String get goalPurchaseTitle => 'اشتريته من مدخرات هدفي';

  @override
  String get goalPurchaseAmount => 'المبلغ المدفوع';

  @override
  String goalPurchaseAmountHelper(String amount) {
    return 'حتى $amount، وهو ما ادّخرته';
  }

  @override
  String get goalPurchaseRefreshPrice => 'قراءة سعر اليوم من الرابط';

  @override
  String goalPurchasePriceRead(String amount) {
    return 'سعر اليوم: $amount';
  }

  @override
  String get goalPurchasePriceMissing => 'لم نجد السعر. أدخله يدويًا.';

  @override
  String get goalPurchaseSaved => 'ما ادّخرته';

  @override
  String get goalPurchaseLeft => 'المتبقي';

  @override
  String get goalPurchaseOutsideBudget =>
      'دفعت من مدخراتك، لذلك يبقى مبلغ اليوم وميزانية الدورة كما هما.';

  @override
  String goalPurchaseTooMuch(String amount) {
    return 'ادّخرت $amount. سجّل أي مبلغ إضافي كمصروف عادي.';
  }

  @override
  String get goalPurchaseConfirm => 'تسجيل الشراء وإقفال الهدف';

  @override
  String get goalPurchaseConfirmNext => 'تسجيل الشراء وبدء هدف جديد بالباقي';

  @override
  String goalPurchaseRecorded(String name) {
    return 'سُجّل الشراء: $name';
  }

  @override
  String get goalPurchaseBadge => 'الهدف';

  @override
  String get csvTypeGoalPurchase => 'شراء من مدخرات الهدف';

  @override
  String goalCompletedPurchased(String amount) {
    return 'تم الشراء بمبلغ $amount';
  }

  @override
  String get goalCycleDetails => 'عرض ملخّص الدورة كاملًا';

  @override
  String get goalItemsType => 'عدة عناصر';

  @override
  String get goalItemsDescription => 'ادّخر لعدة مشتريات ضمن هدف واحد.';

  @override
  String get goalItemsTitle => 'قائمة المشتريات';

  @override
  String get goalItemAdd => 'إضافة عنصر';

  @override
  String get goalItemName => 'اسم العنصر';

  @override
  String get goalItemPrice => 'السعر المخطّط';

  @override
  String get goalItemsOrder => 'تغيير الترتيب';

  @override
  String get goalItemsOrderHint =>
      'تُخصّص المدخرات للعناصر من الأعلى إلى الأسفل.';

  @override
  String get goalItemReady => 'جاهز للشراء';

  @override
  String get goalItemWaiting => 'قيد الانتظار';

  @override
  String get goalItemPurchased => 'تم شراؤه';

  @override
  String get goalItemView => 'عرض المنتج';

  @override
  String get goalItemRecord => 'اشتريته';

  @override
  String get goalItemsRemainingFunds => 'رصيد الهدف المتبقي';

  @override
  String get goalItemsSpent => 'ما أُنفق بالفعل';

  @override
  String get goalItemsProgressHint => 'يشمل التقدّم المشتريات المكتملة.';

  @override
  String get goalItemsLedgerHint =>
      'سُجّل كمصروف من مدخرات الهدف. يبقى مبلغ اليوم وميزانية الدورة كما هما. لا حاجة لتسجيله مرة أخرى.';

  @override
  String get goalItemsViewLedger => 'عرض السجل';

  @override
  String get goalItemsManual => 'إدخال المبلغ يدويًا';

  @override
  String get goalItemRemoveTitle => 'إزالة هذا العنصر؟';

  @override
  String get goalItemRemoveBody => 'سيتغيّر إجمالي الهدف وتبقى المدخرات فيه.';

  @override
  String goalItemsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'عدد العناصر: $countString';
  }

  @override
  String goalItemsPurchasedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'عدد المشتريات: $countString';
  }

  @override
  String goalItemShort(String amount) {
    return 'المتبقي $amount';
  }

  @override
  String goalItemsTotal(String amount) {
    return 'إجمالي الهدف: $amount';
  }

  @override
  String get goalItemsAddRequired => 'أضف عنصرًا واحدًا على الأقل.';

  @override
  String goalItemsPurchaseSaved(String name) {
    return 'سُجّل الشراء: $name';
  }

  @override
  String goalItemsOriginalPrice(String amount) {
    return 'السعر المخطّط: $amount';
  }

  @override
  String get goalItemsPurchaseConfirm => 'تسجيل الشراء';

  @override
  String get goalItemsLimit => 'يمكن إضافة 100 عنصر لكل هدف.';

  @override
  String get goalItemMoveUp => 'نقل لأعلى';

  @override
  String get goalItemMoveDown => 'نقل لأسفل';

  @override
  String get releaseNote1020Goals =>
      'أضف عدة عناصر إلى هدف واحد، وحدّد ترتيبها وتابع مشترياتك والمبلغ المتبقي.';

  @override
  String get releaseNote1020Companion =>
      'تعرّف على الأكسولوتل وسجادة الغيوم. شاهد إعلانين لكل منهما لتحصل عليه دائمًا.';

  @override
  String get releaseNote1022Cycle =>
      'تعرض الرئيسية الآن أولاً ما تبقى لك في الشهر أو نصف الشهر أو الأسبوع. وما يمكنك إنفاقه اليوم يظهر وحده.';

  @override
  String get releaseNote1022Saved =>
      'عند حفظ مصروف أو دخل ترى كيف تغيّر مالك. وتختار إن كان الدخل يذهب إلى الميزانية أو إلى المدخرات.';

  @override
  String get releaseTourExpenseTitle => 'اعرف كم تبقّى لك\nبعد كل مصروف';

  @override
  String get releaseTourCoffee => 'فنجان قهوة';

  @override
  String get releaseTourExpenseHint => 'يظهر المبلغ المتبقي فور حفظ المصروف.';

  @override
  String get releaseTourSavingsTitle => 'اختر مصدر\nمدّخراتك';

  @override
  String releaseTourSavingsExample(String amount) {
    return 'مثال · عند ادّخار $amount';
  }

  @override
  String get releaseTourUnchanged => 'الميزانية كما هي';

  @override
  String get releaseTourMoneyDone => 'فهمت';

  @override
  String get releaseTourGoalsTitle => 'كل ما تتمنّاه\nفي هدف ادّخار واحد';

  @override
  String get releaseTourGoalsOrder => 'أضف العناصر واختر ترتيبها';

  @override
  String get releaseTourGoalsTrack => 'تابع مشترياتك والمبلغ المتبقي';

  @override
  String get releaseTourGoalsHint => 'أضف أول عنصر في «هدفي»';

  @override
  String get releaseTourCompanionTitle => 'رفيق جديد\nوغرفة أكثر دفئًا';

  @override
  String get releaseTourAxolotl => 'أكسولوتل، رفيق جديد';

  @override
  String get releaseTourCloudRug => 'سجادة الغيوم، زينة جديدة';

  @override
  String get releaseTourUnlockHint => 'شاهد إعلانين لكل عنصر لتحصل عليه دائمًا';

  @override
  String get releaseTourHeadphones => 'سمّاعات';

  @override
  String get releaseTourBook => 'كتاب';

  @override
  String get releaseTourBag => 'حقيبة ظهر';

  @override
  String get releaseTourNext => 'التالي';

  @override
  String get releaseTourView => 'عرض التحديث بالصور';

  @override
  String releaseTourPage(int page, int total) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'صفحة $pageString من $totalString';
  }

  @override
  String get dailyReminderTitle => 'كيف كان يومك؟';

  @override
  String get dailyReminderBody => 'هل نسجّل ما أنفقته؟';

  @override
  String get dailyReminderEncouragement => 'يكفي أن تسجّل مصروفًا واحدًا.';

  @override
  String get dailyReminderRecord => 'تسجيل اليوم';

  @override
  String get dailyReminderLater => 'لاحقًا';

  @override
  String get settingsDailyReminder => 'تذكير مسائي';

  @override
  String get settingsDailyReminderHint =>
      'الساعة 8:30 مساءً بالتوقيت المحلي. يُتخطّى التذكير إذا سجّلت حركة اليوم.';

  @override
  String get dailyReminderDenied => 'اسمح بإشعارات Sobrita في إعدادات هاتفك.';

  @override
  String get homeLeftMonthly => 'المتبقي هذا الشهر';

  @override
  String get homeLeftSemiMonthly => 'المتبقي في نصف الشهر هذا';

  @override
  String get homeLeftBiweekly => 'المتبقي في هذين الأسبوعين';

  @override
  String get homeLeftWeekly => 'المتبقي هذا الأسبوع';

  @override
  String homeLeftUntil(String date) {
    return 'المتبقي حتى $date';
  }

  @override
  String get homeLeftShortMonthly => 'هذا الشهر';

  @override
  String get homeLeftShortSemiMonthly => 'نصف الشهر';

  @override
  String get homeLeftShortBiweekly => 'أسبوعان';

  @override
  String get homeLeftShortWeekly => 'هذا الأسبوع';

  @override
  String homeLeftShortUntil(String date) {
    return 'حتى $date';
  }

  @override
  String homeBudgetSpent(String spent, String budget) {
    return 'أنفقت $spent من $budget';
  }

  @override
  String homeCycleEnds(String date, String days) {
    return 'حتى $date، $days';
  }

  @override
  String get homeTodayTile => 'يمكنك إنفاقه اليوم';

  @override
  String homeTodayLimitSpent(String limit, String spent) {
    return 'حدّ اليوم $limit، أنفقت $spent';
  }

  @override
  String homeTodayLimitOnly(String limit) {
    return 'حدّ اليوم $limit';
  }

  @override
  String homeTodayRefill(String amount) {
    return 'يعود إلى $amount غدًا';
  }

  @override
  String get homeTodayLastDay => 'تنتهي الدورة اليوم';

  @override
  String get homeSavedTile => 'مدخرات الدورة';

  @override
  String homeSavedGoal(String percent) {
    return '$percent٪ من هدفك';
  }

  @override
  String get homeSavedHint => 'دخل ادّخرته';

  @override
  String get homeSavedBothSources => 'ما ادّخرته في هذه الدورة';

  @override
  String homeProjectionPending(String date) {
    return 'يظهر تقدير نهاية الدورة ابتداءً من $date';
  }

  @override
  String get homeProjectionPendingWhy => 'بضعة أيام أخرى من التسجيل تجعله أدق.';

  @override
  String homeFixedPaid(String amount) {
    return 'مصاريف ثابتة دُفعت هذه الدورة: $amount';
  }

  @override
  String get homeNewCycleTitle => 'بدأت دورة جديدة';

  @override
  String homeNewCycleLeft(String amount) {
    return 'انتهت السابقة وتبقّى لديك $amount.';
  }

  @override
  String homeNewCycleOver(String amount) {
    return 'انتهت السابقة متجاوزةً الميزانية بمبلغ $amount.';
  }

  @override
  String savedExpenseToast(String amount) {
    return 'سُجّل مصروف بقيمة $amount';
  }

  @override
  String savedLeftChange(String label, String from, String to) {
    return '$label: من $from إلى $to';
  }

  @override
  String savedFixedSame(String amount) {
    return 'إنه مصروف ثابت، لذا يبقى المتبقي ($amount) كما هو';
  }

  @override
  String savedIncomeBudgetToast(String amount) {
    return 'أُضيف $amount إلى ميزانيتك';
  }

  @override
  String savedIncomeSavingsToast(String amount) {
    return 'ادّخرت $amount';
  }

  @override
  String budgetChange(String from, String to) {
    return 'الميزانية: من $from إلى $to';
  }

  @override
  String savingsChange(String from, String to) {
    return 'مدخرات الدورة: من $from إلى $to';
  }

  @override
  String goalPercentChange(String from, String to) {
    return 'الهدف: من $from٪ إلى $to٪';
  }

  @override
  String get registerAddToBudget => 'أضِفه إلى ميزانيتي';

  @override
  String get registerAddToBudgetHint => 'يزيد ما يمكنك إنفاقه هذه الدورة';

  @override
  String get registerPutInSavings => 'ادّخره';

  @override
  String get registerPutInSavingsHint =>
      'تبقى ميزانيتك كما هي ويذهب المبلغ إلى المدخرات';

  @override
  String get registerSaveIncome => 'تسجيل الدخل';

  @override
  String goalStartingSuggest(String amount) {
    return 'أضِف ما ادّخرته بالفعل هذه الدورة ($amount)';
  }

  @override
  String get savingsAmount => 'مبلغ الادخار';

  @override
  String get savingsSource => 'ما مصدر هذا المبلغ؟';

  @override
  String get savingsNew => 'دخل جديد';

  @override
  String get savingsNewHint => 'مال لم تسجّله بعد.';

  @override
  String get savingsBudget => 'الميزانية المتبقية';

  @override
  String get savingsBudgetHint => 'مال محسوب في ميزانيتك بالفعل.';

  @override
  String get savingsBudgetTransfer => 'ادخار من الميزانية';

  @override
  String get savingsAboveBudget => 'لا يمكنك ادخار أكثر مما تبقى في الميزانية.';

  @override
  String get savingsOutsideCycle =>
      'اختر تاريخًا ضمن الدورة الحالية للادخار من الميزانية.';

  @override
  String get savingsGoalChanged => 'تغيّر الهدف. افتحه مجددًا من شاشة هدفي.';

  @override
  String savingsBeforeGoal(String date) {
    return 'هذا التاريخ يسبق إنشاء الهدف ($date). لن يُحتسب المبلغ ضمن الهدف.';
  }

  @override
  String get savingsGeneral => 'تسجيل كادخار عام فقط';

  @override
  String get savingsChangeDate => 'تغيير التاريخ';

  @override
  String savingsSubmit(String amount, String goal) {
    return 'ادخار $amount لهدف $goal';
  }

  @override
  String get savingsBudgetSame => 'لن تتغيّر ميزانيتك.';

  @override
  String savingsBudgetDeduct(String amount) {
    return 'ستنخفض الميزانية المتبقية بمقدار $amount.';
  }

  @override
  String get savingsOtherCycle =>
      'هذا السجل يخص دورة أخرى. لن تتغيّر مدخرات الدورة الحالية.';
}

/// The translations for Arabic, as used in the United Arab Emirates (`ar_AE`).
class AppLocalizationsArAe extends AppLocalizationsAr {
  AppLocalizationsArAe() : super('ar_AE');
}

/// The translations for Arabic, as used in Saudi Arabia (`ar_SA`).
class AppLocalizationsArSa extends AppLocalizationsAr {
  AppLocalizationsArSa() : super('ar_SA');

  @override
  String xpRuleDaysUnderDailyLimit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'عدد الأيام ($countString) × ٥ نقاط خبرة';
  }

  @override
  String get xpRuleFirstSuccessfulCycle => 'مكافأة ٥٠ نقطة خبرة لمرة واحدة';

  @override
  String daysCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString يومًا',
      few: '$countString أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '٠ يوم',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCycleHelperSemiMonthly =>
      'موعدان شهريًا: يوم ١٥ وآخر يوم من الشهر.';

  @override
  String get releaseTourChristmasOffer =>
      'من ٣٠ نوفمبر إلى ٣١ ديسمبر ٢٠٢٦، احصل على أزياء عيد الميلاد الثلاثة عشر معًا مجانًا ودون إعلانات.';

  @override
  String get goalNameRequired => 'أدخل اسمًا لا يتجاوز ٦٠ حرفًا.';

  @override
  String get goalItemsLimit => 'يمكن إضافة ١٠٠ عنصر لكل هدف.';

  @override
  String get settingsDailyReminderHint =>
      'الساعة ٨:٣٠ مساءً بالتوقيت المحلي. يُتخطّى التذكير إذا سجّلت حركة اليوم.';
}
