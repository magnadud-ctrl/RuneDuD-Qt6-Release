# Toolbar and panel scaling assessment

## Toolbar mapping

| Agreed action | Current candidate | Status |
|---|---|---|
| Abrir / Exportação | `icon_folder_open.png` | Candidate; confirm semantics |
| Recarregar | `icon_refresh.png` | Candidate |
| Barra Lateral | None | Missing |
| Filtros | `atlas1_icon_filter.png` | Candidate |
| Detalhes | `atlas1_icon_info.png` | Candidate; semantics to confirm |
| Gráfico | `atlas1_icon_graph.png` | Candidate |

The required six toolbar actions need four explicit states each (normal, hover, pressed, disabled), i.e. 24 state assets. The current atlases do not provide verified state sets. The different button colors are not interaction states and must not be repurposed as such.

## Panel scaling assessment

Three panel candidates were rendered with provisional nine-slice insets at 720x400 and 280x230. The previews are in `docs/nine_slice_assessment/nine_slice_test_contact_sheet.jpg`. The frames retain their general shape, but center ornaments are fused into the source and are compressed/stretched with the top/bottom center segments. Insets are diagnostic only; no panel is certified for production.

Recommended production approach: separate the ornamental center gem and lower decoration as fixed-size overlays, while retaining a clean scalable frame base; alternatively, rebuild the frame base from the existing source crop without those fused ornaments. Re-test at the actual RuneDuD panel dimensions before assigning manifest insets.

## Status

This is an asset-preparation assessment, not a final skin package. No application code, rune logic, or Artefactos window code has been modified.
