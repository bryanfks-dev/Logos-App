---
trigger: always_on
---

# Theme Tokens & Styling

## Cache `context.theme` in `build()`

- Always initialize `final theme = context.theme;` once in a widget's `build` method (or builder callback) to cache the theme and avoid unnecessary lookups and rebuilds.
- Always read colors, typography, radii, shadows, and styles from that `final theme` variable instead of calling `context.theme` multiple times.

## Only Use Existing Theme Tokens

- Always use existing theme tokens for **colors**, **spacing**, **font sizes**, **font weights**, **border radius**, and **shadows** (e.g., `theme.colors`, `theme.colors.app`, `theme.typography`, `theme.style.borderRadius`, `theme.style.shadow`, `theme.style.pagePadding`, and `Spacing` in `lib/presentation/theme/spacing.dart`).
- Never hardcode hex, HSL, or RGB color values (`Color(0x...)`, `Color.fromARGB(...)`, `Color.fromRGBO(...)`, `HSLColor`, or `Colors.*`) or raw numeric spacing, font size, font weight, radius, or shadow literals outside `lib/presentation/theme/`.
- If no suitable token exists, do **not** invent a raw value—propose adding a new token in `lib/presentation/theme/` and tell the user before introducing it.

## Explicit & Semantic Text Colors

- Every text element (`Text`, `RichText`, `TextSpan`, etc.) must specify an explicit theme text color (e.g., via `style: theme.typography...copyWith(color: ...)`), never relying on implicit or fallback colors.
- Use color tokens semantically:
  - **Main content**: `theme.colors.foreground` (or `theme.colors.primary` for primary-accented text).
  - **Supporting / secondary content**: `theme.colors.mutedForeground` or `theme.colors.secondaryForeground`.
  - **Inactive / disabled text**: `theme.colors.disable(theme.colors.foreground)` / `theme.colors.disable(theme.colors.mutedForeground)`.
  - **Text on filled backgrounds**: always use the matching `*Foreground` token (e.g., `primaryForeground`, `secondaryForeground`, `destructiveForeground`, `errorForeground`, `app.successForeground`, `app.warningForeground`, `app.accentBlueForeground`).
  - **Status text**: `theme.colors.error` / `theme.colors.destructive` for errors and `theme.colors.app.success` for success states (with `app.warning` for warnings).
- Always pair every text color token with its matching background token (e.g., `background`/`card` + `foreground`, `muted` + `mutedForeground`, `secondary` + `secondaryForeground`, `primary` + `primaryForeground`, `error`/`destructive` + `errorForeground`/`destructiveForeground`, `app.success` + `app.successForeground`) to keep contrast readable across both light and dark themes.
