import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:uuid/uuid_value.dart';

part 'sync_outbox_model.freezed.dart';
part 'sync_outbox_model.g.dart';

@freezed
abstract class SyncOutboxModel with _$SyncOutboxModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    required String entityType,
    @UuidValueConverter() required UuidValue entityId,
    required String operation,
    required DateTime queuedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SyncOutboxModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) =>
      _$SyncOutboxModelFromJson(json);
}
