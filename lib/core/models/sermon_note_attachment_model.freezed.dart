// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sermon_note_attachment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SermonNoteAttachmentModel {

@UuidValueConverter() UuidValue get id;@UuidValueConverter() UuidValue get noteId; String get fileName; String get mimeType; int get fileSize; String get storagePath; String get checksumSha256; DateTime get createdAt; DateTime get updatedAt; UploadStatus get status; DateTime? get deletedAt;@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? get note;
/// Create a copy of SermonNoteAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SermonNoteAttachmentModelCopyWith<SermonNoteAttachmentModel> get copyWith => _$SermonNoteAttachmentModelCopyWithImpl<SermonNoteAttachmentModel>(this as SermonNoteAttachmentModel, _$identity);

  /// Serializes this SermonNoteAttachmentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SermonNoteAttachmentModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SermonNoteAttachmentModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.noteId, _this.noteId) || other.noteId == _this.noteId)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.fileSize, _this.fileSize) || other.fileSize == _this.fileSize)&&(identical(other.storagePath, _this.storagePath) || other.storagePath == _this.storagePath)&&(identical(other.checksumSha256, _this.checksumSha256) || other.checksumSha256 == _this.checksumSha256)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SermonNoteAttachmentModel;
  return Object.hash(runtimeType,_this.id,_this.noteId,_this.fileName,_this.mimeType,_this.fileSize,_this.storagePath,_this.checksumSha256,_this.createdAt,_this.updatedAt,_this.status,_this.deletedAt,_this.note);
}

@override
String toString() {
  final _this = this as SermonNoteAttachmentModel;
  return 'SermonNoteAttachmentModel(id: ${_this.id}, noteId: ${_this.noteId}, fileName: ${_this.fileName}, mimeType: ${_this.mimeType}, fileSize: ${_this.fileSize}, storagePath: ${_this.storagePath}, checksumSha256: ${_this.checksumSha256}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, status: ${_this.status}, deletedAt: ${_this.deletedAt}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $SermonNoteAttachmentModelCopyWith<$Res>  {
  factory $SermonNoteAttachmentModelCopyWith(SermonNoteAttachmentModel value, $Res Function(SermonNoteAttachmentModel) _then) = _$SermonNoteAttachmentModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue id,@UuidValueConverter() UuidValue noteId, String fileName, String mimeType, int fileSize, String storagePath, String checksumSha256, DateTime createdAt, DateTime updatedAt, UploadStatus status, DateTime? deletedAt,@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? note
});


$SermonNoteModelCopyWith<$Res>? get note;

}
/// @nodoc
class _$SermonNoteAttachmentModelCopyWithImpl<$Res>
    implements $SermonNoteAttachmentModelCopyWith<$Res> {
  _$SermonNoteAttachmentModelCopyWithImpl(this._self, this._then);

  final SermonNoteAttachmentModel _self;
  final $Res Function(SermonNoteAttachmentModel) _then;

/// Create a copy of SermonNoteAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? noteId = null,Object? fileName = null,Object? mimeType = null,Object? fileSize = null,Object? storagePath = null,Object? checksumSha256 = null,Object? createdAt = null,Object? updatedAt = null,Object? status = null,Object? deletedAt = freezed,Object? note = freezed,}) {
  return _then(SermonNoteAttachmentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,checksumSha256: null == checksumSha256 ? _self.checksumSha256 : checksumSha256 // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UploadStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as SermonNoteModel?,
  ));
}
/// Create a copy of SermonNoteAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SermonNoteModelCopyWith<$Res>? get note {
    if (_self.note == null) {
    return null;
  }

  return $SermonNoteModelCopyWith<$Res>(_self.note!, (value) {
    return _then(_self.copyWith(note: value));
  });
}
}


/// Adds pattern-matching-related methods to [SermonNoteAttachmentModel].
extension SermonNoteAttachmentModelPatterns on SermonNoteAttachmentModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SermonNoteAttachmentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SermonNoteAttachmentModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SermonNoteAttachmentModel value)  $default,){
final _that = this;
switch (_that) {
case _SermonNoteAttachmentModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SermonNoteAttachmentModel value)?  $default,){
final _that = this;
switch (_that) {
case _SermonNoteAttachmentModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id, @UuidValueConverter()  UuidValue noteId,  String fileName,  String mimeType,  int fileSize,  String storagePath,  String checksumSha256,  DateTime createdAt,  DateTime updatedAt,  UploadStatus status,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SermonNoteAttachmentModel() when $default != null:
return $default(_that.id,_that.noteId,_that.fileName,_that.mimeType,_that.fileSize,_that.storagePath,_that.checksumSha256,_that.createdAt,_that.updatedAt,_that.status,_that.deletedAt,_that.note);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id, @UuidValueConverter()  UuidValue noteId,  String fileName,  String mimeType,  int fileSize,  String storagePath,  String checksumSha256,  DateTime createdAt,  DateTime updatedAt,  UploadStatus status,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note)  $default,) {final _that = this;
switch (_that) {
case _SermonNoteAttachmentModel():
return $default(_that.id,_that.noteId,_that.fileName,_that.mimeType,_that.fileSize,_that.storagePath,_that.checksumSha256,_that.createdAt,_that.updatedAt,_that.status,_that.deletedAt,_that.note);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue id, @UuidValueConverter()  UuidValue noteId,  String fileName,  String mimeType,  int fileSize,  String storagePath,  String checksumSha256,  DateTime createdAt,  DateTime updatedAt,  UploadStatus status,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note)?  $default,) {final _that = this;
switch (_that) {
case _SermonNoteAttachmentModel() when $default != null:
return $default(_that.id,_that.noteId,_that.fileName,_that.mimeType,_that.fileSize,_that.storagePath,_that.checksumSha256,_that.createdAt,_that.updatedAt,_that.status,_that.deletedAt,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SermonNoteAttachmentModel extends SermonNoteAttachmentModel {
  const _SermonNoteAttachmentModel({@UuidValueConverter() required this.id, @UuidValueConverter() required this.noteId, required this.fileName, required this.mimeType, required this.fileSize, required this.storagePath, required this.checksumSha256, required this.createdAt, required this.updatedAt, this.status = UploadStatus.stored, this.deletedAt, @JsonKey(includeFromJson: false, includeToJson: false) this.note}): super._();
  factory _SermonNoteAttachmentModel.fromJson(Map<String, dynamic> json) => _$SermonNoteAttachmentModelFromJson(json);

@override@UuidValueConverter() final  UuidValue id;
@override@UuidValueConverter() final  UuidValue noteId;
@override final  String fileName;
@override final  String mimeType;
@override final  int fileSize;
@override final  String storagePath;
@override final  String checksumSha256;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  UploadStatus status;
@override final  DateTime? deletedAt;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  SermonNoteModel? note;

/// Create a copy of SermonNoteAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SermonNoteAttachmentModelCopyWith<_SermonNoteAttachmentModel> get copyWith => __$SermonNoteAttachmentModelCopyWithImpl<_SermonNoteAttachmentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SermonNoteAttachmentModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SermonNoteAttachmentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.storagePath, storagePath) || other.storagePath == storagePath)&&(identical(other.checksumSha256, checksumSha256) || other.checksumSha256 == checksumSha256)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,noteId,fileName,mimeType,fileSize,storagePath,checksumSha256,createdAt,updatedAt,status,deletedAt,note);
}

@override
String toString() {
    return 'SermonNoteAttachmentModel(id: $id, noteId: $noteId, fileName: $fileName, mimeType: $mimeType, fileSize: $fileSize, storagePath: $storagePath, checksumSha256: $checksumSha256, createdAt: $createdAt, updatedAt: $updatedAt, status: $status, deletedAt: $deletedAt, note: $note)';
}


}

/// @nodoc
abstract mixin class _$SermonNoteAttachmentModelCopyWith<$Res> implements $SermonNoteAttachmentModelCopyWith<$Res> {
  factory _$SermonNoteAttachmentModelCopyWith(_SermonNoteAttachmentModel value, $Res Function(_SermonNoteAttachmentModel) _then) = __$SermonNoteAttachmentModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue id,@UuidValueConverter() UuidValue noteId, String fileName, String mimeType, int fileSize, String storagePath, String checksumSha256, DateTime createdAt, DateTime updatedAt, UploadStatus status, DateTime? deletedAt,@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? note
});


@override $SermonNoteModelCopyWith<$Res>? get note;

}
/// @nodoc
class __$SermonNoteAttachmentModelCopyWithImpl<$Res>
    implements _$SermonNoteAttachmentModelCopyWith<$Res> {
  __$SermonNoteAttachmentModelCopyWithImpl(this._self, this._then);

  final _SermonNoteAttachmentModel _self;
  final $Res Function(_SermonNoteAttachmentModel) _then;

/// Create a copy of SermonNoteAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? noteId = null,Object? fileName = null,Object? mimeType = null,Object? fileSize = null,Object? storagePath = null,Object? checksumSha256 = null,Object? createdAt = null,Object? updatedAt = null,Object? status = null,Object? deletedAt = freezed,Object? note = freezed,}) {
  return _then(_SermonNoteAttachmentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,checksumSha256: null == checksumSha256 ? _self.checksumSha256 : checksumSha256 // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UploadStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as SermonNoteModel?,
  ));
}

/// Create a copy of SermonNoteAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SermonNoteModelCopyWith<$Res>? get note {
    if (_self.note == null) {
    return null;
  }

  return $SermonNoteModelCopyWith<$Res>(_self.note!, (value) {
    return _then(_self.copyWith(note: value));
  });
}
}

// dart format on
