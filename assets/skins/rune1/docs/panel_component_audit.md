# Panel component audit — 19 Nov 2026

## Result
No existing panel crop is approved for production 9-slice. The decorative top crystals, corner ornaments, compass motifs, and in some cases row separators are fused into the same bitmap as the frame/content. Ordinary 9-slice would stretch or duplicate those details.

## Audited candidates

| Asset | Dimensions | Result |
|---|---:|---|
| `atlas1_panel_large_purple.png` | 335 × 230 | Experimental only — not approved |
| `atlas1_panel_sidebar.png` | 233 × 318 | Experimental only — not approved |
| `atlas1_panel_detail_rune.png` | 306 × 232 | Experimental only — not approved |
| `atlas1_panel_efficiency.png` | 300 × 230 | Experimental only — not approved |
| `atlas1_panel_right_list.png` | 225 × 230 | Experimental only — not approved |
| `atlas2_panel_large.png` | 397 × 274 | Experimental only — not approved |
| `atlas2_panel_narrow.png` | 236 × 274 | Experimental only — not approved |
| `atlas2_panel_wide.png` | 399 × 274 | Experimental only — not approved |
| `atlas2_scrollable_list_panel.png` | 255 × 296 | Experimental only — not approved |

## Safe implementation direction

Use a modular frame rather than stretching the current whole panel: four independent corners, four edge strips, a center fill, and separately layered ornaments. Keep row separators, scrollbar, and controls as separate widgets/assets. For the current atlas, the fused ornaments cannot be separated cleanly without reconstructing pixels; the previous inpainting experiment left visible artifacts and is rejected.

No application code or artifact-window code was changed. No definitive skin manifest was created.
