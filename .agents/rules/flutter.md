---
trigger: always_on
---

# Flutter Best Practices

- **Always Use `HookWidget` for Stateful Widgets**: Never create `StatefulWidget` / `State<T>` (or `ConsumerStatefulWidget` / `ConsumerState<T>`) classes; always use `HookWidget` (or `HookConsumerWidget` when reading Riverpod providers alongside hooks) with `flutter_hooks` / `forui_hooks` (`useState`, `useEffect`, `useTextEditingController`, `useScrollController`, `useFocusNode`, `useAnimationController`, etc.) for local state, controllers, and lifecycle logic.
- **Small, Composable Widgets**: Extract reusable UI parts into dedicated `StatelessWidget`, `HookWidget`, `ConsumerWidget`, or `HookConsumerWidget` classes rather than private helper methods returning `Widget`.
- **Use `const` Everywhere Possible**: Declare `const` constructors on widgets and use `const` widget instances wherever parameters are compile-time constants to avoid unnecessary rebuilds.
- **Keep `build()` Pure & Fast**: Never trigger async operations, network/DB calls, or side effects directly inside `build()`; initialize state and listeners in `useEffect`, hook initializers, or Riverpod providers.
- **Use Builder Widgets Over `if`/`else` in UI**: Avoid inline `if` / `else` statements inside UI builders or widget trees; use `Builder` for synchronous conditional rendering or async builder widgets (`FutureBuilder`, `StreamBuilder`, or Riverpod `AsyncValue` builders) for asynchronous states, using early returns inside the builder callback.
- **Lifecycle & Async Safety**: Always manage `TextEditingController`, `ScrollController`, `FocusNode`, `AnimationController`, and stream subscriptions via `flutter_hooks` / `forui_hooks` (or `useEffect` cleanup callbacks) so they are disposed automatically, and check `context.mounted` before using `BuildContext` after an `await`.
- **Efficient Scrolling & Lists**: Use lazy builders (`ListView.builder`, `GridView.builder`, `SliverList`) for dynamic or large collections instead of `Column` or eager `ListView(children: ...)`.
- **Widget Keys**: Always include `{super.key}` on widgets, and supply stable keys (`ValueKey`, `ObjectKey`) for stateful, animated, or reorderable list items.
- **Use `spacing` on `Row`, `Column`, and `Flex`**: Always use the `spacing` property on `Row`, `Column`, and `Flex` (with tokens from `Spacing` when applicable) instead of inserting `SizedBox` widgets between children; reserve `SizedBox` only for explicit fixed dimensions or intentionally non-uniform gaps that cannot be expressed via `spacing`.
- **Responsive & Accessible UI**: Avoid hardcoded pixel overflows; use `Flexible`/`Expanded`, `SafeArea`, scrolling containers, and semantic labels/tooltips where appropriate, while adhering to [forui.md](forui.md).
- **Separate Files for Sheets (`show<Name>Sheet`)**: Always create a dedicated widget file for each modal/bottom sheet instead of defining sheet UI inside a parent screen or section widget file. Split each sheet file into two parts in that same file: a top-level launcher function named `show<Name>Sheet` (e.g., `showAppearanceThemeSheet`) that invokes `showFSheet`, and the sheet's content widget class.
