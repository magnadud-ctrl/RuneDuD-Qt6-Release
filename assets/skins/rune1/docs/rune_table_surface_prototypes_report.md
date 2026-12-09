# Rune table surface prototypes

Status: **EXPERIMENTAL — NOT APPROVED FOR PRODUCTION**

Created opaque backgrounds for the table header and four row states. They contain no text, rune values, icons, or application logic. Qt must continue to own all cell content, column geometry, sorting, selection, and per-cell semantic colors.

The 150 px separators are only a visual placeholder. They must not be used as fixed column boundaries unless they match the actual table geometry. No Qt integration, scaling, accessibility, or runtime validation has been performed.
