# 1.0.20 illustrated update

Implemented two-page update announcement. Both illustrations have no baked-in text; the clipboard title and item names are Flutter text overlays. All titles, descriptions, labels, buttons and accessibility page announcements are translated in the seven ARB files. The app's selected language determines the language; there is no country detection.

- Page 1: multiple items in one savings goal, ordering, purchase history and remaining amount.
- Page 2: Axolotl and Cloud rug; each permanently unlocked after two rewarded ads.
- Swipe, Next, clickable page indicators, Done, close, Android back and scrim dismissal.
- Existing once-per-version upgrade behavior preserved; fresh installs do not show update announcements.
- Settings > What's new > See illustrated update reopens the same dialog.
- Scrollable content supports short screens and large text. Navigation and close stay outside the scroll area.
- `1.0.20+33` is necessary to announce this update to devices that already saw `1.0.19`; incrementing only the build number would not announce it again.

The PNG previews are generated from the actual production Flutter widget, not a separate mock implementation:

```
flutter test --no-pub tool/preview_release_highlights_test.dart --update-goldens
```

`preview-ko.png`, `preview-es.png`, `preview-en.png`, `preview-pt.png`, `preview-ja.png`, `preview-de.png`, `preview-fr.png` each show both pages at 420 × 820 logical pixels per panel. Device safe insets may change available height.

## Illustration production

Mode: built-in image generation/edit tool, two independent edits from the approved board. Source board: `/Users/jaewook/.codex/generated_images/01a1ea49-e783-7283-bea9-9b2578653bef/exec-55c20e1e-82db-47aa-beb9-8ffd568e4164.png`.

Final assets (copied into the app, originals preserved):

- `assets/events/update-goals-2026.png` — from `exec-bb4c422d-39ec-41f1-ae36-2743fe167ef0.png`
- `assets/events/update-companion-2026.png` — from `exec-4ee8ef3a-14e5-4682-90c3-0f52284576d7.png`

Prompt 1:

> Extract and faithfully redraw ONLY THE LEFT CARD'S CENTER ILLUSTRATION from this approved update modal mockup, as an independent landscape 3:2 hero image filling the whole canvas. Keep this exact cute pink pixel-art axolotl identity, golden eyes, teal collar, small gold buckle, pointing gesture; warm ivory wall and wooden floor; large clipboard on right with headphones, book, backpack in 3 aligned rows, teal progress bar at bottom, savings coin jar at bottom right. IMPORTANT localization preparation: REMOVE EVERY LETTER AND WORD completely, including the clipboard title and three product names. Keep the wide blank cream space at the top of clipboard and right of each product icon to let app overlay localized text. Clipboard needs straight front-facing rectangular lines, not angled. Composition proportions match reference illustration: axolotl at x0-44%, clipboard x40-88%; blank title area centered x64%, y16%; three row centers y33%,49%,65%, text blank areas x63-82%. No outer modal/card or heading, buttons, badges, page dots, UI, frames, or other content. Preserve dark navy pixel contours, warm limited palette, crisp game sprite finish, same character proportions and art style as reference. Illustration only with no lettering, watermarks, numerals or symbols that resemble writing.

Prompt 2:

> Extract and faithfully redraw ONLY THE RIGHT CARD'S CENTER ILLUSTRATION from this approved update modal mockup as independent landscape 3:2 image, filling whole canvas. Preserve exactly same cute pink pixel-art axolotl sitting centered a bit left, hands together, golden eyes, teal collar, square gold buckle, curled pink tail. He sits on the large pale blue cloud rug with ivory scalloped trim and dark navy pixel edge. Warm simple ivory wall, honey wooden plank floor, small square wood-framed window at upper right with teal curtains and blue sky white clouds. Match reference character shape, detail, small gills, shading, rug and cozy palette faithfully. Hero art only: no modal outline, no header, no title, no description, no badges or labels, no buttons, no page dots, no letters or numerals, no watermarks. Straight landscape 3:2 composition suited for app release-announcement hero with all text supplied independently by app.
