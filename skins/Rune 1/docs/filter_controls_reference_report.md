# Filter controls — reference extraction

Created 20 focused crops from the two existing filter-group atlas regions. These are **reference crops**, not production-ready assets.

## What is covered
- Main Stat, Rune Location, and Line Number cards and dropdown shells.
- Rune Type options (All, Ancient, Normal).
- Gem options (Max Hero, All).
- Grind group and individual +0, +3, +6, +9, +12, and All option references.

## Important limitations
- The source artwork contains functional labels and selected values (for example HP%, Todas, Ancient, Normal, Max Hero, +0/+3/+6/+9/+12). They remain baked into the crops.
- Therefore these crops must not be wired directly as final Qt control backgrounds: doing so would duplicate or freeze UI text and values.
- The original RGBA pixels were preserved. No automatic background removal, inpainting, or recoloring was applied.
- The grind group is retained as a group crop; individual options require a separate precise pass.

## Integration guidance
Use these only as visual references while reconstructing clean, text-free shells. Qt must render labels, values, focus/hover/pressed/disabled states, and dropdown arrows independently. Any final assets need scale tests and validation with the actual SkinPainter.

Status: `reference_only_not_production_approved`. No RuneDuD source code or Artefactos window was modified.
