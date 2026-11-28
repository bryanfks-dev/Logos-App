import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/enums/upload_status.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:uuid/uuid_value.dart';

part 'sermon_note_attachment_model.freezed.dart';
part 'sermon_note_attachment_model.g.dart';

@freezed
abstract class SermonNoteAttachmentModel with _$SermonNoteAttachmentModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    @UuidValueConverter() required UuidValue noteId,
    required String fileName,
    required String mimeType,
    required int fileSize,
    required String storagePath,
    required String checksumSha256,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(UploadStatus.stored) UploadStatus status,
    DateTime? deletedAt,
    @JsonKey(includeFromJson: false, includeToJson: false)
    SermonNoteModel? note,
  }) = _SermonNoteAttachmentModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) =>
      _$SermonNoteAttachmentModelFromJson(json);

  bool isUploadedWithValidHash(String hash) =>
      status == .uploaded && checksumSha256.toLowerCase() == hash.toLowerCase();

  bool isFileUploaded() => status == .uploaded && storagePath.trim().isNotEmpty;
}
