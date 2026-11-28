import 'package:logos/core/enums/search_result_filter.dart';
import 'package:logos/core/models/bible_fts_model.dart';
import 'package:logos/core/models/note_summary_model.dart';
import 'package:logos/core/models/notes_fts_model.dart';
import 'package:logos/core/models/search_result_model.dart';

abstract final class FtsSearchService {
  static const int _kSnippetRadius = 90;

  static List<SearchResultModel> search({
    required String query,
    required List<NotesFtsModel> notesFts,
    required List<BibleFtsModel> bibleFts,
    SearchResultFilter filter = .all,
    Map<String, NoteSummaryModel> notesById = const {},
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) {
      return const [];
    }

    final results = <SearchResultModel>[];
    final indexByNoteId = <String, int>{};

    if (filter != .scripture) {
      for (final entry in notesFts) {
        final result = _matchNoteFts(
          entry: entry,
          normalizedQuery: normalizedQuery,
          noteSummary: notesById[entry.noteId.uuid],
          notesById: notesById,
        );
        if (result == null) {
          continue;
        }
        final noteId = result.noteId;
        if (noteId != null) {
          indexByNoteId[noteId] = results.length;
        }
        results.add(result);
      }
    }

    if (filter != .notes) {
      for (final entry in bibleFts) {
        final verseResults = _matchBibleFts(
          entry: entry,
          normalizedQuery: normalizedQuery,
          notesFts: notesFts,
          notesById: notesById,
        );
        for (final result in verseResults) {
          final noteId = result.noteId;
          if (noteId != null && indexByNoteId.containsKey(noteId)) {
            final existingIndex = indexByNoteId[noteId]!;
            final existing = results[existingIndex];
            results[existingIndex] = existing.copyWith(
              matchCount: existing.matchCount + result.matchCount,
            );
            continue;
          }
          if (noteId != null) {
            indexByNoteId[noteId] = results.length;
          }
          results.add(result);
        }
      }
    }

    return results;
  }

  static int countTotalMatches(List<SearchResultModel> results) {
    return results.length;
  }

  static int countUniqueNotes(List<SearchResultModel> results) {
    final noteIds = <String>{};
    for (final result in results) {
      final noteId = result.noteId;
      if (noteId != null && noteId.isNotEmpty) {
        noteIds.add(noteId);
      }
    }
    return noteIds.length;
  }

  static SearchResultModel? _matchNoteFts({
    required NotesFtsModel entry,
    required String normalizedQuery,
    NoteSummaryModel? noteSummary,
    Map<String, NoteSummaryModel> notesById = const {},
  }) {
    final title = entry.title?.trim() ?? '';
    final preacherName = entry.preacherName?.trim() ?? '';
    final plainText = entry.plainText ?? '';

    final titleMatches = _countOccurrences(
      text: title,
      normalizedQuery: normalizedQuery,
    );
    final preacherMatches = _countOccurrences(
      text: preacherName,
      normalizedQuery: normalizedQuery,
    );
    final bodyMatches = _countOccurrences(
      text: plainText,
      normalizedQuery: normalizedQuery,
    );

    final totalMatches = titleMatches + preacherMatches + bodyMatches;
    if (totalMatches == 0) {
      return null;
    }

    final linkedSummary = _resolveSummary(
      entry: entry,
      noteSummary: noteSummary,
      notesById: notesById,
    );
    final resolvedNoteId = linkedSummary?.id ?? entry.noteId.uuid;
    final snippet = _extractSnippet(
      text: plainText,
      normalizedQuery: normalizedQuery,
    );
    final resolvedTitle = title.isNotEmpty
        ? title
        : (linkedSummary?.title ?? '');
    final resolvedSpeaker = preacherName.isNotEmpty
        ? preacherName
        : linkedSummary?.speaker;
    final resolvedReference =
        linkedSummary != null && linkedSummary.scriptureReferences.isNotEmpty
        ? linkedSummary.scriptureReferences.first
        : null;

    return SearchResultModel(
      id: 'note:$resolvedNoteId',
      noteId: resolvedNoteId,
      source: .note,
      title: resolvedTitle,
      matchedContent: snippet,
      dateLabel: linkedSummary?.dateLabel,
      speaker: resolvedSpeaker,
      series: linkedSummary?.series,
      category: linkedSummary?.category,
      scriptureReference: resolvedReference,
      scriptureReferences: linkedSummary?.scriptureReferences ?? const [],
      matchCount: totalMatches,
      isRecent: linkedSummary?.isRecent ?? false,
    );
  }

  static List<SearchResultModel> _matchBibleFts({
    required BibleFtsModel entry,
    required String normalizedQuery,
    required List<NotesFtsModel> notesFts,
    required Map<String, NoteSummaryModel> notesById,
  }) {
    final refMatches = _countOccurrences(
      text: entry.displayRef,
      normalizedQuery: normalizedQuery,
    );
    final textMatches = _countOccurrences(
      text: entry.text,
      normalizedQuery: normalizedQuery,
    );
    final translationMatches = _countOccurrences(
      text: entry.translation,
      normalizedQuery: normalizedQuery,
    );

    final totalMatches = refMatches + textMatches + translationMatches;
    if (totalMatches == 0) {
      return const [];
    }

    final normalizedText = entry.text.replaceAll(RegExp(r'\s+'), ' ').trim();
    final scriptureReference = '${entry.displayRef} · ${entry.translation}';
    final linkedNotes = _findNotesForVerse(
      displayRef: entry.displayRef,
      notesFts: notesFts,
      notesById: notesById,
    );

    if (linkedNotes.isEmpty) {
      return [
        SearchResultModel(
          id: 'verse:${entry.verseId.uuid}',
          verseId: entry.verseId.uuid,
          source: .verse,
          title: entry.displayRef,
          matchedContent: normalizedText,
          scriptureReference: scriptureReference,
          matchCount: totalMatches,
        ),
      ];
    }

    return [
      for (final note in linkedNotes)
        SearchResultModel(
          id: 'verse:${entry.verseId.uuid}:${note.id}',
          noteId: note.id,
          verseId: entry.verseId.uuid,
          source: .verse,
          title: note.title,
          matchedContent: normalizedText,
          dateLabel: note.dateLabel,
          speaker: note.speaker,
          series: note.series,
          category: note.category,
          scriptureReference: scriptureReference,
          scriptureReferences: [scriptureReference],
          matchCount: totalMatches,
          isRecent: note.isRecent,
        ),
    ];
  }

  static List<NoteSummaryModel> _findNotesForVerse({
    required String displayRef,
    required List<NotesFtsModel> notesFts,
    required Map<String, NoteSummaryModel> notesById,
  }) {
    final normalizedRef = displayRef.trim().toLowerCase();
    if (normalizedRef.isEmpty) {
      return const [];
    }

    final matches = <NoteSummaryModel>[];
    final seenNoteIds = <String>{};

    for (final noteFts in notesFts) {
      final summary = _resolveSummary(
        entry: noteFts,
        noteSummary: notesById[noteFts.noteId.uuid],
        notesById: notesById,
      );
      if (summary == null) {
        continue;
      }

      if (_summaryHasReference(
        summary: summary,
        normalizedRef: normalizedRef,
      )) {
        if (seenNoteIds.add(summary.id)) {
          matches.add(summary);
        }
      }
    }

    for (final summary in notesById.values) {
      if (_summaryHasReference(
        summary: summary,
        normalizedRef: normalizedRef,
      )) {
        if (seenNoteIds.add(summary.id)) {
          matches.add(summary);
        }
      }
    }

    return matches;
  }

  static bool _summaryHasReference({
    required NoteSummaryModel summary,
    required String normalizedRef,
  }) {
    for (final reference in summary.scriptureReferences) {
      final lowerRef = reference.trim().toLowerCase();
      if (lowerRef == normalizedRef ||
          lowerRef.startsWith('$normalizedRef ') ||
          lowerRef.startsWith('$normalizedRef·')) {
        return true;
      }
    }
    return false;
  }

  static NoteSummaryModel? _resolveSummary({
    required NotesFtsModel entry,
    NoteSummaryModel? noteSummary,
    Map<String, NoteSummaryModel> notesById = const {},
  }) {
    if (noteSummary != null) {
      return noteSummary;
    }

    final entryTitle = entry.title?.trim().toLowerCase() ?? '';
    if (entryTitle.isNotEmpty) {
      for (final summary in notesById.values) {
        if (summary.title.trim().toLowerCase() == entryTitle) {
          return summary;
        }
      }
    }

    final linkedNote = entry.note;
    if (linkedNote == null) {
      return null;
    }

    return NoteSummaryModel.fromSermonNote(note: linkedNote);
  }

  static int _countOccurrences({
    required String text,
    required String normalizedQuery,
  }) {
    if (text.isEmpty || normalizedQuery.isEmpty) {
      return 0;
    }

    final lowerText = text.toLowerCase();
    var count = 0;
    var index = 0;

    while (true) {
      final matchIndex = lowerText.indexOf(normalizedQuery, index);
      if (matchIndex == -1) {
        break;
      }
      count++;
      index = matchIndex + normalizedQuery.length;
    }

    return count;
  }

  static String _extractSnippet({
    required String text,
    required String normalizedQuery,
  }) {
    final normalized = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (normalized.isEmpty) {
      return '';
    }

    final lower = normalized.toLowerCase();
    final matchIndex = lower.indexOf(normalizedQuery);
    if (matchIndex == -1 || normalized.length <= _kSnippetRadius * 2) {
      return normalized;
    }

    final start = (matchIndex - _kSnippetRadius).clamp(0, normalized.length);
    final end = (matchIndex + normalizedQuery.length + _kSnippetRadius).clamp(
      0,
      normalized.length,
    );

    final prefix = start > 0 ? '...' : '';
    final suffix = end < normalized.length ? '...' : '';
    return '$prefix${normalized.substring(start, end).trim()}$suffix';
  }
}
