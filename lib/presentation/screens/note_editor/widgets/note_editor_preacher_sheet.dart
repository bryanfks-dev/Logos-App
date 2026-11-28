import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/widgets/app_sheet.dart';

class NoteEditorPreacherSheet extends HookWidget {
  const new({
    required this.title,
    required this.preachers,
    required this.selectedPreacher,
    required this.onSelected,
    this.onCreatedPreacher,
    this.onDeletedPreacher,
    super.key,
  });

  final String title;
  final List<String> preachers;
  final String? selectedPreacher;
  final ValueChanged<String> onSelected;
  final ValueChanged<String>? onCreatedPreacher;
  final ValueChanged<String>? onDeletedPreacher;

  static Future<void> show({
    required BuildContext context,
    required List<String> preachers,
    required String? selectedPreacher,
    required ValueChanged<String> onSelected,
    ValueChanged<String>? onCreatedPreacher,
    ValueChanged<String>? onDeletedPreacher,
  }) {
    final title = context.translate(
      'noteEditor.preacher.selectTitle',
      fallback: 'Select Preacher',
    );

    return showFSheet<void>(
      context: context,
      side: .btt,
      mainAxisMaxRatio: null,
      builder: (sheetContext) => NoteEditorPreacherSheet(
        title: title,
        preachers: preachers,
        selectedPreacher: selectedPreacher,
        onCreatedPreacher: onCreatedPreacher,
        onDeletedPreacher: onDeletedPreacher,
        onSelected: (preacher) {
          onSelected(preacher);
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  static String? _findExistingPreacher(List<String> items, String candidate) {
    final normalized = candidate.toLowerCase();
    for (final item in items) {
      if (item.toLowerCase() == normalized) {
        return item;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final newPreacherController = useTextEditingController();
    final preacherOptions = useState<List<String>>(preachers);
    final currentSelected = useState<String?>(selectedPreacher);

    void handleOnPressedAdd() {
      final trimmed = newPreacherController.text.trim();
      if (trimmed.isEmpty) {
        return;
      }

      final existing = _findExistingPreacher(preacherOptions.value, trimmed);
      final targetPreacher = existing ?? trimmed;
      if (existing == null) {
        preacherOptions.value = [...preacherOptions.value, targetPreacher];
        onCreatedPreacher?.call(targetPreacher);
      }

      currentSelected.value = targetPreacher;
      newPreacherController.clear();
      onSelected(targetPreacher);
    }

    void handleOnPressedDelete(String preacher) {
      preacherOptions.value = preacherOptions.value
          .where((item) => item != preacher)
          .toList();
      if (currentSelected.value == preacher) {
        currentSelected.value = null;
      }
      onDeletedPreacher?.call(preacher);
    }

    return AppSheet(
      title: title,
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: Spacing.md,
        children: [
          Row(
            crossAxisAlignment: .end,
            spacing: Spacing.sm,
            children: [
              Expanded(
                child: FTextField(
                  control: .managed(controller: newPreacherController),
                  hint: context.translate(
                    'noteEditor.preacher.newPreacherHint',
                    fallback: 'New preacher name',
                  ),
                  textInputAction: .done,
                  onSubmit: (_) => handleOnPressedAdd(),
                ),
              ),
              FButton(
                onPress: handleOnPressedAdd,
                prefix: Icon(
                  FLucideIcons.plus,
                  size: theme.typography.body.sm.fontSize,
                  color: theme.colors.primaryForeground,
                ),
                child: Text(
                  context.translate('noteEditor.preacher.add', fallback: 'Add'),
                  style: theme.typography.body.sm.copyWith(
                    color: theme.colors.primaryForeground,
                    fontWeight: .w600,
                  ),
                ),
              ),
            ],
          ),
          Builder(
            builder: (context) {
              if (preacherOptions.value.isEmpty) {
                return Padding(
                  padding: const .symmetric(vertical: Spacing.md),
                  child: Text(
                    context.translate(
                      'noteEditor.preacher.empty',
                      fallback: 'No preachers yet. Add one above.',
                    ),
                    style: theme.typography.body.sm.copyWith(
                      color: theme.colors.mutedForeground,
                    ),
                  ),
                );
              }

              return FTileGroup(
                children: [
                  for (final preacher in preacherOptions.value)
                    FTile(
                      key: ValueKey(preacher),
                      selected: preacher == currentSelected.value,
                      prefix: Icon(
                        FLucideIcons.user,
                        size: theme.typography.body.md.fontSize,
                        color: preacher == currentSelected.value
                            ? theme.colors.primary
                            : theme.colors.mutedForeground,
                      ),
                      title: Text(
                        preacher,
                        style: theme.typography.body.sm.copyWith(
                          color: theme.colors.foreground,
                          fontWeight: preacher == currentSelected.value
                              ? .w600
                              : .w500,
                        ),
                      ),
                      suffix: Row(
                        mainAxisSize: .min,
                        spacing: Spacing.xs,
                        children: [
                          Builder(
                            builder: (context) {
                              if (preacher != currentSelected.value) {
                                return const SizedBox.shrink();
                              }

                              return Icon(
                                FLucideIcons.check,
                                size: theme.typography.body.md.fontSize,
                                color: theme.colors.primary,
                              );
                            },
                          ),
                          FButton.icon(
                            key: ValueKey('delete-preacher-$preacher'),
                            variant: .ghost,
                            size: .xs,
                            semanticsLabel: context.translate(
                              'noteEditor.preacher.delete',
                              fallback: 'Delete preacher',
                            ),
                            onPress: () => handleOnPressedDelete(preacher),
                            child: Icon(
                              FLucideIcons.trash2,
                              size: theme.typography.body.sm.fontSize,
                              color: theme.colors.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                      onPress: () => onSelected(preacher),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
