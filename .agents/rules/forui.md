---
trigger: always_on
---

# UI & Widgets: Prefer `forui`

- Always use widgets, icons, themes, and utilities from the `forui` ecosystem (`forui`, `forui_lucide`, `forui_hooks`) instead of Flutter's Material (`material.dart`) or Cupertino (`cupertino.dart`) widgets whenever an equivalent exists.
- Prefer `FScaffold`, `FHeader`, `FButton`, `FTextField` / `FTextFormField`, `FCard`, `FDialog`, `FBottomNavigationBar`, `FTabs`, `FSelect`, `FCheckbox`, `FSwitch`, `FRadio`, `FBadge`, `FAvatar`, `FAlert`, `FToast`, `FPopover`, `FTooltip`, `FDivider`, `FProgress`, `FIcon` / `FIcons` (`forui_lucide`), and `FTheme` over their Material/Cupertino counterparts (e.g., `Scaffold`, `AppBar`, `ElevatedButton`, `TextField`, `Card`, `AlertDialog`, `Icons`, `ThemeData`).
- Fall back to Flutter's core widgets (`widgets.dart`) only for layout/structural primitives (e.g., `Column`, `Row`, `Stack`, `Expanded`, `Padding`, `SizedBox`, `CustomScrollView`, `ListView`) or when `forui` does not provide a suitable component.
- Follow the project's `forui.yaml` configuration for generated themes, widget styles (`lib/presentation/theme/`), and snippets (`lib/presentation/widgets/snippets/`).
