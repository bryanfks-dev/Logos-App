// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sermon_note_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SermonNoteModel {

@UuidValueConverter() UuidValue get id; String get title; DateTime get sermonDate; DateTime get createdAt; DateTime get updatedAt;@NullableUuidValueConverter() UuidValue? get gatheringId;@NullableUuidValueConverter() UuidValue? get seriesId;@NullableUuidValueConverter() UuidValue? get preacherId; String? get filePath; String? get contentHash; String? get plainText; int get version; String? get syncStatus; DateTime? get deletedAt;@JsonKey(includeFromJson: false, includeToJson: false) String? get contentJson;@JsonKey(includeFromJson: false, includeToJson: false) GatheringModel? get gathering;@JsonKey(includeFromJson: false, includeToJson: false) SermonSeriesModel? get series;@JsonKey(includeFromJson: false, includeToJson: false) PreacherModel? get preacher;@JsonKey(includeFromJson: false, includeToJson: false) List<TagModel> get tags;@JsonKey(includeFromJson: false, includeToJson: false) List<NoteTagModel> get noteTags;@JsonKey(includeFromJson: false, includeToJson: false) List<NoteVerseModel> get verses;@JsonKey(includeFromJson: false, includeToJson: false) NotesFtsModel? get fts;@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteAttachmentModel> get attachments;
/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SermonNoteModelCopyWith<SermonNoteModel> get copyWith => _$SermonNoteModelCopyWithImpl<SermonNoteModel>(this as SermonNoteModel, _$identity);

  /// Serializes this SermonNoteModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SermonNoteModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SermonNoteModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.sermonDate, _this.sermonDate) || other.sermonDate == _this.sermonDate)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.gatheringId, _this.gatheringId) || other.gatheringId == _this.gatheringId)&&(identical(other.seriesId, _this.seriesId) || other.seriesId == _this.seriesId)&&(identical(other.preacherId, _this.preacherId) || other.preacherId == _this.preacherId)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.contentHash, _this.contentHash) || other.contentHash == _this.contentHash)&&(identical(other.plainText, _this.plainText) || other.plainText == _this.plainText)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.syncStatus, _this.syncStatus) || other.syncStatus == _this.syncStatus)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.contentJson, _this.contentJson) || other.contentJson == _this.contentJson)&&(identical(other.gathering, _this.gathering) || other.gathering == _this.gathering)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.preacher, _this.preacher) || other.preacher == _this.preacher)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.noteTags, _this.noteTags)&&const DeepCollectionEquality().equals(other.verses, _this.verses)&&(identical(other.fts, _this.fts) || other.fts == _this.fts)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SermonNoteModel;
  return Object.hashAll([runtimeType,_this.id,_this.title,_this.sermonDate,_this.createdAt,_this.updatedAt,_this.gatheringId,_this.seriesId,_this.preacherId,_this.filePath,_this.contentHash,_this.plainText,_this.version,_this.syncStatus,_this.deletedAt,_this.contentJson,_this.gathering,_this.series,_this.preacher,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.noteTags),const DeepCollectionEquality().hash(_this.verses),_this.fts,const DeepCollectionEquality().hash(_this.attachments)]);
}

@override
String toString() {
  final _this = this as SermonNoteModel;
  return 'SermonNoteModel(id: ${_this.id}, title: ${_this.title}, sermonDate: ${_this.sermonDate}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, gatheringId: ${_this.gatheringId}, seriesId: ${_this.seriesId}, preacherId: ${_this.preacherId}, filePath: ${_this.filePath}, contentHash: ${_this.contentHash}, plainText: ${_this.plainText}, version: ${_this.version}, syncStatus: ${_this.syncStatus}, deletedAt: ${_this.deletedAt}, contentJson: ${_this.contentJson}, gathering: ${_this.gathering}, series: ${_this.series}, preacher: ${_this.preacher}, tags: ${_this.tags}, noteTags: ${_this.noteTags}, verses: ${_this.verses}, fts: ${_this.fts}, attachments: ${_this.attachments})';
}


}

/// @nodoc
abstract mixin class $SermonNoteModelCopyWith<$Res>  {
  factory $SermonNoteModelCopyWith(SermonNoteModel value, $Res Function(SermonNoteModel) _then) = _$SermonNoteModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue id, String title, DateTime sermonDate, DateTime createdAt, DateTime updatedAt,@NullableUuidValueConverter() UuidValue? gatheringId,@NullableUuidValueConverter() UuidValue? seriesId,@NullableUuidValueConverter() UuidValue? preacherId, String? filePath, String? contentHash, String? plainText, int version, String? syncStatus, DateTime? deletedAt,@JsonKey(includeFromJson: false, includeToJson: false) String? contentJson,@JsonKey(includeFromJson: false, includeToJson: false) GatheringModel? gathering,@JsonKey(includeFromJson: false, includeToJson: false) SermonSeriesModel? series,@JsonKey(includeFromJson: false, includeToJson: false) PreacherModel? preacher,@JsonKey(includeFromJson: false, includeToJson: false) List<TagModel> tags,@JsonKey(includeFromJson: false, includeToJson: false) List<NoteTagModel> noteTags,@JsonKey(includeFromJson: false, includeToJson: false) List<NoteVerseModel> verses,@JsonKey(includeFromJson: false, includeToJson: false) NotesFtsModel? fts,@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteAttachmentModel> attachments
});


$GatheringModelCopyWith<$Res>? get gathering;$SermonSeriesModelCopyWith<$Res>? get series;$PreacherModelCopyWith<$Res>? get preacher;$NotesFtsModelCopyWith<$Res>? get fts;

}
/// @nodoc
class _$SermonNoteModelCopyWithImpl<$Res>
    implements $SermonNoteModelCopyWith<$Res> {
  _$SermonNoteModelCopyWithImpl(this._self, this._then);

  final SermonNoteModel _self;
  final $Res Function(SermonNoteModel) _then;

/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? sermonDate = null,Object? createdAt = null,Object? updatedAt = null,Object? gatheringId = freezed,Object? seriesId = freezed,Object? preacherId = freezed,Object? filePath = freezed,Object? contentHash = freezed,Object? plainText = freezed,Object? version = null,Object? syncStatus = freezed,Object? deletedAt = freezed,Object? contentJson = freezed,Object? gathering = freezed,Object? series = freezed,Object? preacher = freezed,Object? tags = null,Object? noteTags = null,Object? verses = null,Object? fts = freezed,Object? attachments = null,}) {
  return _then(SermonNoteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sermonDate: null == sermonDate ? _self.sermonDate : sermonDate // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,gatheringId: freezed == gatheringId ? _self.gatheringId : gatheringId // ignore: cast_nullable_to_non_nullable
as UuidValue?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as UuidValue?,preacherId: freezed == preacherId ? _self.preacherId : preacherId // ignore: cast_nullable_to_non_nullable
as UuidValue?,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,contentHash: freezed == contentHash ? _self.contentHash : contentHash // ignore: cast_nullable_to_non_nullable
as String?,plainText: freezed == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,syncStatus: freezed == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,contentJson: freezed == contentJson ? _self.contentJson : contentJson // ignore: cast_nullable_to_non_nullable
as String?,gathering: freezed == gathering ? _self.gathering : gathering // ignore: cast_nullable_to_non_nullable
as GatheringModel?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as SermonSeriesModel?,preacher: freezed == preacher ? _self.preacher : preacher // ignore: cast_nullable_to_non_nullable
as PreacherModel?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagModel>,noteTags: null == noteTags ? _self.noteTags : noteTags // ignore: cast_nullable_to_non_nullable
as List<NoteTagModel>,verses: null == verses ? _self.verses : verses // ignore: cast_nullable_to_non_nullable
as List<NoteVerseModel>,fts: freezed == fts ? _self.fts : fts // ignore: cast_nullable_to_non_nullable
as NotesFtsModel?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<SermonNoteAttachmentModel>,
  ));
}
/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GatheringModelCopyWith<$Res>? get gathering {
    if (_self.gathering == null) {
    return null;
  }

  return $GatheringModelCopyWith<$Res>(_self.gathering!, (value) {
    return _then(_self.copyWith(gathering: value));
  });
}/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SermonSeriesModelCopyWith<$Res>? get series {
    if (_self.series == null) {
    return null;
  }

  return $SermonSeriesModelCopyWith<$Res>(_self.series!, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PreacherModelCopyWith<$Res>? get preacher {
    if (_self.preacher == null) {
    return null;
  }

  return $PreacherModelCopyWith<$Res>(_self.preacher!, (value) {
    return _then(_self.copyWith(preacher: value));
  });
}/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotesFtsModelCopyWith<$Res>? get fts {
    if (_self.fts == null) {
    return null;
  }

  return $NotesFtsModelCopyWith<$Res>(_self.fts!, (value) {
    return _then(_self.copyWith(fts: value));
  });
}
}


/// Adds pattern-matching-related methods to [SermonNoteModel].
extension SermonNoteModelPatterns on SermonNoteModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SermonNoteModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SermonNoteModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SermonNoteModel value)  $default,){
final _that = this;
switch (_that) {
case _SermonNoteModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SermonNoteModel value)?  $default,){
final _that = this;
switch (_that) {
case _SermonNoteModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String title,  DateTime sermonDate,  DateTime createdAt,  DateTime updatedAt, @NullableUuidValueConverter()  UuidValue? gatheringId, @NullableUuidValueConverter()  UuidValue? seriesId, @NullableUuidValueConverter()  UuidValue? preacherId,  String? filePath,  String? contentHash,  String? plainText,  int version,  String? syncStatus,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  String? contentJson, @JsonKey(includeFromJson: false, includeToJson: false)  GatheringModel? gathering, @JsonKey(includeFromJson: false, includeToJson: false)  SermonSeriesModel? series, @JsonKey(includeFromJson: false, includeToJson: false)  PreacherModel? preacher, @JsonKey(includeFromJson: false, includeToJson: false)  List<TagModel> tags, @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteTagModel> noteTags, @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteVerseModel> verses, @JsonKey(includeFromJson: false, includeToJson: false)  NotesFtsModel? fts, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteAttachmentModel> attachments)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SermonNoteModel() when $default != null:
return $default(_that.id,_that.title,_that.sermonDate,_that.createdAt,_that.updatedAt,_that.gatheringId,_that.seriesId,_that.preacherId,_that.filePath,_that.contentHash,_that.plainText,_that.version,_that.syncStatus,_that.deletedAt,_that.contentJson,_that.gathering,_that.series,_that.preacher,_that.tags,_that.noteTags,_that.verses,_that.fts,_that.attachments);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String title,  DateTime sermonDate,  DateTime createdAt,  DateTime updatedAt, @NullableUuidValueConverter()  UuidValue? gatheringId, @NullableUuidValueConverter()  UuidValue? seriesId, @NullableUuidValueConverter()  UuidValue? preacherId,  String? filePath,  String? contentHash,  String? plainText,  int version,  String? syncStatus,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  String? contentJson, @JsonKey(includeFromJson: false, includeToJson: false)  GatheringModel? gathering, @JsonKey(includeFromJson: false, includeToJson: false)  SermonSeriesModel? series, @JsonKey(includeFromJson: false, includeToJson: false)  PreacherModel? preacher, @JsonKey(includeFromJson: false, includeToJson: false)  List<TagModel> tags, @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteTagModel> noteTags, @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteVerseModel> verses, @JsonKey(includeFromJson: false, includeToJson: false)  NotesFtsModel? fts, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteAttachmentModel> attachments)  $default,) {final _that = this;
switch (_that) {
case _SermonNoteModel():
return $default(_that.id,_that.title,_that.sermonDate,_that.createdAt,_that.updatedAt,_that.gatheringId,_that.seriesId,_that.preacherId,_that.filePath,_that.contentHash,_that.plainText,_that.version,_that.syncStatus,_that.deletedAt,_that.contentJson,_that.gathering,_that.series,_that.preacher,_that.tags,_that.noteTags,_that.verses,_that.fts,_that.attachments);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue id,  String title,  DateTime sermonDate,  DateTime createdAt,  DateTime updatedAt, @NullableUuidValueConverter()  UuidValue? gatheringId, @NullableUuidValueConverter()  UuidValue? seriesId, @NullableUuidValueConverter()  UuidValue? preacherId,  String? filePath,  String? contentHash,  String? plainText,  int version,  String? syncStatus,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  String? contentJson, @JsonKey(includeFromJson: false, includeToJson: false)  GatheringModel? gathering, @JsonKey(includeFromJson: false, includeToJson: false)  SermonSeriesModel? series, @JsonKey(includeFromJson: false, includeToJson: false)  PreacherModel? preacher, @JsonKey(includeFromJson: false, includeToJson: false)  List<TagModel> tags, @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteTagModel> noteTags, @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteVerseModel> verses, @JsonKey(includeFromJson: false, includeToJson: false)  NotesFtsModel? fts, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteAttachmentModel> attachments)?  $default,) {final _that = this;
switch (_that) {
case _SermonNoteModel() when $default != null:
return $default(_that.id,_that.title,_that.sermonDate,_that.createdAt,_that.updatedAt,_that.gatheringId,_that.seriesId,_that.preacherId,_that.filePath,_that.contentHash,_that.plainText,_that.version,_that.syncStatus,_that.deletedAt,_that.contentJson,_that.gathering,_that.series,_that.preacher,_that.tags,_that.noteTags,_that.verses,_that.fts,_that.attachments);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SermonNoteModel extends SermonNoteModel {
  const _SermonNoteModel({@UuidValueConverter() required this.id, required this.title, required this.sermonDate, required this.createdAt, required this.updatedAt, @NullableUuidValueConverter() this.gatheringId, @NullableUuidValueConverter() this.seriesId, @NullableUuidValueConverter() this.preacherId, this.filePath, this.contentHash, this.plainText, this.version = 1, this.syncStatus, this.deletedAt, @JsonKey(includeFromJson: false, includeToJson: false) this.contentJson, @JsonKey(includeFromJson: false, includeToJson: false) this.gathering, @JsonKey(includeFromJson: false, includeToJson: false) this.series, @JsonKey(includeFromJson: false, includeToJson: false) this.preacher, @JsonKey(includeFromJson: false, includeToJson: false)  List<TagModel> tags = const [], @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteTagModel> noteTags = const [], @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteVerseModel> verses = const [], @JsonKey(includeFromJson: false, includeToJson: false) this.fts, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteAttachmentModel> attachments = const []}): _tags = tags,_noteTags = noteTags,_verses = verses,_attachments = attachments,super._();
  factory _SermonNoteModel.fromJson(Map<String, dynamic> json) => _$SermonNoteModelFromJson(json);

@override@UuidValueConverter() final  UuidValue id;
@override final  String title;
@override final  DateTime sermonDate;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@NullableUuidValueConverter() final  UuidValue? gatheringId;
@override@NullableUuidValueConverter() final  UuidValue? seriesId;
@override@NullableUuidValueConverter() final  UuidValue? preacherId;
@override final  String? filePath;
@override final  String? contentHash;
@override final  String? plainText;
@override@JsonKey() final  int version;
@override final  String? syncStatus;
@override final  DateTime? deletedAt;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? contentJson;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  GatheringModel? gathering;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  SermonSeriesModel? series;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  PreacherModel? preacher;
 final  List<TagModel> _tags;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<TagModel> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<NoteTagModel> _noteTags;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<NoteTagModel> get noteTags {
  if (_noteTags is EqualUnmodifiableListView) return _noteTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_noteTags);
}

 final  List<NoteVerseModel> _verses;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<NoteVerseModel> get verses {
  if (_verses is EqualUnmodifiableListView) return _verses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_verses);
}

@override@JsonKey(includeFromJson: false, includeToJson: false) final  NotesFtsModel? fts;
 final  List<SermonNoteAttachmentModel> _attachments;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteAttachmentModel> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}


/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SermonNoteModelCopyWith<_SermonNoteModel> get copyWith => __$SermonNoteModelCopyWithImpl<_SermonNoteModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SermonNoteModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SermonNoteModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.sermonDate, sermonDate) || other.sermonDate == sermonDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.gatheringId, gatheringId) || other.gatheringId == gatheringId)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.preacherId, preacherId) || other.preacherId == preacherId)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.contentHash, contentHash) || other.contentHash == contentHash)&&(identical(other.plainText, plainText) || other.plainText == plainText)&&(identical(other.version, version) || other.version == version)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.contentJson, contentJson) || other.contentJson == contentJson)&&(identical(other.gathering, gathering) || other.gathering == gathering)&&(identical(other.series, series) || other.series == series)&&(identical(other.preacher, preacher) || other.preacher == preacher)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.noteTags, _noteTags)&&const DeepCollectionEquality().equals(other.verses, _verses)&&(identical(other.fts, fts) || other.fts == fts)&&const DeepCollectionEquality().equals(other.attachments, _attachments));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,title,sermonDate,createdAt,updatedAt,gatheringId,seriesId,preacherId,filePath,contentHash,plainText,version,syncStatus,deletedAt,contentJson,gathering,series,preacher,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_noteTags),const DeepCollectionEquality().hash(_verses),fts,const DeepCollectionEquality().hash(_attachments)]);
}

@override
String toString() {
    return 'SermonNoteModel(id: $id, title: $title, sermonDate: $sermonDate, createdAt: $createdAt, updatedAt: $updatedAt, gatheringId: $gatheringId, seriesId: $seriesId, preacherId: $preacherId, filePath: $filePath, contentHash: $contentHash, plainText: $plainText, version: $version, syncStatus: $syncStatus, deletedAt: $deletedAt, contentJson: $contentJson, gathering: $gathering, series: $series, preacher: $preacher, tags: $tags, noteTags: $noteTags, verses: $verses, fts: $fts, attachments: $attachments)';
}


}

/// @nodoc
abstract mixin class _$SermonNoteModelCopyWith<$Res> implements $SermonNoteModelCopyWith<$Res> {
  factory _$SermonNoteModelCopyWith(_SermonNoteModel value, $Res Function(_SermonNoteModel) _then) = __$SermonNoteModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue id, String title, DateTime sermonDate, DateTime createdAt, DateTime updatedAt,@NullableUuidValueConverter() UuidValue? gatheringId,@NullableUuidValueConverter() UuidValue? seriesId,@NullableUuidValueConverter() UuidValue? preacherId, String? filePath, String? contentHash, String? plainText, int version, String? syncStatus, DateTime? deletedAt,@JsonKey(includeFromJson: false, includeToJson: false) String? contentJson,@JsonKey(includeFromJson: false, includeToJson: false) GatheringModel? gathering,@JsonKey(includeFromJson: false, includeToJson: false) SermonSeriesModel? series,@JsonKey(includeFromJson: false, includeToJson: false) PreacherModel? preacher,@JsonKey(includeFromJson: false, includeToJson: false) List<TagModel> tags,@JsonKey(includeFromJson: false, includeToJson: false) List<NoteTagModel> noteTags,@JsonKey(includeFromJson: false, includeToJson: false) List<NoteVerseModel> verses,@JsonKey(includeFromJson: false, includeToJson: false) NotesFtsModel? fts,@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteAttachmentModel> attachments
});


@override $GatheringModelCopyWith<$Res>? get gathering;@override $SermonSeriesModelCopyWith<$Res>? get series;@override $PreacherModelCopyWith<$Res>? get preacher;@override $NotesFtsModelCopyWith<$Res>? get fts;

}
/// @nodoc
class __$SermonNoteModelCopyWithImpl<$Res>
    implements _$SermonNoteModelCopyWith<$Res> {
  __$SermonNoteModelCopyWithImpl(this._self, this._then);

  final _SermonNoteModel _self;
  final $Res Function(_SermonNoteModel) _then;

/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? sermonDate = null,Object? createdAt = null,Object? updatedAt = null,Object? gatheringId = freezed,Object? seriesId = freezed,Object? preacherId = freezed,Object? filePath = freezed,Object? contentHash = freezed,Object? plainText = freezed,Object? version = null,Object? syncStatus = freezed,Object? deletedAt = freezed,Object? contentJson = freezed,Object? gathering = freezed,Object? series = freezed,Object? preacher = freezed,Object? tags = null,Object? noteTags = null,Object? verses = null,Object? fts = freezed,Object? attachments = null,}) {
  return _then(_SermonNoteModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sermonDate: null == sermonDate ? _self.sermonDate : sermonDate // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,gatheringId: freezed == gatheringId ? _self.gatheringId : gatheringId // ignore: cast_nullable_to_non_nullable
as UuidValue?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as UuidValue?,preacherId: freezed == preacherId ? _self.preacherId : preacherId // ignore: cast_nullable_to_non_nullable
as UuidValue?,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,contentHash: freezed == contentHash ? _self.contentHash : contentHash // ignore: cast_nullable_to_non_nullable
as String?,plainText: freezed == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,syncStatus: freezed == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,contentJson: freezed == contentJson ? _self.contentJson : contentJson // ignore: cast_nullable_to_non_nullable
as String?,gathering: freezed == gathering ? _self.gathering : gathering // ignore: cast_nullable_to_non_nullable
as GatheringModel?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as SermonSeriesModel?,preacher: freezed == preacher ? _self.preacher : preacher // ignore: cast_nullable_to_non_nullable
as PreacherModel?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<TagModel>,noteTags: null == noteTags ? _self._noteTags : noteTags // ignore: cast_nullable_to_non_nullable
as List<NoteTagModel>,verses: null == verses ? _self._verses : verses // ignore: cast_nullable_to_non_nullable
as List<NoteVerseModel>,fts: freezed == fts ? _self.fts : fts // ignore: cast_nullable_to_non_nullable
as NotesFtsModel?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<SermonNoteAttachmentModel>,
  ));
}

/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GatheringModelCopyWith<$Res>? get gathering {
    if (_self.gathering == null) {
    return null;
  }

  return $GatheringModelCopyWith<$Res>(_self.gathering!, (value) {
    return _then(_self.copyWith(gathering: value));
  });
}/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SermonSeriesModelCopyWith<$Res>? get series {
    if (_self.series == null) {
    return null;
  }

  return $SermonSeriesModelCopyWith<$Res>(_self.series!, (value) {
    return _then(_self.copyWith(series: value));
  });
}/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PreacherModelCopyWith<$Res>? get preacher {
    if (_self.preacher == null) {
    return null;
  }

  return $PreacherModelCopyWith<$Res>(_self.preacher!, (value) {
    return _then(_self.copyWith(preacher: value));
  });
}/// Create a copy of SermonNoteModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotesFtsModelCopyWith<$Res>? get fts {
    if (_self.fts == null) {
    return null;
  }

  return $NotesFtsModelCopyWith<$Res>(_self.fts!, (value) {
    return _then(_self.copyWith(fts: value));
  });
}
}

// dart format on
