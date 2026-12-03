"""Verify the saved read-only snapshots from the Pixel 3 UI exercise."""
import json
from pathlib import Path

folder = Path("output/goal-items-pixel3-20261116")


def read(name):
    return json.loads((folder / f"{name}.json").read_text())


expected = {
    "04-goal-before": (420000, 0, 500000),
    "06-purchased": (305000, 1, 500000),
    "08-edited": (310000, 1, 500000),
    "09-deleted": (420000, 0, 500000),
    "10-undo": (310000, 1, 500000),
    "11-reordered": (310000, 1, 500000),
    "13-restarted": (310000, 1, 500000),
    "14-cash-purchase": (210000, 2, 400000),
    "15-cash-deleted": (310000, 1, 500000),
}
checks = []
for name, (available, count, cash) in expected.items():
    state = read(name)
    assert state["available"] == available, name
    assert len(state["expenses"]) == count, name
    assert state["cash"] == cash, name
    assert state["today"] == 42857 and state["budget"] == 300000, name
    assert not state["errors"], name
    goal = state["goal"]
    assert goal["targetCentavos"] == sum(
        i.get("purchaseCentavos", i["targetCentavos"]) for i in goal["items"]
    ), name
    for item in goal["items"]:
        expenses = [e for e in state["expenses"] if e.get("savingsGoalItemId") == item["id"]]
        assert len(expenses) == (1 if "purchaseExpenseId" in item else 0), name
        if expenses:
            assert expenses[0]["amountCentavos"] == item["purchaseCentavos"], name
            assert expenses[0]["id"] == item["purchaseExpenseId"], name
    checks.append({"name": name, "available": available, "expenses": count, "cash": cash, "passed": True})

assert read("11-reordered")["goal"] == read("13-restarted")["goal"]
assert read("03-name-keyboard")["keyboardHeight"] > 0
assert read("17-keyboard-return-fixed")["keyboardHeight"] == 0
assert not read("17-keyboard-return-fixed")["errors"]
assert read("12-large-text")["textScale"] > 1.2
assert not read("12-large-text")["errors"]
labels = [n.get("text") for n in read("02-create")["nodes"]]
assert "여러 물건 모으기" in labels
assert "하나의 목표에 필요한 물건을 함께 모아요." in labels
assert "사진이나 링크 없이 이름과 목표 금액만 입력하세요." not in labels
assert read("original-ledger-check")["originalLedgerUnchanged"]
assert any(n.get("key") == "savings-goal-empty" for n in read("18-back-home")["nodes"])
assert any(n.get("key") == "exit-dialog-frame" for n in read("19-root-back")["nodes"])
assert read("restoration")["normalAppRunning"]
assert not read("restoration")["fatalLogFound"]
report = {
    "result": "passed",
    "device": "Pixel_3",
    "android": "16 / API 36",
    "pixels": [1080, 2160],
    "density": 2.75,
    "input": "Android adb input with on-screen keyboard; read-only Dart VM snapshots",
    "financialCheckpoints": checks,
    "todayRemainingCentavos": 42857,
    "cycleBudgetCentavos": 300000,
    "originalLedgerUnchanged": True,
    "nativePersistence": True,
    "nativeBackNavigation": True,
    "normalAppRestored": True,
    "keyboardReturnFixed": True,
    "multipleItemsCopyFixed": True,
    "largeSystemFontScale": 1.3,
    "effectiveTextScaleAt16sp": read("12-large-text")["textScale"],
    "limitations": ["No real merchant checkout or automatic price import was exercised."],
}
(folder / "validation.json").write_text(json.dumps(report, ensure_ascii=False, indent=2))
print("PASS: 9 native financial checkpoints, persistence, keyboard, large text, copy, and original-ledger preservation")
