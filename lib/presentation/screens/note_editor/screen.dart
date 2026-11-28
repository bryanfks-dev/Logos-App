import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logos/core/constants/note_editor_defaults.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/providers/notes_library_provider.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_category_selector.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_category_sheet.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_insert_verse_sheet.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_metadata_card.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_preacher_sheet.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_series_sheet.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_toolbar.dart';
import 'package:logos/presentation/screens/note_editor/widgets/note_editor_verse_block.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/theme/theme.dart';
import 'package:material_ui/material_ui.dart';

class NoteEditorVerseItem {
  const new({
    required this.reference,
    required this.translation,
    required this.text,
  });

  final String reference;
  final String translation;
  final String text;
}

class NoteEditorScreen extends HookConsumerWidget {
  const new({
    this.noteId,
    this.initialTitle = '',
    this.initialPreacher = '',
    this.initialDate = '',
    this.initialSeries = '',
    this.initialCategory,
    this.initialTranslation = 'KJV',
    this.initialBody = '',
    this.initialVerses = const [],
    this.onPressedBack,
    super.key,
  });

  final String? noteId;
  final String initialTitle;
  final String initialPreacher;
  final String initialDate;
  final String initialSeries;
  final String? initialCategory;
  final String initialTranslation;
  final String initialBody;
  final List<NoteEditorVerseItem> initialVerses;
  final VoidCallback? onPressedBack;

  static List<String> _buildInitialOptions({
    required String initialValue,
    required List<String> defaults,
  }) {
    final trimmed = initialValue.trim();
    if (trimmed.isEmpty || defaults.contains(trimmed)) {
      return defaults;
    }

    return [trimmed, ...defaults];
  }

  static void _insertFormattedSnippet({
    required TextEditingController controller,
    required String snippet,
  }) {
    final value = controller.value;
    final selection = value.selection;
    final text = value.text;

    if (!selection.isValid) {
      final prefix = text.isEmpty || text.endsWith('\n') ? '' : '\n';
      final updated = '$text$prefix$snippet';
      controller.value = TextEditingValue(
        text: updated,
        selection: .collapsed(offset: updated.length),
      );
      return;
    }

    final before = text.substring(0, selection.start);
    final after = text.substring(selection.end);
    final updated = '$before$snippet$after';
    controller.value = TextEditingValue(
      text: updated,
      selection: .collapsed(offset: before.length + snippet.length),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;

    final titleController = useTextEditingController(text: initialTitle);
    final preacherController = useTextEditingController(text: initialPreacher);
    final dateController = useTextEditingController(text: initialDate);
    final seriesController = useTextEditingController(text: initialSeries);

    final selectedTranslation = useState(initialTranslation);
    final categories = useState<List<String>>(
      _buildInitialOptions(
        initialValue: initialCategory ?? '',
        defaults: kDefaultNoteCategories,
      ),
    );
    final selectedCategory = useState<String?>(initialCategory);
    final preachers = useState<List<String>>(
      _buildInitialOptions(
        initialValue: initialPreacher,
        defaults: kDefaultNotePreachers,
      ),
    );
    final seriesList = useState<List<String>>(
      _buildInitialOptions(
        initialValue: initialSeries,
        defaults: kDefaultNoteSeries,
      ),
    );

    final nextBlockId = useRef(0);
    final lastSelections = useRef<Map<int, TextSelection>>({});
    final activeTextBlockId = useRef<int?>(null);

    _TextNoteBlock createTextBlock(String initialText) {
      final id = nextBlockId.value++;
      final controller = TextEditingController(text: initialText);
      final focusNode = FocusNode();

      focusNode.addListener(() {
        if (focusNode.hasFocus) {
          activeTextBlockId.value = id;
        }
      });

      controller.addListener(() {
        if (controller.selection.isValid) {
          lastSelections.value[id] = controller.selection;
        }
      });

      return _TextNoteBlock(
        id: id,
        controller: controller,
        focusNode: focusNode,
      );
    }

    final initialBlocks = useMemoized(() {
      final firstText = createTextBlock(initialBody);
      activeTextBlockId.value = firstText.id;
      if (initialVerses.isEmpty) {
        return <_NoteBlock>[firstText];
      }

      return <_NoteBlock>[
        firstText,
        for (final verse in initialVerses)
          _VerseNoteBlock(id: nextBlockId.value++, verse: verse),
        createTextBlock(''),
      ];
    });
    final blocks = useState<List<_NoteBlock>>(initialBlocks);

    useEffect(() {
      return () {
        for (final block in blocks.value) {
          if (block is _TextNoteBlock) {
            block.controller.dispose();
            block.focusNode.dispose();
          }
        }
      };
    }, const []);

    _TextNoteBlock resolveActiveTextBlock() {
      final targetId = activeTextBlockId.value;
      _TextNoteBlock? fallback;
      for (final block in blocks.value) {
        if (block is _TextNoteBlock) {
          fallback = block;
          if (block.id == targetId) {
            return block;
          }
        }
      }
      return fallback!;
    }

    void insertVerseAtCursor(NoteEditorVerseItem verse) {
      final current = [...blocks.value];
      final activeBlock = resolveActiveTextBlock();
      final activeIndex = current.indexWhere((b) => b.id == activeBlock.id);
      final controller = activeBlock.controller;
      final text = controller.text;
      final selection = controller.selection.isValid
          ? controller.selection
          : lastSelections.value[activeBlock.id];

      final hasValidSelection =
          selection != null &&
          selection.isValid &&
          selection.start <= text.length &&
          selection.end <= text.length;

      final beforeRaw = hasValidSelection
          ? text.substring(0, selection.start)
          : text;
      final afterRaw = hasValidSelection ? text.substring(selection.end) : '';

      final before = beforeRaw.replaceFirst(RegExp(r'\n+$'), '');
      final after = afterRaw.replaceFirst(RegExp(r'^\n+'), '');
      final verseBlock = _VerseNoteBlock(id: nextBlockId.value++, verse: verse);

      if (before.isEmpty && after.isNotEmpty) {
        current.insert(activeIndex, verseBlock);
        blocks.value = current;
        return;
      }

      if (before.isNotEmpty && after.isNotEmpty) {
        controller.value = TextEditingValue(
          text: before,
          selection: .collapsed(offset: before.length),
        );
        final trailingText = createTextBlock(after);
        current.insertAll(activeIndex + 1, [verseBlock, trailingText]);
        activeTextBlockId.value = trailingText.id;
        blocks.value = current;
        return;
      }

      final insertIndex = activeIndex + 1;
      final hasFollowingText =
          insertIndex < current.length &&
          current[insertIndex] is _TextNoteBlock;

      if (hasFollowingText) {
        current.insert(insertIndex, verseBlock);
        activeTextBlockId.value = current[insertIndex + 1].id;
      } else {
        final trailingText = createTextBlock('');
        current.insertAll(insertIndex, [verseBlock, trailingText]);
        activeTextBlockId.value = trailingText.id;
      }

      blocks.value = current;
    }

    void handleOnPressedRemoveVerse(int blockId) {
      final current = [...blocks.value];
      final index = current.indexWhere((b) => b.id == blockId);
      if (index == -1) {
        return;
      }

      current.removeAt(index);

      final hasPrevText = index > 0 && current[index - 1] is _TextNoteBlock;
      final hasNextText =
          index < current.length && current[index] is _TextNoteBlock;

      if (hasPrevText && hasNextText) {
        final prev = current[index - 1] as _TextNoteBlock;
        final next = current[index] as _TextNoteBlock;
        final prevText = prev.controller.text;
        final nextText = next.controller.text;

        if (prevText.isNotEmpty && nextText.isNotEmpty) {
          prev.controller.text = '$prevText\n$nextText';
        } else if (nextText.isNotEmpty) {
          prev.controller.text = nextText;
        }

        if (activeTextBlockId.value == next.id) {
          activeTextBlockId.value = prev.id;
        }

        current.removeAt(index);
        lastSelections.value.remove(next.id);
        next.controller.dispose();
        next.focusNode.dispose();
      }

      final hasAnyText = current.any((b) => b is _TextNoteBlock);
      if (!hasAnyText) {
        final fallbackText = createTextBlock('');
        activeTextBlockId.value = fallbackText.id;
        current.add(fallbackText);
      }

      blocks.value = current;
    }

    final hasSyncedOnExit = useRef(false);

    void syncNoteToLibrary() {
      if (hasSyncedOnExit.value) {
        return;
      }
      hasSyncedOnExit.value = true;

      final bodyParts = <String>[];
      final verses = <NoteEditorVerseItem>[];
      for (final block in blocks.value) {
        switch (block) {
          case _TextNoteBlock(:final controller):
            final text = controller.text.trim();
            if (text.isNotEmpty) {
              bodyParts.add(text);
            }
          case _VerseNoteBlock(:final verse):
            verses.add(verse);
        }
      }

      final title = titleController.text.trim();
      final preacher = preacherController.text.trim();
      final date = dateController.text.trim();
      final series = seriesController.text.trim();
      final category = selectedCategory.value?.trim() ?? '';
      final body = bodyParts.join('\n\n');

      final hasContent =
          title.isNotEmpty ||
          preacher.isNotEmpty ||
          date.isNotEmpty ||
          series.isNotEmpty ||
          category.isNotEmpty ||
          body.isNotEmpty ||
          verses.isNotEmpty;

      if (noteId == null && !hasContent) {
        return;
      }

      ref
          .read(notesLibraryControllerProvider.notifier)
          .saveNote(
            NoteDetailData(
              id: noteId ?? '',
              title: title,
              preacher: preacher,
              dateLabel: date,
              series: series.isEmpty ? null : series,
              category: category.isEmpty ? null : category,
              translation: selectedTranslation.value,
              body: body,
              verses: verses,
            ),
          );
    }

    void handleOnPressedBack() {
      syncNoteToLibrary();
      if (onPressedBack != null) {
        onPressedBack?.call();
        return;
      }

      Navigator.of(context).maybePop();
    }

    Future<void> handleOnPressedSelectPreacher() {
      final trimmedPreacher = preacherController.text.trim();
      return NoteEditorPreacherSheet.show(
        context: context,
        preachers: preachers.value,
        selectedPreacher: trimmedPreacher.isEmpty ? null : trimmedPreacher,
        onCreatedPreacher: (preacher) {
          if (!preachers.value.contains(preacher)) {
            preachers.value = [...preachers.value, preacher];
          }
        },
        onDeletedPreacher: (preacher) {
          preachers.value = preachers.value
              .where((item) => item != preacher)
              .toList();
          if (preacherController.text.trim() == preacher) {
            preacherController.clear();
          }
        },
        onSelected: (preacher) {
          preacherController.text = preacher;
        },
      );
    }

    Future<void> handleOnPressedSelectSeries() {
      final trimmedSeries = seriesController.text.trim();
      return NoteEditorSeriesSheet.show(
        context: context,
        seriesList: seriesList.value,
        selectedSeries: trimmedSeries.isEmpty ? null : trimmedSeries,
        onCreatedSeries: (series) {
          if (!seriesList.value.contains(series)) {
            seriesList.value = [...seriesList.value, series];
          }
        },
        onSelected: (series) {
          seriesController.text = series;
        },
      );
    }

    Future<void> handleOnPressedSelectCategory() =>
        NoteEditorCategorySheet.show(
          context: context,
          categories: categories.value,
          selectedCategory: selectedCategory.value,
          onAddedCategory: (category) {
            if (!categories.value.contains(category)) {
              categories.value = [...categories.value, category];
            }
            selectedCategory.value = category;
          },
          onSelected: (category) {
            selectedCategory.value = category;
          },
        );

    Future<void> handleOnPressedInsertVerse() =>
        NoteEditorInsertVerseSheet.show(
          context: context,
          initialTranslation: selectedTranslation.value,
          onInserted:
              ({required reference, required translation, required text}) {
                insertVerseAtCursor(
                  NoteEditorVerseItem(
                    reference: reference,
                    translation: translation,
                    text: text,
                  ),
                );
              },
        );

    Future<void> handleOnPressedCopyVerse(NoteEditorVerseItem verse) async {
      await Clipboard.setData(
        ClipboardData(
          text: '${verse.reference} (${verse.translation})\n${verse.text}',
        ),
      );
      if (!context.mounted) {
        return;
      }

      showFToast(
        context: context,
        title: Text(
          context.translate(
            'noteEditor.verse.copied',
            fallback: 'Verse copied to clipboard',
          ),
          style: theme.typography.body.xs.copyWith(
            color: theme.colors.foreground,
          ),
        ),
      );
    }

    void handleOnPressedHeading() => _insertFormattedSnippet(
      controller: resolveActiveTextBlock().controller,
      snippet: '# ',
    );

    void handleOnPressedBulletList() => _insertFormattedSnippet(
      controller: resolveActiveTextBlock().controller,
      snippet: '- ',
    );

    void handleOnPressedQuote() => _insertFormattedSnippet(
      controller: resolveActiveTextBlock().controller,
      snippet: '> ',
    );

    void handleOnPressedBold() => _insertFormattedSnippet(
      controller: resolveActiveTextBlock().controller,
      snippet: '**bold**',
    );

    void handleOnPressedItalic() => _insertFormattedSnippet(
      controller: resolveActiveTextBlock().controller,
      snippet: '*italic*',
    );

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          syncNoteToLibrary();
        }
      },
      child: FScaffold(
        childPad: false,
        header: FHeader.nested(
          titleAlignment: .centerLeft,
          style: .delta(
            actionStyle: .delta(
              iconStyle: .delta([
                .all(.delta(size: theme.typography.body.md.fontSize)),
              ]),
            ),
          ),
          prefixes: [
            FHeaderAction.back(
              onPress: handleOnPressedBack,
              semanticsLabel: context.translate(
                'noteEditor.header.back',
                fallback: 'Back',
              ),
            ),
          ],
          title: Text(
            context.translate(
              'noteEditor.header.title',
              fallback: 'Note Editor',
            ),
            style: theme.typography.display.xl.copyWith(
              color: theme.colors.foreground,
              fontWeight: .w700,
            ),
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior: .onDrag,
                padding: const .symmetric(
                  horizontal: Spacing.lg,
                  vertical: Spacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: .stretch,
                  spacing: Spacing.lg,
                  children: [
                    NoteEditorMetadataCard(
                      preacherController: preacherController,
                      dateController: dateController,
                      seriesController: seriesController,
                      onPressedSelectPreacher: handleOnPressedSelectPreacher,
                      onPressedSelectSeries: handleOnPressedSelectSeries,
                    ),
                    NoteEditorCategorySelector(
                      selectedCategory: selectedCategory.value,
                      onPressedSelect: handleOnPressedSelectCategory,
                    ),
                    _BorderlessNoteField(
                      controller: titleController,
                      hint: context.translate(
                        'noteEditor.editor.titleHint',
                        fallback: 'Sermon Title',
                      ),
                      minLines: 1,
                      maxLines: 3,
                      textInputAction: .next,
                      textStyle: theme.typography.display.xl.copyWith(
                        color: theme.colors.foreground,
                        fontWeight: .w700,
                      ),
                      hintStyle: theme.typography.display.xl.copyWith(
                        color: theme.colors.mutedForeground,
                        fontWeight: .w700,
                      ),
                    ),
                    for (var i = 0; i < blocks.value.length; i++)
                      switch (blocks.value[i]) {
                        _TextNoteBlock(
                          :final id,
                          :final controller,
                          :final focusNode,
                        ) =>
                          _BorderlessNoteField(
                            key: ValueKey('text-$id'),
                            controller: controller,
                            focusNode: focusNode,
                            hint: i == 0
                                ? context.translate(
                                    'noteEditor.editor.bodyHint',
                                    fallback:
                                        'Start writing your sermon notes...',
                                  )
                                : context.translate(
                                    'noteEditor.editor.continueHint',
                                    fallback: 'Continue writing...',
                                  ),
                            minLines: i == 0 ? 3 : 2,
                            textStyle: theme.typography.body.sm.copyWith(
                              color: theme.colors.foreground,
                            ),
                            hintStyle: theme.typography.body.sm.copyWith(
                              color: theme.colors.mutedForeground,
                            ),
                          ),
                        _VerseNoteBlock(:final id, :final verse) =>
                          NoteEditorVerseBlock(
                            key: ValueKey('verse-$id'),
                            reference: verse.reference,
                            translation: verse.translation,
                            verseText: verse.text,
                            onPressedCopy: () =>
                                handleOnPressedCopyVerse(verse),
                            onPressedRemove: () =>
                                handleOnPressedRemoveVerse(id),
                          ),
                      },
                  ],
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const .fromLTRB(
                  Spacing.lg,
                  Spacing.xs,
                  Spacing.lg,
                  Spacing.sm,
                ),
                child: NoteEditorToolbar(
                  onPressedInsertVerse: handleOnPressedInsertVerse,
                  onPressedHeading: handleOnPressedHeading,
                  onPressedBulletList: handleOnPressedBulletList,
                  onPressedQuote: handleOnPressedQuote,
                  onPressedBold: handleOnPressedBold,
                  onPressedItalic: handleOnPressedItalic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

sealed class _NoteBlock {
  const new({required this.id});

  final int id;
}

final class _TextNoteBlock extends _NoteBlock {
  const new({
    required super.id,
    required this.controller,
    required this.focusNode,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
}

final class _VerseNoteBlock extends _NoteBlock {
  const new({required super.id, required this.verse});

  final NoteEditorVerseItem verse;
}

class _BorderlessNoteField extends StatelessWidget {
  const new({
    required this.controller,
    required this.hint,
    required this.minLines,
    required this.textStyle,
    required this.hintStyle,
    this.focusNode,
    this.maxLines,
    this.textInputAction,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String hint;
  final int minLines;
  final int? maxLines;
  final TextInputAction? textInputAction;
  final TextStyle textStyle;
  final TextStyle hintStyle;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return FTextField.multiline(
      control: .managed(controller: controller),
      focusNode: focusNode,
      hint: hint,
      minLines: minLines,
      maxLines: maxLines,
      textInputAction: textInputAction,
      style: .delta(
        contentPadding: const .value(.zero),
        color: .delta([.all(theme.colors.app.transparent)]),
        border: .delta([.all(.none)]),
        contentTextStyle: .delta([.all(.value(textStyle))]),
        hintTextStyle: .delta([.all(.value(hintStyle))]),
      ),
    );
  }
}
