import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../state/sobra_store.dart';
import '../l10n/labels.dart';
import '../models/character_costume.dart';
import '../models/costume_motion.dart';
import '../data/seasonal_motion.dart';
import 'costume_motion_painter.dart';

/// Stable, character-independent roles used by every Sobra character pack.
enum CharacterMotionRole {
  idle,
  activity,
  processing,
  positive,
  success,
  warning,
}

abstract final class CharacterAnimationStandard {
  static const double frameWidth = 320;
  static const double frameHeight = 360;
  static const Size frameSize = Size(frameWidth, frameHeight);
}

@immutable
class CharacterFrameRange {
  const CharacterFrameRange(this.start, this.end)
    : assert(start >= 0),
      assert(end >= start);

  final int start;
  final int end;

  int get length => end - start + 1;

  int frameAt(double progress) {
    final normalized = progress.clamp(0.0, 1.0);
    final offset = (normalized * length).floor().clamp(0, length - 1);
    return start + offset.toInt();
  }
}

@immutable
class CharacterPlaybackSpec {
  const CharacterPlaybackSpec({
    required this.playRange,
    required this.posterFrame,
    this.holdFrame,
  }) : assert(posterFrame >= 0),
       assert(holdFrame == null || holdFrame >= 0);

  final CharacterFrameRange playRange;

  /// Representative frame used when animation is disabled or reduced.
  final int posterFrame;

  /// Compatibility override for legacy loop-authored one-shot sheets.
  ///
  /// New once-hold sheets should end on a pose that can be held and omit this.
  final int? holdFrame;

  int get completionFrame => holdFrame ?? playRange.end;

  int resolveFrame({
    required double progress,
    required bool animate,
    required bool completed,
  }) {
    if (!animate) return posterFrame;
    if (completed) return completionFrame;
    return playRange.frameAt(progress);
  }
}

@immutable
class CharacterMotionSpec {
  const CharacterMotionSpec({
    required this.assetFileName,
    required this.frameCount,
    required this.duration,
    required this.defaultLoop,
    required this.playbackSpec,
    this.frameOffsets = const [],
    this.displayScale = 1,
  }) : assert(frameCount > 0),
       assert(displayScale > 0);

  final String assetFileName;
  final int frameCount;
  final Duration duration;
  final bool defaultLoop;
  final CharacterPlaybackSpec playbackSpec;

  /// Vertical registration correction in source pixels; preserves the art.
  final List<double> frameOffsets;

  /// Character-specific visual scale applied around the grounded feet.
  ///
  /// Generated sheets can follow the same 320×360 frame contract while the
  /// painted character occupies a different fraction of that frame. Keeping
  /// this in the motion definition prevents an action from visibly changing
  /// the companion's body size when two roles are swapped in one scene.
  final double displayScale;
}

@immutable
class CharacterDefinition {
  const CharacterDefinition({
    required this.id,
    required this.displayName,
    required this.motions,
    this.roomDisplayScale = 1,
  }) : assert(id != ''),
       assert(displayName != ''),
       assert(roomDisplayScale > 0);

  final String id;
  final String displayName;
  final Map<CharacterMotionRole, CharacterMotionSpec> motions;

  /// Optical size in room scenes and the decorate character drawer only.
  /// Sprite sheets share a frame size but not the same painted silhouette.
  final double roomDisplayScale;

  CharacterMotionSpec motionFor(CharacterMotionRole role) {
    final motion = motions[role];
    if (motion == null) {
      throw FlutterError('$displayName does not define the ${role.name} role.');
    }
    return motion;
  }

  String assetFor(CharacterMotionRole role) =>
      'assets/characters/$id/${motionFor(role).assetFileName}';
}

abstract final class CharacterCatalog {
  static const michi = CharacterDefinition(
    id: 'michi',
    displayName: 'Michi',
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 7,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 8,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        // V2 art includes jump height and lands on the idle pose at full size.
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
          holdFrame: 11,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 7,
        ),
      ),
    },
  );

  static const poodle = CharacterDefinition(
    id: 'poodle',
    displayName: 'Miru',
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 7,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 8,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        // Settled pose: 223 source pixels tall versus idle's 323.
        displayScale: 1.45,
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
          holdFrame: 11,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 7,
        ),
      ),
    },
  );

  static const schnauzer = CharacterDefinition(
    id: 'schnauzer',
    displayName: 'Yoshi',
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 7,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 8,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 11,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 7,
        ),
      ),
    },
  );

  static const guineaPig = CharacterDefinition(
    id: 'guinea-pig',
    displayName: 'Cookie',
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 4,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 4,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 6,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 7,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 3,
        ),
      ),
    },
  );

  static const capybara = CharacterDefinition(
    id: 'capybara',
    displayName: 'Tranqui',
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 4,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 6,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 6,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 4,
        ),
      ),
    },
  );

  static const alpaca = CharacterDefinition(
    id: 'alpaca',
    displayName: 'Lana',
    roomDisplayScale: 1.28,
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 4,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 6,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 3,
        ),
      ),
    },
  );

  static const platypus = CharacterDefinition(
    id: 'platypus',
    displayName: 'Pico',
    roomDisplayScale: 1.24,
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 4,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 7,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 6,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 3,
        ),
      ),
    },
  );

  static const rabbit = CharacterDefinition(
    id: 'rabbit',
    displayName: 'Bunny',
    roomDisplayScale: 1.38,
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          // The generated contact strip overlaps neighboring poses. Frame 0
          // has complete cheeks and tail; later poses lose pixels at the
          // split boundaries, so keep the intact resting pose on screen.
          playRange: CharacterFrameRange(0, 0),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 4,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 8,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 4,
        ),
      ),
    },
  );

  static const raccoon = CharacterDefinition(
    id: 'raccoon',
    displayName: 'Bandi',
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 4,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 8,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 4,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 3,
        ),
      ),
    },
  );

  static const quokka = CharacterDefinition(
    id: 'quokka',
    displayName: 'Quokka',
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 6,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 3,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 3,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 3,
        ),
      ),
    },
  );

  static const maltese = CharacterDefinition(
    id: 'maltese',
    displayName: 'Happy',
    roomDisplayScale: 1.08,
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8-v2.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12-v2.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 2,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12-v2.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 3,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12-v2.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12-v2.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        // The settled pose is slightly shorter than idle in the source art.
        displayScale: 1.04,
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 3,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8-v2.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 3,
        ),
      ),
    },
  );

  static const penguin = CharacterDefinition(
    id: 'penguin',
    displayName: 'Penguin',
    roomDisplayScale: 1.25,
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 3,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 4,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 6,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 3,
        ),
      ),
    },
  );

  static const axolotl = CharacterDefinition(
    id: 'axolotl',
    displayName: 'Axolotl',
    motions: {
      CharacterMotionRole.idle: CharacterMotionSpec(
        assetFileName: 'idle-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 2800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.activity: CharacterMotionSpec(
        assetFileName: 'activity-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 1800),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 0,
        ),
      ),
      CharacterMotionRole.processing: CharacterMotionSpec(
        assetFileName: 'processing-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 3600),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 2,
        ),
      ),
      CharacterMotionRole.positive: CharacterMotionSpec(
        assetFileName: 'positive-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 4000),
        defaultLoop: true,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.success: CharacterMotionSpec(
        assetFileName: 'success-12.webp',
        frameCount: 12,
        duration: Duration(milliseconds: 2200),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 11),
          posterFrame: 5,
        ),
      ),
      CharacterMotionRole.warning: CharacterMotionSpec(
        assetFileName: 'warning-8.webp',
        frameCount: 8,
        duration: Duration(milliseconds: 1600),
        defaultLoop: false,
        playbackSpec: CharacterPlaybackSpec(
          playRange: CharacterFrameRange(0, 7),
          posterFrame: 7,
        ),
      ),
    },
  );

  static const Map<String, CharacterDefinition> all = {
    'michi': michi,
    'poodle': poodle,
    'schnauzer': schnauzer,
    'guinea-pig': guineaPig,
    'capybara': capybara,
    'alpaca': alpaca,
    'platypus': platypus,
    'rabbit': rabbit,
    'raccoon': raccoon,
    'quokka': quokka,
    'maltese': maltese,
    'penguin': penguin,
    'axolotl': axolotl,
  };

  /// The pack for [characterId], or Michi when there is no such pack.
  ///
  /// Saved state can name a character this build does not ship — an id from a
  /// newer version, or one that was withdrawn. Falling back keeps the app
  /// drawable instead of throwing on every frame.
  static CharacterDefinition resolve(String characterId) =>
      all[characterId] ?? michi;

  /// The pack every install starts with.
  static String get defaultId => michi.id;

  static CharacterDefinition require(String characterId) {
    final definition = all[characterId];
    if (definition == null) {
      throw FlutterError('Character "$characterId" is not registered.');
    }
    return definition;
  }
}

/// Generic renderer for any character pack that follows the shared contract.
class CharacterSprite extends StatefulWidget {
  const CharacterSprite({
    super.key,
    required this.characterId,
    required this.role,
    this.costumeId,
    this.width = 112,
    this.animate = true,
    this.loop,
    this.playToken = 0,
    this.semanticLabel,
    this.onComplete,
  }) : assert(characterId != '');

  final String characterId;
  final CharacterMotionRole role;
  final String? costumeId;

  CharacterCostume? get costume {
    final candidate = CharacterCostumes.byId(costumeId);
    return candidate?.characterId == characterId ? candidate : null;
  }

  final double width;
  final bool animate;
  final bool? loop;
  final int playToken;
  final String? semanticLabel;
  final VoidCallback? onComplete;

  CharacterDefinition get characterDefinition =>
      CharacterCatalog.require(characterId);

  CostumeMotionAtlas? get costumeMotion {
    if (costume == null) return null;
    final atlas = costumeAtlas(costume!, role.name);
    if (atlas == null) {
      throw FlutterError('$costumeId is missing the ${role.name} animation.');
    }
    return atlas;
  }

  CharacterMotionSpec get motionSpec {
    final atlas = costumeMotion;
    if (atlas == null) return characterDefinition.motionFor(role);
    return CharacterMotionSpec(
      assetFileName: atlas.asset.split('/').last,
      frameCount: atlas.frameCount,
      duration: Duration(milliseconds: atlas.durationMs),
      defaultLoop: atlas.loop,
      playbackSpec: CharacterPlaybackSpec(
        playRange: CharacterFrameRange(0, atlas.frameCount - 1),
        posterFrame: atlas.posterFrame,
      ),
    );
  }

  String get asset =>
      costumeMotion?.asset ?? characterDefinition.assetFor(role);

  bool get effectiveLoop => loop ?? motionSpec.defaultLoop;

  @override
  State<CharacterSprite> createState() => _CharacterSpriteState();
}

class _CharacterSpriteState extends State<CharacterSprite>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  ImageStream? _stream;
  ImageStreamListener? _listener;
  ui.Image? _image;
  ImageStream? _landingStream;
  ImageStreamListener? _landingListener;
  ui.Image? _landingImage;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && !widget.effectiveLoop) {
          widget.onComplete?.call();
        }
      });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadImage();
    _configureAnimation(restart: true);
  }

  @override
  void didUpdateWidget(covariant CharacterSprite oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.characterId != widget.characterId ||
        oldWidget.role != widget.role ||
        oldWidget.costumeId != widget.costumeId) {
      _loadImage();
    }
    if (oldWidget.characterId != widget.characterId ||
        oldWidget.costumeId != widget.costumeId ||
        oldWidget.role != widget.role ||
        oldWidget.animate != widget.animate ||
        oldWidget.effectiveLoop != widget.effectiveLoop ||
        oldWidget.playToken != widget.playToken) {
      _configureAnimation(restart: true);
    }
  }

  ImageProvider _texture(String asset) => ResizeImage.resizeIfNeeded(
    widget.costume?.campaign == CostumeCampaign.autumn ? 1024 : null,
    null,
    AssetImage(asset),
  );

  void _loadImage() {
    _removeImageListener();
    _image = null;
    _landingImage = null;
    final requestedAsset = widget.asset;
    final provider = _texture(requestedAsset);
    final stream = provider.resolve(createLocalImageConfiguration(context));
    final listener = ImageStreamListener((info, _) {
      if (!mounted || widget.asset != requestedAsset) return;
      assert(() {
        if (widget.costume != null) return true;
        final motion = widget.motionSpec;
        final playback = motion.playbackSpec;
        if (playback.playRange.end >= motion.frameCount ||
            playback.posterFrame >= motion.frameCount ||
            (playback.holdFrame != null &&
                playback.holdFrame! >= motion.frameCount)) {
          throw FlutterError(
            '${widget.asset} playback frames must stay below '
            '${motion.frameCount}.',
          );
        }
        final expectedWidth =
            CharacterAnimationStandard.frameWidth.toInt() * motion.frameCount;
        final expectedHeight = CharacterAnimationStandard.frameHeight.toInt();
        if (info.image.width != expectedWidth ||
            info.image.height != expectedHeight) {
          throw FlutterError(
            '${widget.asset} must be ${expectedWidth}x$expectedHeight, '
            'but is ${info.image.width}x${info.image.height}.',
          );
        }
        return true;
      }());
      setState(() => _image = info.image);
    });
    _stream = stream;
    _listener = listener;
    stream.addListener(listener);
    if (widget.costumeMotion?.landingFrameStart != null) {
      final idle = costumeAtlas(widget.costume!, 'idle')!;
      final landingStream = _texture(
        idle.asset,
      ).resolve(createLocalImageConfiguration(context));
      final landingListener = ImageStreamListener((info, _) {
        if (!mounted || widget.asset != requestedAsset) return;
        setState(() => _landingImage = info.image);
      });
      _landingStream = landingStream;
      _landingListener = landingListener;
      landingStream.addListener(landingListener);
    }
  }

  @visibleForTesting
  double get debugControllerValue => _controller.value;

  void _configureAnimation({required bool restart}) {
    _controller.duration = widget.motionSpec.duration;
    if (!widget.animate) {
      _controller.stop();
      _controller.value = 0;
      return;
    }
    if (restart) _controller.value = 0;
    if (widget.effectiveLoop) {
      _controller.repeat();
    } else {
      _controller.forward();
    }
  }

  void _removeImageListener() {
    final stream = _stream;
    final listener = _listener;
    if (stream != null && listener != null) stream.removeListener(listener);
    final landingStream = _landingStream;
    final landingListener = _landingListener;
    if (landingStream != null && landingListener != null) {
      landingStream.removeListener(landingListener);
    }
    _landingStream = null;
    _landingListener = null;
  }

  @override
  void dispose() {
    _removeImageListener();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height =
        widget.width *
        CharacterAnimationStandard.frameHeight /
        CharacterAnimationStandard.frameWidth;
    return Semantics(
      image: true,
      label:
          widget.semanticLabel ??
          widget.role.genericSemanticLabel(AppLocalizations.of(context)),
      child: SizedBox(
        width: widget.width,
        height: height,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final frame = widget.motionSpec.playbackSpec.resolveFrame(
              progress: _controller.value,
              animate: widget.animate,
              completed:
                  !widget.effectiveLoop &&
                  _controller.status == AnimationStatus.completed,
            );
            final activeAtlas = widget.costumeMotion;
            if (activeAtlas != null) {
              return CustomPaint(
                painter: CostumeMotionPainter(
                  image: _image,
                  atlas: activeAtlas,
                  frame: frame,
                  landingImage: _landingImage,
                  idleAtlas: costumeAtlas(widget.costume!, 'idle')!,
                ),
              );
            }
            final paintedFrame = CustomPaint(
              painter: _SpritePainter(
                image: _image,
                frame: frame,
                frameCount: widget.motionSpec.frameCount,
                verticalOffset: widget.motionSpec.frameOffsets.isEmpty
                    ? 0
                    : widget.motionSpec.frameOffsets[frame],
              ),
            );
            if (widget.motionSpec.displayScale == 1) return paintedFrame;
            return Transform.scale(
              scale: widget.motionSpec.displayScale,
              // The feet rest at source y=344, above the transparent margin.
              alignment: const Alignment(0, 2 * 344 / 360 - 1),
              filterQuality: FilterQuality.none,
              child: paintedFrame,
            );
          },
        ),
      ),
    );
  }
}

/// Existing cat-facing names remain available while screens migrate to roles.
enum CatMotion { idle, walk, calculate, saving, celebrate, concern }

extension CatMotionAsset on CatMotion {
  CharacterMotionRole get role => switch (this) {
    CatMotion.idle => CharacterMotionRole.idle,
    CatMotion.walk => CharacterMotionRole.activity,
    CatMotion.calculate => CharacterMotionRole.processing,
    CatMotion.saving => CharacterMotionRole.positive,
    CatMotion.celebrate => CharacterMotionRole.success,
    CatMotion.concern => CharacterMotionRole.warning,
  };

  CharacterMotionSpec get motionSpec => CharacterCatalog.michi.motionFor(role);

  String get asset => CharacterCatalog.michi.assetFor(role);

  Size get frameSize => CharacterAnimationStandard.frameSize;

  Duration get duration => motionSpec.duration;
}

/// Compatibility wrapper for the app's current Michi call sites.
class CatSprite extends StatelessWidget {
  const CatSprite({
    super.key,
    required this.motion,
    this.characterId,
    this.costumeId,
    this.useEquippedCostume = true,
    this.width = 112,
    this.animate = true,
    this.loop,
    this.playToken = 0,
    this.onComplete,
    this.reserveMotionSpace = false,
  });

  final CatMotion motion;

  /// Reserves the transformed sheet's full bounds in compact cards/dialogs.
  final bool reserveMotionSpace;

  /// Draws this character instead of the one the scope names.
  ///
  /// For a screen showing a choice the user has made but not saved: the store
  /// still holds the old character, and the preview has to show the new one
  /// or the choice looks like it did not register.
  final String? characterId;
  final String? costumeId;
  final bool useEquippedCostume;
  final double width;
  final bool animate;
  final bool? loop;
  final int playToken;
  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    // Whichever character the user is living with. Rendered outside the app
    // — a preview, a test — it still draws Michi rather than throwing.
    final chosen = characterId ?? SobraScope.maybeOf(context)?.characterId;
    final definition = CharacterCatalog.resolve(
      chosen ?? CharacterCatalog.defaultId,
    );
    final appearance = useEquippedCostume
        ? SobraScope.maybeOf(context)?.equippedCostumeFor(definition.id)
        : costumeId;
    final sprite = CharacterSprite(
      characterId: definition.id,
      costumeId: appearance,
      role: motion.role,
      width: width,
      animate: animate,
      loop: loop,
      playToken: playToken,
      semanticLabel: motion.semanticLabel(AppLocalizations.of(context)),
      onComplete: onComplete,
    );
    if (!reserveMotionSpace || appearance != null) return sprite;
    final spec = definition.motionFor(motion.role);
    final scale = spec.displayScale;
    final pixelsToLogical = width / CharacterAnimationStandard.frameWidth;
    final minOffset = spec.frameOffsets.fold<double>(
      0,
      (a, b) => a < b ? a : b,
    );
    final maxOffset = spec.frameOffsets.fold<double>(
      0,
      (a, b) => a > b ? a : b,
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(
        ((scale - 1) * width / 2).clamp(0, double.infinity),
        ((344 * (scale - 1) - minOffset * scale) * pixelsToLogical).clamp(
          0,
          double.infinity,
        ),
        ((scale - 1) * width / 2).clamp(0, double.infinity),
        ((16 * (scale - 1) + maxOffset * scale) * pixelsToLogical).clamp(
          0,
          double.infinity,
        ),
      ),
      child: sprite,
    );
  }
}

class _SpritePainter extends CustomPainter {
  const _SpritePainter({
    required this.image,
    required this.frame,
    required this.frameCount,
    required this.verticalOffset,
  });

  final ui.Image? image;
  final int frame;
  final int frameCount;
  final double verticalOffset;

  @override
  void paint(Canvas canvas, Size size) {
    final sprite = image;
    if (sprite == null) return;
    final frameWidth = sprite.width / frameCount;
    final source = Rect.fromLTWH(
      frame * frameWidth,
      0,
      frameWidth,
      sprite.height.toDouble(),
    );
    final destination =
        Offset(0, verticalOffset * size.height / sprite.height) & size;
    final paint = Paint()
      ..isAntiAlias = false
      ..filterQuality = FilterQuality.none;
    canvas.drawImageRect(sprite, source, destination, paint);
  }

  @override
  bool shouldRepaint(covariant _SpritePainter oldDelegate) =>
      oldDelegate.image != image ||
      oldDelegate.frame != frame ||
      oldDelegate.frameCount != frameCount ||
      oldDelegate.verticalOffset != verticalOffset;
}
