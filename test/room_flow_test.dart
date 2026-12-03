import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/main.dart';
import 'package:sobra_app/data/catalog_preview_data.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/models/room_design.dart';
import 'package:sobra_app/screens/room_decorate_screen.dart';
import 'package:sobra_app/screens/room_screen.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';
import 'package:sobra_app/widgets/cat_sprite.dart';
import 'package:sobra_app/widgets/room_scene.dart';

import 'support/decorations.dart';
import 'support/localizations.dart';
import 'support/home_scroll.dart';

Future<SobraStore> _store() async {
  SharedPreferences.setMockInitialValues({});
  final store = await SobraStore.load(now: () => DateTime(2026, 9, 14, 10));
  await store.configureOnboarding(
    budgetCentavos: 600000,
    schedule: const PaySchedule.semiMonthly(),
    cashCentavos: 124000,
  );
  await store.completeOnboarding();
  // Both starters, as on an install from before they were split: Inicio
  // then has no waiting row, which is not what this test is about.
  await store.grantCatalogEntries({'michi', 'poodle'});
  await store.setReducedMotion(true);
  return store;
}

void main() {
  for (final (characterId, expectedScale) in [
    ('poodle', 1.0),
    ('alpaca', 1.28),
    ('platypus', 1.24),
    ('rabbit', 1.38),
    ('raccoon', 1.0),
    ('quokka', 1.0),
    ('maltese', 1.08),
    ('penguin', 1.25),
    ('axolotl', 1.0),
  ]) {
    testWidgets('$characterId uses its optical size in the room', (
      tester,
    ) async {
      final store = await _store();
      if (characterId != 'poodle') {
        await store.grantCatalogEntry(characterId);
      }
      await store.chooseCharacter(characterId);
      await tester.pumpWidget(
        SobraScope(
          store: store,
          child: MaterialApp(
            localizationsDelegates: sobraLocalizationsDelegates,
            supportedLocales: sobraSupportedLocales,
            home: const RoomScreen(),
          ),
        ),
      );
      await tester.pump();

      final scale = tester.widget<Transform>(
        find.byKey(const ValueKey('room-character-scale')),
      );
      expect(scale.transform.entry(0, 0), closeTo(expectedScale, .001));
      expect(
        tester
            .widget<CatSprite>(
              find.descendant(
                of: find.byType(RoomScene),
                matching: find.byType(CatSprite),
              ),
            )
            .characterId,
        characterId,
      );
    });
  }

  for (final characterId in ['michi', 'poodle', 'schnauzer']) {
    testWidgets('$characterId finishes celebrating before returning to idle', (
      tester,
    ) async {
      final store = await _store();
      if (characterId == 'schnauzer') {
        await store.grantCatalogEntry(characterId);
      }
      await store.chooseCharacter(characterId);
      await store.setReducedMotion(false);
      await tester.pumpWidget(
        SobraScope(
          store: store,
          child: MaterialApp(
            localizationsDelegates: sobraLocalizationsDelegates,
            supportedLocales: sobraSupportedLocales,
            home: const RoomScreen(),
          ),
        ),
      );
      await tester.pump();
      final sprite = find.descendant(
        of: find.byType(RoomScene),
        matching: find.byType(CatSprite),
      );
      await tester.tap(sprite);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1500));
      expect(tester.widget<CatSprite>(sprite).motion, CatMotion.celebrate);
      await tester.pump(const Duration(milliseconds: 800));
      await tester.pump();
      expect(tester.widget<CatSprite>(sprite).motion, CatMotion.idle);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('the name card shows the equipped character, not Michi', (
    tester,
  ) async {
    useSpanishDevice(tester);
    final store = await _store();
    await store.chooseCharacter('poodle');
    await tester.pumpWidget(
      SobraScope(
        store: store,
        child: MaterialApp(
          locale: const Locale('es', 'MX'),
          localizationsDelegates: sobraLocalizationsDelegates,
          supportedLocales: sobraSupportedLocales,
          home: const RoomScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Miru'), findsOneWidget);
    expect(find.text('Michi'), findsNothing);
  });

  testWidgets('the level title on Inicio names the equipped character', (
    tester,
  ) async {
    useSpanishDevice(tester);
    tester.view.physicalSize = const Size(520, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final store = await _store();
    await store.chooseCharacter('poodle');

    await tester.pumpWidget(SobraApp(store: store));
    await tester.pumpAndSettle();

    await scrollHomeTo(tester, find.text('Miru curioso'));
    expect(find.text('Miru curioso'), findsOneWidget);
    expect(find.text('Michi curioso'), findsNothing);
  });

  testWidgets('the home room opens the immersive room and decorator', (
    tester,
  ) async {
    useSpanishDevice(tester);
    tester.view.physicalSize = const Size(520, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final store = await _store();

    await tester.pumpWidget(SobraApp(store: store));
    await tester.pumpAndSettle();

    expect(find.text('Mi casa'), findsOneWidget);
    expect(find.text('Colección'), findsNothing);
    await tester.tap(find.text('Mi casa'));
    await tester.pumpAndSettle();

    expect(find.byType(RoomScreen), findsOneWidget);
    expect(find.text('Casa clara'), findsOneWidget);
    await tester.tap(find.text('Decorar').first);
    await tester.pumpAndSettle();

    expect(find.byType(RoomDecorateScreen), findsOneWidget);
    expect(
      find.text('Elige un objeto y toca el lugar donde va.'),
      findsOneWidget,
    );
  });

  testWidgets('earned axolotl can be selected, saved and restored on home', (
    tester,
  ) async {
    useSpanishDevice(tester);
    tester.view.physicalSize = const Size(520, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final store = await _store();
    final entry = CatalogPreviewData.characters.firstWhere(
      (entry) => entry.id == 'axolotl',
    );
    expect(() => store.chooseCharacter(entry.id), throwsArgumentError);
    await store.recordRewardedAdView(entry);
    await store.recordRewardedAdView(entry);
    await tester.pumpWidget(SobraApp(store: store));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mi casa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Decorar').first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Personajes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Personajes'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Axolotl'));
    await tester.tap(find.text('Axolotl'));
    await tester.pumpAndSettle();
    expect(store.characterId, 'michi');
    await tester.tap(find.text('Listo'));
    await tester.pumpAndSettle();
    expect(store.characterId, 'axolotl');
    expect(find.text('Axolotl'), findsWidgets);
    await tester.pumpWidget(const SizedBox.shrink());
    final reopened = await SobraStore.load(
      now: () => DateTime(2026, 9, 14, 10),
    );
    expect(reopened.characterId, 'axolotl');
    await tester.pumpWidget(SobraApp(store: reopened));
    await tester.pumpAndSettle();
    final roomSprite = find.descendant(
      of: find.byType(RoomScene),
      matching: find.byType(CatSprite),
    );
    expect(tester.widget<CatSprite>(roomSprite).characterId, 'axolotl');
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'cloud rug replaces the default through the wall and floor drawer',
    (tester) async {
      useSpanishDevice(tester);
      tester.view.physicalSize = const Size(520, 1100);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final store = await _store();
      final entry = CatalogPreviewData.items.firstWhere(
        (entry) => entry.id == RoomDecorAssets.cloudRugId,
      );
      await store.recordRewardedAdView(entry);
      await store.recordRewardedAdView(entry);
      await tester.pumpWidget(SobraApp(store: store));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mi casa'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Decorar').first);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Pared y piso'));
      await tester.tap(find.text('Pared y piso'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Tapete de nube'));
      await tester.tap(find.text('Tapete de nube'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Tapete, lugar 1'));
      await tester.pumpAndSettle();
      expect(
        store.roomDecorationsFor()[RoomSlot.rug],
        RoomDecorAssets.defaultRugId,
      );
      await tester.tap(find.text('Listo'));
      await tester.pumpAndSettle();
      expect(
        store.roomDecorationsFor()[RoomSlot.rug],
        RoomDecorAssets.cloudRugId,
      );
      await tester.pumpWidget(const SizedBox.shrink());
      final reopened = await SobraStore.load(
        now: () => DateTime(2026, 9, 14, 10),
      );
      expect(
        reopened.roomDecorationsFor()[RoomSlot.rug],
        RoomDecorAssets.cloudRugId,
      );
      await tester.pumpWidget(SobraApp(store: reopened));
      await tester.pumpAndSettle();
      final room = find.byType(RoomScene);
      final assets = tester
          .widgetList<Image>(
            find.descendant(of: room, matching: find.byType(Image)),
          )
          .map((image) => image.image)
          .whereType<AssetImage>()
          .map((image) => image.assetName);
      expect(assets, contains(RoomDecorAssets.cloudRug));
      expect(assets, isNot(contains(RoomDecorAssets.rug)));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('tap-to-place saves a decoration in its semantic slot', (
    tester,
  ) async {
    useSpanishDevice(tester);
    tester.view.physicalSize = const Size(520, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final store = await _store();
    await ownAllDecorations(store);
    await store.saveRoomDecorations({
      RoomSlot.floorRight: RoomDecorAssets.roundSideTableId,
      RoomSlot.rug: RoomDecorAssets.defaultRugId,
    });

    await tester.pumpWidget(
      SobraScope(
        store: store,
        child: MaterialApp(
          locale: const Locale('es', 'MX'),
          localizationsDelegates: sobraLocalizationsDelegates,
          supportedLocales: sobraSupportedLocales,
          theme: buildSobraTheme(),
          home: const RoomDecorateScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // A placed side table remains one of the desk lamp's available spots.
    await tester.tap(find.text('Adornos'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Lámpara verde'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lámpara verde'));
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Mesa auxiliar redonda, lugar 1'));
    await tester.pump();
    await tester.tap(find.text('Listo'));
    await tester.pumpAndSettle();

    expect(store.roomDecorationsFor()[RoomSlot.sideTableTop], 'item-01');
    expect(
      (await SobraStore.load(
        now: () => DateTime(2026, 9, 14, 10),
      )).roomDecorationsFor()[RoomSlot.sideTableTop],
      'item-01',
    );
  });
}
