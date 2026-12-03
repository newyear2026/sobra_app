import 'dart:ui';

import '../models/character_costume.dart';
import '../models/costume_motion.dart';
import 'costume_motion_atlases.dart';

CostumeMotionAtlas? costumeAtlas(CharacterCostume costume, String role) {
  if (costume.campaign == CostumeCampaign.christmas) {
    return _christmasAtlases[costume.id]?[role];
  }
  return costumeMotionAtlases[costume.characterId]?[role];
}

// Christmas sheets have already been aligned to the 320 × 360 canvas.
final _christmasAtlases = {
  for (final costume in CostumeCampaign.christmas.costumes)
    costume.id: {
      for (final entry in const {
        'idle': (8, 2800, 0),
        'activity': (12, 1800, 0),
        'processing': (12, 3600, 7),
        'positive': (12, 4000, 6),
        'success': (12, 2200, 5),
        'warning': (8, 1600, 7),
      }.entries)
        entry.key: _gridAtlas(costume, entry.key, entry.value),
    },
};

CostumeMotionAtlas _gridAtlas(
  CharacterCostume costume,
  String role,
  (int, int, int) timing,
) {
  final (count, duration, poster) = timing;
  final rows = count ~/ 4;
  return CostumeMotionAtlas(
    asset: costume.motionAsset(role),
    durationMs: duration,
    posterFrame: poster,
    loop: role != 'success' && role != 'warning',
    landingFrameStart: role == 'success' ? 10 : null,
    sources: List.generate(
      count,
      (i) => Rect.fromLTWH(i % 4 / 4, (i ~/ 4) / rows, .25, 1 / rows),
      growable: false,
    ),
    targets: List.filled(count, const Rect.fromLTWH(0, 0, 320, 360)),
  );
}
