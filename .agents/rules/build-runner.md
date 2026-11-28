---
trigger: always_on
---

# Code Generation: Always Run `build_runner` After `freezed` Changes

- **Run `build_runner` After `freezed` Edits**: Always run `dart run build_runner build --delete-conflicting-outputs` immediately after creating, modifying, or removing any class annotated with `@freezed` / `@Freezed` (or any file with `part '*.freezed.dart';`).
- **Cover Paired Codegen Annotations**: Also run `dart run build_runner build --delete-conflicting-outputs` when updating `json_serializable` (`@JsonSerializable` / `fromJson`) or `riverpod_generator` (`@riverpod`) code used in or alongside `freezed` classes.
- **Never Edit Generated Files Manually**: Do not hand-edit `*.freezed.dart` or `*.g.dart` files; regenerate them with `build_runner`.
- **Format, Lint, & Test After Generation**: Run `build_runner` before running `dart format`, `flutter analyze`, and `flutter test` so all checks validate the freshly generated code before completing the task.
