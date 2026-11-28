---
trigger: always_on
---

# Clean Code

## Control Flow

- Always use guard clauses and early returns whenever possible to handle invalid states, null checks, error cases, and edge conditions at the top of functions and methods.
- Never use nested `if` statements; flatten conditional logic using guard clauses, early returns, combined boolean conditions, `switch` expressions/statements, or extracted helper methods, and avoid `else` blocks after a `return`, `throw`, `continue`, or `break`.
- Never write single-line `if` statements (with or without braces); always use block braces `{ ... }` with the body on its own line(s), including for single-line guard clauses and early returns.
- Never nest ternary operators (`? :`) 2 levels or deeper; extract a helper method/getter, use a `switch` expression, or use explicit `if` / `else` statements with early returns instead.
- In Flutter/Dart `build` methods, async functions, and state handlers, return or exit early for loading, empty, error, or unmounted (`!mounted` / `!context.mounted`) states before rendering or executing the main logic.

## Functions & Methods

- Keep functions and methods short and focused on a single task or responsibility; extract well-named helpers whenever a block handles a distinct subtask or mixes abstraction levels.

## Naming Conventions

- Use consistent, descriptive naming conventions across the entire codebase, sticking to uniform domain terms for similar concepts (avoid mixing synonyms like `fetch`/`get`/`load` or `user`/`account` arbitrarily).
- Name event handling functions and methods using `handleOn<Event>` (e.g., `handleOnPressed`, `handleOnChanged`, `handleOnSubmitted`); when multiple handlers share the same event in the same scope, append a short action name as `handleOn<Event><ShortAction>` (e.g., `handleOnPressedSave`, `handleOnPressedCancel`, `handleOnChangedSearch`).
- Follow Dart naming conventions consistently: `UpperCamelCase` for classes, enums, typedefs, and extensions; `lowerCamelCase` for functions, methods, variables, and parameters; `snake_case` for file and directory names; and `kCamelCase` for constants (see `dart-convention.md`).

## Comments

- Never write comments (`//` or `///`) to describe what a class, function, method, variable, parameter, or block of code is or does—good, descriptive naming is enough to communicate intent.
- Only add comments for genuinely complex, non-obvious logic, subtle invariants, or *why* a non-intuitive workaround is required.
- If code feels unclear without a descriptive comment, rename the symbol or extract a well-named helper function or variable instead of adding a comment.
- Never leave redundant or noisy comments (such as descriptive doc comments, comments on declarations, standard widget trees, section banners, or commented-out dead code).

