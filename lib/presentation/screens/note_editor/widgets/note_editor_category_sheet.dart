import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/widgets/app_sheet.dart';

class NoteEditorCategorySheet extends HookWidget {
  const new({
    required this.title,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
    this.onAddedCategory,
    super.key,
  });

  final String title;
  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String> onSelected;
  final ValueChanged<String>? onAddedCategory;

  static Future<void> show({
    required BuildContext context,
    required List<String> categories,
    required String? selectedCategory,
    required ValueChanged<String> onSelected,
    ValueChanged<String>? onAddedCategory,
  }) {
    final title = context.translate(
      'noteEditor.category.selectTitle',
      fallback: 'Select Note Category',
    );

    return showFSheet<void>(
      context: context,
      side: .btt,
      mainAxisMaxRatio: null,
      builder: (sheetContext) => NoteEditorCategorySheet(
        title: title,
        categories: categories,
        selectedCategory: selectedCategory,
        onAddedCategory: onAddedCategory,
        onSelected: (category) {
          onSelected(category);
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final newCategoryController = useTextEditingController();
    final localCategories = useState(categories);

    void handleOnPressedAdd() {
      final trimmed = newCategoryController.text.trim();
      if (trimmed.isEmpty) {
        return;
      }

      if (!localCategories.value.contains(trimmed)) {
        localCategories.value = [...localCategories.value, trimmed];
      }
      onAddedCategory?.call(trimmed);
      newCategoryController.clear();
    }

    return AppSheet(
      title: title,
      child: Column(
        mainAxisSize: .min,
        spacing: Spacing.md,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: .stretch,
              spacing: Spacing.sm,
              children: [
                Expanded(
                  child: FTextField(
                    control: .managed(controller: newCategoryController),
                    hint: context.translate(
                      'noteEditor.category.newCategoryHint',
                      fallback: 'New category name',
                    ),
                    textInputAction: .done,
                  ),
                ),
                FButton(
                  onPress: handleOnPressedAdd,
                  child: Text(
                    context.translate(
                      'noteEditor.category.add',
                      fallback: 'Add',
                    ),
                    style: theme.typography.body.sm.copyWith(
                      color: theme.colors.primaryForeground,
                      fontWeight: .w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          FTileGroup(
            children: [
              for (final category in localCategories.value)
                FTile(
                  key: ValueKey(category),
                  selected: category == selectedCategory,
                  prefix: Icon(
                    FLucideIcons.tag,
                    size: theme.typography.body.md.fontSize,
                    color: category == selectedCategory
                        ? theme.colors.primary
                        : theme.colors.mutedForeground,
                  ),
                  title: Text(
                    category,
                    style: theme.typography.body.sm.copyWith(
                      color: theme.colors.foreground,
                      fontWeight: category == selectedCategory ? .w600 : .w500,
                    ),
                  ),
                  suffix: Builder(
                    builder: (context) {
                      if (category != selectedCategory) {
                        return const SizedBox.shrink();
                      }

                      return Icon(
                        FLucideIcons.check,
                        size: theme.typography.body.md.fontSize,
                        color: theme.colors.primary,
                      );
                    },
                  ),
                  onPress: () => onSelected(category),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
