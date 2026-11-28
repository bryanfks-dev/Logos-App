import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:logos/core/models/note_verse_model.dart';

class StringListJsonConverter implements JsonConverter<List<String>, String> {
  const new();

  @override
  List<String> fromJson(String json) {
    if (json.trim().isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(json);
    if (decoded is! List<dynamic>) {
      return const [];
    }

    return decoded.whereType<String>().toList();
  }

  @override
  String toJson(List<String> object) => jsonEncode(object);
}

class NoteVerseListJsonConverter
    implements JsonConverter<List<NoteVerseModel>, String> {
  const new();

  @override
  List<NoteVerseModel> fromJson(String json) {
    if (json.trim().isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(json);
    if (decoded is! List<dynamic>) {
      return const [];
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(NoteVerseModel.fromJson)
        .toList();
  }

  @override
  String toJson(List<NoteVerseModel> object) =>
      jsonEncode([for (final verse in object) verse.toJson()]);
}
