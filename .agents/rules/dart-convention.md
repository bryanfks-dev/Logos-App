---
trigger: always_on
---

# Dart Style & API Design

## Dot Shorthands

- Always use Dart dot shorthands (e.g., `.center`, `.fromSeed(...)`, `.zero`) instead of repeating the type prefix (e.g., `MainAxisAlignment.center`, `ColorScheme.fromSeed(...)`, `EdgeInsets.zero`) whenever the target type is inferred from context.
- Prefer dot shorthands for enum values, static constants/getters, and static/factory constructors across widgets, themes, and business logic.

## Named Parameters

- Always use named parameters (`{required ...}` or `{...}`) when the function, method, or constructor name does not clearly convey the purpose or role of the parameter at the call site.
- Reserve positional parameters for single-argument functions or cases where the function name makes the argument's meaning unmistakable (e.g., `parse(input)`, `findById(id)`).
- Order required named parameters before optional ones, and keep boolean flags and multi-parameter signatures named to prevent argument-order mistakes.

## Constant Naming

- Prefix constant names with `k` followed by camelCase (`kCamelCase`, i.e. `k` + capitalized word boundaries, such as `kDefaultPadding`, `kMaxRetryCount`, `kApiBaseUrl`).
- Apply this naming convention consistently to top-level, static, and local `const` values instead of `SCREAMING_SNAKE_CASE` or unprefixed `camelCase`.

## Effective Dart & Writing Conventions

- Follow official **Effective Dart** guidelines (style, documentation, usage, and design) and ensure all code passes `flutter analyze` / `very_good_analysis` cleanly without lint warnings or suppressed ignores unless strictly justified.
- Prefer `final` for local variables and fields that are not reassigned, `const` for compile-time constants, and `late` only when initialization is guaranteed before first read.
- Maintain strict type safety: avoid `dynamic` and untyped collections, use explicit types on public APIs and collections, and prefer sealed classes/enums with exhaustive `switch` expressions over string/magic-number branching.
- Prefer collection `if`, collection `for`, spread operators (`...`), and cascade notation (`..`) where they improve clarity, and use `async`/`await` cleanly with explicit error handling instead of raw `.then()` chains.
- Rely on clear, self-explanatory naming instead of descriptive `///` doc comments; only add comments for complex, non-obvious logic (see `clean-code.md`).

## Models (`freezed`)

- Always use `freezed` (`@freezed` with `freezed_annotation`) when creating models, DTOs, immutable state classes, and union/sealed types instead of manually writing `copyWith`, `==`/`hashCode`, or `toString`.
- Pair `@freezed` models that require serialization with `json_serializable` (`factory ...fromJson(Map<String, dynamic> json)`).
- Re-run code generation (`dart run build_runner build --delete-conflicting-outputs`) whenever `@freezed` models are added or updated, then format and analyze the generated and modified files.
