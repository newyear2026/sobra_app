import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/models/character_costume.dart';
import 'package:sobra_app/screens/app_shell.dart';
import 'package:sobra_app/screens/collection_screen.dart';
import 'package:sobra_app/screens/home_screen.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';
import 'package:sobra_app/widgets/cat_sprite.dart';
import 'package:sobra_app/widgets/costume_motion_painter.dart';

import 'support/localizations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));
  const campaign = CostumeCampaign.christmas;

  test(
    'fresh unclaimed Christmas gift respects exact opening and closing boundaries',
    () async {
      for (final entry in <DateTime, bool>{
        DateTime(2026, 11, 29, 23, 59, 59, 999, 999): false,
        DateTime(2026, 11, 30): true,
        DateTime(2026, 12, 1): true,
        DateTime(2026, 12, 31, 23, 59, 59, 999): true,
        DateTime(2027, 1, 1): false,
        DateTime(2027, 12, 1): false,
      }.entries) {
        SharedPreferences.setMockInitialValues({});
        final store = await SobraStore.load(now: () => entry.key);
        await store.completeOnboarding();
        expect(store.canClaimSeasonalCostumes, entry.value);
        expect(
          await store.claimSeasonalCostumes(expectedCampaign: campaign),
          entry.value,
        );
        expect(store.ownedCostumeIds.length, entry.value ? 13 : 0);
      }
    },
  );

  test(
    'a gift opened before midnight cannot be claimed after the event ends',
    () async {
      var now = DateTime(2026, 12, 31, 23, 59, 59);
      final store = await SobraStore.load(now: () => now);
      await store.completeOnboarding();
      expect(store.canClaimSeasonalCostumes, isTrue);
      now = DateTime(2027, 1, 1);
      expect(
        await store.claimSeasonalCostumes(expectedCampaign: campaign),
        isFalse,
      );
      expect(store.ownedCostumeIds, isEmpty);
    },
  );

  test(
    'Christmas is independently claimable once from launch day; locked companions retain their gifts',
    () async {
      var day = DateTime(2026, 10, 30);
      final store = await SobraStore.load(now: () => day);
      await store.completeOnboarding();
      expect(await store.claimSeasonalCostumes(), isTrue);
      await store.equipCharacterCostume('michi', 'autumn-2026-michi');
      day = DateTime(2026, 11, 29, 23, 59);
      expect(await store.claimSeasonalCostumes(), isFalse);
      day = DateTime(2026, 11, 30);
      expect(
        await store.claimSeasonalCostumes(
          expectedCampaign: CostumeCampaign.autumn,
        ),
        isFalse,
      );
      expect(
        await Future.wait([
          store.claimSeasonalCostumes(),
          store.claimSeasonalCostumes(),
        ]),
        [true, false],
      );
      expect(store.ownedCostumeIds.length, 25);
      expect(store.equippedCostumeFor('michi'), 'autumn-2026-michi');
      expect(store.ownsCharacter('axolotl'), isFalse);
      expect(store.rewardedAdProgressFor('axolotl'), 0);
      expect(store.ownedCostumeIds, contains('christmas-2026-axolotl'));
      await expectLater(
        store.equipCharacterCostume(
          'axolotl',
          'christmas-2026-axolotl',
          selectCharacter: true,
        ),
        throwsArgumentError,
      );
      expect(store.characterId, 'michi');
      expect(campaign.includes(DateTime(2026, 12, 31, 23, 59, 59)), isTrue);
      day = DateTime(2027, 1, 1);
      expect(campaign.includes(day), isFalse);
      final restored = await SobraStore.load(now: () => day);
      expect(restored.ownedCostumeIds, store.ownedCostumeIds);
      await restored.grantCatalogEntry('axolotl');
      await restored.equipCharacterCostume(
        'axolotl',
        'christmas-2026-axolotl',
        selectCharacter: true,
      );
      expect(restored.characterId, 'axolotl');
      expect(restored.equippedCostumeFor('axolotl'), 'christmas-2026-axolotl');
    },
  );

  test(
    'all 78 bundled sheets decode with the six expected motions and matching widget frames',
    () async {
      final native =
          jsonDecode(
                await rootBundle.loadString(
                  'assets/costumes/christmas_2026/layout.json',
                ),
              )
              as Map;
      expect(campaign.costumes.length, 13);
      var count = 0;
      for (final costume in campaign.costumes) {
        for (final role in CharacterMotionRole.values) {
          final sprite = CharacterSprite(
            characterId: costume.characterId,
            costumeId: costume.id,
            role: role,
          );
          final atlas = sprite.costumeMotion!;
          expect(atlas.asset, costume.motionAsset(role.name));
          final data = await rootBundle.load(atlas.asset);
          final codec = await ui.instantiateImageCodec(
            data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
          );
          final img = (await codec.getNextFrame()).image;
          expect([img.width, img.height], [960, 270 * (atlas.frameCount ~/ 4)]);
          if (role == CharacterMotionRole.idle ||
              role == CharacterMotionRole.positive) {
            final n = native[costume.characterId][role.name];
            expect(n['asset'], atlas.asset);
            for (var i = 0; i < atlas.frameCount; i++) {
              final r = atlas.sources[i];
              expect(n['sources'][i], [
                for (final v in [r.left, r.top, r.width, r.height])
                  closeTo(v, 1e-9),
              ]);
            }
          }
          img.dispose();
          codec.dispose();
          count++;
        }
      }
      expect(count, 78);
    },
  );

  for (final costume in campaign.costumes) {
    testWidgets(
      'collection outfit for ${costume.characterId} persists and advances frames on Home',
      (tester) async {
        final store = await SobraStore.load(
          now: () => DateTime(2026, 12, 20, 12),
        );
        await store.completeOnboarding();
        await store.grantCatalogEntry(costume.characterId);
        await store.claimSeasonalCostumes();
        tester.view.physicalSize = const Size(450, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        Future<void> show(Widget child) => tester.pumpWidget(
          SobraScope(
            store: store,
            child: MaterialApp(
              key: ValueKey(child.runtimeType),
              localizationsDelegates: sobraLocalizationsDelegates,
              supportedLocales: sobraSupportedLocales,
              theme: buildSobraTheme(),
              home: child,
            ),
          ),
        );
        await show(
          CollectionScreen(
            origin: CollectionOrigin.home,
            initialEntryId: costume.characterId,
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('collection-choose-outfit')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(ValueKey('costume-option-${costume.id}')));
        await tester.tap(find.byKey(const ValueKey('apply-costume')));
        await tester.pumpAndSettle();
        expect(store.characterId, costume.characterId);
        expect(store.equippedCostumeFor(store.characterId), costume.id);
        await show(
          AppShellScope(
            select: (_) {},
            current: AppTab.home,
            child: const HomeScreen(),
          ),
        );
        await tester.pump();
        final drawings = find.byWidgetPredicate(
          (w) => w is CustomPaint && w.painter is CostumeMotionPainter,
        );
        CostumeMotionPainter painter() =>
            tester.widget<CustomPaint>(drawings.first).painter!
                as CostumeMotionPainter;
        expect(
          painter().atlas.asset,
          startsWith('assets/costumes/christmas_2026/${costume.characterId}/'),
        );
        final frame = painter().frame;
        await tester.pump(const Duration(milliseconds: 650));
        expect(painter().frame, isNot(frame));
        await show(const SizedBox.shrink());
      },
    );
  }
}
