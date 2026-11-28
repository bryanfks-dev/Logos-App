import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:logos/core/constants/note_editor_defaults.dart';
import 'package:logos/core/constants/notes_library_defaults.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/presentation/screens/note_editor/screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notes_library_provider.freezed.dart';
part 'notes_library_provider.g.dart';

@freezed
abstract class NoteDetailData with _$NoteDetailData {
  const factory({
    required String id,
    required String title,
    required String preacher,
    required String dateLabel,
    required String body,
    String? series,
    String? category,
    @Default('KJV') String translation,
    @Default([]) List<NoteEditorVerseItem> verses,
    @Default(false) bool isRecent,
  }) = _NoteDetailData;

  const new _();
}

@freezed
abstract class NotesLibraryState with _$NotesLibraryState {
  const factory({
    @Default(kSampleNotes) List<NoteSummaryModel> notes,
    @Default({}) Map<String, NoteDetailData> detailsById,
  }) = _NotesLibraryState;

  const new _();
}

@Riverpod(keepAlive: true)
class NotesLibraryController extends _$NotesLibraryController {
  static const Map<String, String> _kBookAliases = {
    'rom': 'Romans',
    'phil': 'Philippians',
    'eph': 'Ephesians',
    'ps': 'Psalms',
  };

  static const Map<String, ({String translation, String text})>
  _kFallbackVerses = {
    'James 1:2–4': (
      translation: 'ESV',
      text:
          'Count it all joy, my brothers, when you meet trials of various '
          'kinds, for you know that the testing of your faith produces '
          'steadfastness.',
    ),
  };

  @override
  NotesLibraryState build() {
    final initialDetails = <String, NoteDetailData>{
      for (final note in kSampleNotes) note.id: _buildDetailFromSummary(note),
    };
    return NotesLibraryState(detailsById: initialDetails);
  }

  NoteDetailData detailForNote(NoteSummaryModel note) {
    return state.detailsById[note.id] ?? _buildDetailFromSummary(note);
  }

  void saveNote(NoteDetailData detail) {
    final trimmedId = detail.id.trim();
    final isNew = trimmedId.isEmpty;
    final resolvedId = isNew
        ? 'note-${DateTime.now().microsecondsSinceEpoch}'
        : trimmedId;

    final trimmedTitle = detail.title.trim();
    final resolvedTitle = trimmedTitle.isNotEmpty
        ? trimmedTitle
        : 'Untitled Note';
    final trimmedPreacher = detail.preacher.trim();
    final resolvedPreacher = trimmedPreacher.isNotEmpty
        ? trimmedPreacher
        : 'Unknown Speaker';
    final trimmedDate = detail.dateLabel.trim();
    final resolvedDate = trimmedDate.isNotEmpty
        ? trimmedDate
        : DateFormat.yMMMd().format(DateTime.now());
    final trimmedSeries = detail.series?.trim();
    final resolvedSeries = trimmedSeries != null && trimmedSeries.isNotEmpty
        ? trimmedSeries
        : null;
    final trimmedCategory = detail.category?.trim();
    final resolvedCategory =
        trimmedCategory != null && trimmedCategory.isNotEmpty
        ? trimmedCategory
        : null;
    final resolvedBody = detail.body.trim();
    final existingNote = state.notes
        .where((item) => item.id == resolvedId)
        .firstOrNull;
    final resolvedRecent = isNew || (existingNote?.isRecent ?? detail.isRecent);

    final updatedDetail = detail.copyWith(
      id: resolvedId,
      title: trimmedTitle,
      preacher: trimmedPreacher,
      dateLabel: resolvedDate,
      series: resolvedSeries,
      category: resolvedCategory,
      body: resolvedBody,
      isRecent: resolvedRecent,
    );

    final updatedSummary = NoteSummaryModel(
      id: resolvedId,
      title: resolvedTitle,
      dateLabel: resolvedDate,
      speaker: resolvedPreacher,
      excerpt: resolvedBody,
      scriptureReferences: [for (final verse in detail.verses) verse.reference],
      series: resolvedSeries,
      category: resolvedCategory,
      book: existingNote?.book,
      isRecent: resolvedRecent,
    );

    final existingIndex = state.notes.indexWhere(
      (item) => item.id == resolvedId,
    );
    final updatedNotes = [...state.notes];
    if (existingIndex >= 0) {
      updatedNotes[existingIndex] = updatedSummary;
    } else {
      updatedNotes.insert(0, updatedSummary);
    }

    state = state.copyWith(
      notes: updatedNotes,
      detailsById: {...state.detailsById, resolvedId: updatedDetail},
    );
  }

  static NoteDetailData _buildDetailFromSummary(NoteSummaryModel note) {
    return NoteDetailData(
      id: note.id,
      title: note.title,
      preacher: note.speaker,
      dateLabel: note.dateLabel,
      body: note.excerpt,
      series: note.series,
      category: note.category,
      verses: [
        for (final reference in note.scriptureReferences)
          _resolveVerseFromReference(reference),
      ],
      isRecent: note.isRecent,
    );
  }

  static NoteEditorVerseItem _resolveVerseFromReference(String reference) {
    final normalized = _normalizeBookPrefix(reference.trim());
    for (final verse in kDefaultScriptureVerses) {
      if (verse.reference.toLowerCase() == normalized.toLowerCase()) {
        const translation = 'KJV';
        return NoteEditorVerseItem(
          reference: reference,
          translation: translation,
          text: verse.textForTranslation(translation),
        );
      }
    }

    for (final ftsVerse in kSampleBibleFts) {
      if (ftsVerse.displayRef.toLowerCase() == reference.trim().toLowerCase()) {
        return NoteEditorVerseItem(
          reference: reference,
          translation: ftsVerse.translation,
          text: ftsVerse.text,
        );
      }
    }

    final fallback = _kFallbackVerses[reference.trim()];
    if (fallback != null) {
      return NoteEditorVerseItem(
        reference: reference,
        translation: fallback.translation,
        text: fallback.text,
      );
    }

    return NoteEditorVerseItem(
      reference: reference,
      translation: 'KJV',
      text: reference,
    );
  }

  static String _normalizeBookPrefix(String reference) {
    final parts = reference.split(' ');
    if (parts.length < 2) {
      return reference;
    }

    final alias = _kBookAliases[parts.first.toLowerCase()];
    if (alias == null) {
      return reference;
    }

    return '$alias ${parts.sublist(1).join(' ')}';
  }
}
