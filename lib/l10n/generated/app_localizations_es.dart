// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get exitAppTitle => '¿Cerrar la app?';

  @override
  String get exitAppBody => 'Nos vemos pronto.';

  @override
  String get exitAppAction => 'Salir';

  @override
  String get startupTagline => 'Pequeños registros,\ngrandes pasos.';

  @override
  String get startupLoading => 'Cargando…';

  @override
  String get startupFailed => 'No pudimos abrir Sobrita.\nInténtalo de nuevo.';

  @override
  String get categoryFood => 'Comida';

  @override
  String get categoryTransport => 'Transporte';

  @override
  String get categoryShopping => 'Compras';

  @override
  String get categoryHome => 'Hogar';

  @override
  String get categoryServices => 'Servicios';

  @override
  String get categoryHealth => 'Salud';

  @override
  String get categoryEducation => 'Educación';

  @override
  String get categoryEntertainment => 'Ocio';

  @override
  String get categoryPets => 'Mascotas';

  @override
  String get categoryOther => 'Otros';

  @override
  String get incomeKindSalary => 'Mi pago de siempre';

  @override
  String get incomeKindExtra => 'Ingreso extra';

  @override
  String get incomeKindCash => 'Ingreso en efectivo';

  @override
  String get incomeKindRefund => 'Devolución';

  @override
  String get incomeAllocationCycle => 'Este ciclo';

  @override
  String get incomeAllocationSavings => 'Ahorro';

  @override
  String get payCycleSemiMonthly => 'Quincenal';

  @override
  String get payCycleBiweekly => 'Cada 14 días';

  @override
  String get payCycleMonthly => 'Mensual';

  @override
  String get payCycleWeekly => 'Semanal';

  @override
  String get payCycleIrregular => 'Sin fecha fija';

  @override
  String get cashResolutionExpense => 'Gasto identificado';

  @override
  String get cashResolutionIncome => 'Ingreso en efectivo';

  @override
  String get cashResolutionTransfer => 'Movimiento entre cuentas';

  @override
  String get cashResolutionCorrection => 'Corrección del conteo';

  @override
  String get cashResolutionPending => 'Diferencia por identificar';

  @override
  String get paymentMethodCash => 'Efectivo';

  @override
  String get paymentMethodCard => 'Tarjeta';

  @override
  String get movementPending => 'Pendiente';

  @override
  String get movementCashCount => 'Conteo de efectivo';

  @override
  String get xpCashCountTitle => 'Conteo de efectivo';

  @override
  String get xpCashCountDetail => 'Primer conteo con XP de la semana';

  @override
  String get xpCycleInGreenSemiMonthly => 'Cerraste la quincena en verde';

  @override
  String get xpCycleInGreenMonthly => 'Cerraste el mes en verde';

  @override
  String get xpCycleInGreenWeekly => 'Cerraste la semana en verde';

  @override
  String get xpCycleInGreenGeneric => 'Cerraste el ciclo en verde';

  @override
  String get xpCycleInGreenDetail => 'Resultado del presupuesto al cerrar';

  @override
  String xpDaysUnderDailyLimitTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días bajo tu límite',
      one: '$count día bajo tu límite',
    );
    return '$_temp0';
  }

  @override
  String get xpDaysUnderDailyLimitDetail => 'Calculado una sola vez al cerrar';

  @override
  String get xpFirstSuccessfulCycleTitle => 'Primer ciclo en verde';

  @override
  String get xpFirstSuccessfulCycleDetail => 'Bono de una sola vez';

  @override
  String xpLevelTitle1(String name) {
    return '$name curioso';
  }

  @override
  String xpLevelTitle2(String name) {
    return '$name ahorrador';
  }

  @override
  String xpLevelTitle3(String name) {
    return '$name contador';
  }

  @override
  String xpLevelTitle4(String name) {
    return '$name guardián';
  }

  @override
  String xpLevelTitle5(String name) {
    return '$name maestro';
  }

  @override
  String xpLevelTitle6(String name) {
    return '$name experto';
  }

  @override
  String xpLevelTitle7(String name) {
    return '$name estratega';
  }

  @override
  String xpLevelTitle8(String name) {
    return '$name próspero';
  }

  @override
  String xpLevelTitle9(String name) {
    return '$name sabio';
  }

  @override
  String xpLevelTitle10(String name) {
    return '$name leyenda';
  }

  @override
  String xpNoticeCyclesClosedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ciclos cerrados',
      one: 'Ciclo cerrado',
    );
    return '$_temp0';
  }

  @override
  String get xpNoticeCyclesClosedDetail => 'XP acreditados automáticamente.';

  @override
  String get xpNoticeCashCountTitle => 'Conteo de efectivo guardado';

  @override
  String get xpNoticeCashCountDetail => 'Primer conteo con XP de la semana.';

  @override
  String xpLevelUpTitle(int level) {
    return '¡NIVEL $level!';
  }

  @override
  String get xpLevelUpContinue => 'Seguir';

  @override
  String xpLevelUpItemsUnlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡$count objetos nuevos desbloqueados!',
      one: '¡Nuevo objeto desbloqueado!',
    );
    return '$_temp0';
  }

  @override
  String get dailyMissionTitle => 'Misión de hoy';

  @override
  String get dailyMissionResetHint =>
      'Cambian cada medianoche. No se acumulan.';

  @override
  String dailyMissionProgress(int done, int total) {
    return '$done de $total listas';
  }

  @override
  String get dailyMissionAllDone => '¡Listas!';

  @override
  String get dailyMissionRecordTitle => 'Registra un movimiento hoy';

  @override
  String get dailyMissionRecordHint => 'Un gasto o un ingreso';

  @override
  String get dailyMissionSameDayTitle => 'Anótalo el mismo día';

  @override
  String get dailyMissionSameDayHint => 'El gasto y el registro, hoy';

  @override
  String get dailyMissionBudgetTitle => 'Revisa tu presupuesto';

  @override
  String get dailyMissionBudgetHint => 'Abre la pestaña Presupuesto';

  @override
  String get dailyMissionNoteTitle => 'Agrega una nota';

  @override
  String get dailyMissionNoteHint => 'Un movimiento con nota';

  @override
  String get dailyMissionReceiptTitle => 'Guarda un recibo';

  @override
  String get dailyMissionReceiptHint => 'Adjunta la foto a un gasto';

  @override
  String get dailyMissionThreeTodayTitle => 'Registra tres hoy';

  @override
  String dailyMissionThreeTodayHint(int count) {
    return '$count movimientos con fecha de hoy';
  }

  @override
  String get dailyMissionDone => 'Completada';

  @override
  String get dailyMissionPending => 'Pendiente';

  @override
  String dailyMissionReadyAt(String time) {
    return 'Listo · $time';
  }

  @override
  String dailyMissionBoardSummary(
    int done,
    int total,
    int earned,
    int possible,
  ) {
    return '$done de $total listas · +$earned XP de +$possible XP hoy';
  }

  @override
  String get dailyMissionXpDetail => 'Misión completada';

  @override
  String get xpRuleDailyMission =>
      'Una vez al día; a medianoche empieza de nuevo';

  @override
  String xpNoticeMissionTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count misiones listas',
      one: 'Misión lista',
    );
    return '$_temp0';
  }

  @override
  String get xpNoticeMissionDetail => 'XP por el hábito de hoy.';

  @override
  String get storeFailureGeneric =>
      'No pudimos guardar el cambio. Vuelve a intentarlo.';

  @override
  String get storeFailureBudgetBelowCycleIncome =>
      'El total debe ser mayor que los ingresos asignados al ciclo.';

  @override
  String get storeFailureFutureMovement =>
      'No se permiten movimientos futuros.';

  @override
  String get storeFailureRestoreFailed => 'No se pudo restaurar el respaldo.';

  @override
  String get storeFailureOriginalNotKept =>
      'No se pudo conservar el archivo original.';

  @override
  String get storeFailureBackupNotSaved => 'No se pudo guardar el respaldo.';

  @override
  String get storeFailureSaveFailed => 'No se pudieron guardar los datos.';

  @override
  String get monthAbbr1 => 'ene';

  @override
  String get monthAbbr2 => 'feb';

  @override
  String get monthAbbr3 => 'mar';

  @override
  String get monthAbbr4 => 'abr';

  @override
  String get monthAbbr5 => 'may';

  @override
  String get monthAbbr6 => 'jun';

  @override
  String get monthAbbr7 => 'jul';

  @override
  String get monthAbbr8 => 'ago';

  @override
  String get monthAbbr9 => 'sep';

  @override
  String get monthAbbr10 => 'oct';

  @override
  String get monthAbbr11 => 'nov';

  @override
  String get monthAbbr12 => 'dic';

  @override
  String dateShort(String day, String month) {
    return '$day $month';
  }

  @override
  String dateFull(String day, String month, String year) {
    return '$day $month $year';
  }

  @override
  String get back => 'Volver';

  @override
  String get reduceMotion => 'Reducir movimiento';

  @override
  String get catMotionIdle => 'El gato descansa tranquilo';

  @override
  String get catMotionWalk => 'El gato camina';

  @override
  String get catMotionCalculate => 'El gato hace cuentas';

  @override
  String get catMotionSaving => 'El gato guarda monedas en la alcancía';

  @override
  String get catMotionCelebrate => 'El gato celebra contento';

  @override
  String get catMotionConcern =>
      'El gato muestra preocupación por el presupuesto';

  @override
  String get characterRoleIdle => 'El personaje descansa tranquilo';

  @override
  String get characterRoleActivity => 'El personaje está en movimiento';

  @override
  String get characterRoleProcessing => 'El personaje está haciendo cuentas';

  @override
  String get characterRolePositive => 'El personaje muestra un cambio positivo';

  @override
  String get characterRoleSuccess => 'El personaje celebra un logro';

  @override
  String get characterRoleWarning => 'El personaje muestra preocupación';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get cancel => 'Cancelar';

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabMovements => 'Movim.';

  @override
  String get tabRegister => 'Registrar';

  @override
  String get tabBudget => 'Presup.';

  @override
  String get tabSettings => 'Mi Sobrita';

  @override
  String get collectionTitle => 'Colección';

  @override
  String get collectionSettingsValue => 'Ver';

  @override
  String get collectionCharacters => 'Personajes';

  @override
  String get collectionItems => 'Objetos';

  @override
  String collectionLevel(int level) {
    return 'NIVEL $level';
  }

  @override
  String collectionOwnedCount(int owned, int total) {
    return '$owned de $total';
  }

  @override
  String get collectionCharactersHint => 'Reúne a quien te acompaña';

  @override
  String get collectionItemsHint => 'Reúne lo que va en tu espacio';

  @override
  String get collectionRooms => 'Casas';

  @override
  String get collectionRoomsHint => 'Elige dónde vive tu compañero';

  @override
  String collectionCharacterPlaceholder(int number) {
    return 'Personaje $number';
  }

  @override
  String collectionItemPlaceholder(int number) {
    return 'Objeto $number';
  }

  @override
  String get collectionEquipped => 'EQUIPADO';

  @override
  String get collectionOwned => 'OBTENIDO';

  @override
  String get collectionPlaceIt => 'Colocarlo';

  @override
  String get collectionBuy => 'COMPRAR';

  @override
  String get collectionPricePending => 'CONSULTANDO PRECIO';

  @override
  String get collectionWatchAd => 'VER ANUNCIO';

  @override
  String get collectionAdLoading => 'PREPARANDO';

  @override
  String collectionAdProgressLine(int progress, int target) {
    return '$progress/$target';
  }

  @override
  String collectionAdUnlockDaily(int progress, int target) {
    return 'Mira anuncios de recompensa · $progress/$target · uno por día';
  }

  @override
  String get collectionAdUnavailable => 'SIN ANUNCIOS';

  @override
  String get collectionAdRetry => 'REINTENTAR';

  @override
  String get collectionAdDailyCap => 'LÍMITE DE HOY';

  @override
  String get collectionAdTomorrow => 'SIGUE MAÑANA';

  @override
  String collectionUnlockedNotice(String name) {
    return '¡$name es tuyo!';
  }

  @override
  String collectionRoomUnlockedNotice(String name) {
    return '¡Ya puedes mudarte a $name!';
  }

  @override
  String get collectionAdDismissedNotice =>
      'Mira el anuncio completo para que cuente.';

  @override
  String get collectionPackOnly => 'PAQUETE';

  @override
  String get collectionPackUnlock =>
      'Viene en el paquete Los amigos de Michi. No se vende por separado.';

  @override
  String get collectionSeePack => 'VER PAQUETE';

  @override
  String get packFriendNames => 'Tranqui, Lana y Bandi';

  @override
  String get packIncludes => 'INCLUYE';

  @override
  String get packFriendsLine => '3 amigos para tu cuarto';

  @override
  String get packNoAdsLine => 'Sin anuncios generales';

  @override
  String get packOnceLine => 'Pago único, para siempre';

  @override
  String packBuy(String price) {
    return 'COMPRAR · $price';
  }

  @override
  String get collectionAlsoInPack => 'También viene en Los amigos de Michi';

  @override
  String packAlreadyOwned(String names) {
    return 'Ya tienes a $names. El paquete cuesta lo mismo.';
  }

  @override
  String get collectionGiftOnly => 'REGALO';

  @override
  String get collectionGiftUnlock => 'Un regalo especial. No se vende.';

  @override
  String collectionAdProgress(int progress, int target) {
    return 'ANUNCIO $progress/$target';
  }

  @override
  String get collectionHowToGet => 'CÓMO OBTENERLO';

  @override
  String get collectionAlreadyOwned => 'Ya forma parte de tu colección.';

  @override
  String get collectionIncludedUnlock => 'Incluido desde el inicio.';

  @override
  String collectionPurchaseUnlock(String price) {
    return 'Compra única · $price';
  }

  @override
  String collectionAdUnlock(int progress, int target) {
    return 'Mira anuncios de recompensa · $progress/$target';
  }

  @override
  String collectionLevelUnlock(int level) {
    return 'Se desbloquea en el nivel $level.';
  }

  @override
  String get collectionStorePricePending => 'precio de la tienda';

  @override
  String get collectionPreviewActionNotice =>
      'La compra y los anuncios se conectarán en una etapa posterior.';

  @override
  String get roomTitle => 'Mi casa';

  @override
  String get roomOpen => 'Abrir mi casa';

  @override
  String get roomDecorate => 'Decorar';

  @override
  String get roomDecorateTitle => 'Decorar';

  @override
  String get roomDone => 'Listo';

  @override
  String get roomThemeCasaClara => 'Casa clara';

  @override
  String get roomThemeCasaJardin => 'Casa jardín';

  @override
  String get roomThemeCasaDePlaya => 'Casa de playa';

  @override
  String get roomThemeCasaTorre => 'Casa torre';

  @override
  String get roomThemeCasaMontana => 'Casa montaña';

  @override
  String get roomThemeCasaInvernadero => 'Casa invernadero';

  @override
  String get roomChooseTheme => 'Elige el ambiente de tu casa.';

  @override
  String get roomCatReaction => '¡Hoy lo hiciste muy bien!';

  @override
  String get roomInstruction => 'Elige un objeto y toca el lugar donde va.';

  @override
  String get roomCategoryRooms => 'Casa';

  @override
  String get roomCategoryFurniture => 'Muebles';

  @override
  String get roomCategoryWallFloor => 'Pared y piso';

  @override
  String get roomCategoryProps => 'Adornos';

  @override
  String get roomCategoryCharacters => 'Personajes';

  @override
  String get roomCharacterInstruction => 'Elige quién te acompaña.';

  @override
  String get roomMoreInCollection => 'Ver más en la colección';

  @override
  String get roomDefaultRug => 'Tapete lavanda';

  @override
  String get roomFloorLamp => 'Lámpara verde';

  @override
  String get roomTablePlant => 'Planta de mesa';

  @override
  String get roomWallFrame => 'Cuadro';

  @override
  String get roomRattanChair => 'Sillón de ratán';

  @override
  String get roomStandingLamp => 'Lámpara de pie';

  @override
  String get roomWallClock => 'Reloj de pared';

  @override
  String get roomLowCabinet => 'Aparador bajo';

  @override
  String get roomSlimBookcase => 'Estantería estrecha';

  @override
  String get roomRoundSideTable => 'Mesa auxiliar redonda';

  @override
  String get roomPetBed => 'Cama para mascota';

  @override
  String get roomSavingsJar => 'Frasco de ahorros';

  @override
  String get roomWallShelf => 'Repisa de pared';

  @override
  String get roomShelfBooks => 'Libros';

  @override
  String get roomTrailingPlant => 'Planta colgante';

  @override
  String get roomTerracottaPouf => 'Puf terracota';

  @override
  String get roomBlueCreamRug => 'Tapete azul y crema';

  @override
  String get roomCloudRug => 'Tapete de nube';

  @override
  String get roomLaunchSofa => 'Sofá de terciopelo';

  @override
  String get roomLaunchTv => 'Tele de historias';

  @override
  String get roomIvorySofa => 'Sofá marfil';

  @override
  String get roomBronzeLanternLamp => 'Lámpara de bronce';

  @override
  String get launchGiftTitle => '¡Llegó tu regalo de lanzamiento!';

  @override
  String get launchGiftBody =>
      'Empezaste Sobrita a tiempo. El sofá y la tele ya son tuyos.';

  @override
  String get launchGiftGoToRoom => 'Ponerlos en mi casa';

  @override
  String get launchGiftLater => 'Después';

  @override
  String get roomSuggestCabinet =>
      'Ponlo junto a la pared izquierda. Toca el lugar marcado.';

  @override
  String get roomSuggestPetBed =>
      'Ponla a la izquierda de tu compañero. Toca el lugar marcado.';

  @override
  String get roomSuggestSavingsJar =>
      'Pon el frasco en un aparador, una mesa auxiliar o una repisa de pared. Añade uno primero si hace falta.';

  @override
  String get roomSuggestTablePlant =>
      'Pon la planta en un aparador, una mesa auxiliar o una repisa de pared. Añade uno primero si hace falta.';

  @override
  String get roomSuggestShelfProps =>
      'Pon primero un aparador, una estantería o una repisa de pared y luego coloca el adorno encima.';

  @override
  String get roomSuggestDeskLamp =>
      'Pon la lámpara en un aparador, una mesa auxiliar o una repisa de pared. Añade uno primero si hace falta.';

  @override
  String get roomSuggestWallShelf =>
      'Cuélgala en una pared libre. Toca un lugar marcado.';

  @override
  String get roomSuggestPouf =>
      'Equilibra la sala a la derecha. Toca el lugar marcado.';

  @override
  String get roomSuggestBlueRug =>
      'Ponlo debajo de tu compañero. Toca el lugar marcado.';

  @override
  String get roomSaved => 'Tu casa quedó guardada.';

  @override
  String get roomPlaced => 'Colocado';

  @override
  String get roomSurfaceWall => 'Pared';

  @override
  String get roomSurfaceFloor => 'Piso';

  @override
  String get roomSurfaceTabletop => 'Mesa';

  @override
  String get roomSurfaceRug => 'Tapete';

  @override
  String roomSlotLabel(String surface, int number) {
    return '$surface, lugar $number';
  }

  @override
  String roomPickWall(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hay $count lugares en la pared. Toca dónde va.',
      one: 'Hay un lugar en la pared. Tócalo para colgarlo.',
    );
    return '$_temp0';
  }

  @override
  String roomPickFloor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hay $count lugares en el piso. Toca dónde va.',
      one: 'Hay un lugar en el piso. Tócalo para ponerlo.',
    );
    return '$_temp0';
  }

  @override
  String roomPickTabletop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hay $count lugares en la mesa. Toca dónde va.',
      one: 'Hay un lugar en la mesa. Tócalo para ponerlo.',
    );
    return '$_temp0';
  }

  @override
  String roomPickRug(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hay $count lugares para el tapete. Toca dónde va.',
      one: 'Hay un lugar para el tapete. Tócalo para ponerlo.',
    );
    return '$_temp0';
  }

  @override
  String roomPickAny(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hay $count lugares donde puede ir. Toca dónde va.',
      one: 'Hay un lugar donde puede ir. Tócalo para ponerlo.',
    );
    return '$_temp0';
  }

  @override
  String get roomMoveOrRemove =>
      'Toca otro lugar para moverlo, o el suyo para quitarlo.';

  @override
  String get roomTapToRemove => 'Toca su lugar otra vez para quitarlo.';

  @override
  String get xpHistoryTitle => 'Tu progreso';

  @override
  String xpTotal(int count) {
    return '$count XP totales';
  }

  @override
  String get xpMaxLevel => 'Nivel máximo';

  @override
  String xpRemaining(int count) {
    return 'Faltan $count XP';
  }

  @override
  String get xpHistoryHint =>
      'El XP se acredita automáticamente. Cada fila conserva la razón y el cálculo, aunque cierres la app.';

  @override
  String get xpHistoryEmptyTitle => 'Aún no hay XP';

  @override
  String get xpHistoryEmptyMessage =>
      'El primer conteo de efectivo de la semana y el cierre de tu ciclo aparecerán aquí.';

  @override
  String xpAmount(int count) {
    return '+$count XP';
  }

  @override
  String get xpSeeCalculation => 'Ver cálculo';

  @override
  String get xpCalculationTitle => 'Cómo se calculó';

  @override
  String get xpDetailCycle => 'Ciclo';

  @override
  String get xpDetailBudget => 'Presupuesto';

  @override
  String get xpDetailSpent => 'Gastado';

  @override
  String get xpDetailResult => 'Resultado';

  @override
  String get xpDetailRule => 'Regla';

  @override
  String get xpDetailCredited => 'XP acreditado';

  @override
  String get xpRuleCashCount => 'Máximo una vez por semana';

  @override
  String xpRuleCycleInGreen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Recompensa normalizada por $count días',
      one: 'Recompensa normalizada por $count día',
    );
    return '$_temp0';
  }

  @override
  String xpRuleDaysUnderDailyLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días × 5 XP',
      one: '$count día × 5 XP',
    );
    return '$_temp0';
  }

  @override
  String get xpRuleFirstSuccessfulCycle => 'Bono único de 50 XP';

  @override
  String get recoveryNotYet => 'No pudimos recuperar los datos todavía.';

  @override
  String get recoveryStartFreshQuestion => '¿Empezar de nuevo?';

  @override
  String get recoveryStartFreshBody =>
      'Conservaremos una copia del archivo original antes de crear datos nuevos.';

  @override
  String get recoveryStartFresh => 'Empezar de nuevo';

  @override
  String get recoveryTitle => 'No pudimos leer tus datos';

  @override
  String get recoveryOriginalKept =>
      'El archivo original sigue guardado. No lo reemplazamos ni borramos.';

  @override
  String get recoveryOptions =>
      'Puedes reintentar, usar el respaldo o exportar el archivo para conservarlo.';

  @override
  String get recoveryRetrying => 'Reintentando…';

  @override
  String get recoveryRetry => 'Reintentar';

  @override
  String get recoveryUseBackup => 'Usar respaldo';

  @override
  String get recoveryExport => 'Exportar archivo';

  @override
  String get recoveryExported => 'Archivo original copiado.';

  @override
  String get settingsTitle => 'Mi Sobrita';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String currencyChangeTitle(String code) {
    return '¿Cambiar a $code?';
  }

  @override
  String currencyChangeBody(String example, String converted) {
    return 'Tus montos no se convierten: $example seguirá siendo $converted. Solo cambia la etiqueta.';
  }

  @override
  String get currencyChangeConfirm => 'Cambiar etiqueta';

  @override
  String get currencyRegionAmericas => 'América';

  @override
  String get currencyRegionEurope => 'Europa';

  @override
  String get currencyRegionMiddleEast => 'Oriente Medio';

  @override
  String get currencyAed => 'Dírham de los Emiratos';

  @override
  String get currencySar => 'Riyal saudí';

  @override
  String get currencyRegionAsiaPacific => 'Asia y Oceanía';

  @override
  String get settingsCurrency => 'Moneda';

  @override
  String get settingsBudgetCycle => 'Ciclo de presupuesto';

  @override
  String get settingsCountDay => 'Día de conteo';

  @override
  String get settingsReduceMotionHint =>
      'Se activa solo si tu teléfono ya lo pide.';

  @override
  String get settingsQuickEntry => 'Acceso rápido';

  @override
  String get settingsQuickEntryHint =>
      'Muestra Ingreso y Gasto en la pantalla bloqueada.';

  @override
  String get quickEntryQuestion => '¿Qué quieres registrar?';

  @override
  String get quickEntryDenied =>
      'Permite las notificaciones de Sobrita para activar el acceso rápido.';

  @override
  String get widgetTodayLeft => 'Hoy te queda';

  @override
  String get widgetCycleBalance => 'Saldo';

  @override
  String get widgetOpenApp => 'Abre Sobrita';

  @override
  String get widgetRegisterExpense => 'Registrar gasto';

  @override
  String get settingsBackup => 'Respaldo de datos';

  @override
  String get settingsCopy => 'Copiar';

  @override
  String get settingsBackupCopied => 'Respaldo copiado al portapapeles.';

  @override
  String get settingsBackupCopyFailed =>
      'No se pudo copiar el respaldo. Vuelve a intentarlo.';

  @override
  String get settingsRestorePurchases => 'Restaurar compras';

  @override
  String get settingsAccount => 'Cuenta de Google';

  @override
  String get settingsAccountConnect => 'Conectar';

  @override
  String get settingsRestore => 'Restaurar';

  @override
  String get purchaseRestored => 'Listo. Tus compras volvieron.';

  @override
  String get purchaseFailureStoreUnavailable =>
      'La tienda no está disponible ahora. Inténtalo más tarde.';

  @override
  String get purchaseFailureRejected =>
      'No se pudo completar la compra. No se te cobró nada.';

  @override
  String get purchaseFailureDeliveryNotSaved =>
      'Tu compra llegó, pero no se pudo guardar. Se aplicará la próxima vez que abras Sobrita.';

  @override
  String get purchaseFailureNothingToRestore =>
      'No encontramos compras en esta cuenta.';

  @override
  String get collectionPurchasing => 'COMPRANDO…';

  @override
  String get settingsXpPreview => 'Vista previa XP';

  @override
  String get settingsDesign => 'Diseño';

  @override
  String get settingsStorageNote =>
      'Tus datos se guardan en este dispositivo. No se necesita una cuenta para usar Sobrita.';

  @override
  String get settingsSectionShop => 'Tienda';

  @override
  String get settingsPackName => 'Los amigos de Michi';

  @override
  String get settingsPackHint =>
      'Tranqui, Lana y Bandi. También quita los anuncios generales.';

  @override
  String get settingsOwned => 'Ya lo tienes';

  @override
  String get settingsShopRestoreNote =>
      'Las compras se guardan en tu cuenta de la tienda. Puedes recuperarlas al reinstalar.';

  @override
  String get settlementTitle => 'Cierre de este ciclo';

  @override
  String get settlementSpent => 'Gastado';

  @override
  String get settlementLeft => 'Sobrante';

  @override
  String get settlementOver => 'Pasaste';

  @override
  String get settlementAverage => 'Promedio diario';

  @override
  String get settlementContinue => 'Listo';

  @override
  String get settlementCtaTitle => 'Ir por un adorno especial';

  @override
  String get settlementCtaAction => 'Ver colección';

  @override
  String get settingsSectionBudget => 'Presupuesto';

  @override
  String get settingsSectionScreen => 'Pantalla';

  @override
  String get settingsSectionData => 'Datos';

  @override
  String get settingsSectionPrivacy => 'Privacidad';

  @override
  String get settingsAdPrivacy => 'Privacidad de anuncios';

  @override
  String get settingsAdPrivacyValue => 'Administrar';

  @override
  String get settingsAdPrivacyFailed =>
      'No se pudieron abrir las opciones de privacidad. Inténtalo de nuevo.';

  @override
  String get settingsSectionDesign => 'Diseño';

  @override
  String settingsProfileStats(int movements, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      movements,
      locale: localeName,
      other: '$movements movimientos',
      one: '1 movimiento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días con Sobrita',
      one: '1 día con Sobrita',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get languageAutomatic => 'Automático';

  @override
  String get languageAutomaticHint => 'Sigue tu teléfono';

  @override
  String get transactionsTitle => 'Movimientos';

  @override
  String get dailySpendTitle => 'Gasto por día';

  @override
  String dailySpendLimit(String amount) {
    return 'Límite de $amount al día';
  }

  @override
  String dailySpendCycleTotal(String amount) {
    return 'Este ciclo $amount';
  }

  @override
  String get dailyIncomeTitle => 'Ingreso por día';

  @override
  String dailyIncomeCycleTotal(String amount) {
    return 'Este ciclo $amount';
  }

  @override
  String get transactionsEmptyTitle => 'Aún no hay movimientos';

  @override
  String get transactionsEmptyMessage =>
      'Registra tu primer gasto y aquí verás el resumen del ciclo.';

  @override
  String get transactionsEmptyExpensesTitle => 'Aún no hay gastos';

  @override
  String get transactionsEmptyExpensesMessage =>
      'Registra un gasto y aquí verás el día a día.';

  @override
  String get transactionsEmptyIncomesTitle => 'Aún no hay ingresos';

  @override
  String get transactionsEmptyIncomesMessage =>
      'Registra un ingreso y aquí verás el día a día.';

  @override
  String get transactionsExpensePinned =>
      'Este gasto viene de un conteo de efectivo. Vuelve a contar para corregirlo.';

  @override
  String get transactionsIncomePinned =>
      'Este ingreso viene de un conteo de efectivo. Vuelve a contar para corregirlo.';

  @override
  String get transactionsExpenseDeleted => 'Movimiento eliminado.';

  @override
  String get transactionsIncomeDeleted => 'Ingreso eliminado.';

  @override
  String get undo => 'Deshacer';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Eliminar';

  @override
  String get identifyDifference => 'Identificar diferencia';

  @override
  String get editMovement => 'Editar movimiento';

  @override
  String get editIncome => 'Editar ingreso';

  @override
  String get editPaidDate => 'Día en que lo pagaste';

  @override
  String editFixedOccurrence(String date) {
    return 'Sigue contando como el pago del $date.';
  }

  @override
  String get amount => 'Monto';

  @override
  String get editPendingHint =>
      'El monto viene de tu conteo de efectivo. Puedes cambiar la categoría y la nota.';

  @override
  String get category => 'Categoría';

  @override
  String get note => 'Nota';

  @override
  String get noteExample => 'Ej. Tacos';

  @override
  String get replacesPendingHint =>
      'Esto reemplaza el ajuste pendiente. No suma otro gasto.';

  @override
  String get saveWithoutDuplicating => 'Guardar sin duplicar';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get save => 'Guardar';

  @override
  String get budget => 'Presupuesto';

  @override
  String get spent => 'Gastado';

  @override
  String get appName => 'Sobrita';

  @override
  String get homeCycleBalance => 'Saldo del ciclo';

  @override
  String get homeTodayLeft => 'Hoy te queda';

  @override
  String homeOverBudget(String budget) {
    return 'Te pasaste del presupuesto de $budget de este ciclo';
  }

  @override
  String get homeFirstQuestLabel => 'Primera misión';

  @override
  String get homeBudgetQuestBody =>
      'Ponle un presupuesto y te digo cuánto puedes gastar cada día.';

  @override
  String get homeCycleProgress => 'Avance del ciclo';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '$count día',
    );
    return '$_temp0';
  }

  @override
  String get homeCashEstimated => 'Efectivo estimado';

  @override
  String get homeCashUnset => 'Efectivo sin configurar';

  @override
  String homeLastCount(String amount) {
    return 'Último conteo: $amount';
  }

  @override
  String get homeFirstCountHint => 'Haz un primer conteo para empezar.';

  @override
  String get homeRecentMovements => 'Movimientos recientes';

  @override
  String get homeSeeAll => 'Ver todos';

  @override
  String get homeGoingWell => 'Vas muy bien';

  @override
  String get homeAdjustCalmly => 'Ajustemos con calma';

  @override
  String get budgetTitle => 'Presupuesto';

  @override
  String get budgetCycleTotal => 'Total del ciclo';

  @override
  String get budgetTotal => 'Presupuesto total';

  @override
  String get budgetNotSetTitle => 'Aún no hay presupuesto';

  @override
  String get budgetNotSetBody =>
      'Defínelo y calculamos cuánto puedes gastar cada día.';

  @override
  String get budgetSetAction => 'Definir presupuesto';

  @override
  String budgetTooLow(String allocated) {
    return 'El total debe ser mayor que los ingresos asignados al ciclo ($allocated).';
  }

  @override
  String budgetSpentShare(int percent) {
    return '$percent% del presupuesto';
  }

  @override
  String budgetRingSpent(String amount) {
    return 'Gastado $amount';
  }

  @override
  String budgetRingLeft(String amount) {
    return 'Queda $amount';
  }

  @override
  String budgetCategoryShare(int percent) {
    return '$percent%';
  }

  @override
  String get cycleHistoryTitle => 'Ciclos anteriores';

  @override
  String cycleHistorySummary(int green, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$green de $total ciclos en verde',
      one: '$green de $total ciclo en verde',
    );
    return '$_temp0';
  }

  @override
  String cycleHistoryAmounts(String budget, String spent) {
    return 'Presupuesto $budget · Gastado $spent';
  }

  @override
  String get cycleHistoryEmpty => 'Aún no se ha cerrado ningún ciclo.';

  @override
  String cycleHistoryAverage(String amount) {
    return 'Promedio diario $amount';
  }

  @override
  String get cycleHistoryAveragePending => 'Promedio diario · reuniendo datos';

  @override
  String get budgetChangedTitle => 'Cambiaste tu presupuesto';

  @override
  String get budgetChangedBody =>
      '¿Qué hacemos con los límites por categoría? Al ajustarlos, cada uno cambia en la misma proporción y conservas tu reparto.';

  @override
  String get budgetKeepLimits => 'Conservarlos';

  @override
  String get budgetScaleLimits => 'Ajustarlos proporcionalmente';

  @override
  String get budgetByCategory => 'Presupuesto por categoría';

  @override
  String budgetCategoryLimit(String category) {
    return 'Límite de $category';
  }

  @override
  String budgetSpentOfLimit(String spent, String limit) {
    return '$spent / $limit';
  }

  @override
  String get budgetProjection => 'Proyección al cierre';

  @override
  String get budgetEstimatedLeft => 'Estimado que te quedará';

  @override
  String budgetProjectionBasis(String amount) {
    return 'Si sigues gastando $amount al día, como hasta ahora, te queda esto.';
  }

  @override
  String get budgetSavedThisCycle => 'Apartado como ahorro este ciclo';

  @override
  String get budgetClosedCyclesResult => 'Lo que te sobró en ciclos anteriores';

  @override
  String homeProjectionLead(String date) {
    return 'A este ritmo, al cierre del $date';
  }

  @override
  String homeProjectionLeft(String amount) {
    return 'te sobran $amount';
  }

  @override
  String homeProjectionShort(String amount) {
    return 'te faltan $amount';
  }

  @override
  String get continueLabel => 'Continuar';

  @override
  String get saving => 'Guardando…';

  @override
  String dayOfMonth(int day) {
    return 'Día $day';
  }

  @override
  String get weekdayMonday => 'Lunes';

  @override
  String get weekdayTuesday => 'Martes';

  @override
  String get weekdayWednesday => 'Miércoles';

  @override
  String get weekdayThursday => 'Jueves';

  @override
  String get weekdayFriday => 'Viernes';

  @override
  String get weekdaySaturday => 'Sábado';

  @override
  String get weekdaySunday => 'Domingo';

  @override
  String get weekdayShortMonday => 'Lun';

  @override
  String get weekdayShortTuesday => 'Mar';

  @override
  String get weekdayShortWednesday => 'Mié';

  @override
  String get weekdayShortThursday => 'Jue';

  @override
  String get weekdayShortFriday => 'Vie';

  @override
  String get weekdayShortSaturday => 'Sáb';

  @override
  String get weekdayShortSunday => 'Dom';

  @override
  String get registerTitle => 'Registrar';

  @override
  String get registerExpense => 'Gasto';

  @override
  String get registerIncome => 'Ingreso';

  @override
  String get registerAmountAboveZero => 'Ingresa un monto mayor a cero.';

  @override
  String get registerNoFutureMovements =>
      'No puedes registrar movimientos futuros.';

  @override
  String get registerDate => 'Fecha';

  @override
  String get registerNoteExpenseExample => 'Ej. Taquería El Faro';

  @override
  String get registerNoteIncomeExample => 'Ej. Propina del viernes';

  @override
  String get receiptTitle => 'Ticket';

  @override
  String get receiptAdd => 'Agregar ticket';

  @override
  String get receiptCamera => 'Cámara';

  @override
  String get receiptGallery => 'Galería';

  @override
  String get receiptChange => 'Cambiar';

  @override
  String get receiptRemove => 'Quitar';

  @override
  String get receiptHint => 'Una foto para recordar qué fue este gasto.';

  @override
  String get receiptAttached => 'Ticket adjunto';

  @override
  String get receiptView => 'Ver ticket';

  @override
  String get receiptClose => 'Cerrar';

  @override
  String get receiptMissing => 'La foto ya no está en este dispositivo.';

  @override
  String get receiptFailed => 'No se pudo guardar la foto.';

  @override
  String get receiptBackupNote =>
      'La copia y las exportaciones no incluyen las fotos de tickets.';

  @override
  String get csvExportTooltip => 'Exportar movimientos';

  @override
  String get exportFormatTitle => 'Elegir formato';

  @override
  String get exportAllHistory => 'Se exporta todo el historial.';

  @override
  String get exportCsvTitle => 'CSV (.csv)';

  @override
  String get exportCsvDescription =>
      'Para importar a otras apps. Los números dependen de la configuración regional.';

  @override
  String get exportExcelTitle => 'Excel (.xlsx)';

  @override
  String get exportExcelDescription =>
      'Listo para calcular en Excel y Google Sheets.';

  @override
  String get csvExportPreparing => 'Preparando…';

  @override
  String get releaseNote1018Export =>
      'Exporta tus movimientos a CSV o Excel desde Movimientos o Mi Sobrita.';

  @override
  String get releaseNote1019Goal =>
      'Nuevo: Mi meta. Pega el enlace de algo que quieras comprar y junta ahí lo que te sobra de cada ciclo.';

  @override
  String get releaseNote1019Bought =>
      'Cuando lo compres, usa «Lo compré con mi meta»: tu dinero de hoy y tu presupuesto no cambian.';

  @override
  String get settingsCsvExport => 'Exportar movimientos';

  @override
  String get settingsCsvExportValue => 'Compartir';

  @override
  String get csvExportEmpty => 'Todavía no hay movimientos para exportar.';

  @override
  String get csvExportFailed =>
      'No se pudo abrir el menú para compartir. Vuelve a intentarlo.';

  @override
  String get csvHeaderDate => 'Fecha';

  @override
  String get csvHeaderTime => 'Hora';

  @override
  String get csvHeaderType => 'Tipo';

  @override
  String get csvHeaderCategory => 'Categoría';

  @override
  String get csvHeaderNote => 'Nota';

  @override
  String get csvHeaderPayment => 'Pago';

  @override
  String get csvHeaderAmount => 'Monto';

  @override
  String get csvHeaderCurrency => 'Moneda';

  @override
  String get csvTypeExpense => 'Gasto';

  @override
  String get csvTypeFixedExpense => 'Gasto fijo';

  @override
  String get csvTypeIncome => 'Ingreso';

  @override
  String get registerPayment => 'Pago';

  @override
  String get registerPaymentHint =>
      'El efectivo se descuenta de tu conteo. La tarjeta no.';

  @override
  String get registerIncomeKind => 'Tipo de ingreso';

  @override
  String get registerWhatToDo => '¿Qué quieres hacer?';

  @override
  String get registerThisCycle => 'Al presupuesto';

  @override
  String get registerSaveIt => 'A ahorros';

  @override
  String get registerReceivedIn => 'Lo recibiste en';

  @override
  String get registerAccount => 'Cuenta';

  @override
  String get registerReconcileQuestion => '¿Este gasto explica la diferencia?';

  @override
  String registerReconcileBody(String amount) {
    return 'Tienes $amount pendiente del último conteo. Si es el mismo gasto, lo identificaremos sin sumarlo otra vez.';
  }

  @override
  String get registerReconcileNo => 'No, es nuevo';

  @override
  String get registerReconcileYes => 'Sí, conciliar';

  @override
  String get registerDifferenceReconciled => 'Diferencia conciliada';

  @override
  String get registerExpenseSaved => 'Gasto guardado';

  @override
  String get registerIncomeSaved => 'Ingreso guardado';

  @override
  String get cashCountTitle => 'Conteo de efectivo';

  @override
  String get cashCountPickWhatHappened => 'Elige qué pasó con la diferencia.';

  @override
  String get cashCountSavedWithoutDuplicates =>
      'Conteo guardado sin duplicar movimientos.';

  @override
  String get cashCountPrompt => 'Cuenta solo el efectivo que tienes ahora.';

  @override
  String get cashCountNoneYet => 'Sin conteo todavía';

  @override
  String get cashCountResultPending =>
      'El resultado aparecerá después de escribir el conteo.';

  @override
  String get cashCountBaselineHint =>
      'Este será tu punto de partida. No se registrará como ingreso.';

  @override
  String get cashCountExpected => 'Esperábamos';

  @override
  String get cashCountCounted => 'Contaste';

  @override
  String get cashCountBalanced => 'Todo cuadra';

  @override
  String cashCountShort(String amount) {
    return 'Faltan $amount';
  }

  @override
  String cashCountExtra(String amount) {
    return 'Hay $amount de más';
  }

  @override
  String get cashCountWhatHappened => '¿Qué pasó?';

  @override
  String get cashCountHelperExpense => 'Fue un gasto que no habías registrado.';

  @override
  String get cashCountHelperIncome => 'Fue dinero nuevo que recibiste.';

  @override
  String get cashCountHelperTransferOut =>
      'Lo depositaste o lo moviste a otra cuenta.';

  @override
  String get cashCountHelperTransferIn =>
      'Lo retiraste o lo moviste desde otra cuenta.';

  @override
  String get cashCountHelperCorrection =>
      'El conteo anterior estaba equivocado.';

  @override
  String get cashCountHelperPending => 'Decídelo después.';

  @override
  String get cashCountSingleExpenseHint =>
      'Esto crea un solo gasto. No tendrás que registrarlo otra vez.';

  @override
  String get cashCountNoteTipExample => 'Ej. Propina';

  @override
  String get cashCountWhatToDoWithMoney => '¿Qué hacemos con este dinero?';

  @override
  String get cashCountSaveFirst => 'Guardar primer conteo';

  @override
  String get cashCountSave => 'Guardar conteo';

  @override
  String get cycleTitle => 'Tu ciclo';

  @override
  String get cycleCurrent => 'Ciclo actual';

  @override
  String get cycleInProgress => 'En curso';

  @override
  String get cycleUnchanged => 'No cambiará';

  @override
  String get cycleNewFrequency => 'Nueva frecuencia';

  @override
  String get cycleFirstPay => 'Primer pago';

  @override
  String get cyclePayDay => 'Día de pago';

  @override
  String get cycleNext => 'Próximo ciclo';

  @override
  String cycleChangeAppliesRepeating(int days) {
    return 'El cambio se aplicará al siguiente ciclo y después se renovará cada $days días.';
  }

  @override
  String get cycleChangeApplies => 'El cambio se aplicará al siguiente ciclo.';

  @override
  String get cycleSaveChange => 'Guardar cambio';

  @override
  String cycleShortFirst(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'solo $days días',
      one: 'solo 1 día',
    );
    return 'El primer ciclo dura $_temp0, así que recibe la parte del presupuesto que le corresponde.';
  }

  @override
  String get cycleBudgetTitle => 'Tu presupuesto es por ciclo';

  @override
  String cycleBudgetBody(String current, String suggested) {
    return 'Ahora son $current por ciclo. Con la nueva frecuencia, unos $suggested por ciclo mantienen el mismo ritmo de gasto. El cambio empieza con el próximo ciclo.';
  }

  @override
  String cycleBudgetUse(String amount) {
    return 'Usar $amount';
  }

  @override
  String cycleBudgetKeep(String amount) {
    return 'Mantener $amount';
  }

  @override
  String get onboardingBudgetAboveZero =>
      'Ingresa un presupuesto mayor a cero.';

  @override
  String get onboardingCashOrSkip => 'Ingresa el efectivo o elige “Ahora no”.';

  @override
  String get prologueRainNoEnd => 'La lluvia no daba señales de parar.';

  @override
  String get prologueRentPaid =>
      'La renta estaba pagada, y en la cuenta quedaba lo justo hasta el próximo pago.';

  @override
  String get prologueSoundAtDoor => 'Algo se movió junto a la puerta.';

  @override
  String get prologueGoLook => 'Ir a ver';

  @override
  String get prologueWetTracks =>
      'Dos hileras de huellas mojadas cruzaron el piso.';

  @override
  String get prologueShelter => 'Déjanos esperar a que pase.';

  @override
  String get prologueItSpoke => '…habló.';

  @override
  String get prologueReplySurprised => '¿Acabas de hablar?';

  @override
  String get prologueReplyTowel => '(traes una toalla sin decir nada)';

  @override
  String get prologueEarnKeep =>
      'Algo tengo que aportar. Yo llevo los números.';

  @override
  String get prologueAskSchedule => 'Primero: ¿cuándo entra el dinero?';

  @override
  String get prologueAskPayday =>
      '¿Qué día te pagan? Con el primero me basta; el resto lo cuento yo.';

  @override
  String prologueAskBudget(int days) {
    return 'Faltan $days días para el próximo pago. ¿Cuánto piensas gastar?';
  }

  @override
  String get prologueSkipIsFine => 'Puedes saltarlo. Te lo recuerdo en casa.';

  @override
  String get prologueSkip => 'Saltar';

  @override
  String get prologueDriedOff =>
      'Secos, los dos se calmaron. Afuera seguía lloviendo.';

  @override
  String get prologueWhoSits => '¿Quién se sienta contigo?';

  @override
  String get prologueMichiTrait => 'Callado.\nBueno con los números.';

  @override
  String get prologuePoodleTrait => 'Puro ánimo.\nMuy atento.';

  @override
  String get prologueSchnauzerTrait => 'Observador.\nSiempre atento.';

  @override
  String get prologueLockedName => '???';

  @override
  String get prologueLockedTrait => 'Puro ánimo.\nMuy atento.';

  @override
  String get prologueLockedSoon => 'Arte en camino';

  @override
  String get prologueLiveTogether => 'Que se queden';

  @override
  String prologueOtherWaits(String name) {
    return '$name se quedó en la puerta, con timidez. Llega tras 3 días con registros, o al momento con 2 anuncios.';
  }

  @override
  String homeStarterWaiting(String name) {
    return '$name espera en la puerta';
  }

  @override
  String homeStarterDays(int target) {
    return 'Llega con $target días con registros';
  }

  @override
  String homeStarterCallNow(int target, int progress) {
    return 'Llamar ya con $target anuncios · $progress/$target';
  }

  @override
  String starterArrivalKicker(int days) {
    return '$days días con registros';
  }

  @override
  String starterArrivalTitle(String name) {
    return '¡$name se acercó!';
  }

  @override
  String get starterArrivalLine =>
      '«Te vi anotar cada día. Yo también quiero ayudar.»';

  @override
  String starterArrivalKeep(String name) {
    return 'Seguir con $name';
  }

  @override
  String starterArrivalSwitch(String name) {
    return 'Vivir con $name';
  }

  @override
  String collectionStarterUnlock(
    int days,
    int daysTarget,
    int ads,
    int adsTarget,
  ) {
    return '$days/$daysTarget días con registros, o $ads/$adsTarget anuncios. Lo que llegue primero.';
  }

  @override
  String prologueGreeting(String name) {
    return 'Me llamo $name. Gracias por abrir.';
  }

  @override
  String get onboardingStart => 'Empezar';

  @override
  String get onboardingTagline => 'Tu dinero, sin presión.';

  @override
  String get onboardingPromise => 'Te decimos cuánto puedes gastar hoy.';

  @override
  String get onboardingNoAccount => 'Sin cuenta. Tus datos se quedan contigo.';

  @override
  String get onboardingHowPaid => '¿Cómo recibes tus ingresos?';

  @override
  String get onboardingHowPaidHint =>
      'Esto define las fechas de tu presupuesto.';

  @override
  String get onboardingCycleHelperSemiMonthly =>
      'Dos pagos al mes: el 15 y el fin de mes.';

  @override
  String get onboardingCycleHelperMonthly => 'Un pago al mes.';

  @override
  String get onboardingCycleHelperWeekly => 'Cada semana.';

  @override
  String get onboardingCycleHelperIrregular =>
      'Mis ingresos no tienen fecha fija.';

  @override
  String get onboardingPlanWithoutFixedDate => 'Planea sin una fecha fija';

  @override
  String get onboardingWhichDayPaid => '¿Qué día recibes dinero?';

  @override
  String get onboardingSecondPayEndOfMonth => 'Segundo pago · fin de mes';

  @override
  String get onboardingHowManyDays => '¿Para cuántos días quieres planear?';

  @override
  String get onboardingCyclePreview => 'Tu ciclo quedaría así';

  @override
  String onboardingRepeatsEvery(int days) {
    return 'Al terminar, comenzará automáticamente otro periodo de $days días.';
  }

  @override
  String get onboardingShortMonthsNote =>
      'Las fechas se ajustan solas en meses cortos.';

  @override
  String get onboardingBudgetQuestion =>
      '¿Cuánto quieres gastar\nen este ciclo?';

  @override
  String get onboardingBudgetLater => 'Puedes ponerlo después desde Inicio.';

  @override
  String get onboardingNotNow => 'Ahora no';

  @override
  String get onboardingCashQuestion => '¿Cuánto efectivo\ntienes hoy?';

  @override
  String get onboardingCashOptional =>
      'Déjalo vacío si prefieres contarlo después.';

  @override
  String get onboardingCashIsBaseline =>
      'Este será tu primer conteo, no un ingreso.';

  @override
  String onboardingSettledIn(String name) {
    return 'Dejó de llover. $name se acomodó a tu lado.';
  }

  @override
  String get onboardingFirstQuests => 'Tus primeras misiones';

  @override
  String get onboardingWaitingInActivity => 'Te espera en Movimientos';

  @override
  String get onboardingGoHome => 'Ir a Inicio';

  @override
  String get onboardingPlanReady => 'Tu plan está listo';

  @override
  String get onboardingCanSpendToday => 'Hoy puedes gastar';

  @override
  String onboardingStepOf(int step, int total) {
    return '$step de $total';
  }

  @override
  String progressPercent(int percent) {
    return 'Progreso $percent por ciento';
  }

  @override
  String stepOf(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String xpOfTarget(int current, int target) {
    return '$current / $target XP';
  }

  @override
  String get xpCycleInGreenBiweekly => 'Cerraste las dos semanas en verde';

  @override
  String get onboardingCycleHelperBiweekly =>
      'Cada dos semanas, desde mi último pago.';

  @override
  String get cycleLastPayday => 'Último día de pago';

  @override
  String get onboardingWhenLastPaid => '¿Cuándo fue tu último pago?';

  @override
  String get onboardingBiweeklyNeedsDate => 'Elige el día de tu último pago.';

  @override
  String get pickDate => 'Elegir fecha';

  @override
  String movementSubtitle(String first, String second) {
    return '$first · $second';
  }

  @override
  String get settingsSectionAbout => 'Acerca de';

  @override
  String get settingsReleaseNotes => 'Novedades';

  @override
  String get settingsVersion => 'Versión';

  @override
  String get settingsVersionUnknown => '—';

  @override
  String get releaseNotesTitle => 'Novedades';

  @override
  String get releaseNotesCurrent => 'Actual';

  @override
  String releaseNotesRetention(int count) {
    return 'Guardamos las últimas $count versiones.';
  }

  @override
  String get updateAvailableTitle => 'Hay una versión nueva';

  @override
  String get updateAvailableBody =>
      'Actualiza para tener lo último de Sobrita.';

  @override
  String updateCurrentVersion(String version) {
    return 'Tu versión: v$version';
  }

  @override
  String get updateAction => 'Actualizar';

  @override
  String get updateLater => 'Ahora no';

  @override
  String get updateBannerMessage => 'Versión nueva disponible';

  @override
  String get updateBannerDismiss => 'Cerrar el aviso';

  @override
  String get updateStoreFailed => 'No se pudo abrir Google Play.';

  @override
  String get settingsCheckUpdate => 'Buscar actualización';

  @override
  String get settingsCheckUpdateBusy => 'Buscando…';

  @override
  String get settingsCheckUpdateUpToDate => 'Ya estás al día.';

  @override
  String get settingsRateApp => 'Calificar Sobrita';

  @override
  String get settingsOurApps => 'Apps recomendadas';

  @override
  String get ourAppsIntro => 'Hechas por el equipo de Sobrita.';

  @override
  String get ourAppsOpen => 'Ver en Google Play';

  @override
  String get ourAppsMultiCalKind => 'Calculadora';

  @override
  String get ourAppsMultiCalBlurb =>
      'Calculadora, propina, edad y unidades. Divide la cuenta con una foto del recibo.';

  @override
  String get ourAppsLoopetKind => 'Rutinas';

  @override
  String get ourAppsLoopetBlurb =>
      'Todo tu día en un círculo. Mira qué rutina toca ahora y cuál viene después.';

  @override
  String get releaseAnnouncementViewAll => 'Ver todo';

  @override
  String get releaseAnnouncementDone => 'Listo';

  @override
  String get releaseAnnouncementDontShowAgain => 'No volver a mostrar';

  @override
  String get settingsReleaseNotesUnread => 'Novedades sin leer';

  @override
  String get fixedSectionTitle => 'Gastos fijos';

  @override
  String fixedSectionMonth(String month) {
    return '$month · aparte de tu gasto diario';
  }

  @override
  String fixedPaidOfTotal(String paid, String total) {
    return 'Pagado $paid de $total';
  }

  @override
  String get fixedAdd => 'Agregar gasto fijo';

  @override
  String get fixedEmptyBody =>
      'Renta, celular, luz: anótalos una vez y te recuerdo cuándo toca pagar. No cambian tu gasto diario.';

  @override
  String get fixedFrequencyWeekly => 'Cada semana';

  @override
  String get fixedFrequencySemiMonthly => 'Cada quincena';

  @override
  String get fixedFrequencyMonthly => 'Cada mes';

  @override
  String get fixedFrequencyBimonthly => 'Cada 2 meses';

  @override
  String get fixedStatusPaid => 'Pagado';

  @override
  String get fixedStatusTomorrow => 'Mañana';

  @override
  String get fixedStatusOverdue => 'Fecha pasada';

  @override
  String fixedApprox(String amount) {
    return 'aprox. $amount';
  }

  @override
  String get fixedFormNewTitle => 'Nuevo gasto fijo';

  @override
  String get fixedFormEditTitle => 'Editar gasto fijo';

  @override
  String get fixedName => 'Nombre';

  @override
  String get fixedNameHint => 'Renta, celular, luz…';

  @override
  String get fixedNameRequired => 'Ponle un nombre';

  @override
  String get fixedHowOften => '¿Cada cuánto?';

  @override
  String get fixedNextDue => 'Próximo pago';

  @override
  String fixedThenDates(String dates) {
    return 'Después: $dates…';
  }

  @override
  String get fixedVariable => 'El monto cambia cada vez';

  @override
  String get fixedVariableHint => 'Uso lo último que pagaste como estimado.';

  @override
  String get fixedFormNote =>
      'No cambia tu gasto diario: tu presupuesto es lo que te queda después de los fijos.';

  @override
  String get fixedSave => 'Guardar gasto fijo';

  @override
  String get fixedDelete => 'Eliminar gasto fijo';

  @override
  String fixedDeleteTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get fixedDeleteBody =>
      'Los pagos que ya registraste se quedan en tus movimientos.';

  @override
  String get fixedDueToday => 'Vence hoy';

  @override
  String get fixedDueTomorrow => 'Vence mañana';

  @override
  String fixedDueOn(String date) {
    return 'Vence el $date';
  }

  @override
  String fixedWasDue(String date) {
    return 'Tocaba el $date';
  }

  @override
  String get fixedHowMuch => '¿Cuánto pagaste?';

  @override
  String fixedLastTime(String amount) {
    return 'La vez pasada: $amount';
  }

  @override
  String fixedCashChange(String from, String to) {
    return 'Efectivo estimado: de $from a $to';
  }

  @override
  String fixedPaidWith(String method) {
    return 'Pago con $method';
  }

  @override
  String get fixedChange => 'Cambiar';

  @override
  String get fixedMarkPaid => 'Ya lo pagué';

  @override
  String get fixedNotYet => 'Todavía no';

  @override
  String get fixedBillOnly => 'Solo llegó el recibo';

  @override
  String fixedBillSaved(String amount) {
    return 'Listo, espero $amount.';
  }

  @override
  String fixedPaymentSaved(String name) {
    return '$name registrado.';
  }

  @override
  String get fixedHomeLabel => 'Gasto fijo';

  @override
  String fixedHomeMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagos fijos por revisar',
      one: '1 pago fijo por revisar',
    );
    return '$_temp0';
  }

  @override
  String get fixedHomeSee => 'Ver';

  @override
  String get fixedIntroTitle => 'Tu presupuesto es para gastar, sin fijos';

  @override
  String fixedIntroBody(String budget, String name) {
    return 'Los gastos fijos no bajan tu gasto diario. Si tus $budget ya contaban «$name», conviene bajar el presupuesto.';
  }

  @override
  String get fixedIntroKeep => 'Está bien así';

  @override
  String get fixedIntroAdjust => 'Ajustar presupuesto';

  @override
  String get fixedBadge => 'Fijo';

  @override
  String get fixedNothingThisMonth => 'Nada vence este mes.';

  @override
  String get fixedReminderLabel => 'Recordatorio';

  @override
  String get fixedReminderNone => 'Sin aviso';

  @override
  String get fixedReminderSameDay => 'El mismo día';

  @override
  String get fixedReminderDayBefore => '1 día antes';

  @override
  String get fixedReminderThreeDaysBefore => '3 días antes';

  @override
  String get fixedReminderHint => 'Te aviso a las 9:00 de la mañana.';

  @override
  String get fixedReminderBlocked =>
      'Las notificaciones de Sobrita están apagadas, así que no podré avisarte.';

  @override
  String fixedReminderTitleToday(String name) {
    return 'Hoy toca pagar $name';
  }

  @override
  String fixedReminderTitleTomorrow(String name) {
    return 'Mañana toca pagar $name';
  }

  @override
  String fixedReminderTitleInDays(String name, int days) {
    return '$name vence en $days días';
  }

  @override
  String fixedReminderBody(String amount, String method) {
    return '$amount · $method. Cuando pagues, anótalo en Sobrita.';
  }

  @override
  String get backupImportTitle => 'Importar respaldo';

  @override
  String get backupImportHint =>
      'Pega aquí el respaldo JSON que copiaste desde Sobrita.';

  @override
  String get backupPaste => 'Pegar respaldo';

  @override
  String get backupPreview => 'Revisar respaldo';

  @override
  String get backupReplaceWarning =>
      'Este respaldo reemplazará tus registros y ajustes actuales. Guardaremos una copia de los datos actuales antes de continuar.';

  @override
  String backupSummary(int expenses, int incomes, int fixed) {
    return '$expenses gastos · $incomes ingresos · $fixed gastos fijos';
  }

  @override
  String get backupRestore => 'Restaurar este respaldo';

  @override
  String get backupImportSuccess => 'Respaldo restaurado.';

  @override
  String get backupInvalid =>
      'No es un respaldo válido de Sobrita. Revisa que hayas copiado todo el texto.';

  @override
  String get backupNewer =>
      'Este respaldo necesita una versión más reciente de Sobrita. Actualiza la app primero.';

  @override
  String get backupPurchaseNote =>
      'Las compras se recuperan con Restaurar compras usando la misma cuenta de la tienda.';

  @override
  String get shopRetry => 'Volver a cargar precios';

  @override
  String get shopLoading => 'Cargando precios…';

  @override
  String get shopRefreshed => 'Precios actualizados.';

  @override
  String get shopRetryFailed =>
      'No pudimos cargar los precios. Revisa tu conexión y vuelve a intentarlo.';

  @override
  String get backupPrevious => 'Revisar datos anteriores a la importación';

  @override
  String get settingsShareApp => 'Recomendar Sobrita a un amigo';

  @override
  String get shareAction => 'Compartir';

  @override
  String get settlementShareTitle => 'Presúmele a un amigo';

  @override
  String get settlementShareHint => 'Comparte Sobrita con un enlace';

  @override
  String get shareMessageSettlement =>
      'Este ciclo me sobró lana. Llevo mis gastos con un gatito en Sobrita y es gratis:';

  @override
  String get shareMessageSettings =>
      'Mira esta app para anotar tus gastos con un gatito. Es gratis:';

  @override
  String firstExpenseStepOf(int step, int total) {
    return 'Tu primer gasto · $step de $total';
  }

  @override
  String get firstExpenseDoneStep => 'Tu primer gasto';

  @override
  String get firstExpenseAmountQuestion => '¿Cuánto gastaste?';

  @override
  String get firstExpenseAmountHint => 'Piensa en algo que hayas pagado hoy.';

  @override
  String get firstExpenseAmountLater => 'Puedes cambiarlo después.';

  @override
  String get firstExpenseNotYet => 'Aún no he gastado';

  @override
  String get firstExpenseWhatQuestion => '¿En qué lo gastaste?';

  @override
  String get firstExpensePaymentQuestion => '¿Cómo pagaste?';

  @override
  String get firstExpenseSave => 'Guardar mi gasto';

  @override
  String get firstExpenseDoneTitle => '¡Listo!';

  @override
  String get firstExpenseDoneBody => 'Ya lo tenemos anotado.';

  @override
  String get firstExpenseRecordTitle => 'Tu primer registro';

  @override
  String firstExpenseStarterNote(String name) {
    return 'Hoy ya cuenta. Cada día que anotes, $name se acerca.';
  }

  @override
  String get homeFirstExpenseTitle => 'Un gasto, y empezamos.';

  @override
  String get homeFirstExpenseBody => 'Anota algo que hayas pagado hoy.';

  @override
  String get homeFirstExpenseAction => 'Registrar un gasto';

  @override
  String get homeFirstExpenseLater => 'Ahora no';

  @override
  String get costumeChange => 'Cambiar disfraz';

  @override
  String costumeCurrent(String name) {
    return 'Disfraz actual: $name';
  }

  @override
  String costumeSheetTitle(String character) {
    return 'Disfraces de $character';
  }

  @override
  String get costumeDefault => 'Original';

  @override
  String get costumePermanent => 'Para siempre';

  @override
  String get costumeApply => 'Usar este disfraz';

  @override
  String get costumeCanReturn => 'Puedes volver al original cuando quieras.';

  @override
  String get costumeNoExpiry => 'Los disfraces recibidos se quedan contigo.';

  @override
  String costumeOwnedCount(int count) {
    return '$count disponibles';
  }

  @override
  String costumeDescription(String character, String costume) {
    return '$character, $costume';
  }

  @override
  String get releaseTourChristmasOffer =>
      'Del 30 de noviembre al 31 de diciembre de 2026, recibe los 13 disfraces navideños juntos, gratis y sin ver anuncios.';

  @override
  String get releaseTourChristmasHomeTitle => 'Viste a Miru para Navidad';

  @override
  String releaseTourChristmasChoose(String action) {
    return 'Elige un amigo que ya tengas en Colección y toca «$action».';
  }

  @override
  String releaseTourChristmasWear(String action) {
    return 'Elige un disfraz y toca «$action».';
  }

  @override
  String get releaseTourChristmasHome =>
      'En Inicio verás a tu amigo moverse con su nuevo disfraz.';

  @override
  String get christmasGiftTitle => 'Un regalo de Navidad';

  @override
  String get christmasGiftClaim => 'Recibir los disfraces navideños gratis';

  @override
  String get costumeSanta => 'Papá Noel';

  @override
  String get costumeHollyBeret => 'Corona de acebo y boina';

  @override
  String get costumeNutcracker => 'Cascanueces';

  @override
  String get costumeChristmasPresent => 'Regalo de Navidad';

  @override
  String get costumeReindeer => 'Reno de nariz roja';

  @override
  String get costumeChristmasTree => 'Árbol de Navidad';

  @override
  String get costumeGiftElf => 'Duende de los regalos';

  @override
  String get costumeChristmasPost => 'Cartero de Navidad';

  @override
  String get costumeSnowFairy => 'Hada de nieve';

  @override
  String get costumeCaroler => 'Cantante de villancicos';

  @override
  String get costumeCocoaSweater => 'Suéter de cacao';

  @override
  String get costumeSnowman => 'Muñeco de nieve';

  @override
  String get costumeStarlight => 'Luz de estrella navideña';

  @override
  String get seasonalGiftTitle => 'Un regalo de temporada';

  @override
  String get seasonalGiftBody =>
      'Primero te mostramos a los amigos que ya tienes.';

  @override
  String get seasonalGiftView => 'Ver regalo';

  @override
  String get seasonalGiftClaim => 'Recibir disfraces para mis amigos';

  @override
  String seasonalGiftDeadline(String date) {
    return 'Gratis hasta el $date';
  }

  @override
  String get seasonalGiftKeeps => 'Una vez recibidos, son tuyos para siempre.';

  @override
  String get seasonalGiftLockedCharacters =>
      'Los disfraces de amigos que consigas después también quedan guardados.';

  @override
  String get seasonalGiftReceived => '¡Ya tienes los disfraces!';

  @override
  String get seasonalGiftWardrobe => 'Probar en Decorar';

  @override
  String get seasonalGiftClosed => 'El plazo para recibir este regalo terminó.';

  @override
  String get seasonalGiftPreview => 'Disfraces para tus amigos';

  @override
  String get seasonalGiftReady => 'Ya puedes usarlo';

  @override
  String seasonalGiftStorageTitle(int count) {
    return 'Los $count disfraces son tuyos para siempre';
  }

  @override
  String get seasonalGiftLastDayTitle => 'Hoy es el último día del regalo';

  @override
  String seasonalGiftLastDayBody(int count) {
    return 'Recibe los $count disfraces gratis antes de medianoche. Una vez recibidos, son tuyos para siempre.';
  }

  @override
  String get costumeDracula => 'Drácula';

  @override
  String get costumeFrankenstein => 'Frankenstein';

  @override
  String get costumeWerewolf => 'Hombre lobo';

  @override
  String get costumePumpkin => 'Duende calabaza';

  @override
  String get costumeMummy => 'Momia';

  @override
  String get costumeCatrina => 'Catrina';

  @override
  String get costumeGhostPirate => 'Pirata fantasma';

  @override
  String get costumeSwampMonster => 'Monstruo del pantano';

  @override
  String get costumeMoonWitch => 'Bruja lunar';

  @override
  String get costumeCalaveraMusician => 'Músico calavera';

  @override
  String get costumeScarecrow => 'Espantapájaros';

  @override
  String get costumeLittleGhost => 'Fantasmita';

  @override
  String get goalTitle => 'Mi meta';

  @override
  String get goalEmptyPrompt => '¿Para qué te gustaría ahorrar?';

  @override
  String get goalCreate => 'Crear meta';

  @override
  String get goalEdit => 'Editar meta';

  @override
  String get goalNameLabel => 'Nombre de la meta';

  @override
  String get goalNameHint => 'Ej. Unos tenis nuevos';

  @override
  String get goalNameRequired => 'Escribe un nombre de hasta 60 caracteres.';

  @override
  String get goalTargetAmount => 'Monto de la meta';

  @override
  String get goalTargetAmountInvalid => 'Escribe un monto mayor que cero.';

  @override
  String get goalStartingAmount => 'Lo que ya tienes ahorrado';

  @override
  String get goalStartingHint =>
      'Incluye solo dinero que ya apartaste de tus gastos diarios.';

  @override
  String get goalStartingAmountInvalid => 'Escribe cero o un monto positivo.';

  @override
  String get goalOptionalPlan => 'Plan de ahorro (opcional)';

  @override
  String get goalTargetDate => 'Fecha de la meta';

  @override
  String get goalDateUnset => 'Elegir después';

  @override
  String get goalDateClear => 'Quitar fecha';

  @override
  String get goalProductLink => 'Enlace del producto';

  @override
  String get goalProductLinkHint => 'Pega el enlace de un producto';

  @override
  String get goalPasteLink => 'Pegar enlace';

  @override
  String get goalOpenProduct => 'Ver producto';

  @override
  String get goalImportFromLink => 'Traer datos del enlace';

  @override
  String get goalManualEntry => 'Escribir a mano';

  @override
  String get goalPhotoRemove => 'Quitar foto';

  @override
  String get goalPriceReview =>
      'Revisa la foto y el monto que trajimos. Puedes incluir el envío y ajustar el monto. El precio no se actualiza automáticamente.';

  @override
  String goalCurrencyMismatch(String currency) {
    return 'El precio del producto está en $currency. Escribe el monto de tu meta en la moneda de la app.';
  }

  @override
  String get goalSaved => 'Meta guardada';

  @override
  String get goalSave => 'Guardar meta';

  @override
  String get goalDelete => 'Eliminar meta';

  @override
  String get goalDeleteTitle => '¿Eliminar esta meta?';

  @override
  String get goalDeleteBody =>
      'Solo se elimina la meta. Tus registros de ingresos y gastos se conservan.';

  @override
  String goalRemaining(String amount) {
    return 'Te faltan $amount';
  }

  @override
  String get goalReached => '¡Meta alcanzada!';

  @override
  String get goalRecordSavings => 'Registrar ahorro';

  @override
  String get goalProgressExplanation =>
      'Se suman el monto inicial, el ahorro registrado desde que creaste la meta y los montos confirmados al cerrar cada ciclo. No se transfiere dinero.';

  @override
  String get goalBrowserTitle => 'Revisar producto';

  @override
  String get goalBrowserInstructions =>
      'Abre el producto y toca el botón de abajo. Si la tienda pide una verificación, complétala tú.';

  @override
  String get goalBrowserRead => 'Leer datos del producto';

  @override
  String get goalBrowserManual => 'Continuar a mano';

  @override
  String get goalBrowserLoading => 'Cargando la tienda…';

  @override
  String get goalBrowserLoadFailed =>
      'No pudimos abrir la página. Puedes volver a intentar o escribir los datos a mano.';

  @override
  String get goalBrowserRetry => 'Volver a intentar';

  @override
  String get goalBrowserVerification =>
      'La tienda pide una verificación. Complétala tú y vuelve a leer los datos cuando aparezca el producto.';

  @override
  String get goalBrowserNoProduct =>
      'No encontramos datos claros del producto. Puedes volver a intentar desde su página o escribirlos a mano.';

  @override
  String get goalBrowserUnsupported =>
      'Este dispositivo no permite abrir la tienda dentro de la app. Puedes escribir los datos a mano.';

  @override
  String get goalInvalidLink =>
      'Pega un enlace válido de un producto que empiece con https://.';

  @override
  String get goalChooseType => '¿Qué meta quieres crear?';

  @override
  String get goalAmountType => 'Ahorrar una cantidad';

  @override
  String get goalAmountTypeDescription =>
      'Junta dinero para emergencias, un viaje o lo que tú elijas.';

  @override
  String get goalProductType => 'Algo que quiero comprar';

  @override
  String get goalProductTypeDescription =>
      'Trae la foto y el precio desde el enlace del producto.';

  @override
  String get goalChangeType => 'Cambiar tipo de meta';

  @override
  String get goalAmountNameHint =>
      'Ej. Fondo de emergencia, ahorro para un viaje';

  @override
  String get goalAmountIntro =>
      'Solo escribe un nombre y el monto de tu meta, sin foto ni enlace.';

  @override
  String get goalCyclePopupTitle => 'Cierre de este ciclo';

  @override
  String goalCycleLeftover(String amount) {
    return '¡Te sobraron $amount!';
  }

  @override
  String goalCycleApplyTo(String name) {
    return '¿Los guardamos para «$name»?';
  }

  @override
  String get goalCurrentAmount => 'Llevas ahorrado';

  @override
  String get goalAfterAmount => 'Después de guardar';

  @override
  String goalAllocateAll(String amount) {
    return 'Guardar todo: $amount';
  }

  @override
  String goalAllocateAmount(String amount) {
    return 'Sumar $amount a mi meta';
  }

  @override
  String get goalChangeAmount => 'Cambiar monto';

  @override
  String get goalLater => 'Más tarde';

  @override
  String get goalAllocationNotice =>
      'Se registra en tu meta. No se transfiere dinero.';

  @override
  String get goalNoGoalInvitation =>
      '¿Empezamos tu primera meta con este dinero?';

  @override
  String get goalNoGoalExamples =>
      'Emergencias · Viajes · Algo que quieres comprar';

  @override
  String get goalCreateAndAllocate => 'Crear meta y ahorrar';

  @override
  String get goalCreateThenConfirm =>
      'Después de crear la meta, confirma cuánto quieres guardar.';

  @override
  String get goalAllocationAmount => 'Monto que quieres guardar';

  @override
  String goalAllocationMaximum(String amount) {
    return 'Puedes registrar hasta $amount';
  }

  @override
  String goalAllocationInvalid(String amount) {
    return 'Ingresa un monto mayor que cero y no mayor que $amount.';
  }

  @override
  String goalAllocationSaved(String amount) {
    return 'Sumaste $amount a tu meta';
  }

  @override
  String get goalAllocateFromCycle => 'Guardar para mi meta';

  @override
  String goalCycleAllocated(String amount) {
    return 'Registrado en tu meta: $amount';
  }

  @override
  String get goalCompleted => 'Completada';

  @override
  String get goalCompletionTitle => 'Meta cumplida';

  @override
  String goalCompletionHeadline(String name) {
    return '¡Cumpliste tu meta «$name»!';
  }

  @override
  String get goalCompletionBody => 'Lo lograste, ahorro a ahorro.';

  @override
  String get goalNewGoal => 'Crear nueva meta';

  @override
  String get goalCompletionKept => 'La meta cumplida queda en tu historial.';

  @override
  String get goalCompletedHistory => 'Metas cumplidas';

  @override
  String goalCompletedOn(String date) {
    return 'Cumplida el $date';
  }

  @override
  String get goalNoCompletedHistory => 'Todavía no has cumplido ninguna meta.';

  @override
  String get goalCycleUnavailable =>
      'No queda dinero de este ciclo para guardar.';

  @override
  String get goalNextGoalInvitation =>
      '¿Empezamos tu próxima meta con lo que sobró?';

  @override
  String goalCardDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
      zero: 'Hoy',
    );
    return '$_temp0';
  }

  @override
  String goalCardUntil(String date, String amount) {
    return 'Hasta el $date: faltan $amount';
  }

  @override
  String goalCardDatePassed(String date, String amount) {
    return 'Ya pasó el $date · faltan $amount';
  }

  @override
  String goalCardPerCycle(String date, String amount) {
    return 'Hasta el $date: $amount por ciclo';
  }

  @override
  String get goalPurchaseAction => 'Ya lo compré';

  @override
  String get goalPurchaseTitle => 'Lo compré con mi meta';

  @override
  String get goalPurchaseAmount => 'Lo que pagaste';

  @override
  String goalPurchaseAmountHelper(String amount) {
    return 'Hasta $amount, lo que juntaste';
  }

  @override
  String get goalPurchaseRefreshPrice => 'Leer el precio de hoy en el enlace';

  @override
  String goalPurchasePriceRead(String amount) {
    return 'Precio de hoy: $amount';
  }

  @override
  String get goalPurchasePriceMissing =>
      'No encontramos el precio. Escríbelo tú.';

  @override
  String get goalPurchaseSaved => 'Lo que juntaste';

  @override
  String get goalPurchaseLeft => 'Te sobra';

  @override
  String get goalPurchaseOutsideBudget =>
      'Lo pagas con lo que juntaste: lo que te queda hoy y el presupuesto del ciclo no cambian.';

  @override
  String goalPurchaseTooMuch(String amount) {
    return 'Juntaste $amount. Lo que pase de eso regístralo como un gasto normal.';
  }

  @override
  String get goalPurchaseConfirm => 'Registrar y cerrar la meta';

  @override
  String get goalPurchaseConfirmNext =>
      'Registrar y empezar otra meta con lo que sobra';

  @override
  String goalPurchaseRecorded(String name) {
    return 'Compra registrada: $name';
  }

  @override
  String get goalPurchaseBadge => 'Meta';

  @override
  String get csvTypeGoalPurchase => 'Compra con meta';

  @override
  String goalCompletedPurchased(String amount) {
    return 'Comprado por $amount';
  }

  @override
  String get goalCycleDetails => 'Ver el cierre completo';

  @override
  String get goalItemsType => 'Varias cosas';

  @override
  String get goalItemsDescription =>
      'Un viaje o proyecto, con varias compras en una sola meta.';

  @override
  String get goalItemsTitle => 'Lo que vas a comprar';

  @override
  String get goalItemAdd => 'Agregar cosa';

  @override
  String get goalItemName => 'Nombre';

  @override
  String get goalItemPrice => 'Precio previsto';

  @override
  String get goalItemsOrder => 'Cambiar orden';

  @override
  String get goalItemsOrderHint => 'Lo que guardas llena primero lo de arriba.';

  @override
  String get goalItemReady => 'Ya te alcanza';

  @override
  String get goalItemWaiting => 'En fila';

  @override
  String get goalItemPurchased => 'Comprado';

  @override
  String get goalItemView => 'Ver producto';

  @override
  String get goalItemRecord => 'Ya lo compré';

  @override
  String get goalItemsRemainingFunds => 'Dinero disponible';

  @override
  String get goalItemsSpent => 'Ya comprado';

  @override
  String get goalItemsProgressHint => 'El avance incluye lo que ya compraste.';

  @override
  String get goalItemsLedgerHint =>
      'Se registra como gasto de tu meta. Tu dinero de hoy y el presupuesto del ciclo no cambian. No lo registres otra vez.';

  @override
  String get goalItemsViewLedger => 'Ver movimientos';

  @override
  String get goalItemsManual => 'Monto propio';

  @override
  String get goalItemRemoveTitle => '¿Quitar esta cosa?';

  @override
  String get goalItemRemoveBody =>
      'El total de tu meta cambiará. El dinero guardado se queda en la meta.';

  @override
  String goalItemsCount(int count) {
    return '$count cosas';
  }

  @override
  String goalItemsPurchasedCount(int count) {
    return '$count compradas';
  }

  @override
  String goalItemShort(String amount) {
    return 'Faltan $amount';
  }

  @override
  String goalItemsTotal(String amount) {
    return 'Total de la meta: $amount';
  }

  @override
  String get goalItemsAddRequired => 'Agrega al menos una cosa.';

  @override
  String goalItemsPurchaseSaved(String name) {
    return 'Registraste la compra: $name';
  }

  @override
  String goalItemsOriginalPrice(String amount) {
    return 'Precio previsto: $amount';
  }

  @override
  String get goalItemsPurchaseConfirm => 'Registrar compra';

  @override
  String get goalItemsLimit => 'Máximo 100 cosas por meta.';

  @override
  String get goalItemMoveUp => 'Subir';

  @override
  String get goalItemMoveDown => 'Bajar';

  @override
  String get releaseNote1020Goals =>
      'Añade varios artículos a una sola meta, ordénalos y consulta tus compras y el saldo restante.';

  @override
  String get releaseNote1020Companion =>
      'Llegaron Ajolote y el Tapete de nube. Desbloquea cada uno para siempre viendo 2 anuncios.';

  @override
  String get releaseNote1022Cycle =>
      'Inicio muestra primero lo que te queda del mes, la quincena o la semana. Lo que puedes gastar hoy va aparte.';

  @override
  String get releaseNote1022Saved =>
      'Al guardar un gasto o un ingreso ves cómo cambió tu dinero. Los ingresos van al presupuesto o a tus ahorros, tú eliges.';

  @override
  String get releaseTourExpenseTitle => 'Mira cuánto te queda\ntras cada gasto';

  @override
  String get releaseTourCoffee => 'Un café';

  @override
  String get releaseTourExpenseHint =>
      'Al guardar el gasto, verás cuánto te queda.';

  @override
  String get releaseTourSavingsTitle => 'Elige de dónde\nsale tu ahorro';

  @override
  String releaseTourSavingsExample(String amount) {
    return 'Ejemplo · Si ahorras $amount';
  }

  @override
  String get releaseTourUnchanged => 'Sin cambios';

  @override
  String get releaseTourMoneyDone => 'Entendido';

  @override
  String get releaseTourGoalsTitle => 'Todo lo que quieres,\nen una sola meta';

  @override
  String get releaseTourGoalsOrder => 'Añade artículos y elige su orden';

  @override
  String get releaseTourGoalsTrack =>
      'Consulta tus compras y el saldo restante';

  @override
  String get releaseTourGoalsHint => 'Añade un artículo desde Mi meta';

  @override
  String get releaseTourCompanionTitle =>
      'Un nuevo amigo,\nun rincón más acogedor';

  @override
  String get releaseTourAxolotl => 'Ajolote · Nuevo personaje';

  @override
  String get releaseTourCloudRug => 'Tapete de nube · Nueva decoración';

  @override
  String get releaseTourUnlockHint =>
      'Cada uno es tuyo para siempre con 2 anuncios';

  @override
  String get releaseTourHeadphones => 'Audífonos';

  @override
  String get releaseTourBook => 'Libro';

  @override
  String get releaseTourBag => 'Mochila';

  @override
  String get releaseTourNext => 'Siguiente';

  @override
  String get releaseTourView => 'Ver novedades en imágenes';

  @override
  String releaseTourPage(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get dailyReminderTitle => '¿Cómo estuvo tu día?';

  @override
  String get dailyReminderBody => '¿Anotamos lo que gastaste hoy?';

  @override
  String get dailyReminderEncouragement => 'Un pequeño registro basta.';

  @override
  String get dailyReminderRecord => 'Registrar hoy';

  @override
  String get dailyReminderLater => 'Más tarde';

  @override
  String get settingsDailyReminder => 'Recordatorio de la noche';

  @override
  String get settingsDailyReminderHint =>
      'A las 20:30, hora local. Si ya registraste algo hoy, no te avisamos.';

  @override
  String get dailyReminderDenied =>
      'Permite las notificaciones de Sobrita en los ajustes del teléfono.';

  @override
  String get homeLeftMonthly => 'Te queda este mes';

  @override
  String get homeLeftSemiMonthly => 'Te queda esta quincena';

  @override
  String get homeLeftBiweekly => 'Te queda en estas dos semanas';

  @override
  String get homeLeftWeekly => 'Te queda esta semana';

  @override
  String homeLeftUntil(String date) {
    return 'Te queda hasta el $date';
  }

  @override
  String get homeLeftShortMonthly => 'Este mes';

  @override
  String get homeLeftShortSemiMonthly => 'Esta quincena';

  @override
  String get homeLeftShortBiweekly => 'Dos semanas';

  @override
  String get homeLeftShortWeekly => 'Esta semana';

  @override
  String homeLeftShortUntil(String date) {
    return 'Al $date';
  }

  @override
  String homeBudgetSpent(String spent, String budget) {
    return 'Llevas $spent de $budget';
  }

  @override
  String homeCycleEnds(String date, String days) {
    return 'Hasta el $date · $days';
  }

  @override
  String get homeTodayTile => 'Hoy puedes gastar';

  @override
  String homeTodayLimitSpent(String limit, String spent) {
    return 'Límite de hoy $limit · gastaste $spent';
  }

  @override
  String homeTodayLimitOnly(String limit) {
    return 'Límite de hoy $limit';
  }

  @override
  String homeTodayRefill(String amount) {
    return 'Mañana vuelve a $amount';
  }

  @override
  String get homeTodayLastDay => 'Hoy cierra el ciclo';

  @override
  String get homeSavedTile => 'Ahorro del ciclo';

  @override
  String homeSavedGoal(String percent) {
    return '$percent % de tu meta';
  }

  @override
  String get homeSavedHint => 'Ingresos que guardaste';

  @override
  String get homeSavedBothSources => 'Dinero ahorrado este ciclo';

  @override
  String homeProjectionPending(String date) {
    return 'Verás tu cierre estimado desde el $date';
  }

  @override
  String get homeProjectionPendingWhy =>
      'Con unos días más de registros será más justo.';

  @override
  String homeFixedPaid(String amount) {
    return 'Gastos fijos pagados este ciclo: $amount';
  }

  @override
  String get homeNewCycleTitle => 'Empezó un ciclo nuevo';

  @override
  String homeNewCycleLeft(String amount) {
    return 'El anterior cerró con $amount de sobra.';
  }

  @override
  String homeNewCycleOver(String amount) {
    return 'El anterior cerró $amount por encima del presupuesto.';
  }

  @override
  String savedExpenseToast(String amount) {
    return 'Registraste un gasto de $amount';
  }

  @override
  String savedLeftChange(String label, String from, String to) {
    return '$label: de $from a $to';
  }

  @override
  String savedFixedSame(String amount) {
    return 'Es un gasto fijo: lo que te queda ($amount) no cambia';
  }

  @override
  String savedIncomeBudgetToast(String amount) {
    return 'Sumaste $amount a tu presupuesto';
  }

  @override
  String savedIncomeSavingsToast(String amount) {
    return 'Guardaste $amount en tus ahorros';
  }

  @override
  String budgetChange(String from, String to) {
    return 'Presupuesto: de $from a $to';
  }

  @override
  String savingsChange(String from, String to) {
    return 'Ahorro del ciclo: de $from a $to';
  }

  @override
  String goalPercentChange(String from, String to) {
    return 'Meta: del $from % al $to %';
  }

  @override
  String get registerAddToBudget => 'Sumar a mi presupuesto';

  @override
  String get registerAddToBudgetHint => 'Tendrás más para gastar este ciclo';

  @override
  String get registerPutInSavings => 'Guardarlo en ahorros';

  @override
  String get registerPutInSavingsHint =>
      'Tu presupuesto no cambia; se suma a tus ahorros';

  @override
  String get registerSaveIncome => 'Registrar ingreso';

  @override
  String goalStartingSuggest(String amount) {
    return 'Sumar lo que ya guardaste este ciclo ($amount)';
  }

  @override
  String get savingsAmount => 'Monto a ahorrar';

  @override
  String get savingsSource => '¿De dónde sale el ahorro?';

  @override
  String get savingsNew => 'Ingreso nuevo';

  @override
  String get savingsNewHint => 'Dinero que aún no registraste.';

  @override
  String get savingsBudget => 'Presupuesto disponible';

  @override
  String get savingsBudgetHint => 'Dinero que ya está en tu presupuesto.';

  @override
  String get savingsBudgetTransfer => 'Ahorro del presupuesto';

  @override
  String get savingsAboveBudget =>
      'Solo puedes ahorrar lo que queda en tu presupuesto.';

  @override
  String get savingsOutsideCycle =>
      'Para ahorrar del presupuesto, elige una fecha de este ciclo.';

  @override
  String get savingsGoalChanged =>
      'Tu meta cambió. Vuelve a abrirla desde Mi meta.';

  @override
  String savingsBeforeGoal(String date) {
    return 'La fecha es anterior a la creación de la meta ($date). Este ahorro no cuenta para la meta.';
  }

  @override
  String get savingsGeneral => 'Registrar solo como ahorro general';

  @override
  String get savingsChangeDate => 'Cambiar fecha';

  @override
  String savingsSubmit(String amount, String goal) {
    return 'Ahorrar $amount para $goal';
  }

  @override
  String get savingsBudgetSame => 'Tu presupuesto no cambia.';

  @override
  String savingsBudgetDeduct(String amount) {
    return 'Tu presupuesto disponible baja $amount.';
  }

  @override
  String get savingsOtherCycle =>
      'Es de otro ciclo. El ahorro de este ciclo no cambia.';
}
