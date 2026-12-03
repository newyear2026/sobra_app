"""Operate the debug goal QA entry point through real Android input.

The VM extension is read-only: snapshots expose widget bounds and ledger totals.
All interactions below use adb input; captures use Android screencap.
"""
import argparse
import json
from pathlib import Path
import re
import shlex
import subprocess
import time
import urllib.parse
import urllib.request


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("action", choices=["snapshot", "tap", "text", "swipe", "back", "capture"])
    parser.add_argument("value", nargs="?", default="")
    parser.add_argument("--serial", default="emulator-5582")
    parser.add_argument("--key")
    parser.add_argument("--label")
    parser.add_argument("--index", type=int, default=0)
    parser.add_argument("--match", default="")
    parser.add_argument("--output", default="output/goal-items-pixel3-20261116")
    args = parser.parse_args()
    adb_command = ["/Users/jaewook/Library/Android/sdk/platform-tools/adb", "-s", args.serial]

    def adb(*parts):
        return subprocess.check_output(adb_command + list(parts), timeout=15).decode().strip()

    package = "com.sobra.app.sobra_app"
    pid = adb("shell", "pidof", package)
    if not pid:
        raise RuntimeError("QA app is not running")
    logs = adb("logcat", "-d", f"--pid={pid}", "-s", "flutter:I")
    matches = re.findall(r"Dart VM service is listening on http://127\.0\.0\.1:(\d+)(/\S+/)", logs)
    if not matches:
        raise RuntimeError("No Dart VM service found")
    port, token = matches[-1]
    local_port = adb("forward", "tcp:0", f"tcp:{port}")
    base = f"http://127.0.0.1:{local_port}{token}"

    def rpc(method, **parameters):
        query = urllib.parse.urlencode(parameters)
        with urllib.request.urlopen(base + method + "?" + query, timeout=15) as response:
            result = json.load(response)
        if "error" in result:
            raise RuntimeError(result["error"])
        return result["result"]

    try:
        isolate = next(i["id"] for i in rpc("getVM")["isolates"] if i.get("name") == "main")

        def snapshot():
            return rpc("ext.sobra.goalQaSnapshot", isolateId=isolate)

        state = snapshot()
        density = state["density"]
        if args.action in ("tap", "text"):
            matches = [n for n in state["nodes"] if
                       (args.key is not None and n.get("key") == args.key or
                        args.label is not None and n.get("text") == args.label) and
                       n["h"] > 0 and n["y"] >= 0 and
                       (n["y"] + n["h"] / 2) * density < state["physicalHeight"] - state["keyboardHeight"]]
            if not matches:
                raise RuntimeError(f"No visible node: {args.key or args.label}")
            node = matches[args.index]
            x = round((node["x"] + node["w"] / 2) * density)
            y = round((node["y"] + node["h"] / 2) * density)
            adb("shell", "input", "tap", str(x), str(y))
            time.sleep(.35)
            if args.action == "text":
                editors = [n for n in state["nodes"] if n["type"] == "EditableText" and
                           node["x"] <= n["x"] < node["x"] + node["w"] and
                           node["y"] <= n["y"] < node["y"] + node["h"]]
                length = len(editors[-1].get("text", "")) if editors else 30
                adb("shell", "input", "keyevent", "123")
                adb("shell", "input", "keyevent", *("67" for _ in range(length + 2)))
                # Long ADB key-event bursts can outrun a busy emulator's IME.
                # Type in small chunks and verify the controller before another
                # action can navigate away with a partially entered URL.
                for offset in range(0, len(args.value), 20):
                    chunk = args.value[offset:offset + 20]
                    adb("shell", "input", "text", shlex.quote(chunk.replace(" ", "%s")))
                    time.sleep(.15)
                for attempt in range(10):
                    entered = snapshot()
                    field = next((n for n in entered["nodes"] if
                                  args.key is not None and n.get("key") == args.key), None)
                    editors = [n for n in entered["nodes"] if n["type"] == "EditableText" and
                               (field is None or field["x"] <= n["x"] < field["x"] + field["w"] and
                                field["y"] <= n["y"] < field["y"] + field["h"])]
                    if any(n.get("text") == args.value for n in editors):
                        break
                    time.sleep(.25)
                else:
                    raise RuntimeError(f"Android input did not match requested text: {args.key or args.label}")
        elif args.action == "swipe":
            coordinates = args.value.split(",") if args.value else ["540", "1720", "540", "650", "450"]
            adb("shell", "input", "swipe", *coordinates)
        elif args.action == "back":
            adb("shell", "input", "keyevent", "4")
        time.sleep(.45)
        state = snapshot()
        output = Path(args.output)
        output.mkdir(parents=True, exist_ok=True)
        if args.action == "capture":
            name = args.value or "screen"
            with (output / f"{name}.png").open("wb") as target:
                subprocess.run(adb_command + ["exec-out", "screencap", "-p"], stdout=target, check=True, timeout=20)
            (output / f"{name}.json").write_text(json.dumps(state, ensure_ascii=False, indent=2))
        summary = {k: v for k, v in state.items() if k not in ("nodes", "goal", "expenses")}
        summary["goal"] = None if state["goal"] is None else {
            "name": state["goal"]["name"], "target": state["goal"]["targetCentavos"],
            "items": [{k: i[k] for k in ("id", "name", "targetCentavos", "purchaseCentavos") if k in i}
                      for i in state["goal"].get("items", [])]}
        summary["expenses"] = [{k: e[k] for k in ("id", "amountCentavos", "note", "paymentMethod", "savingsGoalItemId") if k in e}
                               for e in state["expenses"]]
        summary["nodes"] = [n for n in state["nodes"] if
                            n["h"] > 0 and n["y"] >= 0 and
                            n["y"] < state["physicalHeight"] / density and
                            (not args.match or re.search(args.match, json.dumps(n, ensure_ascii=False)))]
        print(json.dumps(summary, ensure_ascii=False, indent=2))
    finally:
        adb("forward", "--remove", f"tcp:{local_port}")


if __name__ == "__main__":
    main()
