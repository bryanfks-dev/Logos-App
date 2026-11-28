import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:logos/core/models/sermon_note_model.dart';

part 'note_summary_model.freezed.dart';
part 'note_summary_model.g.dart';

@freezed
abstract class NoteSummaryModel with _$NoteSummaryModel {
  const factory({
    required String id,
    required String title,
    required String dateLabel,
    required String speaker,
    required String excerpt,
    required List<String> scriptureReferences,
    String? series,
    String? category,
    String? book,
    @Default(false) bool isRecent,
  }) = _NoteSummaryModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) =>
      _$NoteSummaryModelFromJson(json);

  factory fromSermonNote({
    required SermonNoteModel note,
    bool isRecent = false,
  }) {
    final speakerName = note.preacher?.name.trim();
    final resolvedSpeaker = speakerName != null && speakerName.isNotEmpty
        ? speakerName
        : 'Unknown Speaker';

    return NoteSummaryModel(
      id: note.id.uuid,
      title: note.title,
      dateLabel: DateFormat('MMM d, y').format(note.sermonDate),
      speaker: resolvedSpeaker,
      excerpt: note.plainText?.trim() ?? '',
      scriptureReferences: [for (final verse in note.verses) verse.displayRef],
      series: note.series?.name,
      category: note.gathering?.name,
      isRecent: isRecent,
    );
  }

  bool matchesQuery(String query) {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) {
      return true;
    }

    final hasMatchingMetadata =
        title.toLowerCase().contains(normalizedQuery) ||
        speaker.toLowerCase().contains(normalizedQuery) ||
        excerpt.toLowerCase().contains(normalizedQuery);
    if (hasMatchingMetadata) {
      return true;
    }

    for (final reference in scriptureReferences) {
      if (reference.toLowerCase().contains(normalizedQuery)) {
        return true;
      }
    }

    return false;
  }
}
