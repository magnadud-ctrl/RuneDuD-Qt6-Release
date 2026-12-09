# RuneDuD Custom Skin — technical gap review (continuation)

Status: preparation only; no application source code or final skin manifest changed.

## Findings from the current individual crops

The individual inventory contains **30 PNG candidates**: 8 square utility icons and 22 button-plate/icon-button candidates. Dimensions and alpha-channel statistics are recorded in `asset_alpha_inventory.json`.

Important: the crops are not production-clean merely because they are RGBA PNGs. Their alpha channels contain no fully transparent pixels (alpha=0) and no fully opaque pixels (alpha=255) across the inspected crop bounds. This indicates the generated artwork has semi-transparent pixels throughout the rectangles, including background/glow content. A simple alpha-threshold or color-key operation would risk cutting into antialiased gold edges, shadows and glow.

## Toolbar state matrix

The agreed toolbar has six actions and four states per action (Normal, Hover, Pressed, Disabled), therefore 24 state assets are required. The current files provide visual candidates only; they do **not** establish four interaction states. Do not map the differently colored blank plates to states: color differences are not interaction-state evidence.

| Toolbar action | Current candidate | Assessment |
|---|---|---|
| Abrir / Exportação | `icon_folder_open.png` / `icon_export.png` | Two different meanings are present; the final action/label must be confirmed against the agreed toolbar.
| Recarregar | `icon_refresh.png` | Icon candidate; no verified state set.
| Barra Lateral | None dedicated | Missing; do not substitute an unrelated icon.
| Filtros | `atlas1_icon_filter.png` | Icon candidate; no verified state set.
| Detalhes | `atlas1_icon_info.png` | Plausible candidate; visual semantics need confirmation.
| Gráfico | `atlas1_icon_graph.png` | Icon candidate; no verified state set.

## Panel scaling decision

The existing 9-slice previews are diagnostic only. The top-center gems and lower ornaments are fused into the panel frames. Stretching the center bands therefore stretches/compresses ornament details. Current insets must remain provisional. Production panels need either (a) a clean, plain scalable frame plus independent fixed-size ornament overlays, or (b) a redesigned frame with ornament-free stretch bands.

## Recommended next work (no new image generation)

1. Keep all generated originals and raw crops unchanged.
2. Treat alpha cleanup as a per-asset operation, using matte estimation/decontamination and visual comparison; do not apply a global alpha threshold.
3. Create a dedicated sidebar glyph only by isolating an unambiguous existing symbol; otherwise record it as a missing asset for later manual/vector construction.
4. Build a toolbar state sheet only after defining state treatment consistently (brightness, rim highlight, pressed inset, disabled desaturation), and keep those variants as separate files. Mark synthesized variants as derived artwork, not original source states.
5. Separate frame ornament overlays from scalable panel bases before certifying 9-slice.
6. Validate the final package against the actual `custom_skin_manifest.schema.json` and real target widget sizes before integration.

## Scope guard

This work does not modify RuneDuD C++/Qt code, the main window, rune calculations, or the Artefactos window. No branch, commit, pull request, build or runtime test is claimed.


## Derived utility icon state prototypes (2026-11-19)

Created 32 review-only variants from 8 existing square utility icon crops: Normal (unchanged), Hover (brightness +16%), Pressed (brightness -22%), Disabled (desaturated and opacity 58%). These are deliberately labelled derived treatments, not original artist-authored states and not yet approved production assets. Original crops were not modified. The output inventory is `derived_utility_icon_states.json`; contact sheet is `derived_utility_icon_states_contact_sheet.jpg`. These icons are not mapped to the six toolbar actions because the exact button/icon mapping and a dedicated sidebar glyph still need confirmation.
