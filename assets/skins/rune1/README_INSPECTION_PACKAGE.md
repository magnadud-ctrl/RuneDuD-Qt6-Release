# RuneDuD Rev.4 — Inspection package

This is a **loader/asset-inspection package**, not a production skin. It was generated from the latest `RuneDuD_CustomSkin_Atlas_Preparation(4).zip` without modifying source artwork.

## What it does
- Adds a root `manifest.json` using the Custom Skin engine schema v1.
- Registers each PNG in the preparation archive as an independently previewable asset.
- Registers `source/Mystical Floating Ruins Arena.png` as `background.main` using `cover`.
- Uses `stretch` for all other images only as a neutral preview mode; this does not certify their intended scaling behavior.

## Important limitations
- This package is for verifying package loading, path resolution, image decoding, asset enumeration and visual inspection in the extension demo.
- It does **not** wire the extension demo's expected widget IDs (checkbox, slider, scrollbar, button plate, frame, etc.) to fabricated substitutes. Some interactive demo controls will therefore not be skinned by this catalogue.
- Panel crops, modular panel experiments, reconstructed filter shells, toolbar button prototypes and table surfaces retain their experimental status from the source archive.
- No nine-slice margins or interaction states have been certified here.
- No RuneDuD application code, rune logic, or Artefactos window code was changed.

## Use
Select this folder itself in `skin_engine_extension_demo.exe` (the folder containing this `manifest.json`).
