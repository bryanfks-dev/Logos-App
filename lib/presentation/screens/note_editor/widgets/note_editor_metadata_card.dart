import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:intl/intl.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';

class NoteEditorMetadataCard extends HookWidget {
  const new({
    required this.preacherController,
    required this.dateController,
    required this.seriesController,
    required this.onPressedSelectPreacher,
    required this.onPressedSelectSeries,
    super.key,
  });

  final TextEditingController preacherController;
  final TextEditingController dateController;
  final TextEditingController seriesController;
  final VoidCallback onPressedSelectPreacher;
  final VoidCallback onPressedSelectSeries;

  String _buildSummary({
    required String preacher,
    required String date,
    required String series,
    required String emptyFallback,
  }) {
    final parts = [
      preacher.trim(),
      date.trim(),
      series.trim(),
    ].where((part) => part.isNotEmpty).toList();

    if (parts.isEmpty) {
      return emptyFallback;
    }

    return parts.join(' · ');
  }

  static DateTime? _parseInitialDate(String rawDate) {
    final trimmed = rawDate.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    return DateTime.tryParse(trimmed) ?? DateFormat.yMMMd().tryParse(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final isExpanded = useState(false);

    useListenable(preacherController);
    useListenable(dateController);
    useListenable(seriesController);

    final initialDate = useMemoized(
      () => _parseInitialDate(dateController.text),
      [dateController],
    );
    final dateSelectionController = useMemoized(
      () => FDateSelectionController.single(initial: initialDate),
      [dateController],
    );
    useEffect(() => dateSelectionController.dispose, [dateSelectionController]);

    final summary = _buildSummary(
      preacher: preacherController.text,
      date: dateController.text,
      series: seriesController.text,
      emptyFallback: context.translate(
        'noteEditor.metadata.emptySummary',
        fallback: 'Add preacher, date, and series',
      ),
    );

    void handleOnPressedToggle() {
      isExpanded.value = !isExpanded.value;
    }

    void handleOnChangedDate(DateTime? date) {
      if (date == null) {
        dateController.text = '';
        return;
      }

      dateController.text = DateFormat.yMMMd().format(date);
    }

    void handleOnPressedToday() {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      dateSelectionController.value = today;
      handleOnChangedDate(today);
    }

    return Container(
      decoration: BoxDecoration(
        color: theme.colors.card,
        borderRadius: theme.style.borderRadius.md,
        border: .all(
          color: theme.colors.border,
          width: theme.style.borderWidth,
        ),
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          FTappable(
            onPress: handleOnPressedToggle,
            child: Padding(
              padding: const .symmetric(
                horizontal: Spacing.lg,
                vertical: Spacing.md,
              ),
              child: Row(
                spacing: Spacing.sm,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      spacing: Spacing.xs2,
                      children: [
                        Text(
                          context.translate(
                            'noteEditor.metadata.label',
                            fallback: 'Preacher · Date · Series',
                          ),
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: theme.typography.body.xs2.copyWith(
                            color: theme.colors.mutedForeground,
                            fontWeight: .w500,
                          ),
                        ),
                        Text(
                          summary,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: theme.typography.body.xs.copyWith(
                            color: theme.colors.foreground,
                            fontWeight: .w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    isExpanded.value
                        ? FLucideIcons.chevronUp
                        : FLucideIcons.chevronDown,
                    size: theme.typography.body.md.fontSize,
                    color: theme.colors.mutedForeground,
                  ),
                ],
              ),
            ),
          ),
          Builder(
            builder: (context) {
              if (!isExpanded.value) {
                return const SizedBox.shrink();
              }

              return Padding(
                padding: const .only(
                  left: Spacing.lg,
                  right: Spacing.lg,
                  bottom: Spacing.lg,
                ),
                child: Column(
                  spacing: Spacing.md,
                  children: [
                    _MetadataSelectorField(
                      key: const ValueKey('note-editor-preacher-field'),
                      controller: preacherController,
                      label: context.translate(
                        'noteEditor.metadata.preacherLabel',
                        fallback: 'Preacher',
                      ),
                      hint: context.translate(
                        'noteEditor.metadata.preacherHint',
                        fallback: 'Select preacher',
                      ),
                      onPressed: onPressedSelectPreacher,
                    ),
                    Row(
                      crossAxisAlignment: .start,
                      spacing: Spacing.md,
                      children: [
                        Expanded(
                          child: FDateField.calendar(
                            key: const ValueKey('note-editor-date-field'),
                            selectionControl: .managedSingle(
                              controller: dateSelectionController,
                              onChange: handleOnChangedDate,
                            ),
                            format: (context, value, format) =>
                                DateFormat.yMMMd().format(value),
                            label: Text(
                              context.translate(
                                'noteEditor.metadata.dateLabel',
                                fallback: 'Date',
                              ),
                            ),
                            hint: context.translate(
                              'noteEditor.metadata.dateHint',
                              fallback: 'Select date',
                            ),
                            style: .delta(
                              calendarStyle: .delta(
                                headerStyle: .delta(
                                  headerTextStyle: .delta([
                                    .all(
                                      .delta(
                                        fontSize:
                                            theme.typography.body.xs.fontSize,
                                      ),
                                    ),
                                  ]),
                                  padding: const .value(.zero),
                                  tappablePadding: const .value(.zero),
                                  buttonStyle: const .delta(
                                    iconContentStyle: .delta(
                                      constraints: BoxConstraints(),
                                      padding: .value(.all(Spacing.xs2)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            calendar: FDateFieldGridCalendarProperties(
                              popoverBuilder:
                                  (
                                    popoverContext,
                                    calendarController,
                                    popoverController,
                                    calendar,
                                  ) => IntrinsicWidth(
                                    child: Column(
                                      mainAxisSize: .min,
                                      crossAxisAlignment: .stretch,
                                      spacing: Spacing.sm,
                                      children: [
                                        calendar,
                                        Padding(
                                          padding: const .fromLTRB(
                                            Spacing.md,
                                            Spacing.none,
                                            Spacing.md,
                                            Spacing.md,
                                          ),
                                          child: FButton(
                                            size: .sm,
                                            variant: .secondary,
                                            onPress: () async {
                                              handleOnPressedToday();
                                              await popoverController.hide();
                                            },
                                            prefix: Icon(
                                              FLucideIcons.calendarCheck,
                                              size: theme
                                                  .typography
                                                  .body
                                                  .xs
                                                  .fontSize,
                                              color: theme
                                                  .colors
                                                  .secondaryForeground,
                                            ),
                                            child: Text(
                                              context.translate(
                                                'noteEditor.metadata.useToday',
                                                fallback: 'Today',
                                              ),
                                              style: theme.typography.body.xs
                                                  .copyWith(
                                                    color: theme
                                                        .colors
                                                        .secondaryForeground,
                                                    fontWeight: .w600,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: _MetadataSelectorField(
                            key: const ValueKey('note-editor-series-field'),
                            controller: seriesController,
                            label: context.translate(
                              'noteEditor.metadata.seriesLabel',
                              fallback: 'Series',
                            ),
                            hint: context.translate(
                              'noteEditor.metadata.seriesHint',
                              fallback: 'Select series',
                            ),
                            onPressed: onPressedSelectSeries,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MetadataSelectorField extends StatelessWidget {
  const new({
    required this.controller,
    required this.label,
    required this.hint,
    required this.onPressed,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return FTextField(
      control: .managed(controller: controller),
      readOnly: true,
      showCursor: false,
      onTap: onPressed,
      label: Text(label),
      hint: hint,
      suffixBuilder: (context, style, variants) => Padding(
        padding: const .only(right: Spacing.md),
        child: Icon(
          FLucideIcons.chevronDown,
          size: theme.typography.body.md.fontSize,
          color: theme.colors.mutedForeground,
        ),
      ),
    );
  }
}
