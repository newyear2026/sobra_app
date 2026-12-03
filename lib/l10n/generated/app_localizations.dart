import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('ar', 'AE'),
    Locale('ar', 'SA'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
  ];

  /// No description provided for @exitAppTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cerrar la app?'**
  String get exitAppTitle;

  /// No description provided for @exitAppBody.
  ///
  /// In es, this message translates to:
  /// **'Nos vemos pronto.'**
  String get exitAppBody;

  /// No description provided for @exitAppAction.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get exitAppAction;

  /// No description provided for @startupTagline.
  ///
  /// In es, this message translates to:
  /// **'Pequeños registros,\ngrandes pasos.'**
  String get startupTagline;

  /// No description provided for @startupLoading.
  ///
  /// In es, this message translates to:
  /// **'Cargando…'**
  String get startupLoading;

  /// No description provided for @startupFailed.
  ///
  /// In es, this message translates to:
  /// **'No pudimos abrir Sobrita.\nInténtalo de nuevo.'**
  String get startupFailed;

  /// No description provided for @categoryFood.
  ///
  /// In es, this message translates to:
  /// **'Comida'**
  String get categoryFood;

  /// No description provided for @categoryTransport.
  ///
  /// In es, this message translates to:
  /// **'Transporte'**
  String get categoryTransport;

  /// No description provided for @categoryShopping.
  ///
  /// In es, this message translates to:
  /// **'Compras'**
  String get categoryShopping;

  /// No description provided for @categoryHome.
  ///
  /// In es, this message translates to:
  /// **'Hogar'**
  String get categoryHome;

  /// No description provided for @categoryServices.
  ///
  /// In es, this message translates to:
  /// **'Servicios'**
  String get categoryServices;

  /// No description provided for @categoryHealth.
  ///
  /// In es, this message translates to:
  /// **'Salud'**
  String get categoryHealth;

  /// No description provided for @categoryEducation.
  ///
  /// In es, this message translates to:
  /// **'Educación'**
  String get categoryEducation;

  /// No description provided for @categoryEntertainment.
  ///
  /// In es, this message translates to:
  /// **'Ocio'**
  String get categoryEntertainment;

  /// No description provided for @categoryPets.
  ///
  /// In es, this message translates to:
  /// **'Mascotas'**
  String get categoryPets;

  /// No description provided for @categoryOther.
  ///
  /// In es, this message translates to:
  /// **'Otros'**
  String get categoryOther;

  /// No description provided for @incomeKindSalary.
  ///
  /// In es, this message translates to:
  /// **'Mi pago de siempre'**
  String get incomeKindSalary;

  /// No description provided for @incomeKindExtra.
  ///
  /// In es, this message translates to:
  /// **'Ingreso extra'**
  String get incomeKindExtra;

  /// No description provided for @incomeKindCash.
  ///
  /// In es, this message translates to:
  /// **'Ingreso en efectivo'**
  String get incomeKindCash;

  /// No description provided for @incomeKindRefund.
  ///
  /// In es, this message translates to:
  /// **'Devolución'**
  String get incomeKindRefund;

  /// No description provided for @incomeAllocationCycle.
  ///
  /// In es, this message translates to:
  /// **'Este ciclo'**
  String get incomeAllocationCycle;

  /// No description provided for @incomeAllocationSavings.
  ///
  /// In es, this message translates to:
  /// **'Ahorro'**
  String get incomeAllocationSavings;

  /// No description provided for @payCycleSemiMonthly.
  ///
  /// In es, this message translates to:
  /// **'Quincenal'**
  String get payCycleSemiMonthly;

  /// No description provided for @payCycleBiweekly.
  ///
  /// In es, this message translates to:
  /// **'Cada 14 días'**
  String get payCycleBiweekly;

  /// No description provided for @payCycleMonthly.
  ///
  /// In es, this message translates to:
  /// **'Mensual'**
  String get payCycleMonthly;

  /// No description provided for @payCycleWeekly.
  ///
  /// In es, this message translates to:
  /// **'Semanal'**
  String get payCycleWeekly;

  /// No description provided for @payCycleIrregular.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha fija'**
  String get payCycleIrregular;

  /// No description provided for @cashResolutionExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto identificado'**
  String get cashResolutionExpense;

  /// No description provided for @cashResolutionIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingreso en efectivo'**
  String get cashResolutionIncome;

  /// No description provided for @cashResolutionTransfer.
  ///
  /// In es, this message translates to:
  /// **'Movimiento entre cuentas'**
  String get cashResolutionTransfer;

  /// No description provided for @cashResolutionCorrection.
  ///
  /// In es, this message translates to:
  /// **'Corrección del conteo'**
  String get cashResolutionCorrection;

  /// No description provided for @cashResolutionPending.
  ///
  /// In es, this message translates to:
  /// **'Diferencia por identificar'**
  String get cashResolutionPending;

  /// No description provided for @paymentMethodCash.
  ///
  /// In es, this message translates to:
  /// **'Efectivo'**
  String get paymentMethodCash;

  /// No description provided for @paymentMethodCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta'**
  String get paymentMethodCard;

  /// No description provided for @movementPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get movementPending;

  /// No description provided for @movementCashCount.
  ///
  /// In es, this message translates to:
  /// **'Conteo de efectivo'**
  String get movementCashCount;

  /// No description provided for @xpCashCountTitle.
  ///
  /// In es, this message translates to:
  /// **'Conteo de efectivo'**
  String get xpCashCountTitle;

  /// No description provided for @xpCashCountDetail.
  ///
  /// In es, this message translates to:
  /// **'Primer conteo con XP de la semana'**
  String get xpCashCountDetail;

  /// No description provided for @xpCycleInGreenSemiMonthly.
  ///
  /// In es, this message translates to:
  /// **'Cerraste la quincena en verde'**
  String get xpCycleInGreenSemiMonthly;

  /// No description provided for @xpCycleInGreenMonthly.
  ///
  /// In es, this message translates to:
  /// **'Cerraste el mes en verde'**
  String get xpCycleInGreenMonthly;

  /// No description provided for @xpCycleInGreenWeekly.
  ///
  /// In es, this message translates to:
  /// **'Cerraste la semana en verde'**
  String get xpCycleInGreenWeekly;

  /// No description provided for @xpCycleInGreenGeneric.
  ///
  /// In es, this message translates to:
  /// **'Cerraste el ciclo en verde'**
  String get xpCycleInGreenGeneric;

  /// No description provided for @xpCycleInGreenDetail.
  ///
  /// In es, this message translates to:
  /// **'Resultado del presupuesto al cerrar'**
  String get xpCycleInGreenDetail;

  /// How many days of a closed cycle stayed under the daily limit. Spanish and English both need a singular form here; a locale without plural agreement collapses the two cases.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{{count} día bajo tu límite} other{{count} días bajo tu límite}}'**
  String xpDaysUnderDailyLimitTitle(int count);

  /// No description provided for @xpDaysUnderDailyLimitDetail.
  ///
  /// In es, this message translates to:
  /// **'Calculado una sola vez al cerrar'**
  String get xpDaysUnderDailyLimitDetail;

  /// No description provided for @xpFirstSuccessfulCycleTitle.
  ///
  /// In es, this message translates to:
  /// **'Primer ciclo en verde'**
  String get xpFirstSuccessfulCycleTitle;

  /// No description provided for @xpFirstSuccessfulCycleDetail.
  ///
  /// In es, this message translates to:
  /// **'Bono de una sola vez'**
  String get xpFirstSuccessfulCycleDetail;

  /// The title of level 1, worn by the chosen companion.
  ///
  /// In es, this message translates to:
  /// **'{name} curioso'**
  String xpLevelTitle1(String name);

  /// The title of level 2; see xpLevelTitle1.
  ///
  /// In es, this message translates to:
  /// **'{name} ahorrador'**
  String xpLevelTitle2(String name);

  /// The title of level 3; see xpLevelTitle1.
  ///
  /// In es, this message translates to:
  /// **'{name} contador'**
  String xpLevelTitle3(String name);

  /// The title of level 4; see xpLevelTitle1.
  ///
  /// In es, this message translates to:
  /// **'{name} guardián'**
  String xpLevelTitle4(String name);

  /// The title of level 5; see xpLevelTitle1.
  ///
  /// In es, this message translates to:
  /// **'{name} maestro'**
  String xpLevelTitle5(String name);

  /// The title of level 6; see xpLevelTitle1.
  ///
  /// In es, this message translates to:
  /// **'{name} experto'**
  String xpLevelTitle6(String name);

  /// The title of level 7; see xpLevelTitle1.
  ///
  /// In es, this message translates to:
  /// **'{name} estratega'**
  String xpLevelTitle7(String name);

  /// The title of level 8; see xpLevelTitle1.
  ///
  /// In es, this message translates to:
  /// **'{name} próspero'**
  String xpLevelTitle8(String name);

  /// The title of level 9; see xpLevelTitle1.
  ///
  /// In es, this message translates to:
  /// **'{name} sabio'**
  String xpLevelTitle9(String name);

  /// The title of level 10; see xpLevelTitle1.
  ///
  /// In es, this message translates to:
  /// **'{name} leyenda'**
  String xpLevelTitle10(String name);

  /// Shown after settling closed cycles, when at least one of them earned XP.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Ciclo cerrado} other{{count} ciclos cerrados}}'**
  String xpNoticeCyclesClosedTitle(int count);

  /// No description provided for @xpNoticeCyclesClosedDetail.
  ///
  /// In es, this message translates to:
  /// **'XP acreditados automáticamente.'**
  String get xpNoticeCyclesClosedDetail;

  /// No description provided for @xpNoticeCashCountTitle.
  ///
  /// In es, this message translates to:
  /// **'Conteo de efectivo guardado'**
  String get xpNoticeCashCountTitle;

  /// No description provided for @xpNoticeCashCountDetail.
  ///
  /// In es, this message translates to:
  /// **'Primer conteo con XP de la semana.'**
  String get xpNoticeCashCountDetail;

  /// Headline of the celebration card shown once when the user reaches a new level.
  ///
  /// In es, this message translates to:
  /// **'¡NIVEL {level}!'**
  String xpLevelUpTitle(int level);

  /// No description provided for @xpLevelUpContinue.
  ///
  /// In es, this message translates to:
  /// **'Seguir'**
  String get xpLevelUpContinue;

  /// Shown inside the level-up card when that level grants collection items.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{¡Nuevo objeto desbloqueado!} other{¡{count} objetos nuevos desbloqueados!}}'**
  String xpLevelUpItemsUnlocked(int count);

  /// No description provided for @dailyMissionTitle.
  ///
  /// In es, this message translates to:
  /// **'Misión de hoy'**
  String get dailyMissionTitle;

  /// No description provided for @dailyMissionResetHint.
  ///
  /// In es, this message translates to:
  /// **'Cambian cada medianoche. No se acumulan.'**
  String get dailyMissionResetHint;

  /// No description provided for @dailyMissionProgress.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total} listas'**
  String dailyMissionProgress(int done, int total);

  /// No description provided for @dailyMissionAllDone.
  ///
  /// In es, this message translates to:
  /// **'¡Listas!'**
  String get dailyMissionAllDone;

  /// No description provided for @dailyMissionRecordTitle.
  ///
  /// In es, this message translates to:
  /// **'Registra un movimiento hoy'**
  String get dailyMissionRecordTitle;

  /// No description provided for @dailyMissionRecordHint.
  ///
  /// In es, this message translates to:
  /// **'Un gasto o un ingreso'**
  String get dailyMissionRecordHint;

  /// No description provided for @dailyMissionSameDayTitle.
  ///
  /// In es, this message translates to:
  /// **'Anótalo el mismo día'**
  String get dailyMissionSameDayTitle;

  /// No description provided for @dailyMissionSameDayHint.
  ///
  /// In es, this message translates to:
  /// **'El gasto y el registro, hoy'**
  String get dailyMissionSameDayHint;

  /// No description provided for @dailyMissionBudgetTitle.
  ///
  /// In es, this message translates to:
  /// **'Revisa tu presupuesto'**
  String get dailyMissionBudgetTitle;

  /// No description provided for @dailyMissionBudgetHint.
  ///
  /// In es, this message translates to:
  /// **'Abre la pestaña Presupuesto'**
  String get dailyMissionBudgetHint;

  /// No description provided for @dailyMissionNoteTitle.
  ///
  /// In es, this message translates to:
  /// **'Agrega una nota'**
  String get dailyMissionNoteTitle;

  /// No description provided for @dailyMissionNoteHint.
  ///
  /// In es, this message translates to:
  /// **'Un movimiento con nota'**
  String get dailyMissionNoteHint;

  /// No description provided for @dailyMissionReceiptTitle.
  ///
  /// In es, this message translates to:
  /// **'Guarda un recibo'**
  String get dailyMissionReceiptTitle;

  /// No description provided for @dailyMissionReceiptHint.
  ///
  /// In es, this message translates to:
  /// **'Adjunta la foto a un gasto'**
  String get dailyMissionReceiptHint;

  /// No description provided for @dailyMissionThreeTodayTitle.
  ///
  /// In es, this message translates to:
  /// **'Registra tres hoy'**
  String get dailyMissionThreeTodayTitle;

  /// No description provided for @dailyMissionThreeTodayHint.
  ///
  /// In es, this message translates to:
  /// **'{count} movimientos con fecha de hoy'**
  String dailyMissionThreeTodayHint(int count);

  /// No description provided for @dailyMissionDone.
  ///
  /// In es, this message translates to:
  /// **'Completada'**
  String get dailyMissionDone;

  /// No description provided for @dailyMissionPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get dailyMissionPending;

  /// No description provided for @dailyMissionReadyAt.
  ///
  /// In es, this message translates to:
  /// **'Listo · {time}'**
  String dailyMissionReadyAt(String time);

  /// No description provided for @dailyMissionBoardSummary.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total} listas · +{earned} XP de +{possible} XP hoy'**
  String dailyMissionBoardSummary(
    int done,
    int total,
    int earned,
    int possible,
  );

  /// No description provided for @dailyMissionXpDetail.
  ///
  /// In es, this message translates to:
  /// **'Misión completada'**
  String get dailyMissionXpDetail;

  /// No description provided for @xpRuleDailyMission.
  ///
  /// In es, this message translates to:
  /// **'Una vez al día; a medianoche empieza de nuevo'**
  String get xpRuleDailyMission;

  /// No description provided for @xpNoticeMissionTitle.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Misión lista} other{{count} misiones listas}}'**
  String xpNoticeMissionTitle(int count);

  /// No description provided for @xpNoticeMissionDetail.
  ///
  /// In es, this message translates to:
  /// **'XP por el hábito de hoy.'**
  String get xpNoticeMissionDetail;

  /// No description provided for @storeFailureGeneric.
  ///
  /// In es, this message translates to:
  /// **'No pudimos guardar el cambio. Vuelve a intentarlo.'**
  String get storeFailureGeneric;

  /// No description provided for @storeFailureBudgetBelowCycleIncome.
  ///
  /// In es, this message translates to:
  /// **'El total debe ser mayor que los ingresos asignados al ciclo.'**
  String get storeFailureBudgetBelowCycleIncome;

  /// No description provided for @storeFailureFutureMovement.
  ///
  /// In es, this message translates to:
  /// **'No se permiten movimientos futuros.'**
  String get storeFailureFutureMovement;

  /// No description provided for @storeFailureRestoreFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo restaurar el respaldo.'**
  String get storeFailureRestoreFailed;

  /// No description provided for @storeFailureOriginalNotKept.
  ///
  /// In es, this message translates to:
  /// **'No se pudo conservar el archivo original.'**
  String get storeFailureOriginalNotKept;

  /// No description provided for @storeFailureBackupNotSaved.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el respaldo.'**
  String get storeFailureBackupNotSaved;

  /// No description provided for @storeFailureSaveFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron guardar los datos.'**
  String get storeFailureSaveFailed;

  /// No description provided for @monthAbbr1.
  ///
  /// In es, this message translates to:
  /// **'ene'**
  String get monthAbbr1;

  /// No description provided for @monthAbbr2.
  ///
  /// In es, this message translates to:
  /// **'feb'**
  String get monthAbbr2;

  /// No description provided for @monthAbbr3.
  ///
  /// In es, this message translates to:
  /// **'mar'**
  String get monthAbbr3;

  /// No description provided for @monthAbbr4.
  ///
  /// In es, this message translates to:
  /// **'abr'**
  String get monthAbbr4;

  /// No description provided for @monthAbbr5.
  ///
  /// In es, this message translates to:
  /// **'may'**
  String get monthAbbr5;

  /// No description provided for @monthAbbr6.
  ///
  /// In es, this message translates to:
  /// **'jun'**
  String get monthAbbr6;

  /// No description provided for @monthAbbr7.
  ///
  /// In es, this message translates to:
  /// **'jul'**
  String get monthAbbr7;

  /// No description provided for @monthAbbr8.
  ///
  /// In es, this message translates to:
  /// **'ago'**
  String get monthAbbr8;

  /// No description provided for @monthAbbr9.
  ///
  /// In es, this message translates to:
  /// **'sep'**
  String get monthAbbr9;

  /// No description provided for @monthAbbr10.
  ///
  /// In es, this message translates to:
  /// **'oct'**
  String get monthAbbr10;

  /// No description provided for @monthAbbr11.
  ///
  /// In es, this message translates to:
  /// **'nov'**
  String get monthAbbr11;

  /// No description provided for @monthAbbr12.
  ///
  /// In es, this message translates to:
  /// **'dic'**
  String get monthAbbr12;

  /// A day and a month, as Sobra writes a date. {month} is one of the monthAbbr strings; the order is the locale's.
  ///
  /// In es, this message translates to:
  /// **'{day} {month}'**
  String dateShort(String day, String month);

  /// No description provided for @dateFull.
  ///
  /// In es, this message translates to:
  /// **'{day} {month} {year}'**
  String dateFull(String day, String month, String year);

  /// No description provided for @back.
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get back;

  /// No description provided for @reduceMotion.
  ///
  /// In es, this message translates to:
  /// **'Reducir movimiento'**
  String get reduceMotion;

  /// No description provided for @catMotionIdle.
  ///
  /// In es, this message translates to:
  /// **'El gato descansa tranquilo'**
  String get catMotionIdle;

  /// No description provided for @catMotionWalk.
  ///
  /// In es, this message translates to:
  /// **'El gato camina'**
  String get catMotionWalk;

  /// No description provided for @catMotionCalculate.
  ///
  /// In es, this message translates to:
  /// **'El gato hace cuentas'**
  String get catMotionCalculate;

  /// No description provided for @catMotionSaving.
  ///
  /// In es, this message translates to:
  /// **'El gato guarda monedas en la alcancía'**
  String get catMotionSaving;

  /// No description provided for @catMotionCelebrate.
  ///
  /// In es, this message translates to:
  /// **'El gato celebra contento'**
  String get catMotionCelebrate;

  /// No description provided for @catMotionConcern.
  ///
  /// In es, this message translates to:
  /// **'El gato muestra preocupación por el presupuesto'**
  String get catMotionConcern;

  /// No description provided for @characterRoleIdle.
  ///
  /// In es, this message translates to:
  /// **'El personaje descansa tranquilo'**
  String get characterRoleIdle;

  /// No description provided for @characterRoleActivity.
  ///
  /// In es, this message translates to:
  /// **'El personaje está en movimiento'**
  String get characterRoleActivity;

  /// No description provided for @characterRoleProcessing.
  ///
  /// In es, this message translates to:
  /// **'El personaje está haciendo cuentas'**
  String get characterRoleProcessing;

  /// No description provided for @characterRolePositive.
  ///
  /// In es, this message translates to:
  /// **'El personaje muestra un cambio positivo'**
  String get characterRolePositive;

  /// No description provided for @characterRoleSuccess.
  ///
  /// In es, this message translates to:
  /// **'El personaje celebra un logro'**
  String get characterRoleSuccess;

  /// No description provided for @characterRoleWarning.
  ///
  /// In es, this message translates to:
  /// **'El personaje muestra preocupación'**
  String get characterRoleWarning;

  /// No description provided for @today.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In es, this message translates to:
  /// **'Ayer'**
  String get yesterday;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @tabHome.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get tabHome;

  /// No description provided for @tabMovements.
  ///
  /// In es, this message translates to:
  /// **'Movim.'**
  String get tabMovements;

  /// No description provided for @tabRegister.
  ///
  /// In es, this message translates to:
  /// **'Registrar'**
  String get tabRegister;

  /// No description provided for @tabBudget.
  ///
  /// In es, this message translates to:
  /// **'Presup.'**
  String get tabBudget;

  /// No description provided for @tabSettings.
  ///
  /// In es, this message translates to:
  /// **'Mi Sobrita'**
  String get tabSettings;

  /// No description provided for @collectionTitle.
  ///
  /// In es, this message translates to:
  /// **'Colección'**
  String get collectionTitle;

  /// No description provided for @collectionSettingsValue.
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get collectionSettingsValue;

  /// No description provided for @collectionCharacters.
  ///
  /// In es, this message translates to:
  /// **'Personajes'**
  String get collectionCharacters;

  /// No description provided for @collectionItems.
  ///
  /// In es, this message translates to:
  /// **'Objetos'**
  String get collectionItems;

  /// No description provided for @collectionLevel.
  ///
  /// In es, this message translates to:
  /// **'NIVEL {level}'**
  String collectionLevel(int level);

  /// No description provided for @collectionOwnedCount.
  ///
  /// In es, this message translates to:
  /// **'{owned} de {total}'**
  String collectionOwnedCount(int owned, int total);

  /// No description provided for @collectionCharactersHint.
  ///
  /// In es, this message translates to:
  /// **'Reúne a quien te acompaña'**
  String get collectionCharactersHint;

  /// No description provided for @collectionItemsHint.
  ///
  /// In es, this message translates to:
  /// **'Reúne lo que va en tu espacio'**
  String get collectionItemsHint;

  /// No description provided for @collectionRooms.
  ///
  /// In es, this message translates to:
  /// **'Casas'**
  String get collectionRooms;

  /// No description provided for @collectionRoomsHint.
  ///
  /// In es, this message translates to:
  /// **'Elige dónde vive tu compañero'**
  String get collectionRoomsHint;

  /// No description provided for @collectionCharacterPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Personaje {number}'**
  String collectionCharacterPlaceholder(int number);

  /// No description provided for @collectionItemPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Objeto {number}'**
  String collectionItemPlaceholder(int number);

  /// No description provided for @collectionEquipped.
  ///
  /// In es, this message translates to:
  /// **'EQUIPADO'**
  String get collectionEquipped;

  /// No description provided for @collectionOwned.
  ///
  /// In es, this message translates to:
  /// **'OBTENIDO'**
  String get collectionOwned;

  /// No description provided for @collectionPlaceIt.
  ///
  /// In es, this message translates to:
  /// **'Colocarlo'**
  String get collectionPlaceIt;

  /// No description provided for @collectionBuy.
  ///
  /// In es, this message translates to:
  /// **'COMPRAR'**
  String get collectionBuy;

  /// No description provided for @collectionPricePending.
  ///
  /// In es, this message translates to:
  /// **'CONSULTANDO PRECIO'**
  String get collectionPricePending;

  /// No description provided for @collectionWatchAd.
  ///
  /// In es, this message translates to:
  /// **'VER ANUNCIO'**
  String get collectionWatchAd;

  /// No description provided for @collectionAdLoading.
  ///
  /// In es, this message translates to:
  /// **'PREPARANDO'**
  String get collectionAdLoading;

  /// No description provided for @collectionAdProgressLine.
  ///
  /// In es, this message translates to:
  /// **'{progress}/{target}'**
  String collectionAdProgressLine(int progress, int target);

  /// No description provided for @collectionAdUnlockDaily.
  ///
  /// In es, this message translates to:
  /// **'Mira anuncios de recompensa · {progress}/{target} · uno por día'**
  String collectionAdUnlockDaily(int progress, int target);

  /// No description provided for @collectionAdUnavailable.
  ///
  /// In es, this message translates to:
  /// **'SIN ANUNCIOS'**
  String get collectionAdUnavailable;

  /// No description provided for @collectionAdRetry.
  ///
  /// In es, this message translates to:
  /// **'REINTENTAR'**
  String get collectionAdRetry;

  /// No description provided for @collectionAdDailyCap.
  ///
  /// In es, this message translates to:
  /// **'LÍMITE DE HOY'**
  String get collectionAdDailyCap;

  /// No description provided for @collectionAdTomorrow.
  ///
  /// In es, this message translates to:
  /// **'SIGUE MAÑANA'**
  String get collectionAdTomorrow;

  /// No description provided for @collectionUnlockedNotice.
  ///
  /// In es, this message translates to:
  /// **'¡{name} es tuyo!'**
  String collectionUnlockedNotice(String name);

  /// No description provided for @collectionRoomUnlockedNotice.
  ///
  /// In es, this message translates to:
  /// **'¡Ya puedes mudarte a {name}!'**
  String collectionRoomUnlockedNotice(String name);

  /// No description provided for @collectionAdDismissedNotice.
  ///
  /// In es, this message translates to:
  /// **'Mira el anuncio completo para que cuente.'**
  String get collectionAdDismissedNotice;

  /// No description provided for @collectionPackOnly.
  ///
  /// In es, this message translates to:
  /// **'PAQUETE'**
  String get collectionPackOnly;

  /// No description provided for @collectionPackUnlock.
  ///
  /// In es, this message translates to:
  /// **'Viene en el paquete Los amigos de Michi. No se vende por separado.'**
  String get collectionPackUnlock;

  /// No description provided for @collectionSeePack.
  ///
  /// In es, this message translates to:
  /// **'VER PAQUETE'**
  String get collectionSeePack;

  /// No description provided for @packFriendNames.
  ///
  /// In es, this message translates to:
  /// **'Tranqui, Lana y Bandi'**
  String get packFriendNames;

  /// No description provided for @packIncludes.
  ///
  /// In es, this message translates to:
  /// **'INCLUYE'**
  String get packIncludes;

  /// No description provided for @packFriendsLine.
  ///
  /// In es, this message translates to:
  /// **'3 amigos para tu cuarto'**
  String get packFriendsLine;

  /// No description provided for @packNoAdsLine.
  ///
  /// In es, this message translates to:
  /// **'Sin anuncios generales'**
  String get packNoAdsLine;

  /// No description provided for @packOnceLine.
  ///
  /// In es, this message translates to:
  /// **'Pago único, para siempre'**
  String get packOnceLine;

  /// No description provided for @packBuy.
  ///
  /// In es, this message translates to:
  /// **'COMPRAR · {price}'**
  String packBuy(String price);

  /// No description provided for @collectionAlsoInPack.
  ///
  /// In es, this message translates to:
  /// **'También viene en Los amigos de Michi'**
  String get collectionAlsoInPack;

  /// No description provided for @packAlreadyOwned.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes a {names}. El paquete cuesta lo mismo.'**
  String packAlreadyOwned(String names);

  /// No description provided for @collectionGiftOnly.
  ///
  /// In es, this message translates to:
  /// **'REGALO'**
  String get collectionGiftOnly;

  /// No description provided for @collectionGiftUnlock.
  ///
  /// In es, this message translates to:
  /// **'Un regalo especial. No se vende.'**
  String get collectionGiftUnlock;

  /// No description provided for @collectionAdProgress.
  ///
  /// In es, this message translates to:
  /// **'ANUNCIO {progress}/{target}'**
  String collectionAdProgress(int progress, int target);

  /// No description provided for @collectionHowToGet.
  ///
  /// In es, this message translates to:
  /// **'CÓMO OBTENERLO'**
  String get collectionHowToGet;

  /// No description provided for @collectionAlreadyOwned.
  ///
  /// In es, this message translates to:
  /// **'Ya forma parte de tu colección.'**
  String get collectionAlreadyOwned;

  /// No description provided for @collectionIncludedUnlock.
  ///
  /// In es, this message translates to:
  /// **'Incluido desde el inicio.'**
  String get collectionIncludedUnlock;

  /// No description provided for @collectionPurchaseUnlock.
  ///
  /// In es, this message translates to:
  /// **'Compra única · {price}'**
  String collectionPurchaseUnlock(String price);

  /// No description provided for @collectionAdUnlock.
  ///
  /// In es, this message translates to:
  /// **'Mira anuncios de recompensa · {progress}/{target}'**
  String collectionAdUnlock(int progress, int target);

  /// No description provided for @collectionLevelUnlock.
  ///
  /// In es, this message translates to:
  /// **'Se desbloquea en el nivel {level}.'**
  String collectionLevelUnlock(int level);

  /// No description provided for @collectionStorePricePending.
  ///
  /// In es, this message translates to:
  /// **'precio de la tienda'**
  String get collectionStorePricePending;

  /// No description provided for @collectionPreviewActionNotice.
  ///
  /// In es, this message translates to:
  /// **'La compra y los anuncios se conectarán en una etapa posterior.'**
  String get collectionPreviewActionNotice;

  /// No description provided for @roomTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi casa'**
  String get roomTitle;

  /// No description provided for @roomOpen.
  ///
  /// In es, this message translates to:
  /// **'Abrir mi casa'**
  String get roomOpen;

  /// No description provided for @roomDecorate.
  ///
  /// In es, this message translates to:
  /// **'Decorar'**
  String get roomDecorate;

  /// No description provided for @roomDecorateTitle.
  ///
  /// In es, this message translates to:
  /// **'Decorar'**
  String get roomDecorateTitle;

  /// No description provided for @roomDone.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get roomDone;

  /// No description provided for @roomThemeCasaClara.
  ///
  /// In es, this message translates to:
  /// **'Casa clara'**
  String get roomThemeCasaClara;

  /// No description provided for @roomThemeCasaJardin.
  ///
  /// In es, this message translates to:
  /// **'Casa jardín'**
  String get roomThemeCasaJardin;

  /// No description provided for @roomThemeCasaDePlaya.
  ///
  /// In es, this message translates to:
  /// **'Casa de playa'**
  String get roomThemeCasaDePlaya;

  /// No description provided for @roomThemeCasaTorre.
  ///
  /// In es, this message translates to:
  /// **'Casa torre'**
  String get roomThemeCasaTorre;

  /// No description provided for @roomThemeCasaMontana.
  ///
  /// In es, this message translates to:
  /// **'Casa montaña'**
  String get roomThemeCasaMontana;

  /// No description provided for @roomThemeCasaInvernadero.
  ///
  /// In es, this message translates to:
  /// **'Casa invernadero'**
  String get roomThemeCasaInvernadero;

  /// No description provided for @roomChooseTheme.
  ///
  /// In es, this message translates to:
  /// **'Elige el ambiente de tu casa.'**
  String get roomChooseTheme;

  /// No description provided for @roomCatReaction.
  ///
  /// In es, this message translates to:
  /// **'¡Hoy lo hiciste muy bien!'**
  String get roomCatReaction;

  /// No description provided for @roomInstruction.
  ///
  /// In es, this message translates to:
  /// **'Elige un objeto y toca el lugar donde va.'**
  String get roomInstruction;

  /// No description provided for @roomCategoryRooms.
  ///
  /// In es, this message translates to:
  /// **'Casa'**
  String get roomCategoryRooms;

  /// No description provided for @roomCategoryFurniture.
  ///
  /// In es, this message translates to:
  /// **'Muebles'**
  String get roomCategoryFurniture;

  /// No description provided for @roomCategoryWallFloor.
  ///
  /// In es, this message translates to:
  /// **'Pared y piso'**
  String get roomCategoryWallFloor;

  /// No description provided for @roomCategoryProps.
  ///
  /// In es, this message translates to:
  /// **'Adornos'**
  String get roomCategoryProps;

  /// No description provided for @roomCategoryCharacters.
  ///
  /// In es, this message translates to:
  /// **'Personajes'**
  String get roomCategoryCharacters;

  /// No description provided for @roomCharacterInstruction.
  ///
  /// In es, this message translates to:
  /// **'Elige quién te acompaña.'**
  String get roomCharacterInstruction;

  /// No description provided for @roomMoreInCollection.
  ///
  /// In es, this message translates to:
  /// **'Ver más en la colección'**
  String get roomMoreInCollection;

  /// No description provided for @roomDefaultRug.
  ///
  /// In es, this message translates to:
  /// **'Tapete lavanda'**
  String get roomDefaultRug;

  /// No description provided for @roomFloorLamp.
  ///
  /// In es, this message translates to:
  /// **'Lámpara verde'**
  String get roomFloorLamp;

  /// No description provided for @roomTablePlant.
  ///
  /// In es, this message translates to:
  /// **'Planta de mesa'**
  String get roomTablePlant;

  /// No description provided for @roomWallFrame.
  ///
  /// In es, this message translates to:
  /// **'Cuadro'**
  String get roomWallFrame;

  /// No description provided for @roomRattanChair.
  ///
  /// In es, this message translates to:
  /// **'Sillón de ratán'**
  String get roomRattanChair;

  /// No description provided for @roomStandingLamp.
  ///
  /// In es, this message translates to:
  /// **'Lámpara de pie'**
  String get roomStandingLamp;

  /// No description provided for @roomWallClock.
  ///
  /// In es, this message translates to:
  /// **'Reloj de pared'**
  String get roomWallClock;

  /// No description provided for @roomLowCabinet.
  ///
  /// In es, this message translates to:
  /// **'Aparador bajo'**
  String get roomLowCabinet;

  /// No description provided for @roomSlimBookcase.
  ///
  /// In es, this message translates to:
  /// **'Estantería estrecha'**
  String get roomSlimBookcase;

  /// No description provided for @roomRoundSideTable.
  ///
  /// In es, this message translates to:
  /// **'Mesa auxiliar redonda'**
  String get roomRoundSideTable;

  /// No description provided for @roomPetBed.
  ///
  /// In es, this message translates to:
  /// **'Cama para mascota'**
  String get roomPetBed;

  /// No description provided for @roomSavingsJar.
  ///
  /// In es, this message translates to:
  /// **'Frasco de ahorros'**
  String get roomSavingsJar;

  /// No description provided for @roomWallShelf.
  ///
  /// In es, this message translates to:
  /// **'Repisa de pared'**
  String get roomWallShelf;

  /// No description provided for @roomShelfBooks.
  ///
  /// In es, this message translates to:
  /// **'Libros'**
  String get roomShelfBooks;

  /// No description provided for @roomTrailingPlant.
  ///
  /// In es, this message translates to:
  /// **'Planta colgante'**
  String get roomTrailingPlant;

  /// No description provided for @roomTerracottaPouf.
  ///
  /// In es, this message translates to:
  /// **'Puf terracota'**
  String get roomTerracottaPouf;

  /// No description provided for @roomBlueCreamRug.
  ///
  /// In es, this message translates to:
  /// **'Tapete azul y crema'**
  String get roomBlueCreamRug;

  /// No description provided for @roomCloudRug.
  ///
  /// In es, this message translates to:
  /// **'Tapete de nube'**
  String get roomCloudRug;

  /// No description provided for @roomLaunchSofa.
  ///
  /// In es, this message translates to:
  /// **'Sofá de terciopelo'**
  String get roomLaunchSofa;

  /// No description provided for @roomLaunchTv.
  ///
  /// In es, this message translates to:
  /// **'Tele de historias'**
  String get roomLaunchTv;

  /// No description provided for @roomIvorySofa.
  ///
  /// In es, this message translates to:
  /// **'Sofá marfil'**
  String get roomIvorySofa;

  /// No description provided for @roomBronzeLanternLamp.
  ///
  /// In es, this message translates to:
  /// **'Lámpara de bronce'**
  String get roomBronzeLanternLamp;

  /// No description provided for @launchGiftTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Llegó tu regalo de lanzamiento!'**
  String get launchGiftTitle;

  /// No description provided for @launchGiftBody.
  ///
  /// In es, this message translates to:
  /// **'Empezaste Sobrita a tiempo. El sofá y la tele ya son tuyos.'**
  String get launchGiftBody;

  /// No description provided for @launchGiftGoToRoom.
  ///
  /// In es, this message translates to:
  /// **'Ponerlos en mi casa'**
  String get launchGiftGoToRoom;

  /// No description provided for @launchGiftLater.
  ///
  /// In es, this message translates to:
  /// **'Después'**
  String get launchGiftLater;

  /// No description provided for @roomSuggestCabinet.
  ///
  /// In es, this message translates to:
  /// **'Ponlo junto a la pared izquierda. Toca el lugar marcado.'**
  String get roomSuggestCabinet;

  /// No description provided for @roomSuggestPetBed.
  ///
  /// In es, this message translates to:
  /// **'Ponla a la izquierda de tu compañero. Toca el lugar marcado.'**
  String get roomSuggestPetBed;

  /// No description provided for @roomSuggestSavingsJar.
  ///
  /// In es, this message translates to:
  /// **'Pon el frasco en un aparador, una mesa auxiliar o una repisa de pared. Añade uno primero si hace falta.'**
  String get roomSuggestSavingsJar;

  /// No description provided for @roomSuggestTablePlant.
  ///
  /// In es, this message translates to:
  /// **'Pon la planta en un aparador, una mesa auxiliar o una repisa de pared. Añade uno primero si hace falta.'**
  String get roomSuggestTablePlant;

  /// No description provided for @roomSuggestShelfProps.
  ///
  /// In es, this message translates to:
  /// **'Pon primero un aparador, una estantería o una repisa de pared y luego coloca el adorno encima.'**
  String get roomSuggestShelfProps;

  /// No description provided for @roomSuggestDeskLamp.
  ///
  /// In es, this message translates to:
  /// **'Pon la lámpara en un aparador, una mesa auxiliar o una repisa de pared. Añade uno primero si hace falta.'**
  String get roomSuggestDeskLamp;

  /// No description provided for @roomSuggestWallShelf.
  ///
  /// In es, this message translates to:
  /// **'Cuélgala en una pared libre. Toca un lugar marcado.'**
  String get roomSuggestWallShelf;

  /// No description provided for @roomSuggestPouf.
  ///
  /// In es, this message translates to:
  /// **'Equilibra la sala a la derecha. Toca el lugar marcado.'**
  String get roomSuggestPouf;

  /// No description provided for @roomSuggestBlueRug.
  ///
  /// In es, this message translates to:
  /// **'Ponlo debajo de tu compañero. Toca el lugar marcado.'**
  String get roomSuggestBlueRug;

  /// No description provided for @roomSaved.
  ///
  /// In es, this message translates to:
  /// **'Tu casa quedó guardada.'**
  String get roomSaved;

  /// No description provided for @roomPlaced.
  ///
  /// In es, this message translates to:
  /// **'Colocado'**
  String get roomPlaced;

  /// No description provided for @roomSurfaceWall.
  ///
  /// In es, this message translates to:
  /// **'Pared'**
  String get roomSurfaceWall;

  /// No description provided for @roomSurfaceFloor.
  ///
  /// In es, this message translates to:
  /// **'Piso'**
  String get roomSurfaceFloor;

  /// No description provided for @roomSurfaceTabletop.
  ///
  /// In es, this message translates to:
  /// **'Mesa'**
  String get roomSurfaceTabletop;

  /// No description provided for @roomSurfaceRug.
  ///
  /// In es, this message translates to:
  /// **'Tapete'**
  String get roomSurfaceRug;

  /// Screen-reader name of one place in the room while an item is being placed. The surface is one of roomSurfaceWall, roomSurfaceFloor, roomSurfaceTabletop or roomSurfaceRug.
  ///
  /// In es, this message translates to:
  /// **'{surface}, lugar {number}'**
  String roomSlotLabel(String surface, int number);

  /// Hint while an item that hangs on the wall is chosen; only the matching places are lit.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hay un lugar en la pared. Tócalo para colgarlo.} other{Hay {count} lugares en la pared. Toca dónde va.}}'**
  String roomPickWall(int count);

  /// No description provided for @roomPickFloor.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hay un lugar en el piso. Tócalo para ponerlo.} other{Hay {count} lugares en el piso. Toca dónde va.}}'**
  String roomPickFloor(int count);

  /// No description provided for @roomPickTabletop.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hay un lugar en la mesa. Tócalo para ponerlo.} other{Hay {count} lugares en la mesa. Toca dónde va.}}'**
  String roomPickTabletop(int count);

  /// No description provided for @roomPickRug.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hay un lugar para el tapete. Tócalo para ponerlo.} other{Hay {count} lugares para el tapete. Toca dónde va.}}'**
  String roomPickRug(int count);

  /// Hint while an item that fits more than one surface is chosen, such as a small plant that goes on a table or the floor.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Hay un lugar donde puede ir. Tócalo para ponerlo.} other{Hay {count} lugares donde puede ir. Toca dónde va.}}'**
  String roomPickAny(int count);

  /// No description provided for @roomMoveOrRemove.
  ///
  /// In es, this message translates to:
  /// **'Toca otro lugar para moverlo, o el suyo para quitarlo.'**
  String get roomMoveOrRemove;

  /// No description provided for @roomTapToRemove.
  ///
  /// In es, this message translates to:
  /// **'Toca su lugar otra vez para quitarlo.'**
  String get roomTapToRemove;

  /// No description provided for @xpHistoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu progreso'**
  String get xpHistoryTitle;

  /// No description provided for @xpTotal.
  ///
  /// In es, this message translates to:
  /// **'{count} XP totales'**
  String xpTotal(int count);

  /// No description provided for @xpMaxLevel.
  ///
  /// In es, this message translates to:
  /// **'Nivel máximo'**
  String get xpMaxLevel;

  /// No description provided for @xpRemaining.
  ///
  /// In es, this message translates to:
  /// **'Faltan {count} XP'**
  String xpRemaining(int count);

  /// No description provided for @xpHistoryHint.
  ///
  /// In es, this message translates to:
  /// **'El XP se acredita automáticamente. Cada fila conserva la razón y el cálculo, aunque cierres la app.'**
  String get xpHistoryHint;

  /// No description provided for @xpHistoryEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay XP'**
  String get xpHistoryEmptyTitle;

  /// No description provided for @xpHistoryEmptyMessage.
  ///
  /// In es, this message translates to:
  /// **'El primer conteo de efectivo de la semana y el cierre de tu ciclo aparecerán aquí.'**
  String get xpHistoryEmptyMessage;

  /// No description provided for @xpAmount.
  ///
  /// In es, this message translates to:
  /// **'+{count} XP'**
  String xpAmount(int count);

  /// No description provided for @xpSeeCalculation.
  ///
  /// In es, this message translates to:
  /// **'Ver cálculo'**
  String get xpSeeCalculation;

  /// No description provided for @xpCalculationTitle.
  ///
  /// In es, this message translates to:
  /// **'Cómo se calculó'**
  String get xpCalculationTitle;

  /// No description provided for @xpDetailCycle.
  ///
  /// In es, this message translates to:
  /// **'Ciclo'**
  String get xpDetailCycle;

  /// No description provided for @xpDetailBudget.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto'**
  String get xpDetailBudget;

  /// No description provided for @xpDetailSpent.
  ///
  /// In es, this message translates to:
  /// **'Gastado'**
  String get xpDetailSpent;

  /// No description provided for @xpDetailResult.
  ///
  /// In es, this message translates to:
  /// **'Resultado'**
  String get xpDetailResult;

  /// No description provided for @xpDetailRule.
  ///
  /// In es, this message translates to:
  /// **'Regla'**
  String get xpDetailRule;

  /// No description provided for @xpDetailCredited.
  ///
  /// In es, this message translates to:
  /// **'XP acreditado'**
  String get xpDetailCredited;

  /// No description provided for @xpRuleCashCount.
  ///
  /// In es, this message translates to:
  /// **'Máximo una vez por semana'**
  String get xpRuleCashCount;

  /// No description provided for @xpRuleCycleInGreen.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Recompensa normalizada por {count} día} other{Recompensa normalizada por {count} días}}'**
  String xpRuleCycleInGreen(int count);

  /// No description provided for @xpRuleDaysUnderDailyLimit.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{{count} día × 5 XP} other{{count} días × 5 XP}}'**
  String xpRuleDaysUnderDailyLimit(int count);

  /// No description provided for @xpRuleFirstSuccessfulCycle.
  ///
  /// In es, this message translates to:
  /// **'Bono único de 50 XP'**
  String get xpRuleFirstSuccessfulCycle;

  /// No description provided for @recoveryNotYet.
  ///
  /// In es, this message translates to:
  /// **'No pudimos recuperar los datos todavía.'**
  String get recoveryNotYet;

  /// No description provided for @recoveryStartFreshQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Empezar de nuevo?'**
  String get recoveryStartFreshQuestion;

  /// No description provided for @recoveryStartFreshBody.
  ///
  /// In es, this message translates to:
  /// **'Conservaremos una copia del archivo original antes de crear datos nuevos.'**
  String get recoveryStartFreshBody;

  /// No description provided for @recoveryStartFresh.
  ///
  /// In es, this message translates to:
  /// **'Empezar de nuevo'**
  String get recoveryStartFresh;

  /// No description provided for @recoveryTitle.
  ///
  /// In es, this message translates to:
  /// **'No pudimos leer tus datos'**
  String get recoveryTitle;

  /// No description provided for @recoveryOriginalKept.
  ///
  /// In es, this message translates to:
  /// **'El archivo original sigue guardado. No lo reemplazamos ni borramos.'**
  String get recoveryOriginalKept;

  /// No description provided for @recoveryOptions.
  ///
  /// In es, this message translates to:
  /// **'Puedes reintentar, usar el respaldo o exportar el archivo para conservarlo.'**
  String get recoveryOptions;

  /// No description provided for @recoveryRetrying.
  ///
  /// In es, this message translates to:
  /// **'Reintentando…'**
  String get recoveryRetrying;

  /// No description provided for @recoveryRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get recoveryRetry;

  /// No description provided for @recoveryUseBackup.
  ///
  /// In es, this message translates to:
  /// **'Usar respaldo'**
  String get recoveryUseBackup;

  /// No description provided for @recoveryExport.
  ///
  /// In es, this message translates to:
  /// **'Exportar archivo'**
  String get recoveryExport;

  /// No description provided for @recoveryExported.
  ///
  /// In es, this message translates to:
  /// **'Archivo original copiado.'**
  String get recoveryExported;

  /// No description provided for @settingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi Sobrita'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get settingsLanguage;

  /// Asked before switching currency. Nothing is converted, so the user has to know the figures keep their numbers and only change their label.
  ///
  /// In es, this message translates to:
  /// **'¿Cambiar a {code}?'**
  String currencyChangeTitle(String code);

  /// No description provided for @currencyChangeBody.
  ///
  /// In es, this message translates to:
  /// **'Tus montos no se convierten: {example} seguirá siendo {converted}. Solo cambia la etiqueta.'**
  String currencyChangeBody(String example, String converted);

  /// No description provided for @currencyChangeConfirm.
  ///
  /// In es, this message translates to:
  /// **'Cambiar etiqueta'**
  String get currencyChangeConfirm;

  /// No description provided for @currencyRegionAmericas.
  ///
  /// In es, this message translates to:
  /// **'América'**
  String get currencyRegionAmericas;

  /// No description provided for @currencyRegionEurope.
  ///
  /// In es, this message translates to:
  /// **'Europa'**
  String get currencyRegionEurope;

  /// No description provided for @currencyRegionMiddleEast.
  ///
  /// In es, this message translates to:
  /// **'Oriente Medio'**
  String get currencyRegionMiddleEast;

  /// No description provided for @currencyAed.
  ///
  /// In es, this message translates to:
  /// **'Dírham de los Emiratos'**
  String get currencyAed;

  /// No description provided for @currencySar.
  ///
  /// In es, this message translates to:
  /// **'Riyal saudí'**
  String get currencySar;

  /// No description provided for @currencyRegionAsiaPacific.
  ///
  /// In es, this message translates to:
  /// **'Asia y Oceanía'**
  String get currencyRegionAsiaPacific;

  /// No description provided for @settingsCurrency.
  ///
  /// In es, this message translates to:
  /// **'Moneda'**
  String get settingsCurrency;

  /// No description provided for @settingsBudgetCycle.
  ///
  /// In es, this message translates to:
  /// **'Ciclo de presupuesto'**
  String get settingsBudgetCycle;

  /// No description provided for @settingsCountDay.
  ///
  /// In es, this message translates to:
  /// **'Día de conteo'**
  String get settingsCountDay;

  /// No description provided for @settingsReduceMotionHint.
  ///
  /// In es, this message translates to:
  /// **'Se activa solo si tu teléfono ya lo pide.'**
  String get settingsReduceMotionHint;

  /// No description provided for @settingsQuickEntry.
  ///
  /// In es, this message translates to:
  /// **'Acceso rápido'**
  String get settingsQuickEntry;

  /// No description provided for @settingsQuickEntryHint.
  ///
  /// In es, this message translates to:
  /// **'Muestra Ingreso y Gasto en la pantalla bloqueada.'**
  String get settingsQuickEntryHint;

  /// No description provided for @quickEntryQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Qué quieres registrar?'**
  String get quickEntryQuestion;

  /// No description provided for @quickEntryDenied.
  ///
  /// In es, this message translates to:
  /// **'Permite las notificaciones de Sobrita para activar el acceso rápido.'**
  String get quickEntryDenied;

  /// No description provided for @widgetTodayLeft.
  ///
  /// In es, this message translates to:
  /// **'Hoy te queda'**
  String get widgetTodayLeft;

  /// No description provided for @widgetCycleBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo'**
  String get widgetCycleBalance;

  /// No description provided for @widgetOpenApp.
  ///
  /// In es, this message translates to:
  /// **'Abre Sobrita'**
  String get widgetOpenApp;

  /// No description provided for @widgetRegisterExpense.
  ///
  /// In es, this message translates to:
  /// **'Registrar gasto'**
  String get widgetRegisterExpense;

  /// No description provided for @settingsBackup.
  ///
  /// In es, this message translates to:
  /// **'Respaldo de datos'**
  String get settingsBackup;

  /// No description provided for @settingsCopy.
  ///
  /// In es, this message translates to:
  /// **'Copiar'**
  String get settingsCopy;

  /// No description provided for @settingsBackupCopied.
  ///
  /// In es, this message translates to:
  /// **'Respaldo copiado al portapapeles.'**
  String get settingsBackupCopied;

  /// No description provided for @settingsBackupCopyFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo copiar el respaldo. Vuelve a intentarlo.'**
  String get settingsBackupCopyFailed;

  /// No description provided for @settingsRestorePurchases.
  ///
  /// In es, this message translates to:
  /// **'Restaurar compras'**
  String get settingsRestorePurchases;

  /// No description provided for @settingsAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta de Google'**
  String get settingsAccount;

  /// No description provided for @settingsAccountConnect.
  ///
  /// In es, this message translates to:
  /// **'Conectar'**
  String get settingsAccountConnect;

  /// No description provided for @settingsRestore.
  ///
  /// In es, this message translates to:
  /// **'Restaurar'**
  String get settingsRestore;

  /// No description provided for @purchaseRestored.
  ///
  /// In es, this message translates to:
  /// **'Listo. Tus compras volvieron.'**
  String get purchaseRestored;

  /// No description provided for @purchaseFailureStoreUnavailable.
  ///
  /// In es, this message translates to:
  /// **'La tienda no está disponible ahora. Inténtalo más tarde.'**
  String get purchaseFailureStoreUnavailable;

  /// No description provided for @purchaseFailureRejected.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la compra. No se te cobró nada.'**
  String get purchaseFailureRejected;

  /// No description provided for @purchaseFailureDeliveryNotSaved.
  ///
  /// In es, this message translates to:
  /// **'Tu compra llegó, pero no se pudo guardar. Se aplicará la próxima vez que abras Sobrita.'**
  String get purchaseFailureDeliveryNotSaved;

  /// No description provided for @purchaseFailureNothingToRestore.
  ///
  /// In es, this message translates to:
  /// **'No encontramos compras en esta cuenta.'**
  String get purchaseFailureNothingToRestore;

  /// No description provided for @collectionPurchasing.
  ///
  /// In es, this message translates to:
  /// **'COMPRANDO…'**
  String get collectionPurchasing;

  /// No description provided for @settingsXpPreview.
  ///
  /// In es, this message translates to:
  /// **'Vista previa XP'**
  String get settingsXpPreview;

  /// No description provided for @settingsDesign.
  ///
  /// In es, this message translates to:
  /// **'Diseño'**
  String get settingsDesign;

  /// No description provided for @settingsStorageNote.
  ///
  /// In es, this message translates to:
  /// **'Tus datos se guardan en este dispositivo. No se necesita una cuenta para usar Sobrita.'**
  String get settingsStorageNote;

  /// No description provided for @settingsSectionShop.
  ///
  /// In es, this message translates to:
  /// **'Tienda'**
  String get settingsSectionShop;

  /// No description provided for @settingsPackName.
  ///
  /// In es, this message translates to:
  /// **'Los amigos de Michi'**
  String get settingsPackName;

  /// No description provided for @settingsPackHint.
  ///
  /// In es, this message translates to:
  /// **'Tranqui, Lana y Bandi. También quita los anuncios generales.'**
  String get settingsPackHint;

  /// No description provided for @settingsOwned.
  ///
  /// In es, this message translates to:
  /// **'Ya lo tienes'**
  String get settingsOwned;

  /// No description provided for @settingsShopRestoreNote.
  ///
  /// In es, this message translates to:
  /// **'Las compras se guardan en tu cuenta de la tienda. Puedes recuperarlas al reinstalar.'**
  String get settingsShopRestoreNote;

  /// No description provided for @settlementTitle.
  ///
  /// In es, this message translates to:
  /// **'Cierre de este ciclo'**
  String get settlementTitle;

  /// No description provided for @settlementSpent.
  ///
  /// In es, this message translates to:
  /// **'Gastado'**
  String get settlementSpent;

  /// No description provided for @settlementLeft.
  ///
  /// In es, this message translates to:
  /// **'Sobrante'**
  String get settlementLeft;

  /// No description provided for @settlementOver.
  ///
  /// In es, this message translates to:
  /// **'Pasaste'**
  String get settlementOver;

  /// No description provided for @settlementAverage.
  ///
  /// In es, this message translates to:
  /// **'Promedio diario'**
  String get settlementAverage;

  /// No description provided for @settlementContinue.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get settlementContinue;

  /// No description provided for @settlementCtaTitle.
  ///
  /// In es, this message translates to:
  /// **'Ir por un adorno especial'**
  String get settlementCtaTitle;

  /// No description provided for @settlementCtaAction.
  ///
  /// In es, this message translates to:
  /// **'Ver colección'**
  String get settlementCtaAction;

  /// No description provided for @settingsSectionBudget.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto'**
  String get settingsSectionBudget;

  /// No description provided for @settingsSectionScreen.
  ///
  /// In es, this message translates to:
  /// **'Pantalla'**
  String get settingsSectionScreen;

  /// No description provided for @settingsSectionData.
  ///
  /// In es, this message translates to:
  /// **'Datos'**
  String get settingsSectionData;

  /// No description provided for @settingsSectionPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Privacidad'**
  String get settingsSectionPrivacy;

  /// No description provided for @settingsAdPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Privacidad de anuncios'**
  String get settingsAdPrivacy;

  /// No description provided for @settingsAdPrivacyValue.
  ///
  /// In es, this message translates to:
  /// **'Administrar'**
  String get settingsAdPrivacyValue;

  /// No description provided for @settingsAdPrivacyFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron abrir las opciones de privacidad. Inténtalo de nuevo.'**
  String get settingsAdPrivacyFailed;

  /// Groups the debug design gallery, which is not data and does not belong beside the backup row.
  ///
  /// In es, this message translates to:
  /// **'Diseño'**
  String get settingsSectionDesign;

  /// The light history line under the profile card's name: how much the ledger has accumulated, without repeating the money figures the home screen already carries.
  ///
  /// In es, this message translates to:
  /// **'{movements, plural, =1{1 movimiento} other{{movements} movimientos}} · {days, plural, =1{1 día con Sobrita} other{{days} días con Sobrita}}'**
  String settingsProfileStats(int movements, int days);

  /// The language setting that follows the phone. The names of the languages themselves are not translated — a reader looks for their own language written in it.
  ///
  /// In es, this message translates to:
  /// **'Automático'**
  String get languageAutomatic;

  /// No description provided for @languageAutomaticHint.
  ///
  /// In es, this message translates to:
  /// **'Sigue tu teléfono'**
  String get languageAutomaticHint;

  /// No description provided for @transactionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Movimientos'**
  String get transactionsTitle;

  /// No description provided for @dailySpendTitle.
  ///
  /// In es, this message translates to:
  /// **'Gasto por día'**
  String get dailySpendTitle;

  /// The line across the daily chart: what one day of the cycle is worth.
  ///
  /// In es, this message translates to:
  /// **'Límite de {amount} al día'**
  String dailySpendLimit(String amount);

  /// The caption under the spending chart when no budget has been set, so there is no daily limit line to name.
  ///
  /// In es, this message translates to:
  /// **'Este ciclo {amount}'**
  String dailySpendCycleTotal(String amount);

  /// No description provided for @dailyIncomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Ingreso por día'**
  String get dailyIncomeTitle;

  /// The caption under the income chart: what came in during this cycle. Income has no daily limit line.
  ///
  /// In es, this message translates to:
  /// **'Este ciclo {amount}'**
  String dailyIncomeCycleTotal(String amount);

  /// No description provided for @transactionsEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay movimientos'**
  String get transactionsEmptyTitle;

  /// No description provided for @transactionsEmptyMessage.
  ///
  /// In es, this message translates to:
  /// **'Registra tu primer gasto y aquí verás el resumen del ciclo.'**
  String get transactionsEmptyMessage;

  /// No description provided for @transactionsEmptyExpensesTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay gastos'**
  String get transactionsEmptyExpensesTitle;

  /// No description provided for @transactionsEmptyExpensesMessage.
  ///
  /// In es, this message translates to:
  /// **'Registra un gasto y aquí verás el día a día.'**
  String get transactionsEmptyExpensesMessage;

  /// No description provided for @transactionsEmptyIncomesTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay ingresos'**
  String get transactionsEmptyIncomesTitle;

  /// No description provided for @transactionsEmptyIncomesMessage.
  ///
  /// In es, this message translates to:
  /// **'Registra un ingreso y aquí verás el día a día.'**
  String get transactionsEmptyIncomesMessage;

  /// No description provided for @transactionsExpensePinned.
  ///
  /// In es, this message translates to:
  /// **'Este gasto viene de un conteo de efectivo. Vuelve a contar para corregirlo.'**
  String get transactionsExpensePinned;

  /// No description provided for @transactionsIncomePinned.
  ///
  /// In es, this message translates to:
  /// **'Este ingreso viene de un conteo de efectivo. Vuelve a contar para corregirlo.'**
  String get transactionsIncomePinned;

  /// No description provided for @transactionsExpenseDeleted.
  ///
  /// In es, this message translates to:
  /// **'Movimiento eliminado.'**
  String get transactionsExpenseDeleted;

  /// No description provided for @transactionsIncomeDeleted.
  ///
  /// In es, this message translates to:
  /// **'Ingreso eliminado.'**
  String get transactionsIncomeDeleted;

  /// No description provided for @undo.
  ///
  /// In es, this message translates to:
  /// **'Deshacer'**
  String get undo;

  /// No description provided for @edit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// No description provided for @identifyDifference.
  ///
  /// In es, this message translates to:
  /// **'Identificar diferencia'**
  String get identifyDifference;

  /// No description provided for @editMovement.
  ///
  /// In es, this message translates to:
  /// **'Editar movimiento'**
  String get editMovement;

  /// No description provided for @editIncome.
  ///
  /// In es, this message translates to:
  /// **'Editar ingreso'**
  String get editIncome;

  /// No description provided for @editPaidDate.
  ///
  /// In es, this message translates to:
  /// **'Día en que lo pagaste'**
  String get editPaidDate;

  /// A fixed-expense payment whose paid date can move. {date} is the due date it settles, written short.
  ///
  /// In es, this message translates to:
  /// **'Sigue contando como el pago del {date}.'**
  String editFixedOccurrence(String date);

  /// No description provided for @amount.
  ///
  /// In es, this message translates to:
  /// **'Monto'**
  String get amount;

  /// No description provided for @editPendingHint.
  ///
  /// In es, this message translates to:
  /// **'El monto viene de tu conteo de efectivo. Puedes cambiar la categoría y la nota.'**
  String get editPendingHint;

  /// No description provided for @category.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get category;

  /// No description provided for @note.
  ///
  /// In es, this message translates to:
  /// **'Nota'**
  String get note;

  /// No description provided for @noteExample.
  ///
  /// In es, this message translates to:
  /// **'Ej. Tacos'**
  String get noteExample;

  /// No description provided for @replacesPendingHint.
  ///
  /// In es, this message translates to:
  /// **'Esto reemplaza el ajuste pendiente. No suma otro gasto.'**
  String get replacesPendingHint;

  /// No description provided for @saveWithoutDuplicating.
  ///
  /// In es, this message translates to:
  /// **'Guardar sin duplicar'**
  String get saveWithoutDuplicating;

  /// No description provided for @saveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get saveChanges;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @budget.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto'**
  String get budget;

  /// No description provided for @spent.
  ///
  /// In es, this message translates to:
  /// **'Gastado'**
  String get spent;

  /// No description provided for @appName.
  ///
  /// In es, this message translates to:
  /// **'Sobrita'**
  String get appName;

  /// No description provided for @homeCycleBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo del ciclo'**
  String get homeCycleBalance;

  /// No description provided for @homeTodayLeft.
  ///
  /// In es, this message translates to:
  /// **'Hoy te queda'**
  String get homeTodayLeft;

  /// No description provided for @homeOverBudget.
  ///
  /// In es, this message translates to:
  /// **'Te pasaste del presupuesto de {budget} de este ciclo'**
  String homeOverBudget(String budget);

  /// No description provided for @homeFirstQuestLabel.
  ///
  /// In es, this message translates to:
  /// **'Primera misión'**
  String get homeFirstQuestLabel;

  /// No description provided for @homeBudgetQuestBody.
  ///
  /// In es, this message translates to:
  /// **'Ponle un presupuesto y te digo cuánto puedes gastar cada día.'**
  String get homeBudgetQuestBody;

  /// No description provided for @homeCycleProgress.
  ///
  /// In es, this message translates to:
  /// **'Avance del ciclo'**
  String get homeCycleProgress;

  /// No description provided for @daysCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{{count} día} other{{count} días}}'**
  String daysCount(int count);

  /// No description provided for @homeCashEstimated.
  ///
  /// In es, this message translates to:
  /// **'Efectivo estimado'**
  String get homeCashEstimated;

  /// No description provided for @homeCashUnset.
  ///
  /// In es, this message translates to:
  /// **'Efectivo sin configurar'**
  String get homeCashUnset;

  /// No description provided for @homeLastCount.
  ///
  /// In es, this message translates to:
  /// **'Último conteo: {amount}'**
  String homeLastCount(String amount);

  /// No description provided for @homeFirstCountHint.
  ///
  /// In es, this message translates to:
  /// **'Haz un primer conteo para empezar.'**
  String get homeFirstCountHint;

  /// No description provided for @homeRecentMovements.
  ///
  /// In es, this message translates to:
  /// **'Movimientos recientes'**
  String get homeRecentMovements;

  /// No description provided for @homeSeeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todos'**
  String get homeSeeAll;

  /// No description provided for @homeGoingWell.
  ///
  /// In es, this message translates to:
  /// **'Vas muy bien'**
  String get homeGoingWell;

  /// No description provided for @homeAdjustCalmly.
  ///
  /// In es, this message translates to:
  /// **'Ajustemos con calma'**
  String get homeAdjustCalmly;

  /// No description provided for @budgetTitle.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto'**
  String get budgetTitle;

  /// No description provided for @budgetCycleTotal.
  ///
  /// In es, this message translates to:
  /// **'Total del ciclo'**
  String get budgetCycleTotal;

  /// No description provided for @budgetTotal.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto total'**
  String get budgetTotal;

  /// No description provided for @budgetNotSetTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay presupuesto'**
  String get budgetNotSetTitle;

  /// No description provided for @budgetNotSetBody.
  ///
  /// In es, this message translates to:
  /// **'Defínelo y calculamos cuánto puedes gastar cada día.'**
  String get budgetNotSetBody;

  /// No description provided for @budgetSetAction.
  ///
  /// In es, this message translates to:
  /// **'Definir presupuesto'**
  String get budgetSetAction;

  /// No description provided for @budgetTooLow.
  ///
  /// In es, this message translates to:
  /// **'El total debe ser mayor que los ingresos asignados al ciclo ({allocated}).'**
  String budgetTooLow(String allocated);

  /// How much of the cycle's budget is already gone. Shown beside the ring, and in the danger colour once it passes 100.
  ///
  /// In es, this message translates to:
  /// **'{percent}% del presupuesto'**
  String budgetSpentShare(int percent);

  /// No description provided for @budgetRingSpent.
  ///
  /// In es, this message translates to:
  /// **'Gastado {amount}'**
  String budgetRingSpent(String amount);

  /// No description provided for @budgetRingLeft.
  ///
  /// In es, this message translates to:
  /// **'Queda {amount}'**
  String budgetRingLeft(String amount);

  /// A category's share of everything spent this cycle, shown next to its name.
  ///
  /// In es, this message translates to:
  /// **'{percent}%'**
  String budgetCategoryShare(int percent);

  /// No description provided for @cycleHistoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Ciclos anteriores'**
  String get cycleHistoryTitle;

  /// How many of the closed cycles stayed inside their budget.
  ///
  /// In es, this message translates to:
  /// **'{total, plural, =1{{green} de {total} ciclo en verde} other{{green} de {total} ciclos en verde}}'**
  String cycleHistorySummary(int green, int total);

  /// No description provided for @cycleHistoryAmounts.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto {budget} · Gastado {spent}'**
  String cycleHistoryAmounts(String budget, String spent);

  /// No description provided for @cycleHistoryEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no se ha cerrado ningún ciclo.'**
  String get cycleHistoryEmpty;

  /// No description provided for @cycleHistoryAverage.
  ///
  /// In es, this message translates to:
  /// **'Promedio diario {amount}'**
  String cycleHistoryAverage(String amount);

  /// No description provided for @cycleHistoryAveragePending.
  ///
  /// In es, this message translates to:
  /// **'Promedio diario · reuniendo datos'**
  String get cycleHistoryAveragePending;

  /// No description provided for @budgetChangedTitle.
  ///
  /// In es, this message translates to:
  /// **'Cambiaste tu presupuesto'**
  String get budgetChangedTitle;

  /// No description provided for @budgetChangedBody.
  ///
  /// In es, this message translates to:
  /// **'¿Qué hacemos con los límites por categoría? Al ajustarlos, cada uno cambia en la misma proporción y conservas tu reparto.'**
  String get budgetChangedBody;

  /// No description provided for @budgetKeepLimits.
  ///
  /// In es, this message translates to:
  /// **'Conservarlos'**
  String get budgetKeepLimits;

  /// No description provided for @budgetScaleLimits.
  ///
  /// In es, this message translates to:
  /// **'Ajustarlos proporcionalmente'**
  String get budgetScaleLimits;

  /// No description provided for @budgetByCategory.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto por categoría'**
  String get budgetByCategory;

  /// No description provided for @budgetCategoryLimit.
  ///
  /// In es, this message translates to:
  /// **'Límite de {category}'**
  String budgetCategoryLimit(String category);

  /// No description provided for @budgetSpentOfLimit.
  ///
  /// In es, this message translates to:
  /// **'{spent} / {limit}'**
  String budgetSpentOfLimit(String spent, String limit);

  /// No description provided for @budgetProjection.
  ///
  /// In es, this message translates to:
  /// **'Proyección al cierre'**
  String get budgetProjection;

  /// No description provided for @budgetEstimatedLeft.
  ///
  /// In es, this message translates to:
  /// **'Estimado que te quedará'**
  String get budgetEstimatedLeft;

  /// Why the projection reads what it does. {amount} is the cycle's average spend per day.
  ///
  /// In es, this message translates to:
  /// **'Si sigues gastando {amount} al día, como hasta ahora, te queda esto.'**
  String budgetProjectionBasis(String amount);

  /// No description provided for @budgetSavedThisCycle.
  ///
  /// In es, this message translates to:
  /// **'Apartado como ahorro este ciclo'**
  String get budgetSavedThisCycle;

  /// No description provided for @budgetClosedCyclesResult.
  ///
  /// In es, this message translates to:
  /// **'Lo que te sobró en ciclos anteriores'**
  String get budgetClosedCyclesResult;

  /// First line of the projection on Inicio. {date} is the cycle's last day, written short.
  ///
  /// In es, this message translates to:
  /// **'A este ritmo, al cierre del {date}'**
  String homeProjectionLead(String date);

  /// Second line of the projection on Inicio when money is left. {amount} is formatted money.
  ///
  /// In es, this message translates to:
  /// **'te sobran {amount}'**
  String homeProjectionLeft(String amount);

  /// Second line of the projection on Inicio when the cycle runs over. {amount} is formatted money.
  ///
  /// In es, this message translates to:
  /// **'te faltan {amount}'**
  String homeProjectionShort(String amount);

  /// No description provided for @continueLabel.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueLabel;

  /// No description provided for @saving.
  ///
  /// In es, this message translates to:
  /// **'Guardando…'**
  String get saving;

  /// No description provided for @dayOfMonth.
  ///
  /// In es, this message translates to:
  /// **'Día {day}'**
  String dayOfMonth(int day);

  /// No description provided for @weekdayMonday.
  ///
  /// In es, this message translates to:
  /// **'Lunes'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In es, this message translates to:
  /// **'Martes'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In es, this message translates to:
  /// **'Miércoles'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In es, this message translates to:
  /// **'Jueves'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In es, this message translates to:
  /// **'Viernes'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In es, this message translates to:
  /// **'Sábado'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In es, this message translates to:
  /// **'Domingo'**
  String get weekdaySunday;

  /// No description provided for @weekdayShortMonday.
  ///
  /// In es, this message translates to:
  /// **'Lun'**
  String get weekdayShortMonday;

  /// No description provided for @weekdayShortTuesday.
  ///
  /// In es, this message translates to:
  /// **'Mar'**
  String get weekdayShortTuesday;

  /// No description provided for @weekdayShortWednesday.
  ///
  /// In es, this message translates to:
  /// **'Mié'**
  String get weekdayShortWednesday;

  /// No description provided for @weekdayShortThursday.
  ///
  /// In es, this message translates to:
  /// **'Jue'**
  String get weekdayShortThursday;

  /// No description provided for @weekdayShortFriday.
  ///
  /// In es, this message translates to:
  /// **'Vie'**
  String get weekdayShortFriday;

  /// No description provided for @weekdayShortSaturday.
  ///
  /// In es, this message translates to:
  /// **'Sáb'**
  String get weekdayShortSaturday;

  /// No description provided for @weekdayShortSunday.
  ///
  /// In es, this message translates to:
  /// **'Dom'**
  String get weekdayShortSunday;

  /// No description provided for @registerTitle.
  ///
  /// In es, this message translates to:
  /// **'Registrar'**
  String get registerTitle;

  /// No description provided for @registerExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto'**
  String get registerExpense;

  /// No description provided for @registerIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingreso'**
  String get registerIncome;

  /// No description provided for @registerAmountAboveZero.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un monto mayor a cero.'**
  String get registerAmountAboveZero;

  /// No description provided for @registerNoFutureMovements.
  ///
  /// In es, this message translates to:
  /// **'No puedes registrar movimientos futuros.'**
  String get registerNoFutureMovements;

  /// No description provided for @registerDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get registerDate;

  /// No description provided for @registerNoteExpenseExample.
  ///
  /// In es, this message translates to:
  /// **'Ej. Taquería El Faro'**
  String get registerNoteExpenseExample;

  /// No description provided for @registerNoteIncomeExample.
  ///
  /// In es, this message translates to:
  /// **'Ej. Propina del viernes'**
  String get registerNoteIncomeExample;

  /// No description provided for @receiptTitle.
  ///
  /// In es, this message translates to:
  /// **'Ticket'**
  String get receiptTitle;

  /// No description provided for @receiptAdd.
  ///
  /// In es, this message translates to:
  /// **'Agregar ticket'**
  String get receiptAdd;

  /// No description provided for @receiptCamera.
  ///
  /// In es, this message translates to:
  /// **'Cámara'**
  String get receiptCamera;

  /// No description provided for @receiptGallery.
  ///
  /// In es, this message translates to:
  /// **'Galería'**
  String get receiptGallery;

  /// No description provided for @receiptChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get receiptChange;

  /// No description provided for @receiptRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get receiptRemove;

  /// No description provided for @receiptHint.
  ///
  /// In es, this message translates to:
  /// **'Una foto para recordar qué fue este gasto.'**
  String get receiptHint;

  /// No description provided for @receiptAttached.
  ///
  /// In es, this message translates to:
  /// **'Ticket adjunto'**
  String get receiptAttached;

  /// No description provided for @receiptView.
  ///
  /// In es, this message translates to:
  /// **'Ver ticket'**
  String get receiptView;

  /// No description provided for @receiptClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get receiptClose;

  /// No description provided for @receiptMissing.
  ///
  /// In es, this message translates to:
  /// **'La foto ya no está en este dispositivo.'**
  String get receiptMissing;

  /// No description provided for @receiptFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la foto.'**
  String get receiptFailed;

  /// No description provided for @receiptBackupNote.
  ///
  /// In es, this message translates to:
  /// **'La copia y las exportaciones no incluyen las fotos de tickets.'**
  String get receiptBackupNote;

  /// No description provided for @csvExportTooltip.
  ///
  /// In es, this message translates to:
  /// **'Exportar movimientos'**
  String get csvExportTooltip;

  /// No description provided for @exportFormatTitle.
  ///
  /// In es, this message translates to:
  /// **'Elegir formato'**
  String get exportFormatTitle;

  /// No description provided for @exportAllHistory.
  ///
  /// In es, this message translates to:
  /// **'Se exporta todo el historial.'**
  String get exportAllHistory;

  /// No description provided for @exportCsvTitle.
  ///
  /// In es, this message translates to:
  /// **'CSV (.csv)'**
  String get exportCsvTitle;

  /// No description provided for @exportCsvDescription.
  ///
  /// In es, this message translates to:
  /// **'Para importar a otras apps. Los números dependen de la configuración regional.'**
  String get exportCsvDescription;

  /// No description provided for @exportExcelTitle.
  ///
  /// In es, this message translates to:
  /// **'Excel (.xlsx)'**
  String get exportExcelTitle;

  /// No description provided for @exportExcelDescription.
  ///
  /// In es, this message translates to:
  /// **'Listo para calcular en Excel y Google Sheets.'**
  String get exportExcelDescription;

  /// No description provided for @csvExportPreparing.
  ///
  /// In es, this message translates to:
  /// **'Preparando…'**
  String get csvExportPreparing;

  /// No description provided for @releaseNote1018Export.
  ///
  /// In es, this message translates to:
  /// **'Exporta tus movimientos a CSV o Excel desde Movimientos o Mi Sobrita.'**
  String get releaseNote1018Export;

  /// No description provided for @releaseNote1019Goal.
  ///
  /// In es, this message translates to:
  /// **'Nuevo: Mi meta. Pega el enlace de algo que quieras comprar y junta ahí lo que te sobra de cada ciclo.'**
  String get releaseNote1019Goal;

  /// No description provided for @releaseNote1019Bought.
  ///
  /// In es, this message translates to:
  /// **'Cuando lo compres, usa «Lo compré con mi meta»: tu dinero de hoy y tu presupuesto no cambian.'**
  String get releaseNote1019Bought;

  /// No description provided for @settingsCsvExport.
  ///
  /// In es, this message translates to:
  /// **'Exportar movimientos'**
  String get settingsCsvExport;

  /// No description provided for @settingsCsvExportValue.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get settingsCsvExportValue;

  /// No description provided for @csvExportEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay movimientos para exportar.'**
  String get csvExportEmpty;

  /// No description provided for @csvExportFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el menú para compartir. Vuelve a intentarlo.'**
  String get csvExportFailed;

  /// No description provided for @csvHeaderDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get csvHeaderDate;

  /// No description provided for @csvHeaderTime.
  ///
  /// In es, this message translates to:
  /// **'Hora'**
  String get csvHeaderTime;

  /// No description provided for @csvHeaderType.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get csvHeaderType;

  /// No description provided for @csvHeaderCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get csvHeaderCategory;

  /// No description provided for @csvHeaderNote.
  ///
  /// In es, this message translates to:
  /// **'Nota'**
  String get csvHeaderNote;

  /// No description provided for @csvHeaderPayment.
  ///
  /// In es, this message translates to:
  /// **'Pago'**
  String get csvHeaderPayment;

  /// No description provided for @csvHeaderAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto'**
  String get csvHeaderAmount;

  /// No description provided for @csvHeaderCurrency.
  ///
  /// In es, this message translates to:
  /// **'Moneda'**
  String get csvHeaderCurrency;

  /// No description provided for @csvTypeExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto'**
  String get csvTypeExpense;

  /// No description provided for @csvTypeFixedExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto fijo'**
  String get csvTypeFixedExpense;

  /// No description provided for @csvTypeIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingreso'**
  String get csvTypeIncome;

  /// No description provided for @registerPayment.
  ///
  /// In es, this message translates to:
  /// **'Pago'**
  String get registerPayment;

  /// No description provided for @registerPaymentHint.
  ///
  /// In es, this message translates to:
  /// **'El efectivo se descuenta de tu conteo. La tarjeta no.'**
  String get registerPaymentHint;

  /// No description provided for @registerIncomeKind.
  ///
  /// In es, this message translates to:
  /// **'Tipo de ingreso'**
  String get registerIncomeKind;

  /// No description provided for @registerWhatToDo.
  ///
  /// In es, this message translates to:
  /// **'¿Qué quieres hacer?'**
  String get registerWhatToDo;

  /// No description provided for @registerThisCycle.
  ///
  /// In es, this message translates to:
  /// **'Al presupuesto'**
  String get registerThisCycle;

  /// No description provided for @registerSaveIt.
  ///
  /// In es, this message translates to:
  /// **'A ahorros'**
  String get registerSaveIt;

  /// No description provided for @registerReceivedIn.
  ///
  /// In es, this message translates to:
  /// **'Lo recibiste en'**
  String get registerReceivedIn;

  /// No description provided for @registerAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get registerAccount;

  /// No description provided for @registerReconcileQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Este gasto explica la diferencia?'**
  String get registerReconcileQuestion;

  /// No description provided for @registerReconcileBody.
  ///
  /// In es, this message translates to:
  /// **'Tienes {amount} pendiente del último conteo. Si es el mismo gasto, lo identificaremos sin sumarlo otra vez.'**
  String registerReconcileBody(String amount);

  /// No description provided for @registerReconcileNo.
  ///
  /// In es, this message translates to:
  /// **'No, es nuevo'**
  String get registerReconcileNo;

  /// No description provided for @registerReconcileYes.
  ///
  /// In es, this message translates to:
  /// **'Sí, conciliar'**
  String get registerReconcileYes;

  /// No description provided for @registerDifferenceReconciled.
  ///
  /// In es, this message translates to:
  /// **'Diferencia conciliada'**
  String get registerDifferenceReconciled;

  /// No description provided for @registerExpenseSaved.
  ///
  /// In es, this message translates to:
  /// **'Gasto guardado'**
  String get registerExpenseSaved;

  /// No description provided for @registerIncomeSaved.
  ///
  /// In es, this message translates to:
  /// **'Ingreso guardado'**
  String get registerIncomeSaved;

  /// No description provided for @cashCountTitle.
  ///
  /// In es, this message translates to:
  /// **'Conteo de efectivo'**
  String get cashCountTitle;

  /// No description provided for @cashCountPickWhatHappened.
  ///
  /// In es, this message translates to:
  /// **'Elige qué pasó con la diferencia.'**
  String get cashCountPickWhatHappened;

  /// No description provided for @cashCountSavedWithoutDuplicates.
  ///
  /// In es, this message translates to:
  /// **'Conteo guardado sin duplicar movimientos.'**
  String get cashCountSavedWithoutDuplicates;

  /// No description provided for @cashCountPrompt.
  ///
  /// In es, this message translates to:
  /// **'Cuenta solo el efectivo que tienes ahora.'**
  String get cashCountPrompt;

  /// No description provided for @cashCountNoneYet.
  ///
  /// In es, this message translates to:
  /// **'Sin conteo todavía'**
  String get cashCountNoneYet;

  /// No description provided for @cashCountResultPending.
  ///
  /// In es, this message translates to:
  /// **'El resultado aparecerá después de escribir el conteo.'**
  String get cashCountResultPending;

  /// No description provided for @cashCountBaselineHint.
  ///
  /// In es, this message translates to:
  /// **'Este será tu punto de partida. No se registrará como ingreso.'**
  String get cashCountBaselineHint;

  /// No description provided for @cashCountExpected.
  ///
  /// In es, this message translates to:
  /// **'Esperábamos'**
  String get cashCountExpected;

  /// No description provided for @cashCountCounted.
  ///
  /// In es, this message translates to:
  /// **'Contaste'**
  String get cashCountCounted;

  /// No description provided for @cashCountBalanced.
  ///
  /// In es, this message translates to:
  /// **'Todo cuadra'**
  String get cashCountBalanced;

  /// No description provided for @cashCountShort.
  ///
  /// In es, this message translates to:
  /// **'Faltan {amount}'**
  String cashCountShort(String amount);

  /// No description provided for @cashCountExtra.
  ///
  /// In es, this message translates to:
  /// **'Hay {amount} de más'**
  String cashCountExtra(String amount);

  /// No description provided for @cashCountWhatHappened.
  ///
  /// In es, this message translates to:
  /// **'¿Qué pasó?'**
  String get cashCountWhatHappened;

  /// No description provided for @cashCountHelperExpense.
  ///
  /// In es, this message translates to:
  /// **'Fue un gasto que no habías registrado.'**
  String get cashCountHelperExpense;

  /// No description provided for @cashCountHelperIncome.
  ///
  /// In es, this message translates to:
  /// **'Fue dinero nuevo que recibiste.'**
  String get cashCountHelperIncome;

  /// No description provided for @cashCountHelperTransferOut.
  ///
  /// In es, this message translates to:
  /// **'Lo depositaste o lo moviste a otra cuenta.'**
  String get cashCountHelperTransferOut;

  /// No description provided for @cashCountHelperTransferIn.
  ///
  /// In es, this message translates to:
  /// **'Lo retiraste o lo moviste desde otra cuenta.'**
  String get cashCountHelperTransferIn;

  /// No description provided for @cashCountHelperCorrection.
  ///
  /// In es, this message translates to:
  /// **'El conteo anterior estaba equivocado.'**
  String get cashCountHelperCorrection;

  /// No description provided for @cashCountHelperPending.
  ///
  /// In es, this message translates to:
  /// **'Decídelo después.'**
  String get cashCountHelperPending;

  /// No description provided for @cashCountSingleExpenseHint.
  ///
  /// In es, this message translates to:
  /// **'Esto crea un solo gasto. No tendrás que registrarlo otra vez.'**
  String get cashCountSingleExpenseHint;

  /// No description provided for @cashCountNoteTipExample.
  ///
  /// In es, this message translates to:
  /// **'Ej. Propina'**
  String get cashCountNoteTipExample;

  /// No description provided for @cashCountWhatToDoWithMoney.
  ///
  /// In es, this message translates to:
  /// **'¿Qué hacemos con este dinero?'**
  String get cashCountWhatToDoWithMoney;

  /// No description provided for @cashCountSaveFirst.
  ///
  /// In es, this message translates to:
  /// **'Guardar primer conteo'**
  String get cashCountSaveFirst;

  /// No description provided for @cashCountSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar conteo'**
  String get cashCountSave;

  /// No description provided for @cycleTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu ciclo'**
  String get cycleTitle;

  /// No description provided for @cycleCurrent.
  ///
  /// In es, this message translates to:
  /// **'Ciclo actual'**
  String get cycleCurrent;

  /// No description provided for @cycleInProgress.
  ///
  /// In es, this message translates to:
  /// **'En curso'**
  String get cycleInProgress;

  /// No description provided for @cycleUnchanged.
  ///
  /// In es, this message translates to:
  /// **'No cambiará'**
  String get cycleUnchanged;

  /// No description provided for @cycleNewFrequency.
  ///
  /// In es, this message translates to:
  /// **'Nueva frecuencia'**
  String get cycleNewFrequency;

  /// No description provided for @cycleFirstPay.
  ///
  /// In es, this message translates to:
  /// **'Primer pago'**
  String get cycleFirstPay;

  /// No description provided for @cyclePayDay.
  ///
  /// In es, this message translates to:
  /// **'Día de pago'**
  String get cyclePayDay;

  /// No description provided for @cycleNext.
  ///
  /// In es, this message translates to:
  /// **'Próximo ciclo'**
  String get cycleNext;

  /// No description provided for @cycleChangeAppliesRepeating.
  ///
  /// In es, this message translates to:
  /// **'El cambio se aplicará al siguiente ciclo y después se renovará cada {days} días.'**
  String cycleChangeAppliesRepeating(int days);

  /// No description provided for @cycleChangeApplies.
  ///
  /// In es, this message translates to:
  /// **'El cambio se aplicará al siguiente ciclo.'**
  String get cycleChangeApplies;

  /// No description provided for @cycleSaveChange.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambio'**
  String get cycleSaveChange;

  /// No description provided for @cycleShortFirst.
  ///
  /// In es, this message translates to:
  /// **'El primer ciclo dura {days, plural, =1{solo 1 día} other{solo {days} días}}, así que recibe la parte del presupuesto que le corresponde.'**
  String cycleShortFirst(int days);

  /// No description provided for @cycleBudgetTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu presupuesto es por ciclo'**
  String get cycleBudgetTitle;

  /// No description provided for @cycleBudgetBody.
  ///
  /// In es, this message translates to:
  /// **'Ahora son {current} por ciclo. Con la nueva frecuencia, unos {suggested} por ciclo mantienen el mismo ritmo de gasto. El cambio empieza con el próximo ciclo.'**
  String cycleBudgetBody(String current, String suggested);

  /// No description provided for @cycleBudgetUse.
  ///
  /// In es, this message translates to:
  /// **'Usar {amount}'**
  String cycleBudgetUse(String amount);

  /// No description provided for @cycleBudgetKeep.
  ///
  /// In es, this message translates to:
  /// **'Mantener {amount}'**
  String cycleBudgetKeep(String amount);

  /// No description provided for @onboardingBudgetAboveZero.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un presupuesto mayor a cero.'**
  String get onboardingBudgetAboveZero;

  /// No description provided for @onboardingCashOrSkip.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el efectivo o elige “Ahora no”.'**
  String get onboardingCashOrSkip;

  /// No description provided for @prologueRainNoEnd.
  ///
  /// In es, this message translates to:
  /// **'La lluvia no daba señales de parar.'**
  String get prologueRainNoEnd;

  /// No description provided for @prologueRentPaid.
  ///
  /// In es, this message translates to:
  /// **'La renta estaba pagada, y en la cuenta quedaba lo justo hasta el próximo pago.'**
  String get prologueRentPaid;

  /// No description provided for @prologueSoundAtDoor.
  ///
  /// In es, this message translates to:
  /// **'Algo se movió junto a la puerta.'**
  String get prologueSoundAtDoor;

  /// No description provided for @prologueGoLook.
  ///
  /// In es, this message translates to:
  /// **'Ir a ver'**
  String get prologueGoLook;

  /// No description provided for @prologueWetTracks.
  ///
  /// In es, this message translates to:
  /// **'Dos hileras de huellas mojadas cruzaron el piso.'**
  String get prologueWetTracks;

  /// No description provided for @prologueShelter.
  ///
  /// In es, this message translates to:
  /// **'Déjanos esperar a que pase.'**
  String get prologueShelter;

  /// No description provided for @prologueItSpoke.
  ///
  /// In es, this message translates to:
  /// **'…habló.'**
  String get prologueItSpoke;

  /// No description provided for @prologueReplySurprised.
  ///
  /// In es, this message translates to:
  /// **'¿Acabas de hablar?'**
  String get prologueReplySurprised;

  /// No description provided for @prologueReplyTowel.
  ///
  /// In es, this message translates to:
  /// **'(traes una toalla sin decir nada)'**
  String get prologueReplyTowel;

  /// No description provided for @prologueEarnKeep.
  ///
  /// In es, this message translates to:
  /// **'Algo tengo que aportar. Yo llevo los números.'**
  String get prologueEarnKeep;

  /// No description provided for @prologueAskSchedule.
  ///
  /// In es, this message translates to:
  /// **'Primero: ¿cuándo entra el dinero?'**
  String get prologueAskSchedule;

  /// No description provided for @prologueAskPayday.
  ///
  /// In es, this message translates to:
  /// **'¿Qué día te pagan? Con el primero me basta; el resto lo cuento yo.'**
  String get prologueAskPayday;

  /// No description provided for @prologueAskBudget.
  ///
  /// In es, this message translates to:
  /// **'Faltan {days} días para el próximo pago. ¿Cuánto piensas gastar?'**
  String prologueAskBudget(int days);

  /// No description provided for @prologueSkipIsFine.
  ///
  /// In es, this message translates to:
  /// **'Puedes saltarlo. Te lo recuerdo en casa.'**
  String get prologueSkipIsFine;

  /// No description provided for @prologueSkip.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get prologueSkip;

  /// No description provided for @prologueDriedOff.
  ///
  /// In es, this message translates to:
  /// **'Secos, los dos se calmaron. Afuera seguía lloviendo.'**
  String get prologueDriedOff;

  /// No description provided for @prologueWhoSits.
  ///
  /// In es, this message translates to:
  /// **'¿Quién se sienta contigo?'**
  String get prologueWhoSits;

  /// No description provided for @prologueMichiTrait.
  ///
  /// In es, this message translates to:
  /// **'Callado.\nBueno con los números.'**
  String get prologueMichiTrait;

  /// No description provided for @prologuePoodleTrait.
  ///
  /// In es, this message translates to:
  /// **'Puro ánimo.\nMuy atento.'**
  String get prologuePoodleTrait;

  /// No description provided for @prologueSchnauzerTrait.
  ///
  /// In es, this message translates to:
  /// **'Observador.\nSiempre atento.'**
  String get prologueSchnauzerTrait;

  /// No description provided for @prologueLockedName.
  ///
  /// In es, this message translates to:
  /// **'???'**
  String get prologueLockedName;

  /// No description provided for @prologueLockedTrait.
  ///
  /// In es, this message translates to:
  /// **'Puro ánimo.\nMuy atento.'**
  String get prologueLockedTrait;

  /// No description provided for @prologueLockedSoon.
  ///
  /// In es, this message translates to:
  /// **'Arte en camino'**
  String get prologueLockedSoon;

  /// No description provided for @prologueLiveTogether.
  ///
  /// In es, this message translates to:
  /// **'Que se queden'**
  String get prologueLiveTogether;

  /// No description provided for @prologueOtherWaits.
  ///
  /// In es, this message translates to:
  /// **'{name} se quedó en la puerta, con timidez. Llega tras 3 días con registros, o al momento con 2 anuncios.'**
  String prologueOtherWaits(String name);

  /// No description provided for @homeStarterWaiting.
  ///
  /// In es, this message translates to:
  /// **'{name} espera en la puerta'**
  String homeStarterWaiting(String name);

  /// No description provided for @homeStarterDays.
  ///
  /// In es, this message translates to:
  /// **'Llega con {target} días con registros'**
  String homeStarterDays(int target);

  /// No description provided for @homeStarterCallNow.
  ///
  /// In es, this message translates to:
  /// **'Llamar ya con {target} anuncios · {progress}/{target}'**
  String homeStarterCallNow(int target, int progress);

  /// No description provided for @starterArrivalKicker.
  ///
  /// In es, this message translates to:
  /// **'{days} días con registros'**
  String starterArrivalKicker(int days);

  /// No description provided for @starterArrivalTitle.
  ///
  /// In es, this message translates to:
  /// **'¡{name} se acercó!'**
  String starterArrivalTitle(String name);

  /// No description provided for @starterArrivalLine.
  ///
  /// In es, this message translates to:
  /// **'«Te vi anotar cada día. Yo también quiero ayudar.»'**
  String get starterArrivalLine;

  /// No description provided for @starterArrivalKeep.
  ///
  /// In es, this message translates to:
  /// **'Seguir con {name}'**
  String starterArrivalKeep(String name);

  /// No description provided for @starterArrivalSwitch.
  ///
  /// In es, this message translates to:
  /// **'Vivir con {name}'**
  String starterArrivalSwitch(String name);

  /// No description provided for @collectionStarterUnlock.
  ///
  /// In es, this message translates to:
  /// **'{days}/{daysTarget} días con registros, o {ads}/{adsTarget} anuncios. Lo que llegue primero.'**
  String collectionStarterUnlock(
    int days,
    int daysTarget,
    int ads,
    int adsTarget,
  );

  /// The chosen character introducing itself, right after it is picked.
  ///
  /// In es, this message translates to:
  /// **'Me llamo {name}. Gracias por abrir.'**
  String prologueGreeting(String name);

  /// No description provided for @onboardingStart.
  ///
  /// In es, this message translates to:
  /// **'Empezar'**
  String get onboardingStart;

  /// No description provided for @onboardingTagline.
  ///
  /// In es, this message translates to:
  /// **'Tu dinero, sin presión.'**
  String get onboardingTagline;

  /// No description provided for @onboardingPromise.
  ///
  /// In es, this message translates to:
  /// **'Te decimos cuánto puedes gastar hoy.'**
  String get onboardingPromise;

  /// Welcome screen, beside a lock icon. Sobrita has no account and no server. Do not say the data stays only on the phone: Android may back it up to the user's own Google account.
  ///
  /// In es, this message translates to:
  /// **'Sin cuenta. Tus datos se quedan contigo.'**
  String get onboardingNoAccount;

  /// No description provided for @onboardingHowPaid.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo recibes tus ingresos?'**
  String get onboardingHowPaid;

  /// No description provided for @onboardingHowPaidHint.
  ///
  /// In es, this message translates to:
  /// **'Esto define las fechas de tu presupuesto.'**
  String get onboardingHowPaidHint;

  /// No description provided for @onboardingCycleHelperSemiMonthly.
  ///
  /// In es, this message translates to:
  /// **'Dos pagos al mes: el 15 y el fin de mes.'**
  String get onboardingCycleHelperSemiMonthly;

  /// No description provided for @onboardingCycleHelperMonthly.
  ///
  /// In es, this message translates to:
  /// **'Un pago al mes.'**
  String get onboardingCycleHelperMonthly;

  /// No description provided for @onboardingCycleHelperWeekly.
  ///
  /// In es, this message translates to:
  /// **'Cada semana.'**
  String get onboardingCycleHelperWeekly;

  /// No description provided for @onboardingCycleHelperIrregular.
  ///
  /// In es, this message translates to:
  /// **'Mis ingresos no tienen fecha fija.'**
  String get onboardingCycleHelperIrregular;

  /// No description provided for @onboardingPlanWithoutFixedDate.
  ///
  /// In es, this message translates to:
  /// **'Planea sin una fecha fija'**
  String get onboardingPlanWithoutFixedDate;

  /// No description provided for @onboardingWhichDayPaid.
  ///
  /// In es, this message translates to:
  /// **'¿Qué día recibes dinero?'**
  String get onboardingWhichDayPaid;

  /// No description provided for @onboardingSecondPayEndOfMonth.
  ///
  /// In es, this message translates to:
  /// **'Segundo pago · fin de mes'**
  String get onboardingSecondPayEndOfMonth;

  /// No description provided for @onboardingHowManyDays.
  ///
  /// In es, this message translates to:
  /// **'¿Para cuántos días quieres planear?'**
  String get onboardingHowManyDays;

  /// No description provided for @onboardingCyclePreview.
  ///
  /// In es, this message translates to:
  /// **'Tu ciclo quedaría así'**
  String get onboardingCyclePreview;

  /// No description provided for @onboardingRepeatsEvery.
  ///
  /// In es, this message translates to:
  /// **'Al terminar, comenzará automáticamente otro periodo de {days} días.'**
  String onboardingRepeatsEvery(int days);

  /// No description provided for @onboardingShortMonthsNote.
  ///
  /// In es, this message translates to:
  /// **'Las fechas se ajustan solas en meses cortos.'**
  String get onboardingShortMonthsNote;

  /// No description provided for @onboardingBudgetQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto quieres gastar\nen este ciclo?'**
  String get onboardingBudgetQuestion;

  /// No description provided for @onboardingBudgetLater.
  ///
  /// In es, this message translates to:
  /// **'Puedes ponerlo después desde Inicio.'**
  String get onboardingBudgetLater;

  /// No description provided for @onboardingNotNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get onboardingNotNow;

  /// No description provided for @onboardingCashQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto efectivo\ntienes hoy?'**
  String get onboardingCashQuestion;

  /// No description provided for @onboardingCashOptional.
  ///
  /// In es, this message translates to:
  /// **'Déjalo vacío si prefieres contarlo después.'**
  String get onboardingCashOptional;

  /// No description provided for @onboardingCashIsBaseline.
  ///
  /// In es, this message translates to:
  /// **'Este será tu primer conteo, no un ingreso.'**
  String get onboardingCashIsBaseline;

  /// The last prologue line, once the character has moved in.
  ///
  /// In es, this message translates to:
  /// **'Dejó de llover. {name} se acomodó a tu lado.'**
  String onboardingSettledIn(String name);

  /// No description provided for @onboardingFirstQuests.
  ///
  /// In es, this message translates to:
  /// **'Tus primeras misiones'**
  String get onboardingFirstQuests;

  /// No description provided for @onboardingWaitingInActivity.
  ///
  /// In es, this message translates to:
  /// **'Te espera en Movimientos'**
  String get onboardingWaitingInActivity;

  /// No description provided for @onboardingGoHome.
  ///
  /// In es, this message translates to:
  /// **'Ir a Inicio'**
  String get onboardingGoHome;

  /// No description provided for @onboardingPlanReady.
  ///
  /// In es, this message translates to:
  /// **'Tu plan está listo'**
  String get onboardingPlanReady;

  /// No description provided for @onboardingCanSpendToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy puedes gastar'**
  String get onboardingCanSpendToday;

  /// No description provided for @onboardingStepOf.
  ///
  /// In es, this message translates to:
  /// **'{step} de {total}'**
  String onboardingStepOf(int step, int total);

  /// No description provided for @progressPercent.
  ///
  /// In es, this message translates to:
  /// **'Progreso {percent} por ciento'**
  String progressPercent(int percent);

  /// No description provided for @stepOf.
  ///
  /// In es, this message translates to:
  /// **'Paso {step} de {total}'**
  String stepOf(int step, int total);

  /// No description provided for @xpOfTarget.
  ///
  /// In es, this message translates to:
  /// **'{current} / {target} XP'**
  String xpOfTarget(int current, int target);

  /// No description provided for @xpCycleInGreenBiweekly.
  ///
  /// In es, this message translates to:
  /// **'Cerraste las dos semanas en verde'**
  String get xpCycleInGreenBiweekly;

  /// No description provided for @onboardingCycleHelperBiweekly.
  ///
  /// In es, this message translates to:
  /// **'Cada dos semanas, desde mi último pago.'**
  String get onboardingCycleHelperBiweekly;

  /// No description provided for @cycleLastPayday.
  ///
  /// In es, this message translates to:
  /// **'Último día de pago'**
  String get cycleLastPayday;

  /// No description provided for @onboardingWhenLastPaid.
  ///
  /// In es, this message translates to:
  /// **'¿Cuándo fue tu último pago?'**
  String get onboardingWhenLastPaid;

  /// No description provided for @onboardingBiweeklyNeedsDate.
  ///
  /// In es, this message translates to:
  /// **'Elige el día de tu último pago.'**
  String get onboardingBiweeklyNeedsDate;

  /// No description provided for @pickDate.
  ///
  /// In es, this message translates to:
  /// **'Elegir fecha'**
  String get pickDate;

  /// Joins the two halves of a movement's second line, such as its category and how it was paid. A locale that reads right to left, or that separates the halves differently, changes this pattern rather than the code.
  ///
  /// In es, this message translates to:
  /// **'{first} · {second}'**
  String movementSubtitle(String first, String second);

  /// No description provided for @settingsSectionAbout.
  ///
  /// In es, this message translates to:
  /// **'Acerca de'**
  String get settingsSectionAbout;

  /// No description provided for @settingsReleaseNotes.
  ///
  /// In es, this message translates to:
  /// **'Novedades'**
  String get settingsReleaseNotes;

  /// No description provided for @settingsVersion.
  ///
  /// In es, this message translates to:
  /// **'Versión'**
  String get settingsVersion;

  /// Stands in the version column when the platform will not report the running build, such as in a test harness. A dash rather than a number, because a wrong version is worse here than none.
  ///
  /// In es, this message translates to:
  /// **'—'**
  String get settingsVersionUnknown;

  /// No description provided for @releaseNotesTitle.
  ///
  /// In es, this message translates to:
  /// **'Novedades'**
  String get releaseNotesTitle;

  /// Tag on the card for the version the phone is running.
  ///
  /// In es, this message translates to:
  /// **'Actual'**
  String get releaseNotesCurrent;

  /// Footnote under the list, saying why older versions are not there.
  ///
  /// In es, this message translates to:
  /// **'Guardamos las últimas {count} versiones.'**
  String releaseNotesRetention(int count);

  /// Heading of the dialog shown on launch when Google Play has a newer build waiting.
  ///
  /// In es, this message translates to:
  /// **'Hay una versión nueva'**
  String get updateAvailableTitle;

  /// No description provided for @updateAvailableBody.
  ///
  /// In es, this message translates to:
  /// **'Actualiza para tener lo último de Sobrita.'**
  String get updateAvailableBody;

  /// Names the build in hand inside the update dialog. Only the running version is shown: Play reports the waiting build as a version code, which means nothing to a reader.
  ///
  /// In es, this message translates to:
  /// **'Tu versión: v{version}'**
  String updateCurrentVersion(String version);

  /// Opens the Sobrita listing on Google Play. It does not install anything itself.
  ///
  /// In es, this message translates to:
  /// **'Actualizar'**
  String get updateAction;

  /// No description provided for @updateLater.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get updateLater;

  /// No description provided for @updateBannerMessage.
  ///
  /// In es, this message translates to:
  /// **'Versión nueva disponible'**
  String get updateBannerMessage;

  /// Screen-reader label for the banner's close button.
  ///
  /// In es, this message translates to:
  /// **'Cerrar el aviso'**
  String get updateBannerDismiss;

  /// No description provided for @updateStoreFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir Google Play.'**
  String get updateStoreFailed;

  /// No description provided for @settingsCheckUpdate.
  ///
  /// In es, this message translates to:
  /// **'Buscar actualización'**
  String get settingsCheckUpdate;

  /// No description provided for @settingsCheckUpdateBusy.
  ///
  /// In es, this message translates to:
  /// **'Buscando…'**
  String get settingsCheckUpdateBusy;

  /// No description provided for @settingsCheckUpdateUpToDate.
  ///
  /// In es, this message translates to:
  /// **'Ya estás al día.'**
  String get settingsCheckUpdateUpToDate;

  /// Ajustes row that opens the app's Google Play listing so the user can leave a rating.
  ///
  /// In es, this message translates to:
  /// **'Calificar Sobrita'**
  String get settingsRateApp;

  /// Ajustes row, under Acerca de, that opens the list of the team's other apps. Also the title of that screen. Kept neutral on purpose: the screen's intro line says who made them.
  ///
  /// In es, this message translates to:
  /// **'Apps recomendadas'**
  String get settingsOurApps;

  /// One line under the title of the other-apps screen, saying who made them.
  ///
  /// In es, this message translates to:
  /// **'Hechas por el equipo de Sobrita.'**
  String get ourAppsIntro;

  /// Button on each card of the other-apps screen; opens that app's Google Play listing.
  ///
  /// In es, this message translates to:
  /// **'Ver en Google Play'**
  String get ourAppsOpen;

  /// One word under the name MultiCal: what the app is for. Shown in capitals.
  ///
  /// In es, this message translates to:
  /// **'Calculadora'**
  String get ourAppsMultiCalKind;

  /// Two-line description of MultiCal, a calculator app (tip, age, unit converter) that also splits a bill from a photo of the receipt. Adapted from its Play short description.
  ///
  /// In es, this message translates to:
  /// **'Calculadora, propina, edad y unidades. Divide la cuenta con una foto del recibo.'**
  String get ourAppsMultiCalBlurb;

  /// Category under the name LOOPET: a daily routine planner. Shown in capitals.
  ///
  /// In es, this message translates to:
  /// **'Rutinas'**
  String get ourAppsLoopetKind;

  /// Short description of LOOPET, a routine planner with a 24-hour circular timetable showing the current and next routine.
  ///
  /// In es, this message translates to:
  /// **'Todo tu día en un círculo. Mira qué rutina toca ahora y cuál viene después.'**
  String get ourAppsLoopetBlurb;

  /// Opens the full Novedades screen from the card shown after an update.
  ///
  /// In es, this message translates to:
  /// **'Ver todo'**
  String get releaseAnnouncementViewAll;

  /// No description provided for @releaseAnnouncementDone.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get releaseAnnouncementDone;

  /// No description provided for @releaseAnnouncementDontShowAgain.
  ///
  /// In es, this message translates to:
  /// **'No volver a mostrar'**
  String get releaseAnnouncementDontShowAgain;

  /// Screen-reader label for the dot on the Novedades row. The dot is the only thing that carries this meaning visually.
  ///
  /// In es, this message translates to:
  /// **'Novedades sin leer'**
  String get settingsReleaseNotesUnread;

  /// Budget tab heading for rent, phone plans, bills paid on a schedule.
  ///
  /// In es, this message translates to:
  /// **'Gastos fijos'**
  String get fixedSectionTitle;

  /// Under the heading: which month the list covers, and that it does not touch the daily amount.
  ///
  /// In es, this message translates to:
  /// **'{month} · aparte de tu gasto diario'**
  String fixedSectionMonth(String month);

  /// No description provided for @fixedPaidOfTotal.
  ///
  /// In es, this message translates to:
  /// **'Pagado {paid} de {total}'**
  String fixedPaidOfTotal(String paid, String total);

  /// No description provided for @fixedAdd.
  ///
  /// In es, this message translates to:
  /// **'Agregar gasto fijo'**
  String get fixedAdd;

  /// No description provided for @fixedEmptyBody.
  ///
  /// In es, this message translates to:
  /// **'Renta, celular, luz: anótalos una vez y te recuerdo cuándo toca pagar. No cambian tu gasto diario.'**
  String get fixedEmptyBody;

  /// No description provided for @fixedFrequencyWeekly.
  ///
  /// In es, this message translates to:
  /// **'Cada semana'**
  String get fixedFrequencyWeekly;

  /// On the 15th and the last day of the month. Korean matches the existing pay-cycle label.
  ///
  /// In es, this message translates to:
  /// **'Cada quincena'**
  String get fixedFrequencySemiMonthly;

  /// No description provided for @fixedFrequencyMonthly.
  ///
  /// In es, this message translates to:
  /// **'Cada mes'**
  String get fixedFrequencyMonthly;

  /// CFE electricity and water are billed every two months in most of Mexico.
  ///
  /// In es, this message translates to:
  /// **'Cada 2 meses'**
  String get fixedFrequencyBimonthly;

  /// No description provided for @fixedStatusPaid.
  ///
  /// In es, this message translates to:
  /// **'Pagado'**
  String get fixedStatusPaid;

  /// No description provided for @fixedStatusTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana'**
  String get fixedStatusTomorrow;

  /// Unpaid and past its date. Deliberately soft: no 'vencido' or '연체' — Sobra reminds, it does not scold.
  ///
  /// In es, this message translates to:
  /// **'Fecha pasada'**
  String get fixedStatusOverdue;

  /// An estimate for a bill whose amount changes each time.
  ///
  /// In es, this message translates to:
  /// **'aprox. {amount}'**
  String fixedApprox(String amount);

  /// No description provided for @fixedFormNewTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevo gasto fijo'**
  String get fixedFormNewTitle;

  /// No description provided for @fixedFormEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar gasto fijo'**
  String get fixedFormEditTitle;

  /// No description provided for @fixedName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get fixedName;

  /// No description provided for @fixedNameHint.
  ///
  /// In es, this message translates to:
  /// **'Renta, celular, luz…'**
  String get fixedNameHint;

  /// No description provided for @fixedNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Ponle un nombre'**
  String get fixedNameRequired;

  /// No description provided for @fixedHowOften.
  ///
  /// In es, this message translates to:
  /// **'¿Cada cuánto?'**
  String get fixedHowOften;

  /// No description provided for @fixedNextDue.
  ///
  /// In es, this message translates to:
  /// **'Próximo pago'**
  String get fixedNextDue;

  /// The next few due dates, so a wrong month shows up before saving.
  ///
  /// In es, this message translates to:
  /// **'Después: {dates}…'**
  String fixedThenDates(String dates);

  /// No description provided for @fixedVariable.
  ///
  /// In es, this message translates to:
  /// **'El monto cambia cada vez'**
  String get fixedVariable;

  /// No description provided for @fixedVariableHint.
  ///
  /// In es, this message translates to:
  /// **'Uso lo último que pagaste como estimado.'**
  String get fixedVariableHint;

  /// No description provided for @fixedFormNote.
  ///
  /// In es, this message translates to:
  /// **'No cambia tu gasto diario: tu presupuesto es lo que te queda después de los fijos.'**
  String get fixedFormNote;

  /// No description provided for @fixedSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar gasto fijo'**
  String get fixedSave;

  /// No description provided for @fixedDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar gasto fijo'**
  String get fixedDelete;

  /// No description provided for @fixedDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar {name}?'**
  String fixedDeleteTitle(String name);

  /// No description provided for @fixedDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'Los pagos que ya registraste se quedan en tus movimientos.'**
  String get fixedDeleteBody;

  /// No description provided for @fixedDueToday.
  ///
  /// In es, this message translates to:
  /// **'Vence hoy'**
  String get fixedDueToday;

  /// No description provided for @fixedDueTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Vence mañana'**
  String get fixedDueTomorrow;

  /// No description provided for @fixedDueOn.
  ///
  /// In es, this message translates to:
  /// **'Vence el {date}'**
  String fixedDueOn(String date);

  /// No description provided for @fixedWasDue.
  ///
  /// In es, this message translates to:
  /// **'Tocaba el {date}'**
  String fixedWasDue(String date);

  /// No description provided for @fixedHowMuch.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto pagaste?'**
  String get fixedHowMuch;

  /// No description provided for @fixedLastTime.
  ///
  /// In es, this message translates to:
  /// **'La vez pasada: {amount}'**
  String fixedLastTime(String amount);

  /// A cash payment does leave the wallet, so the cash estimate moves even though the budget does not.
  ///
  /// In es, this message translates to:
  /// **'Efectivo estimado: de {from} a {to}'**
  String fixedCashChange(String from, String to);

  /// No description provided for @fixedPaidWith.
  ///
  /// In es, this message translates to:
  /// **'Pago con {method}'**
  String fixedPaidWith(String method);

  /// No description provided for @fixedChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get fixedChange;

  /// No description provided for @fixedMarkPaid.
  ///
  /// In es, this message translates to:
  /// **'Ya lo pagué'**
  String get fixedMarkPaid;

  /// No description provided for @fixedNotYet.
  ///
  /// In es, this message translates to:
  /// **'Todavía no'**
  String get fixedNotYet;

  /// Updates the expected amount without recording a payment.
  ///
  /// In es, this message translates to:
  /// **'Solo llegó el recibo'**
  String get fixedBillOnly;

  /// No description provided for @fixedBillSaved.
  ///
  /// In es, this message translates to:
  /// **'Listo, espero {amount}.'**
  String fixedBillSaved(String amount);

  /// No description provided for @fixedPaymentSaved.
  ///
  /// In es, this message translates to:
  /// **'{name} registrado.'**
  String fixedPaymentSaved(String name);

  /// No description provided for @fixedHomeLabel.
  ///
  /// In es, this message translates to:
  /// **'Gasto fijo'**
  String get fixedHomeLabel;

  /// No description provided for @fixedHomeMany.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 pago fijo por revisar} other{{count} pagos fijos por revisar}}'**
  String fixedHomeMany(int count);

  /// No description provided for @fixedHomeSee.
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get fixedHomeSee;

  /// No description provided for @fixedIntroTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu presupuesto es para gastar, sin fijos'**
  String get fixedIntroTitle;

  /// No description provided for @fixedIntroBody.
  ///
  /// In es, this message translates to:
  /// **'Los gastos fijos no bajan tu gasto diario. Si tus {budget} ya contaban «{name}», conviene bajar el presupuesto.'**
  String fixedIntroBody(String budget, String name);

  /// No description provided for @fixedIntroKeep.
  ///
  /// In es, this message translates to:
  /// **'Está bien así'**
  String get fixedIntroKeep;

  /// No description provided for @fixedIntroAdjust.
  ///
  /// In es, this message translates to:
  /// **'Ajustar presupuesto'**
  String get fixedIntroAdjust;

  /// Marks a fixed-expense payment in the movements list.
  ///
  /// In es, this message translates to:
  /// **'Fijo'**
  String get fixedBadge;

  /// No description provided for @fixedNothingThisMonth.
  ///
  /// In es, this message translates to:
  /// **'Nada vence este mes.'**
  String get fixedNothingThisMonth;

  /// No description provided for @fixedReminderLabel.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio'**
  String get fixedReminderLabel;

  /// No description provided for @fixedReminderNone.
  ///
  /// In es, this message translates to:
  /// **'Sin aviso'**
  String get fixedReminderNone;

  /// No description provided for @fixedReminderSameDay.
  ///
  /// In es, this message translates to:
  /// **'El mismo día'**
  String get fixedReminderSameDay;

  /// No description provided for @fixedReminderDayBefore.
  ///
  /// In es, this message translates to:
  /// **'1 día antes'**
  String get fixedReminderDayBefore;

  /// No description provided for @fixedReminderThreeDaysBefore.
  ///
  /// In es, this message translates to:
  /// **'3 días antes'**
  String get fixedReminderThreeDaysBefore;

  /// No description provided for @fixedReminderHint.
  ///
  /// In es, this message translates to:
  /// **'Te aviso a las 9:00 de la mañana.'**
  String get fixedReminderHint;

  /// Shown after saving a fixed expense with a reminder when Android refused notification permission.
  ///
  /// In es, this message translates to:
  /// **'Las notificaciones de Sobrita están apagadas, así que no podré avisarte.'**
  String get fixedReminderBlocked;

  /// Notification title on the due date. {name} is what the user called the fixed expense.
  ///
  /// In es, this message translates to:
  /// **'Hoy toca pagar {name}'**
  String fixedReminderTitleToday(String name);

  /// No description provided for @fixedReminderTitleTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana toca pagar {name}'**
  String fixedReminderTitleTomorrow(String name);

  /// No description provided for @fixedReminderTitleInDays.
  ///
  /// In es, this message translates to:
  /// **'{name} vence en {days} días'**
  String fixedReminderTitleInDays(String name, int days);

  /// Notification body. The payment is never recorded automatically.
  ///
  /// In es, this message translates to:
  /// **'{amount} · {method}. Cuando pagues, anótalo en Sobrita.'**
  String fixedReminderBody(String amount, String method);

  /// No description provided for @backupImportTitle.
  ///
  /// In es, this message translates to:
  /// **'Importar respaldo'**
  String get backupImportTitle;

  /// No description provided for @backupImportHint.
  ///
  /// In es, this message translates to:
  /// **'Pega aquí el respaldo JSON que copiaste desde Sobrita.'**
  String get backupImportHint;

  /// No description provided for @backupPaste.
  ///
  /// In es, this message translates to:
  /// **'Pegar respaldo'**
  String get backupPaste;

  /// No description provided for @backupPreview.
  ///
  /// In es, this message translates to:
  /// **'Revisar respaldo'**
  String get backupPreview;

  /// No description provided for @backupReplaceWarning.
  ///
  /// In es, this message translates to:
  /// **'Este respaldo reemplazará tus registros y ajustes actuales. Guardaremos una copia de los datos actuales antes de continuar.'**
  String get backupReplaceWarning;

  /// No description provided for @backupSummary.
  ///
  /// In es, this message translates to:
  /// **'{expenses} gastos · {incomes} ingresos · {fixed} gastos fijos'**
  String backupSummary(int expenses, int incomes, int fixed);

  /// No description provided for @backupRestore.
  ///
  /// In es, this message translates to:
  /// **'Restaurar este respaldo'**
  String get backupRestore;

  /// No description provided for @backupImportSuccess.
  ///
  /// In es, this message translates to:
  /// **'Respaldo restaurado.'**
  String get backupImportSuccess;

  /// No description provided for @backupInvalid.
  ///
  /// In es, this message translates to:
  /// **'No es un respaldo válido de Sobrita. Revisa que hayas copiado todo el texto.'**
  String get backupInvalid;

  /// No description provided for @backupNewer.
  ///
  /// In es, this message translates to:
  /// **'Este respaldo necesita una versión más reciente de Sobrita. Actualiza la app primero.'**
  String get backupNewer;

  /// No description provided for @backupPurchaseNote.
  ///
  /// In es, this message translates to:
  /// **'Las compras se recuperan con Restaurar compras usando la misma cuenta de la tienda.'**
  String get backupPurchaseNote;

  /// No description provided for @shopRetry.
  ///
  /// In es, this message translates to:
  /// **'Volver a cargar precios'**
  String get shopRetry;

  /// No description provided for @shopLoading.
  ///
  /// In es, this message translates to:
  /// **'Cargando precios…'**
  String get shopLoading;

  /// No description provided for @shopRefreshed.
  ///
  /// In es, this message translates to:
  /// **'Precios actualizados.'**
  String get shopRefreshed;

  /// No description provided for @shopRetryFailed.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar los precios. Revisa tu conexión y vuelve a intentarlo.'**
  String get shopRetryFailed;

  /// No description provided for @backupPrevious.
  ///
  /// In es, this message translates to:
  /// **'Revisar datos anteriores a la importación'**
  String get backupPrevious;

  /// Ajustes › About row that opens the system share sheet with Sobra's Play link.
  ///
  /// In es, this message translates to:
  /// **'Recomendar Sobrita a un amigo'**
  String get settingsShareApp;

  /// Short action word at the end of the settlement share card.
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get shareAction;

  /// Settlement card shown only when money was left over; opens the share sheet.
  ///
  /// In es, this message translates to:
  /// **'Presúmele a un amigo'**
  String get settlementShareTitle;

  /// Second line under settlementShareTitle.
  ///
  /// In es, this message translates to:
  /// **'Comparte Sobrita con un enlace'**
  String get settlementShareHint;

  /// Text placed in the share sheet from the settlement screen. The Play link follows on its own line. Never includes the amount.
  ///
  /// In es, this message translates to:
  /// **'Este ciclo me sobró lana. Llevo mis gastos con un gatito en Sobrita y es gratis:'**
  String get shareMessageSettlement;

  /// Text placed in the share sheet from the Ajustes row. The Play link follows on its own line.
  ///
  /// In es, this message translates to:
  /// **'Mira esta app para anotar tus gastos con un gatito. Es gratis:'**
  String get shareMessageSettings;

  /// No description provided for @firstExpenseStepOf.
  ///
  /// In es, this message translates to:
  /// **'Tu primer gasto · {step} de {total}'**
  String firstExpenseStepOf(int step, int total);

  /// No description provided for @firstExpenseDoneStep.
  ///
  /// In es, this message translates to:
  /// **'Tu primer gasto'**
  String get firstExpenseDoneStep;

  /// No description provided for @firstExpenseAmountQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto gastaste?'**
  String get firstExpenseAmountQuestion;

  /// No description provided for @firstExpenseAmountHint.
  ///
  /// In es, this message translates to:
  /// **'Piensa en algo que hayas pagado hoy.'**
  String get firstExpenseAmountHint;

  /// No description provided for @firstExpenseAmountLater.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiarlo después.'**
  String get firstExpenseAmountLater;

  /// No description provided for @firstExpenseNotYet.
  ///
  /// In es, this message translates to:
  /// **'Aún no he gastado'**
  String get firstExpenseNotYet;

  /// No description provided for @firstExpenseWhatQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿En qué lo gastaste?'**
  String get firstExpenseWhatQuestion;

  /// No description provided for @firstExpensePaymentQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo pagaste?'**
  String get firstExpensePaymentQuestion;

  /// No description provided for @firstExpenseSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar mi gasto'**
  String get firstExpenseSave;

  /// No description provided for @firstExpenseDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Listo!'**
  String get firstExpenseDoneTitle;

  /// No description provided for @firstExpenseDoneBody.
  ///
  /// In es, this message translates to:
  /// **'Ya lo tenemos anotado.'**
  String get firstExpenseDoneBody;

  /// No description provided for @firstExpenseRecordTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu primer registro'**
  String get firstExpenseRecordTitle;

  /// No description provided for @firstExpenseStarterNote.
  ///
  /// In es, this message translates to:
  /// **'Hoy ya cuenta. Cada día que anotes, {name} se acerca.'**
  String firstExpenseStarterNote(String name);

  /// No description provided for @homeFirstExpenseTitle.
  ///
  /// In es, this message translates to:
  /// **'Un gasto, y empezamos.'**
  String get homeFirstExpenseTitle;

  /// No description provided for @homeFirstExpenseBody.
  ///
  /// In es, this message translates to:
  /// **'Anota algo que hayas pagado hoy.'**
  String get homeFirstExpenseBody;

  /// No description provided for @homeFirstExpenseAction.
  ///
  /// In es, this message translates to:
  /// **'Registrar un gasto'**
  String get homeFirstExpenseAction;

  /// No description provided for @homeFirstExpenseLater.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get homeFirstExpenseLater;

  /// No description provided for @costumeChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar disfraz'**
  String get costumeChange;

  /// No description provided for @costumeCurrent.
  ///
  /// In es, this message translates to:
  /// **'Disfraz actual: {name}'**
  String costumeCurrent(String name);

  /// No description provided for @costumeSheetTitle.
  ///
  /// In es, this message translates to:
  /// **'Disfraces de {character}'**
  String costumeSheetTitle(String character);

  /// No description provided for @costumeDefault.
  ///
  /// In es, this message translates to:
  /// **'Original'**
  String get costumeDefault;

  /// No description provided for @costumePermanent.
  ///
  /// In es, this message translates to:
  /// **'Para siempre'**
  String get costumePermanent;

  /// No description provided for @costumeApply.
  ///
  /// In es, this message translates to:
  /// **'Usar este disfraz'**
  String get costumeApply;

  /// No description provided for @costumeCanReturn.
  ///
  /// In es, this message translates to:
  /// **'Puedes volver al original cuando quieras.'**
  String get costumeCanReturn;

  /// No description provided for @costumeNoExpiry.
  ///
  /// In es, this message translates to:
  /// **'Los disfraces recibidos se quedan contigo.'**
  String get costumeNoExpiry;

  /// No description provided for @costumeOwnedCount.
  ///
  /// In es, this message translates to:
  /// **'{count} disponibles'**
  String costumeOwnedCount(int count);

  /// No description provided for @costumeDescription.
  ///
  /// In es, this message translates to:
  /// **'{character}, {costume}'**
  String costumeDescription(String character, String costume);

  /// No description provided for @releaseTourChristmasOffer.
  ///
  /// In es, this message translates to:
  /// **'Del 30 de noviembre al 31 de diciembre de 2026, recibe los 13 disfraces navideños juntos, gratis y sin ver anuncios.'**
  String get releaseTourChristmasOffer;

  /// No description provided for @releaseTourChristmasHomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Viste a Miru para Navidad'**
  String get releaseTourChristmasHomeTitle;

  /// No description provided for @releaseTourChristmasChoose.
  ///
  /// In es, this message translates to:
  /// **'Elige un amigo que ya tengas en Colección y toca «{action}».'**
  String releaseTourChristmasChoose(String action);

  /// No description provided for @releaseTourChristmasWear.
  ///
  /// In es, this message translates to:
  /// **'Elige un disfraz y toca «{action}».'**
  String releaseTourChristmasWear(String action);

  /// No description provided for @releaseTourChristmasHome.
  ///
  /// In es, this message translates to:
  /// **'En Inicio verás a tu amigo moverse con su nuevo disfraz.'**
  String get releaseTourChristmasHome;

  /// No description provided for @christmasGiftTitle.
  ///
  /// In es, this message translates to:
  /// **'Un regalo de Navidad'**
  String get christmasGiftTitle;

  /// No description provided for @christmasGiftClaim.
  ///
  /// In es, this message translates to:
  /// **'Recibir los disfraces navideños gratis'**
  String get christmasGiftClaim;

  /// No description provided for @costumeSanta.
  ///
  /// In es, this message translates to:
  /// **'Papá Noel'**
  String get costumeSanta;

  /// No description provided for @costumeHollyBeret.
  ///
  /// In es, this message translates to:
  /// **'Corona de acebo y boina'**
  String get costumeHollyBeret;

  /// No description provided for @costumeNutcracker.
  ///
  /// In es, this message translates to:
  /// **'Cascanueces'**
  String get costumeNutcracker;

  /// No description provided for @costumeChristmasPresent.
  ///
  /// In es, this message translates to:
  /// **'Regalo de Navidad'**
  String get costumeChristmasPresent;

  /// No description provided for @costumeReindeer.
  ///
  /// In es, this message translates to:
  /// **'Reno de nariz roja'**
  String get costumeReindeer;

  /// No description provided for @costumeChristmasTree.
  ///
  /// In es, this message translates to:
  /// **'Árbol de Navidad'**
  String get costumeChristmasTree;

  /// No description provided for @costumeGiftElf.
  ///
  /// In es, this message translates to:
  /// **'Duende de los regalos'**
  String get costumeGiftElf;

  /// No description provided for @costumeChristmasPost.
  ///
  /// In es, this message translates to:
  /// **'Cartero de Navidad'**
  String get costumeChristmasPost;

  /// No description provided for @costumeSnowFairy.
  ///
  /// In es, this message translates to:
  /// **'Hada de nieve'**
  String get costumeSnowFairy;

  /// No description provided for @costumeCaroler.
  ///
  /// In es, this message translates to:
  /// **'Cantante de villancicos'**
  String get costumeCaroler;

  /// No description provided for @costumeCocoaSweater.
  ///
  /// In es, this message translates to:
  /// **'Suéter de cacao'**
  String get costumeCocoaSweater;

  /// No description provided for @costumeSnowman.
  ///
  /// In es, this message translates to:
  /// **'Muñeco de nieve'**
  String get costumeSnowman;

  /// No description provided for @costumeStarlight.
  ///
  /// In es, this message translates to:
  /// **'Luz de estrella navideña'**
  String get costumeStarlight;

  /// No description provided for @seasonalGiftTitle.
  ///
  /// In es, this message translates to:
  /// **'Un regalo de temporada'**
  String get seasonalGiftTitle;

  /// No description provided for @seasonalGiftBody.
  ///
  /// In es, this message translates to:
  /// **'Primero te mostramos a los amigos que ya tienes.'**
  String get seasonalGiftBody;

  /// No description provided for @seasonalGiftView.
  ///
  /// In es, this message translates to:
  /// **'Ver regalo'**
  String get seasonalGiftView;

  /// No description provided for @seasonalGiftClaim.
  ///
  /// In es, this message translates to:
  /// **'Recibir disfraces para mis amigos'**
  String get seasonalGiftClaim;

  /// No description provided for @seasonalGiftDeadline.
  ///
  /// In es, this message translates to:
  /// **'Gratis hasta el {date}'**
  String seasonalGiftDeadline(String date);

  /// No description provided for @seasonalGiftKeeps.
  ///
  /// In es, this message translates to:
  /// **'Una vez recibidos, son tuyos para siempre.'**
  String get seasonalGiftKeeps;

  /// No description provided for @seasonalGiftLockedCharacters.
  ///
  /// In es, this message translates to:
  /// **'Los disfraces de amigos que consigas después también quedan guardados.'**
  String get seasonalGiftLockedCharacters;

  /// No description provided for @seasonalGiftReceived.
  ///
  /// In es, this message translates to:
  /// **'¡Ya tienes los disfraces!'**
  String get seasonalGiftReceived;

  /// No description provided for @seasonalGiftWardrobe.
  ///
  /// In es, this message translates to:
  /// **'Probar en Decorar'**
  String get seasonalGiftWardrobe;

  /// No description provided for @seasonalGiftClosed.
  ///
  /// In es, this message translates to:
  /// **'El plazo para recibir este regalo terminó.'**
  String get seasonalGiftClosed;

  /// No description provided for @seasonalGiftPreview.
  ///
  /// In es, this message translates to:
  /// **'Disfraces para tus amigos'**
  String get seasonalGiftPreview;

  /// No description provided for @seasonalGiftReady.
  ///
  /// In es, this message translates to:
  /// **'Ya puedes usarlo'**
  String get seasonalGiftReady;

  /// No description provided for @seasonalGiftStorageTitle.
  ///
  /// In es, this message translates to:
  /// **'Los {count} disfraces son tuyos para siempre'**
  String seasonalGiftStorageTitle(int count);

  /// No description provided for @seasonalGiftLastDayTitle.
  ///
  /// In es, this message translates to:
  /// **'Hoy es el último día del regalo'**
  String get seasonalGiftLastDayTitle;

  /// No description provided for @seasonalGiftLastDayBody.
  ///
  /// In es, this message translates to:
  /// **'Recibe los {count} disfraces gratis antes de medianoche. Una vez recibidos, son tuyos para siempre.'**
  String seasonalGiftLastDayBody(int count);

  /// No description provided for @costumeDracula.
  ///
  /// In es, this message translates to:
  /// **'Drácula'**
  String get costumeDracula;

  /// No description provided for @costumeFrankenstein.
  ///
  /// In es, this message translates to:
  /// **'Frankenstein'**
  String get costumeFrankenstein;

  /// No description provided for @costumeWerewolf.
  ///
  /// In es, this message translates to:
  /// **'Hombre lobo'**
  String get costumeWerewolf;

  /// No description provided for @costumePumpkin.
  ///
  /// In es, this message translates to:
  /// **'Duende calabaza'**
  String get costumePumpkin;

  /// No description provided for @costumeMummy.
  ///
  /// In es, this message translates to:
  /// **'Momia'**
  String get costumeMummy;

  /// No description provided for @costumeCatrina.
  ///
  /// In es, this message translates to:
  /// **'Catrina'**
  String get costumeCatrina;

  /// No description provided for @costumeGhostPirate.
  ///
  /// In es, this message translates to:
  /// **'Pirata fantasma'**
  String get costumeGhostPirate;

  /// No description provided for @costumeSwampMonster.
  ///
  /// In es, this message translates to:
  /// **'Monstruo del pantano'**
  String get costumeSwampMonster;

  /// No description provided for @costumeMoonWitch.
  ///
  /// In es, this message translates to:
  /// **'Bruja lunar'**
  String get costumeMoonWitch;

  /// No description provided for @costumeCalaveraMusician.
  ///
  /// In es, this message translates to:
  /// **'Músico calavera'**
  String get costumeCalaveraMusician;

  /// No description provided for @costumeScarecrow.
  ///
  /// In es, this message translates to:
  /// **'Espantapájaros'**
  String get costumeScarecrow;

  /// No description provided for @costumeLittleGhost.
  ///
  /// In es, this message translates to:
  /// **'Fantasmita'**
  String get costumeLittleGhost;

  /// No description provided for @goalTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi meta'**
  String get goalTitle;

  /// No description provided for @goalEmptyPrompt.
  ///
  /// In es, this message translates to:
  /// **'¿Para qué te gustaría ahorrar?'**
  String get goalEmptyPrompt;

  /// No description provided for @goalCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear meta'**
  String get goalCreate;

  /// No description provided for @goalEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar meta'**
  String get goalEdit;

  /// No description provided for @goalNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la meta'**
  String get goalNameLabel;

  /// No description provided for @goalNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Unos tenis nuevos'**
  String get goalNameHint;

  /// No description provided for @goalNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre de hasta 60 caracteres.'**
  String get goalNameRequired;

  /// No description provided for @goalTargetAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto de la meta'**
  String get goalTargetAmount;

  /// No description provided for @goalTargetAmountInvalid.
  ///
  /// In es, this message translates to:
  /// **'Escribe un monto mayor que cero.'**
  String get goalTargetAmountInvalid;

  /// No description provided for @goalStartingAmount.
  ///
  /// In es, this message translates to:
  /// **'Lo que ya tienes ahorrado'**
  String get goalStartingAmount;

  /// No description provided for @goalStartingHint.
  ///
  /// In es, this message translates to:
  /// **'Incluye solo dinero que ya apartaste de tus gastos diarios.'**
  String get goalStartingHint;

  /// No description provided for @goalStartingAmountInvalid.
  ///
  /// In es, this message translates to:
  /// **'Escribe cero o un monto positivo.'**
  String get goalStartingAmountInvalid;

  /// No description provided for @goalOptionalPlan.
  ///
  /// In es, this message translates to:
  /// **'Plan de ahorro (opcional)'**
  String get goalOptionalPlan;

  /// No description provided for @goalTargetDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha de la meta'**
  String get goalTargetDate;

  /// No description provided for @goalDateUnset.
  ///
  /// In es, this message translates to:
  /// **'Elegir después'**
  String get goalDateUnset;

  /// No description provided for @goalDateClear.
  ///
  /// In es, this message translates to:
  /// **'Quitar fecha'**
  String get goalDateClear;

  /// No description provided for @goalProductLink.
  ///
  /// In es, this message translates to:
  /// **'Enlace del producto'**
  String get goalProductLink;

  /// No description provided for @goalProductLinkHint.
  ///
  /// In es, this message translates to:
  /// **'Pega el enlace de un producto'**
  String get goalProductLinkHint;

  /// No description provided for @goalPasteLink.
  ///
  /// In es, this message translates to:
  /// **'Pegar enlace'**
  String get goalPasteLink;

  /// No description provided for @goalOpenProduct.
  ///
  /// In es, this message translates to:
  /// **'Ver producto'**
  String get goalOpenProduct;

  /// No description provided for @goalImportFromLink.
  ///
  /// In es, this message translates to:
  /// **'Traer datos del enlace'**
  String get goalImportFromLink;

  /// No description provided for @goalManualEntry.
  ///
  /// In es, this message translates to:
  /// **'Escribir a mano'**
  String get goalManualEntry;

  /// No description provided for @goalPhotoRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar foto'**
  String get goalPhotoRemove;

  /// No description provided for @goalPriceReview.
  ///
  /// In es, this message translates to:
  /// **'Revisa la foto y el monto que trajimos. Puedes incluir el envío y ajustar el monto. El precio no se actualiza automáticamente.'**
  String get goalPriceReview;

  /// No description provided for @goalCurrencyMismatch.
  ///
  /// In es, this message translates to:
  /// **'El precio del producto está en {currency}. Escribe el monto de tu meta en la moneda de la app.'**
  String goalCurrencyMismatch(String currency);

  /// No description provided for @goalSaved.
  ///
  /// In es, this message translates to:
  /// **'Meta guardada'**
  String get goalSaved;

  /// No description provided for @goalSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar meta'**
  String get goalSave;

  /// No description provided for @goalDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar meta'**
  String get goalDelete;

  /// No description provided for @goalDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar esta meta?'**
  String get goalDeleteTitle;

  /// No description provided for @goalDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'Solo se elimina la meta. Tus registros de ingresos y gastos se conservan.'**
  String get goalDeleteBody;

  /// No description provided for @goalRemaining.
  ///
  /// In es, this message translates to:
  /// **'Te faltan {amount}'**
  String goalRemaining(String amount);

  /// No description provided for @goalReached.
  ///
  /// In es, this message translates to:
  /// **'¡Meta alcanzada!'**
  String get goalReached;

  /// No description provided for @goalRecordSavings.
  ///
  /// In es, this message translates to:
  /// **'Registrar ahorro'**
  String get goalRecordSavings;

  /// No description provided for @goalProgressExplanation.
  ///
  /// In es, this message translates to:
  /// **'Se suman el monto inicial, el ahorro registrado desde que creaste la meta y los montos confirmados al cerrar cada ciclo. No se transfiere dinero.'**
  String get goalProgressExplanation;

  /// No description provided for @goalBrowserTitle.
  ///
  /// In es, this message translates to:
  /// **'Revisar producto'**
  String get goalBrowserTitle;

  /// No description provided for @goalBrowserInstructions.
  ///
  /// In es, this message translates to:
  /// **'Abre el producto y toca el botón de abajo. Si la tienda pide una verificación, complétala tú.'**
  String get goalBrowserInstructions;

  /// No description provided for @goalBrowserRead.
  ///
  /// In es, this message translates to:
  /// **'Leer datos del producto'**
  String get goalBrowserRead;

  /// No description provided for @goalBrowserManual.
  ///
  /// In es, this message translates to:
  /// **'Continuar a mano'**
  String get goalBrowserManual;

  /// No description provided for @goalBrowserLoading.
  ///
  /// In es, this message translates to:
  /// **'Cargando la tienda…'**
  String get goalBrowserLoading;

  /// No description provided for @goalBrowserLoadFailed.
  ///
  /// In es, this message translates to:
  /// **'No pudimos abrir la página. Puedes volver a intentar o escribir los datos a mano.'**
  String get goalBrowserLoadFailed;

  /// No description provided for @goalBrowserRetry.
  ///
  /// In es, this message translates to:
  /// **'Volver a intentar'**
  String get goalBrowserRetry;

  /// No description provided for @goalBrowserVerification.
  ///
  /// In es, this message translates to:
  /// **'La tienda pide una verificación. Complétala tú y vuelve a leer los datos cuando aparezca el producto.'**
  String get goalBrowserVerification;

  /// No description provided for @goalBrowserNoProduct.
  ///
  /// In es, this message translates to:
  /// **'No encontramos datos claros del producto. Puedes volver a intentar desde su página o escribirlos a mano.'**
  String get goalBrowserNoProduct;

  /// No description provided for @goalBrowserUnsupported.
  ///
  /// In es, this message translates to:
  /// **'Este dispositivo no permite abrir la tienda dentro de la app. Puedes escribir los datos a mano.'**
  String get goalBrowserUnsupported;

  /// No description provided for @goalInvalidLink.
  ///
  /// In es, this message translates to:
  /// **'Pega un enlace válido de un producto que empiece con https://.'**
  String get goalInvalidLink;

  /// No description provided for @goalChooseType.
  ///
  /// In es, this message translates to:
  /// **'¿Qué meta quieres crear?'**
  String get goalChooseType;

  /// No description provided for @goalAmountType.
  ///
  /// In es, this message translates to:
  /// **'Ahorrar una cantidad'**
  String get goalAmountType;

  /// No description provided for @goalAmountTypeDescription.
  ///
  /// In es, this message translates to:
  /// **'Junta dinero para emergencias, un viaje o lo que tú elijas.'**
  String get goalAmountTypeDescription;

  /// No description provided for @goalProductType.
  ///
  /// In es, this message translates to:
  /// **'Algo que quiero comprar'**
  String get goalProductType;

  /// No description provided for @goalProductTypeDescription.
  ///
  /// In es, this message translates to:
  /// **'Trae la foto y el precio desde el enlace del producto.'**
  String get goalProductTypeDescription;

  /// No description provided for @goalChangeType.
  ///
  /// In es, this message translates to:
  /// **'Cambiar tipo de meta'**
  String get goalChangeType;

  /// No description provided for @goalAmountNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Fondo de emergencia, ahorro para un viaje'**
  String get goalAmountNameHint;

  /// No description provided for @goalAmountIntro.
  ///
  /// In es, this message translates to:
  /// **'Solo escribe un nombre y el monto de tu meta, sin foto ni enlace.'**
  String get goalAmountIntro;

  /// No description provided for @goalCyclePopupTitle.
  ///
  /// In es, this message translates to:
  /// **'Cierre de este ciclo'**
  String get goalCyclePopupTitle;

  /// No description provided for @goalCycleLeftover.
  ///
  /// In es, this message translates to:
  /// **'¡Te sobraron {amount}!'**
  String goalCycleLeftover(String amount);

  /// No description provided for @goalCycleApplyTo.
  ///
  /// In es, this message translates to:
  /// **'¿Los guardamos para «{name}»?'**
  String goalCycleApplyTo(String name);

  /// No description provided for @goalCurrentAmount.
  ///
  /// In es, this message translates to:
  /// **'Llevas ahorrado'**
  String get goalCurrentAmount;

  /// No description provided for @goalAfterAmount.
  ///
  /// In es, this message translates to:
  /// **'Después de guardar'**
  String get goalAfterAmount;

  /// No description provided for @goalAllocateAll.
  ///
  /// In es, this message translates to:
  /// **'Guardar todo: {amount}'**
  String goalAllocateAll(String amount);

  /// No description provided for @goalAllocateAmount.
  ///
  /// In es, this message translates to:
  /// **'Sumar {amount} a mi meta'**
  String goalAllocateAmount(String amount);

  /// No description provided for @goalChangeAmount.
  ///
  /// In es, this message translates to:
  /// **'Cambiar monto'**
  String get goalChangeAmount;

  /// No description provided for @goalLater.
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get goalLater;

  /// No description provided for @goalAllocationNotice.
  ///
  /// In es, this message translates to:
  /// **'Se registra en tu meta. No se transfiere dinero.'**
  String get goalAllocationNotice;

  /// No description provided for @goalNoGoalInvitation.
  ///
  /// In es, this message translates to:
  /// **'¿Empezamos tu primera meta con este dinero?'**
  String get goalNoGoalInvitation;

  /// No description provided for @goalNoGoalExamples.
  ///
  /// In es, this message translates to:
  /// **'Emergencias · Viajes · Algo que quieres comprar'**
  String get goalNoGoalExamples;

  /// No description provided for @goalCreateAndAllocate.
  ///
  /// In es, this message translates to:
  /// **'Crear meta y ahorrar'**
  String get goalCreateAndAllocate;

  /// No description provided for @goalCreateThenConfirm.
  ///
  /// In es, this message translates to:
  /// **'Después de crear la meta, confirma cuánto quieres guardar.'**
  String get goalCreateThenConfirm;

  /// No description provided for @goalAllocationAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto que quieres guardar'**
  String get goalAllocationAmount;

  /// No description provided for @goalAllocationMaximum.
  ///
  /// In es, this message translates to:
  /// **'Puedes registrar hasta {amount}'**
  String goalAllocationMaximum(String amount);

  /// No description provided for @goalAllocationInvalid.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un monto mayor que cero y no mayor que {amount}.'**
  String goalAllocationInvalid(String amount);

  /// No description provided for @goalAllocationSaved.
  ///
  /// In es, this message translates to:
  /// **'Sumaste {amount} a tu meta'**
  String goalAllocationSaved(String amount);

  /// No description provided for @goalAllocateFromCycle.
  ///
  /// In es, this message translates to:
  /// **'Guardar para mi meta'**
  String get goalAllocateFromCycle;

  /// No description provided for @goalCycleAllocated.
  ///
  /// In es, this message translates to:
  /// **'Registrado en tu meta: {amount}'**
  String goalCycleAllocated(String amount);

  /// No description provided for @goalCompleted.
  ///
  /// In es, this message translates to:
  /// **'Completada'**
  String get goalCompleted;

  /// No description provided for @goalCompletionTitle.
  ///
  /// In es, this message translates to:
  /// **'Meta cumplida'**
  String get goalCompletionTitle;

  /// No description provided for @goalCompletionHeadline.
  ///
  /// In es, this message translates to:
  /// **'¡Cumpliste tu meta «{name}»!'**
  String goalCompletionHeadline(String name);

  /// No description provided for @goalCompletionBody.
  ///
  /// In es, this message translates to:
  /// **'Lo lograste, ahorro a ahorro.'**
  String get goalCompletionBody;

  /// No description provided for @goalNewGoal.
  ///
  /// In es, this message translates to:
  /// **'Crear nueva meta'**
  String get goalNewGoal;

  /// No description provided for @goalCompletionKept.
  ///
  /// In es, this message translates to:
  /// **'La meta cumplida queda en tu historial.'**
  String get goalCompletionKept;

  /// No description provided for @goalCompletedHistory.
  ///
  /// In es, this message translates to:
  /// **'Metas cumplidas'**
  String get goalCompletedHistory;

  /// No description provided for @goalCompletedOn.
  ///
  /// In es, this message translates to:
  /// **'Cumplida el {date}'**
  String goalCompletedOn(String date);

  /// No description provided for @goalNoCompletedHistory.
  ///
  /// In es, this message translates to:
  /// **'Todavía no has cumplido ninguna meta.'**
  String get goalNoCompletedHistory;

  /// No description provided for @goalCycleUnavailable.
  ///
  /// In es, this message translates to:
  /// **'No queda dinero de este ciclo para guardar.'**
  String get goalCycleUnavailable;

  /// No description provided for @goalNextGoalInvitation.
  ///
  /// In es, this message translates to:
  /// **'¿Empezamos tu próxima meta con lo que sobró?'**
  String get goalNextGoalInvitation;

  /// Chip on the Inicio goal card: whole days until the goal date. 0 is the goal date itself.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =0{Hoy} =1{1 día} other{{days} días}}'**
  String goalCardDaysLeft(int days);

  /// Line on the Inicio goal card when the goal has a date that has not passed. {date} is written short; {amount} is formatted money still missing.
  ///
  /// In es, this message translates to:
  /// **'Hasta el {date}: faltan {amount}'**
  String goalCardUntil(String date, String amount);

  /// Line on the Inicio goal card when the goal date has passed and the goal is not reached yet.
  ///
  /// In es, this message translates to:
  /// **'Ya pasó el {date} · faltan {amount}'**
  String goalCardDatePassed(String date, String amount);

  /// Line on the Inicio goal card when the goal date is more than a month away. {date} may include the year; {amount} is the missing money split over the pay cycles left, rounded up to a whole unit.
  ///
  /// In es, this message translates to:
  /// **'Hasta el {date}: {amount} por ciclo'**
  String goalCardPerCycle(String date, String amount);

  /// Button on the goal screen: record buying the thing with the goal's money.
  ///
  /// In es, this message translates to:
  /// **'Ya lo compré'**
  String get goalPurchaseAction;

  /// Title of the goal purchase screen.
  ///
  /// In es, this message translates to:
  /// **'Lo compré con mi meta'**
  String get goalPurchaseTitle;

  /// Label of the amount paid.
  ///
  /// In es, this message translates to:
  /// **'Lo que pagaste'**
  String get goalPurchaseAmount;

  /// Helper under the amount: the most that can be paid from the goal.
  ///
  /// In es, this message translates to:
  /// **'Hasta {amount}, lo que juntaste'**
  String goalPurchaseAmountHelper(String amount);

  /// Button: read the current price from the saved product link (prices change, e.g. Buen Fin).
  ///
  /// In es, this message translates to:
  /// **'Leer el precio de hoy en el enlace'**
  String get goalPurchaseRefreshPrice;

  /// Shown after reading the price from the link.
  ///
  /// In es, this message translates to:
  /// **'Precio de hoy: {amount}'**
  String goalPurchasePriceRead(String amount);

  /// The product page had no readable price.
  ///
  /// In es, this message translates to:
  /// **'No encontramos el precio. Escríbelo tú.'**
  String get goalPurchasePriceMissing;

  /// Summary row: the goal's progress.
  ///
  /// In es, this message translates to:
  /// **'Lo que juntaste'**
  String get goalPurchaseSaved;

  /// Summary row: progress minus the price.
  ///
  /// In es, this message translates to:
  /// **'Te sobra'**
  String get goalPurchaseLeft;

  /// Explains that the purchase does not touch today's money or the cycle budget.
  ///
  /// In es, this message translates to:
  /// **'Lo pagas con lo que juntaste: lo que te queda hoy y el presupuesto del ciclo no cambian.'**
  String get goalPurchaseOutsideBudget;

  /// Error when the price is above what the goal saved.
  ///
  /// In es, this message translates to:
  /// **'Juntaste {amount}. Lo que pase de eso regístralo como un gasto normal.'**
  String goalPurchaseTooMuch(String amount);

  /// Primary button: record the expense and move the goal to history.
  ///
  /// In es, this message translates to:
  /// **'Registrar y cerrar la meta'**
  String get goalPurchaseConfirm;

  /// Secondary button when money is left over: record, then open a new goal starting with the rest.
  ///
  /// In es, this message translates to:
  /// **'Registrar y empezar otra meta con lo que sobra'**
  String get goalPurchaseConfirmNext;

  /// Snack bar after recording. {name} is the goal name.
  ///
  /// In es, this message translates to:
  /// **'Compra registrada: {name}'**
  String goalPurchaseRecorded(String name);

  /// Marks a goal purchase in the movements list, like the fixed-expense badge.
  ///
  /// In es, this message translates to:
  /// **'Meta'**
  String get goalPurchaseBadge;

  /// Type column of the ledger export for a goal purchase.
  ///
  /// In es, this message translates to:
  /// **'Compra con meta'**
  String get csvTypeGoalPurchase;

  /// Goal history row of a goal that ended in a purchase.
  ///
  /// In es, this message translates to:
  /// **'Comprado por {amount}'**
  String goalCompletedPurchased(String amount);

  /// Link in the cycle-close goal popup that opens the full settlement screen (XP breakdown, collection, share).
  ///
  /// In es, this message translates to:
  /// **'Ver el cierre completo'**
  String get goalCycleDetails;

  /// No description provided for @goalItemsType.
  ///
  /// In es, this message translates to:
  /// **'Varias cosas'**
  String get goalItemsType;

  /// No description provided for @goalItemsDescription.
  ///
  /// In es, this message translates to:
  /// **'Un viaje o proyecto, con varias compras en una sola meta.'**
  String get goalItemsDescription;

  /// No description provided for @goalItemsTitle.
  ///
  /// In es, this message translates to:
  /// **'Lo que vas a comprar'**
  String get goalItemsTitle;

  /// No description provided for @goalItemAdd.
  ///
  /// In es, this message translates to:
  /// **'Agregar cosa'**
  String get goalItemAdd;

  /// No description provided for @goalItemName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get goalItemName;

  /// No description provided for @goalItemPrice.
  ///
  /// In es, this message translates to:
  /// **'Precio previsto'**
  String get goalItemPrice;

  /// No description provided for @goalItemsOrder.
  ///
  /// In es, this message translates to:
  /// **'Cambiar orden'**
  String get goalItemsOrder;

  /// No description provided for @goalItemsOrderHint.
  ///
  /// In es, this message translates to:
  /// **'Lo que guardas llena primero lo de arriba.'**
  String get goalItemsOrderHint;

  /// No description provided for @goalItemReady.
  ///
  /// In es, this message translates to:
  /// **'Ya te alcanza'**
  String get goalItemReady;

  /// No description provided for @goalItemWaiting.
  ///
  /// In es, this message translates to:
  /// **'En fila'**
  String get goalItemWaiting;

  /// No description provided for @goalItemPurchased.
  ///
  /// In es, this message translates to:
  /// **'Comprado'**
  String get goalItemPurchased;

  /// No description provided for @goalItemView.
  ///
  /// In es, this message translates to:
  /// **'Ver producto'**
  String get goalItemView;

  /// No description provided for @goalItemRecord.
  ///
  /// In es, this message translates to:
  /// **'Ya lo compré'**
  String get goalItemRecord;

  /// No description provided for @goalItemsRemainingFunds.
  ///
  /// In es, this message translates to:
  /// **'Dinero disponible'**
  String get goalItemsRemainingFunds;

  /// No description provided for @goalItemsSpent.
  ///
  /// In es, this message translates to:
  /// **'Ya comprado'**
  String get goalItemsSpent;

  /// No description provided for @goalItemsProgressHint.
  ///
  /// In es, this message translates to:
  /// **'El avance incluye lo que ya compraste.'**
  String get goalItemsProgressHint;

  /// No description provided for @goalItemsLedgerHint.
  ///
  /// In es, this message translates to:
  /// **'Se registra como gasto de tu meta. Tu dinero de hoy y el presupuesto del ciclo no cambian. No lo registres otra vez.'**
  String get goalItemsLedgerHint;

  /// No description provided for @goalItemsViewLedger.
  ///
  /// In es, this message translates to:
  /// **'Ver movimientos'**
  String get goalItemsViewLedger;

  /// No description provided for @goalItemsManual.
  ///
  /// In es, this message translates to:
  /// **'Monto propio'**
  String get goalItemsManual;

  /// No description provided for @goalItemRemoveTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar esta cosa?'**
  String get goalItemRemoveTitle;

  /// No description provided for @goalItemRemoveBody.
  ///
  /// In es, this message translates to:
  /// **'El total de tu meta cambiará. El dinero guardado se queda en la meta.'**
  String get goalItemRemoveBody;

  /// No description provided for @goalItemsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} cosas'**
  String goalItemsCount(int count);

  /// No description provided for @goalItemsPurchasedCount.
  ///
  /// In es, this message translates to:
  /// **'{count} compradas'**
  String goalItemsPurchasedCount(int count);

  /// No description provided for @goalItemShort.
  ///
  /// In es, this message translates to:
  /// **'Faltan {amount}'**
  String goalItemShort(String amount);

  /// No description provided for @goalItemsTotal.
  ///
  /// In es, this message translates to:
  /// **'Total de la meta: {amount}'**
  String goalItemsTotal(String amount);

  /// No description provided for @goalItemsAddRequired.
  ///
  /// In es, this message translates to:
  /// **'Agrega al menos una cosa.'**
  String get goalItemsAddRequired;

  /// No description provided for @goalItemsPurchaseSaved.
  ///
  /// In es, this message translates to:
  /// **'Registraste la compra: {name}'**
  String goalItemsPurchaseSaved(String name);

  /// No description provided for @goalItemsOriginalPrice.
  ///
  /// In es, this message translates to:
  /// **'Precio previsto: {amount}'**
  String goalItemsOriginalPrice(String amount);

  /// No description provided for @goalItemsPurchaseConfirm.
  ///
  /// In es, this message translates to:
  /// **'Registrar compra'**
  String get goalItemsPurchaseConfirm;

  /// No description provided for @goalItemsLimit.
  ///
  /// In es, this message translates to:
  /// **'Máximo 100 cosas por meta.'**
  String get goalItemsLimit;

  /// No description provided for @goalItemMoveUp.
  ///
  /// In es, this message translates to:
  /// **'Subir'**
  String get goalItemMoveUp;

  /// No description provided for @goalItemMoveDown.
  ///
  /// In es, this message translates to:
  /// **'Bajar'**
  String get goalItemMoveDown;

  /// No description provided for @releaseNote1020Goals.
  ///
  /// In es, this message translates to:
  /// **'Añade varios artículos a una sola meta, ordénalos y consulta tus compras y el saldo restante.'**
  String get releaseNote1020Goals;

  /// No description provided for @releaseNote1020Companion.
  ///
  /// In es, this message translates to:
  /// **'Llegaron Ajolote y el Tapete de nube. Desbloquea cada uno para siempre viendo 2 anuncios.'**
  String get releaseNote1020Companion;

  /// No description provided for @releaseNote1022Cycle.
  ///
  /// In es, this message translates to:
  /// **'Inicio muestra primero lo que te queda del mes, la quincena o la semana. Lo que puedes gastar hoy va aparte.'**
  String get releaseNote1022Cycle;

  /// No description provided for @releaseNote1022Saved.
  ///
  /// In es, this message translates to:
  /// **'Al guardar un gasto o un ingreso ves cómo cambió tu dinero. Los ingresos van al presupuesto o a tus ahorros, tú eliges.'**
  String get releaseNote1022Saved;

  /// No description provided for @releaseTourExpenseTitle.
  ///
  /// In es, this message translates to:
  /// **'Mira cuánto te queda\ntras cada gasto'**
  String get releaseTourExpenseTitle;

  /// No description provided for @releaseTourCoffee.
  ///
  /// In es, this message translates to:
  /// **'Un café'**
  String get releaseTourCoffee;

  /// No description provided for @releaseTourExpenseHint.
  ///
  /// In es, this message translates to:
  /// **'Al guardar el gasto, verás cuánto te queda.'**
  String get releaseTourExpenseHint;

  /// No description provided for @releaseTourSavingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Elige de dónde\nsale tu ahorro'**
  String get releaseTourSavingsTitle;

  /// No description provided for @releaseTourSavingsExample.
  ///
  /// In es, this message translates to:
  /// **'Ejemplo · Si ahorras {amount}'**
  String releaseTourSavingsExample(String amount);

  /// No description provided for @releaseTourUnchanged.
  ///
  /// In es, this message translates to:
  /// **'Sin cambios'**
  String get releaseTourUnchanged;

  /// No description provided for @releaseTourMoneyDone.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get releaseTourMoneyDone;

  /// No description provided for @releaseTourGoalsTitle.
  ///
  /// In es, this message translates to:
  /// **'Todo lo que quieres,\nen una sola meta'**
  String get releaseTourGoalsTitle;

  /// No description provided for @releaseTourGoalsOrder.
  ///
  /// In es, this message translates to:
  /// **'Añade artículos y elige su orden'**
  String get releaseTourGoalsOrder;

  /// No description provided for @releaseTourGoalsTrack.
  ///
  /// In es, this message translates to:
  /// **'Consulta tus compras y el saldo restante'**
  String get releaseTourGoalsTrack;

  /// No description provided for @releaseTourGoalsHint.
  ///
  /// In es, this message translates to:
  /// **'Añade un artículo desde Mi meta'**
  String get releaseTourGoalsHint;

  /// No description provided for @releaseTourCompanionTitle.
  ///
  /// In es, this message translates to:
  /// **'Un nuevo amigo,\nun rincón más acogedor'**
  String get releaseTourCompanionTitle;

  /// No description provided for @releaseTourAxolotl.
  ///
  /// In es, this message translates to:
  /// **'Ajolote · Nuevo personaje'**
  String get releaseTourAxolotl;

  /// No description provided for @releaseTourCloudRug.
  ///
  /// In es, this message translates to:
  /// **'Tapete de nube · Nueva decoración'**
  String get releaseTourCloudRug;

  /// No description provided for @releaseTourUnlockHint.
  ///
  /// In es, this message translates to:
  /// **'Cada uno es tuyo para siempre con 2 anuncios'**
  String get releaseTourUnlockHint;

  /// No description provided for @releaseTourHeadphones.
  ///
  /// In es, this message translates to:
  /// **'Audífonos'**
  String get releaseTourHeadphones;

  /// No description provided for @releaseTourBook.
  ///
  /// In es, this message translates to:
  /// **'Libro'**
  String get releaseTourBook;

  /// No description provided for @releaseTourBag.
  ///
  /// In es, this message translates to:
  /// **'Mochila'**
  String get releaseTourBag;

  /// No description provided for @releaseTourNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get releaseTourNext;

  /// No description provided for @releaseTourView.
  ///
  /// In es, this message translates to:
  /// **'Ver novedades en imágenes'**
  String get releaseTourView;

  /// Accessible page indicator in the illustrated release announcement.
  ///
  /// In es, this message translates to:
  /// **'Página {page} de {total}'**
  String releaseTourPage(int page, int total);

  /// No description provided for @dailyReminderTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo estuvo tu día?'**
  String get dailyReminderTitle;

  /// No description provided for @dailyReminderBody.
  ///
  /// In es, this message translates to:
  /// **'¿Anotamos lo que gastaste hoy?'**
  String get dailyReminderBody;

  /// No description provided for @dailyReminderEncouragement.
  ///
  /// In es, this message translates to:
  /// **'Un pequeño registro basta.'**
  String get dailyReminderEncouragement;

  /// No description provided for @dailyReminderRecord.
  ///
  /// In es, this message translates to:
  /// **'Registrar hoy'**
  String get dailyReminderRecord;

  /// No description provided for @dailyReminderLater.
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get dailyReminderLater;

  /// No description provided for @settingsDailyReminder.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio de la noche'**
  String get settingsDailyReminder;

  /// No description provided for @settingsDailyReminderHint.
  ///
  /// In es, this message translates to:
  /// **'A las 20:30, hora local. Si ya registraste algo hoy, no te avisamos.'**
  String get settingsDailyReminderHint;

  /// No description provided for @dailyReminderDenied.
  ///
  /// In es, this message translates to:
  /// **'Permite las notificaciones de Sobrita en los ajustes del teléfono.'**
  String get dailyReminderDenied;

  /// Inicio headline label for a monthly cycle: money left in the current cycle.
  ///
  /// In es, this message translates to:
  /// **'Te queda este mes'**
  String get homeLeftMonthly;

  /// Inicio headline label for a quincena (1st–15th, 16th–end).
  ///
  /// In es, this message translates to:
  /// **'Te queda esta quincena'**
  String get homeLeftSemiMonthly;

  /// Inicio headline label for a 14-day cycle.
  ///
  /// In es, this message translates to:
  /// **'Te queda en estas dos semanas'**
  String get homeLeftBiweekly;

  /// Inicio headline label for a weekly cycle.
  ///
  /// In es, this message translates to:
  /// **'Te queda esta semana'**
  String get homeLeftWeekly;

  /// Inicio headline label for a cycle with no fixed payday. {date} is the cycle's last day, short.
  ///
  /// In es, this message translates to:
  /// **'Te queda hasta el {date}'**
  String homeLeftUntil(String date);

  /// Short widget label for the monthly headline.
  ///
  /// In es, this message translates to:
  /// **'Este mes'**
  String get homeLeftShortMonthly;

  /// Short widget label for the quincena headline.
  ///
  /// In es, this message translates to:
  /// **'Esta quincena'**
  String get homeLeftShortSemiMonthly;

  /// Short widget label for the 14-day headline.
  ///
  /// In es, this message translates to:
  /// **'Dos semanas'**
  String get homeLeftShortBiweekly;

  /// Short widget label for the weekly headline.
  ///
  /// In es, this message translates to:
  /// **'Esta semana'**
  String get homeLeftShortWeekly;

  /// Short widget label for a cycle with no fixed payday.
  ///
  /// In es, this message translates to:
  /// **'Al {date}'**
  String homeLeftShortUntil(String date);

  /// Under the Inicio headline: how much of the cycle budget is spent.
  ///
  /// In es, this message translates to:
  /// **'Llevas {spent} de {budget}'**
  String homeBudgetSpent(String spent, String budget);

  /// Under the Inicio headline: the cycle's last day and the days left. {days} is already formatted, e.g. '29 días'.
  ///
  /// In es, this message translates to:
  /// **'Hasta el {date} · {days}'**
  String homeCycleEnds(String date, String days);

  /// Inicio tile title: what can still be spent today.
  ///
  /// In es, this message translates to:
  /// **'Hoy puedes gastar'**
  String get homeTodayTile;

  /// Inicio today tile: today's limit and what was spent today.
  ///
  /// In es, this message translates to:
  /// **'Límite de hoy {limit} · gastaste {spent}'**
  String homeTodayLimitSpent(String limit, String spent);

  /// Inicio today tile when nothing was spent today.
  ///
  /// In es, this message translates to:
  /// **'Límite de hoy {limit}'**
  String homeTodayLimitOnly(String limit);

  /// Inicio today tile when today is used up: tomorrow's allowance.
  ///
  /// In es, this message translates to:
  /// **'Mañana vuelve a {amount}'**
  String homeTodayRefill(String amount);

  /// Inicio today tile when today is used up on the cycle's last day.
  ///
  /// In es, this message translates to:
  /// **'Hoy cierra el ciclo'**
  String get homeTodayLastDay;

  /// Inicio tile title: income put into savings during the current cycle.
  ///
  /// In es, this message translates to:
  /// **'Ahorro del ciclo'**
  String get homeSavedTile;

  /// Inicio savings tile: progress of the active savings goal.
  ///
  /// In es, this message translates to:
  /// **'{percent} % de tu meta'**
  String homeSavedGoal(String percent);

  /// Inicio savings tile without a goal: what the figure counts.
  ///
  /// In es, this message translates to:
  /// **'Ingresos que guardaste'**
  String get homeSavedHint;

  /// No description provided for @homeSavedBothSources.
  ///
  /// In es, this message translates to:
  /// **'Dinero ahorrado este ciclo'**
  String get homeSavedBothSources;

  /// Inicio/Presupuesto before the projection is shown. {date} is when it starts, short.
  ///
  /// In es, this message translates to:
  /// **'Verás tu cierre estimado desde el {date}'**
  String homeProjectionPending(String date);

  /// Second line of the pending projection note.
  ///
  /// In es, this message translates to:
  /// **'Con unos días más de registros será más justo.'**
  String get homeProjectionPendingWhy;

  /// Inicio line: fixed-expense payments made this cycle, which never touch the budget.
  ///
  /// In es, this message translates to:
  /// **'Gastos fijos pagados este ciclo: {amount}'**
  String homeFixedPaid(String amount);

  /// Inicio card on the first day of a new cycle.
  ///
  /// In es, this message translates to:
  /// **'Empezó un ciclo nuevo'**
  String get homeNewCycleTitle;

  /// New-cycle card: the previous cycle closed with money left.
  ///
  /// In es, this message translates to:
  /// **'El anterior cerró con {amount} de sobra.'**
  String homeNewCycleLeft(String amount);

  /// New-cycle card: the previous cycle closed over budget.
  ///
  /// In es, this message translates to:
  /// **'El anterior cerró {amount} por encima del presupuesto.'**
  String homeNewCycleOver(String amount);

  /// Snackbar after recording an everyday expense.
  ///
  /// In es, this message translates to:
  /// **'Registraste un gasto de {amount}'**
  String savedExpenseToast(String amount);

  /// Snackbar second line: the headline figure before and after. {label} is the headline label, e.g. 'Te queda este mes'.
  ///
  /// In es, this message translates to:
  /// **'{label}: de {from} a {to}'**
  String savedLeftChange(String label, String from, String to);

  /// Why the budget did not move after a fixed payment. {amount} is what is left in the cycle.
  ///
  /// In es, this message translates to:
  /// **'Es un gasto fijo: lo que te queda ({amount}) no cambia'**
  String savedFixedSame(String amount);

  /// Snackbar after income added to the cycle budget.
  ///
  /// In es, this message translates to:
  /// **'Sumaste {amount} a tu presupuesto'**
  String savedIncomeBudgetToast(String amount);

  /// Snackbar after income put into savings.
  ///
  /// In es, this message translates to:
  /// **'Guardaste {amount} en tus ahorros'**
  String savedIncomeSavingsToast(String amount);

  /// Before/after of the cycle budget, in the income form and its snackbar.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto: de {from} a {to}'**
  String budgetChange(String from, String to);

  /// Before/after of this cycle's savings, in the income form and its snackbar.
  ///
  /// In es, this message translates to:
  /// **'Ahorro del ciclo: de {from} a {to}'**
  String savingsChange(String from, String to);

  /// Before/after of the active goal's progress in percent.
  ///
  /// In es, this message translates to:
  /// **'Meta: del {from} % al {to} %'**
  String goalPercentChange(String from, String to);

  /// Income form choice: add the income to this cycle's budget.
  ///
  /// In es, this message translates to:
  /// **'Sumar a mi presupuesto'**
  String get registerAddToBudget;

  /// Explains the add-to-budget choice.
  ///
  /// In es, this message translates to:
  /// **'Tendrás más para gastar este ciclo'**
  String get registerAddToBudgetHint;

  /// Income form choice: put the income into savings.
  ///
  /// In es, this message translates to:
  /// **'Guardarlo en ahorros'**
  String get registerPutInSavings;

  /// Explains the savings choice.
  ///
  /// In es, this message translates to:
  /// **'Tu presupuesto no cambia; se suma a tus ahorros'**
  String get registerPutInSavingsHint;

  /// Income form button when the income goes to the budget.
  ///
  /// In es, this message translates to:
  /// **'Registrar ingreso'**
  String get registerSaveIncome;

  /// New-goal form: fills the starting amount with savings recorded earlier this cycle, which a goal created today would not count. {amount} is formatted money.
  ///
  /// In es, this message translates to:
  /// **'Sumar lo que ya guardaste este ciclo ({amount})'**
  String goalStartingSuggest(String amount);

  /// No description provided for @savingsAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto a ahorrar'**
  String get savingsAmount;

  /// No description provided for @savingsSource.
  ///
  /// In es, this message translates to:
  /// **'¿De dónde sale el ahorro?'**
  String get savingsSource;

  /// No description provided for @savingsNew.
  ///
  /// In es, this message translates to:
  /// **'Ingreso nuevo'**
  String get savingsNew;

  /// No description provided for @savingsNewHint.
  ///
  /// In es, this message translates to:
  /// **'Dinero que aún no registraste.'**
  String get savingsNewHint;

  /// No description provided for @savingsBudget.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto disponible'**
  String get savingsBudget;

  /// No description provided for @savingsBudgetHint.
  ///
  /// In es, this message translates to:
  /// **'Dinero que ya está en tu presupuesto.'**
  String get savingsBudgetHint;

  /// No description provided for @savingsBudgetTransfer.
  ///
  /// In es, this message translates to:
  /// **'Ahorro del presupuesto'**
  String get savingsBudgetTransfer;

  /// No description provided for @savingsAboveBudget.
  ///
  /// In es, this message translates to:
  /// **'Solo puedes ahorrar lo que queda en tu presupuesto.'**
  String get savingsAboveBudget;

  /// No description provided for @savingsOutsideCycle.
  ///
  /// In es, this message translates to:
  /// **'Para ahorrar del presupuesto, elige una fecha de este ciclo.'**
  String get savingsOutsideCycle;

  /// No description provided for @savingsGoalChanged.
  ///
  /// In es, this message translates to:
  /// **'Tu meta cambió. Vuelve a abrirla desde Mi meta.'**
  String get savingsGoalChanged;

  /// No description provided for @savingsBeforeGoal.
  ///
  /// In es, this message translates to:
  /// **'La fecha es anterior a la creación de la meta ({date}). Este ahorro no cuenta para la meta.'**
  String savingsBeforeGoal(String date);

  /// No description provided for @savingsGeneral.
  ///
  /// In es, this message translates to:
  /// **'Registrar solo como ahorro general'**
  String get savingsGeneral;

  /// No description provided for @savingsChangeDate.
  ///
  /// In es, this message translates to:
  /// **'Cambiar fecha'**
  String get savingsChangeDate;

  /// No description provided for @savingsSubmit.
  ///
  /// In es, this message translates to:
  /// **'Ahorrar {amount} para {goal}'**
  String savingsSubmit(String amount, String goal);

  /// No description provided for @savingsBudgetSame.
  ///
  /// In es, this message translates to:
  /// **'Tu presupuesto no cambia.'**
  String get savingsBudgetSame;

  /// No description provided for @savingsBudgetDeduct.
  ///
  /// In es, this message translates to:
  /// **'Tu presupuesto disponible baja {amount}.'**
  String savingsBudgetDeduct(String amount);

  /// No description provided for @savingsOtherCycle.
  ///
  /// In es, this message translates to:
  /// **'Es de otro ciclo. El ahorro de este ciclo no cambia.'**
  String get savingsOtherCycle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'ja',
    'ko',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'ar':
      {
        switch (locale.countryCode) {
          case 'AE':
            return AppLocalizationsArAe();
          case 'SA':
            return AppLocalizationsArSa();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
