# Christmas 2026 launcher icon

Approved concept 2: mint background, calico cat in a red gift box, gold coin.
The selected source is preserved unchanged. Packaging only resizes the approved
artwork; it does not redraw or remove its background.

Regenerate:

```
python3 design/icon/christmas-2026/build_icons.py
dart run flutter_launcher_icons
```

Android legacy and adaptive icons and the iOS asset catalog use this artwork.
The adaptive image sits in the central 72/108 background viewport with a clear
foreground, preserving the complete approved composition. launcher-preview.png
shows circle and rounded-square masks, not a physical-device capture.

play-store-512.png is the separate Google Play listing upload asset.
This change is static: it applies whenever this app build is installed, and does
not switch automatically on December 1 or revert after December 31. The original
non-seasonal masters remain in design/icon for a subsequent update.
