import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NoteEditorCategorySelector extends StatelessWidget {
  const new({
    required this.selectedCategory,
    required this.onPressedSelect,
    super.key,
  });

  final String? selectedCategory;
  final VoidCallback onPressedSelect;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final hasCategory =
        selectedCategory != null && selectedCategory!.trim().isNotEmpty;
    final displayText = hasCategory
        ? selectedCategory!
        : context.translate(
            'noteEditor.category.placeholder',
            fallback: 'Select category',
          );

    return Column(
      crossAxisAlignment: .start,
      spacing: Spacing.xs,
      children: [
        Text(
          context.translate('noteEditor.category.label', fallback: 'Category'),
          style: theme.typography.body.xs.copyWith(
            color: theme.colors.foreground,
            fontWeight: .w600,
          ),
        ),
        FTappable(
          onPress: onPressedSelect,
          child: Container(
            padding: const .symmetric(
              horizontal: Spacing.lg,
              vertical: Spacing.md,
            ),
            decoration: BoxDecoration(
              color: theme.colors.background,
              borderRadius: theme.style.borderRadius.md,
              border: .all(
                color: theme.colors.border,
                width: theme.style.borderWidth,
              ),
            ),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              spacing: Spacing.sm,
              children: [
                Expanded(
                  child: Text(
                    displayText,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: theme.typography.body.sm.copyWith(
                      color: hasCategory
                          ? theme.colors.foreground
                          : theme.colors.mutedForeground,
                      fontWeight: .w500,
                    ),
                  ),
                ),
                Icon(
                  FLucideIcons.chevronDown,
                  size: theme.typography.body.md.fontSize,
                  color: theme.colors.mutedForeground,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
