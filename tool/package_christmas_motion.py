"""Register the drawn Christmas animation frames and build offline review assets."""
import argparse
import hashlib
import json
from pathlib import Path

from PIL import Image

import build_costume_motion_metadata as motion

ROOT = Path(__file__).resolve().parents[1]
PACK = ROOT / "design/seasonal/2026-christmas/motion-v1"
SIZE = (320, 360)
ROLES = tuple(motion.COUNTS)


def encode(character, role):
    count = motion.COUNTS[role]
    stem = f"{role}-{count}"
    source = PACK / "raw" / character / f"{stem}.png"
    directory = PACK / "sheets" / character
    directory.mkdir(parents=True, exist_ok=True)
    output = directory / f"{stem}.webp"
    idle = directory / "idle-8.webp"
    report = directory / f"{role}.json"
    inputs = [source, Path(__file__)]
    if role == "success":
        inputs.append(idle)
    if report.exists() and output.exists() and all(
        p.stat().st_mtime <= min(output.stat().st_mtime, report.stat().st_mtime)
        for p in inputs
    ):
        return
    layout = motion.inspect(source, character, role)
    atlas = Image.new("RGBA", (4 * SIZE[0], count // 4 * SIZE[1]))
    with Image.open(source) as raw:
        for i, (src, dst) in enumerate(zip(layout["sources"], layout["targets"])):
            x, y, w, h = src
            box = tuple(round(v) for v in (x*raw.width, y*raw.height,
                                           (x+w)*raw.width, (y+h)*raw.height))
            left, top, width, height = map(round, dst)
            if left < 0 or top < 0 or left + width > 320 or top + height > 345:
                raise ValueError(f"Frame exceeds preview bounds: {source} {i} {dst}")
            cell = raw.crop(box).resize((width, height), Image.Resampling.LANCZOS)
            atlas.alpha_composite(cell, (i % 4 * 320 + left, i // 4 * 360 + top))
    if role == "success":
        with Image.open(idle) as rest:
            landing = rest.crop((0, 0, *SIZE))
        for i in (10, 11):
            atlas.paste(landing, (320*(i%4), 360*(i//4)))
    atlas.save(output, format="WEBP", quality=90, method=4, exact=True)
    with Image.open(output) as checked:
        if checked.size != atlas.size or checked.getchannel("A").tobytes() != atlas.getchannel("A").tobytes():
            raise ValueError(f"WebP alpha or size changed: {output}")
    report.write_text(json.dumps({
        "source": str(source.relative_to(PACK)),
        "sourceSha256": hashlib.sha256(source.read_bytes()).hexdigest(),
        "file": str(output.relative_to(PACK)), "frameCount": count,
        "durationMs": layout["durationMs"], "posterFrame": layout["posterFrame"],
        "loop": layout["loop"], "landingFrameStart": layout["landingFrameStart"],
        "registration": {"sources": layout["sources"], "targets": layout["targets"]},
        "checks": layout["validation"],
    }, indent=2) + "\n")


def package_available():
    roster = json.loads((PACK.parent / "concepts-v1/generation-manifest.json").read_text())
    missing, errors = [], []
    entries = []
    for item in roster["outputs"]:
        character = item["id"]
        label = "미루 · 리스와 베레모" if character == "poodle" else item["label"]
        available = {}
        for role in ROLES:
            source = PACK / "raw" / character / f"{role}-{motion.COUNTS[role]}.png"
            if not source.exists():
                missing.append(f"{character}/{role}")
                continue
            try:
                encode(character, role)
            except (AssertionError, ValueError, OSError) as error:
                errors.append(f"{character}/{role}: {error}")
                continue
            info = json.loads((PACK / "sheets" / character / f"{role}.json").read_text())
            available[role] = {key: info[key] for key in
                               ("file", "frameCount", "durationMs", "posterFrame", "loop", "landingFrameStart")}
        entries.append({"id": character, "label": label, "roles": available})
    result = {"frameWidth": 320, "frameHeight": 360, "columns": 4, "characters": entries}
    if not missing and not errors:
        (PACK / "layout.json").write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n")
        (PACK / "layout.js").write_text("const motionPack = " + json.dumps(result, ensure_ascii=False) + ";\n")
    print(f"Ready: {sum(len(c['roles']) for c in entries)}/78, missing sources: {len(missing)}")
    for issue in errors:
        print(issue)
    return not missing and not errors


def install_runtime_assets():
    """Keep the 320×360 review masters and package small, aligned mobile textures."""
    directory = ROOT / "assets/costumes/christmas_2026"
    native = {}
    for character in json.loads((PACK / "layout.json").read_text())["characters"]:
        char_id = character["id"]
        target_dir = directory / char_id
        target_dir.mkdir(parents=True, exist_ok=True)
        native[char_id] = {}
        for role, info in character["roles"].items():
            source = PACK / info["file"]
            target = target_dir / source.name
            count = info["frameCount"]
            rows = count // 4
            with Image.open(source) as artwork:
                resized = artwork.resize((4 * 240, rows * 270), Image.Resampling.LANCZOS)
            resized.save(target, format="WEBP", quality=76, method=6, exact=True)
            with Image.open(target) as encoded:
                if encoded.getchannel("A").tobytes() != resized.getchannel("A").tobytes():
                    raise ValueError(f"Runtime alpha changed: {target}")
            if role in ("idle", "positive"):
                native[char_id][role] = {
                    "asset": target.relative_to(ROOT).as_posix(),
                    "sources": [[i % 4 / 4, (i // 4) / rows, .25, 1 / rows] for i in range(count)],
                    "targets": [[0, 0, 320, 360]] * count,
                }
    (directory / "layout.json").write_text(json.dumps(native, separators=(",", ":")) + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--partial", action="store_true", help="Package available sheets during generation.")
    parser.add_argument("--install", action="store_true", help="Install the approved sheets as mobile assets.")
    args = parser.parse_args()
    if args.install:
        install_runtime_assets()
    elif not package_available() and not args.partial:
        raise SystemExit(1)
