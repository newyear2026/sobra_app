#!/usr/bin/env python3
"""Package generated axolotl v5 poses using the existing Michi sprite pipeline.

All motion drawings come from Image Gen. This only slices, aligns, scales and
encodes them; it does not synthesize poses or repaint the approved artwork.
"""

import json
from pathlib import Path

from PIL import Image

import build_michi_motion as pipeline
from normalize_success_jump import validate_jump_scale


ROOT = Path(__file__).resolve().parents[1]
pipeline.SOURCE = ROOT / "design/characters/axolotl"
pipeline.RAW = pipeline.SOURCE / "generated-v5"
pipeline.OUTPUT = ROOT / "design/png-sources/characters/axolotl"
pipeline.PREVIEWS = pipeline.SOURCE / "previews-v5"
# The new savings sheet keeps its coin visible in all twelve frames.
pipeline.ORDERS = {}
# Representative poses selected from this character's own generated sequence.
pipeline.POSTERS = {"idle": 0, "activity": 0, "processing": 2,
                    "positive": 5, "success": 5, "warning": 7}


def validate_outputs() -> None:
    frames_by_role = {}
    for role, count in pipeline.COUNTS.items():
        sheet = Image.open(pipeline.OUTPUT / f"{role}-{count}.png").convert("RGBA")
        assert sheet.size == (320 * count, 360), role
        frames = [sheet.crop((i * 320, 0, (i + 1) * 320, 360))
                  for i in range(count)]
        frames_by_role[role] = frames
        for i, frame in enumerate(frames):
            box = frame.getchannel("A").getbbox()
            assert box and box[0] >= 16 and box[1] >= 16, (role, i, box)
            assert box[2] <= 304 and box[3] <= 344, (role, i, box)
            if role != "success":
                assert box[3] == 344, (role, i, "not grounded")
        # Review contact sheet uses the final registered frames in play order.
        contact = Image.new("RGBA", (320 * 4, 360 * (count // 4)),
                            (255, 250, 242, 255))
        for i, frame in enumerate(frames):
            contact.alpha_composite(frame, (i % 4 * 320, i // 4 * 360))
        contact.save(pipeline.PREVIEWS / f"{role}-contact.png", optimize=True)
    assert frames_by_role["success"][-1].tobytes() == frames_by_role["idle"][0].tobytes()
    validate_jump_scale(frames_by_role["success"], reference_indices=(0, 1, 10),
                        jump_indices=(4, 5, 6))
    report = {
        "sourceArtVersion": 5,
        "totalFrames": sum(pipeline.COUNTS.values()),
        "allFramesInsideSafeArea": True,
        "groundedRolesAtBaseline344": True,
        "successLandingExactlyMatchesIdle": True,
        "jumpScaleCheckPassed": True,
        "sourceAlphaNormalization": "Existing Michi pipeline: discard alpha below 96 and isolated specks; original raw PNGs preserved.",
        "preview": "motion-preview.gif uses role durations and once-hold policies; restarts the comparison after 4.2 seconds.",
    }
    (pipeline.SOURCE / "animation-validation.json").write_text(
        json.dumps(report, indent=2) + "\n")


if __name__ == "__main__":
    pipeline.main()
    validate_outputs()
