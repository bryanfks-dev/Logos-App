import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/widgets/app_sheet.dart';

class NoteEditorSeriesSheet extends HookWidget {
  const new({
    required this.title,
    required this.seriesList,
    required this.selectedSeries,
    required this.onSelected,
    this.onCreatedSeries,
    super.key,
  });

  final String title;
  final List<String> seriesList;
  final String? selectedSeries;
  final ValueChanged<String> onSelected;
  final ValueChanged<String>? onCreatedSeries;

  static Future<void> show({
    required BuildContext context,
    required List<String> seriesList,
    required String? selectedSeries,
    required ValueChanged<String> onSelected,
    ValueChanged<String>? onCreatedSeries,
  }) {
    final title = context.translate(
      'noteEditor.series.selectTitle',
      fallback: 'Select Sermon Series',
    );

    return showFSheet<void>(
      context: context,
      side: .btt,
      mainAxisMaxRatio: null,
      builder: (sheetContext) => NoteEditorSeriesSheet(
        title: title,
        seriesList: seriesList,
        selectedSeries: selectedSeries,
        onCreatedSeries: onCreatedSeries,
        onSelected: (series) {
          onSelected(series);
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  String? _findExistingSeries(List<String> items, String candidate) {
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
    final newSeriesController = useTextEditingController();
    final seriesOptions = useState<List<String>>(seriesList);
    final currentSelected = useState<String?>(selectedSeries);

    void handleOnPressedCreate() {
      final trimmed = newSeriesController.text.trim();
      if (trimmed.isEmpty) {
        return;
      }

      final existing = _findExistingSeries(seriesOptions.value, trimmed);
      final targetSeries = existing ?? trimmed;
      if (existing == null) {
        seriesOptions.value = [...seriesOptions.value, targetSeries];
        onCreatedSeries?.call(targetSeries);
      }

      currentSelected.value = targetSeries;
      newSeriesController.clear();
      onSelected(targetSeries);
    }

    return AppSheet(
      title: title,
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        spacing: Spacing.md,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: .stretch,
              spacing: Spacing.sm,
              children: [
                Expanded(
                  child: FTextField(
                    control: .managed(controller: newSeriesController),
                    hint: context.translate(
                      'noteEditor.series.newSeriesHint',
                      fallback: 'New series name',
                    ),
                    textInputAction: .done,
                    onSubmit: (_) => handleOnPressedCreate(),
                  ),
                ),
                FButton(
                  onPress: handleOnPressedCreate,
                  prefix: Icon(
                    FLucideIcons.plus,
                    size: theme.typography.body.sm.fontSize,
                    color: theme.colors.primaryForeground,
                  ),
                  child: Text(
                    context.translate(
                      'noteEditor.series.create',
                      fallback: 'Create',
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
          Builder(
            builder: (context) {
              if (seriesOptions.value.isEmpty) {
                return Padding(
                  padding: const .symmetric(vertical: Spacing.md),
                  child: Text(
                    context.translate(
                      'noteEditor.series.empty',
                      fallback: 'No series yet. Create one above.',
                    ),
                    style: theme.typography.body.sm.copyWith(
                      color: theme.colors.mutedForeground,
                    ),
                  ),
                );
              }

              return FTileGroup(
                children: [
                  for (final series in seriesOptions.value)
                    FTile(
                      key: ValueKey(series),
                      selected: series == currentSelected.value,
                      prefix: Icon(
                        FLucideIcons.layers,
                        size: theme.typography.body.md.fontSize,
                        color: series == currentSelected.value
                            ? theme.colors.primary
                            : theme.colors.mutedForeground,
                      ),
                      title: Text(
                        series,
                        style: theme.typography.body.sm.copyWith(
                          color: theme.colors.foreground,
                          fontWeight: series == currentSelected.value
                              ? .w600
                              : .w500,
                        ),
                      ),
                      suffix: Builder(
                        builder: (context) {
                          if (series != currentSelected.value) {
                            return const SizedBox.shrink();
                          }

                          return Icon(
                            FLucideIcons.check,
                            size: theme.typography.body.md.fontSize,
                            color: theme.colors.primary,
                          );
                        },
                      ),
                      onPress: () => onSelected(series),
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
