# RuneDuD Custom Skin — Atlas preparation (work in progress)

This package preserves both generated atlas source images and the selected background, plus conservative source crops and their exact pixel coordinates.

## Important limitations found
- The atlases are 1536x1024 RGBA PNGs, but the visible canvas is not clean transparent empty space. Most pixels have partial alpha and the artwork includes a brown/gray backdrop or composited glow. An RGBA mode alone does not mean the component gaps are clean alpha.
- Many controls are adjacent or grouped; several crops intentionally contain multiple elements and are inventory crops, not final individual assets.
- Some first-atlas components have baked-in Portuguese/English labels. These must not be used as final UI text-bearing controls.
- Button color variants are not proof of Normal/Hover/Pressed/Disabled states. We must not invent those states by assigning unrelated colors.
- 9-slice margins still need per-component inspection and testing at target sizes.
- The selected background is 1672x941 RGBA with alpha range 217..251 (not fully opaque). It needs an explicit opacity/background treatment in the final package if the skin specification requires an opaque backdrop.

## Folder structure
- `source/`: unchanged source PNGs.
- `crops/`: raw crops based on the pixel coordinates in `docs/crop_manifest.json`.
- `docs/crop_manifest.json`: source dimensions, alpha analysis, crop coordinates, category and caveats.

## Not yet done
No background removal, edge cleanup, component reconstruction, button-state synthesis, 9-slice certification, or final engine manifest has been performed. These require visual review and the actual engine schema/target widget sizes.

## Second-stage individual crops
- `crops/individual/`: 8 isolated icon-button tiles and 14 blank button-plate candidates.
- `docs/individual_assets_manifest.json`: exact source coordinates and limitations.
- `docs/individual_assets_contact_sheet.jpg`: checkerboard preview to expose alpha behavior.
- These are still raw crops; no background removal, edge cleanup, interaction-state synthesis, or 9-slice certification has been done.

## Third-stage 9-slice assessment
- `docs/nine_slice_assessment/` contains provisional inset suggestions and test renders at wide and compact sizes.
- These are diagnostic only, not certified production assets. The ornamental top-center gems and bottom-center ornaments are fused into the panel frames, so ordinary 9-slice stretches them.
- Production-ready scalable frames require separating those ornaments into overlays or creating a clean base frame before setting final margins.

## Toolbar and panel scaling assessment
- `docs/toolbar_and_scaling_assessment.md` maps the six agreed toolbar actions to current candidates and identifies the missing sidebar icon.
- Six actions require 24 explicit state assets (normal/hover/pressed/disabled); none of the sets is yet verified.
- `docs/nine_slice_assessment/` contains provisional tests only. Center ornaments fused into the frames prevent production certification.


## Additional modular panel experiments (2026-11-19)

Added modular decompositions for the Efficiency panel and Sidebar panel. Efficiency uses a fixed-size title/header overlay plus a 9-piece body. Sidebar separates a provisional scrollbar strip and uses a 9-piece list-body frame. These are experimental only; title text, row separators and scrollbar behavior still require production treatment and Qt validation. See `docs/modular_efficiency_panel_experiment.json`, `docs/modular_sidebar_panel_experiment.json`, and `docs/modular_efficiency_sidebar_contact_sheet.jpg`.


## Filter control reference extraction

Added 16 focused reference crops from the existing filter groups. These retain baked-in labels/values and are not production-ready backgrounds. See `docs/filter_controls_reference_report.md` and `docs/filter_controls_reference_inventory.json`.

## Navigation and scrollbars (experimental)

See `derived/navigation_scrollbars/` and `docs/navigation_scrollbar_components_contact_sheet.jpg`. The extracted arrows, thumb and candidate track tile are reference crops only; interaction states, seamless tiling and Qt resize/DPI validation remain outstanding.
