---
trigger: always_on
---

# Linting: Always Check & Apply Linter Suggestions

- **Run Linter After Changes**: Always run `flutter analyze` (or `dart analyze` on modified paths and tests) after creating or modifying any Dart/Flutter files, and before completing a task.
- **Apply Linter Suggestions**: Address every error, warning, info, and lint suggestion reported by the project's analyzer configuration (`very_good_analysis` and `riverpod_lint` in `analysis_options.yaml`). Use `dart fix --apply` (optionally previewing with `dart fix --dry-run`) for auto-fixable suggestions and refactor remaining issues manually.
- **Avoid Suppressing Lints**: Fix the underlying code rather than adding `// ignore:` or `// ignore_for_file:` comments, unless a suppression is strictly unavoidable and documented with a brief explanation.
- **Re-Verify After Fixes**: After applying linter suggestions, re-run `dart format` and `flutter analyze` to confirm zero remaining issues.
