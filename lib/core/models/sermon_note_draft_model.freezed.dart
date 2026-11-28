// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sermon_note_draft_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SermonNoteDraftModel {

@UuidValueConverter() UuidValue get id; DateTime get lastSavedAt; DateTime get createdAt; DateTime get updatedAt;@NullableUuidValueConverter() UuidValue? get noteId;@NullableUuidValueConverter() UuidValue? get gatheringId;@NullableUuidValueConverter() UuidValue? get seriesId;@NullableUuidValueConverter() UuidValue? get preacherId; String get title; DateTime? get sermonDate; String get contentJson; String get plainText;@StringListJsonConverter() List<String> get tags;@NoteVerseListJsonConverter() List<NoteVerseModel> get verses;
/// Create a copy of SermonNoteDraftModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SermonNoteDraftModelCopyWith<SermonNoteDraftModel> get copyWith => _$SermonNoteDraftModelCopyWithImpl<SermonNoteDraftModel>(this as SermonNoteDraftModel, _$identity);

  /// Serializes this SermonNoteDraftModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SermonNoteDraftModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SermonNoteDraftModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.lastSavedAt, _this.lastSavedAt) || other.lastSavedAt == _this.lastSavedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.noteId, _this.noteId) || other.noteId == _this.noteId)&&(identical(other.gatheringId, _this.gatheringId) || other.gatheringId == _this.gatheringId)&&(identical(other.seriesId, _this.seriesId) || other.seriesId == _this.seriesId)&&(identical(other.preacherId, _this.preacherId) || other.preacherId == _this.preacherId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.sermonDate, _this.sermonDate) || other.sermonDate == _this.sermonDate)&&(identical(other.contentJson, _this.contentJson) || other.contentJson == _this.contentJson)&&(identical(other.plainText, _this.plainText) || other.plainText == _this.plainText)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&const DeepCollectionEquality().equals(other.verses, _this.verses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SermonNoteDraftModel;
  return Object.hash(runtimeType,_this.id,_this.lastSavedAt,_this.createdAt,_this.updatedAt,_this.noteId,_this.gatheringId,_this.seriesId,_this.preacherId,_this.title,_this.sermonDate,_this.contentJson,_this.plainText,const DeepCollectionEquality().hash(_this.tags),const DeepCollectionEquality().hash(_this.verses));
}

@override
String toString() {
  final _this = this as SermonNoteDraftModel;
  return 'SermonNoteDraftModel(id: ${_this.id}, lastSavedAt: ${_this.lastSavedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, noteId: ${_this.noteId}, gatheringId: ${_this.gatheringId}, seriesId: ${_this.seriesId}, preacherId: ${_this.preacherId}, title: ${_this.title}, sermonDate: ${_this.sermonDate}, contentJson: ${_this.contentJson}, plainText: ${_this.plainText}, tags: ${_this.tags}, verses: ${_this.verses})';
}


}

/// @nodoc
abstract mixin class $SermonNoteDraftModelCopyWith<$Res>  {
  factory $SermonNoteDraftModelCopyWith(SermonNoteDraftModel value, $Res Function(SermonNoteDraftModel) _then) = _$SermonNoteDraftModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue id, DateTime lastSavedAt, DateTime createdAt, DateTime updatedAt,@NullableUuidValueConverter() UuidValue? noteId,@NullableUuidValueConverter() UuidValue? gatheringId,@NullableUuidValueConverter() UuidValue? seriesId,@NullableUuidValueConverter() UuidValue? preacherId, String title, DateTime? sermonDate, String contentJson, String plainText,@StringListJsonConverter() List<String> tags,@NoteVerseListJsonConverter() List<NoteVerseModel> verses
});




}
/// @nodoc
class _$SermonNoteDraftModelCopyWithImpl<$Res>
    implements $SermonNoteDraftModelCopyWith<$Res> {
  _$SermonNoteDraftModelCopyWithImpl(this._self, this._then);

  final SermonNoteDraftModel _self;
  final $Res Function(SermonNoteDraftModel) _then;

/// Create a copy of SermonNoteDraftModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? lastSavedAt = null,Object? createdAt = null,Object? updatedAt = null,Object? noteId = freezed,Object? gatheringId = freezed,Object? seriesId = freezed,Object? preacherId = freezed,Object? title = null,Object? sermonDate = freezed,Object? contentJson = null,Object? plainText = null,Object? tags = null,Object? verses = null,}) {
  return _then(SermonNoteDraftModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,lastSavedAt: null == lastSavedAt ? _self.lastSavedAt : lastSavedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,noteId: freezed == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue?,gatheringId: freezed == gatheringId ? _self.gatheringId : gatheringId // ignore: cast_nullable_to_non_nullable
as UuidValue?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as UuidValue?,preacherId: freezed == preacherId ? _self.preacherId : preacherId // ignore: cast_nullable_to_non_nullable
as UuidValue?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sermonDate: freezed == sermonDate ? _self.sermonDate : sermonDate // ignore: cast_nullable_to_non_nullable
as DateTime?,contentJson: null == contentJson ? _self.contentJson : contentJson // ignore: cast_nullable_to_non_nullable
as String,plainText: null == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,verses: null == verses ? _self.verses : verses // ignore: cast_nullable_to_non_nullable
as List<NoteVerseModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [SermonNoteDraftModel].
extension SermonNoteDraftModelPatterns on SermonNoteDraftModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SermonNoteDraftModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SermonNoteDraftModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SermonNoteDraftModel value)  $default,){
final _that = this;
switch (_that) {
case _SermonNoteDraftModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SermonNoteDraftModel value)?  $default,){
final _that = this;
switch (_that) {
case _SermonNoteDraftModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  DateTime lastSavedAt,  DateTime createdAt,  DateTime updatedAt, @NullableUuidValueConverter()  UuidValue? noteId, @NullableUuidValueConverter()  UuidValue? gatheringId, @NullableUuidValueConverter()  UuidValue? seriesId, @NullableUuidValueConverter()  UuidValue? preacherId,  String title,  DateTime? sermonDate,  String contentJson,  String plainText, @StringListJsonConverter()  List<String> tags, @NoteVerseListJsonConverter()  List<NoteVerseModel> verses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SermonNoteDraftModel() when $default != null:
return $default(_that.id,_that.lastSavedAt,_that.createdAt,_that.updatedAt,_that.noteId,_that.gatheringId,_that.seriesId,_that.preacherId,_that.title,_that.sermonDate,_that.contentJson,_that.plainText,_that.tags,_that.verses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  DateTime lastSavedAt,  DateTime createdAt,  DateTime updatedAt, @NullableUuidValueConverter()  UuidValue? noteId, @NullableUuidValueConverter()  UuidValue? gatheringId, @NullableUuidValueConverter()  UuidValue? seriesId, @NullableUuidValueConverter()  UuidValue? preacherId,  String title,  DateTime? sermonDate,  String contentJson,  String plainText, @StringListJsonConverter()  List<String> tags, @NoteVerseListJsonConverter()  List<NoteVerseModel> verses)  $default,) {final _that = this;
switch (_that) {
case _SermonNoteDraftModel():
return $default(_that.id,_that.lastSavedAt,_that.createdAt,_that.updatedAt,_that.noteId,_that.gatheringId,_that.seriesId,_that.preacherId,_that.title,_that.sermonDate,_that.contentJson,_that.plainText,_that.tags,_that.verses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue id,  DateTime lastSavedAt,  DateTime createdAt,  DateTime updatedAt, @NullableUuidValueConverter()  UuidValue? noteId, @NullableUuidValueConverter()  UuidValue? gatheringId, @NullableUuidValueConverter()  UuidValue? seriesId, @NullableUuidValueConverter()  UuidValue? preacherId,  String title,  DateTime? sermonDate,  String contentJson,  String plainText, @StringListJsonConverter()  List<String> tags, @NoteVerseListJsonConverter()  List<NoteVerseModel> verses)?  $default,) {final _that = this;
switch (_that) {
case _SermonNoteDraftModel() when $default != null:
return $default(_that.id,_that.lastSavedAt,_that.createdAt,_that.updatedAt,_that.noteId,_that.gatheringId,_that.seriesId,_that.preacherId,_that.title,_that.sermonDate,_that.contentJson,_that.plainText,_that.tags,_that.verses);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SermonNoteDraftModel extends SermonNoteDraftModel {
  const _SermonNoteDraftModel({@UuidValueConverter() required this.id, required this.lastSavedAt, required this.createdAt, required this.updatedAt, @NullableUuidValueConverter() this.noteId, @NullableUuidValueConverter() this.gatheringId, @NullableUuidValueConverter() this.seriesId, @NullableUuidValueConverter() this.preacherId, this.title = '', this.sermonDate, this.contentJson = '', this.plainText = '', @StringListJsonConverter()  List<String> tags = const [], @NoteVerseListJsonConverter()  List<NoteVerseModel> verses = const []}): _tags = tags,_verses = verses,super._();
  factory _SermonNoteDraftModel.fromJson(Map<String, dynamic> json) => _$SermonNoteDraftModelFromJson(json);

@override@UuidValueConverter() final  UuidValue id;
@override final  DateTime lastSavedAt;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@NullableUuidValueConverter() final  UuidValue? noteId;
@override@NullableUuidValueConverter() final  UuidValue? gatheringId;
@override@NullableUuidValueConverter() final  UuidValue? seriesId;
@override@NullableUuidValueConverter() final  UuidValue? preacherId;
@override@JsonKey() final  String title;
@override final  DateTime? sermonDate;
@override@JsonKey() final  String contentJson;
@override@JsonKey() final  String plainText;
 final  List<String> _tags;
@override@JsonKey()@StringListJsonConverter() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<NoteVerseModel> _verses;
@override@JsonKey()@NoteVerseListJsonConverter() List<NoteVerseModel> get verses {
  if (_verses is EqualUnmodifiableListView) return _verses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_verses);
}


/// Create a copy of SermonNoteDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SermonNoteDraftModelCopyWith<_SermonNoteDraftModel> get copyWith => __$SermonNoteDraftModelCopyWithImpl<_SermonNoteDraftModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SermonNoteDraftModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SermonNoteDraftModel&&(identical(other.id, id) || other.id == id)&&(identical(other.lastSavedAt, lastSavedAt) || other.lastSavedAt == lastSavedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.gatheringId, gatheringId) || other.gatheringId == gatheringId)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.preacherId, preacherId) || other.preacherId == preacherId)&&(identical(other.title, title) || other.title == title)&&(identical(other.sermonDate, sermonDate) || other.sermonDate == sermonDate)&&(identical(other.contentJson, contentJson) || other.contentJson == contentJson)&&(identical(other.plainText, plainText) || other.plainText == plainText)&&const DeepCollectionEquality().equals(other.tags, _tags)&&const DeepCollectionEquality().equals(other.verses, _verses));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,lastSavedAt,createdAt,updatedAt,noteId,gatheringId,seriesId,preacherId,title,sermonDate,contentJson,plainText,const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_verses));
}

@override
String toString() {
    return 'SermonNoteDraftModel(id: $id, lastSavedAt: $lastSavedAt, createdAt: $createdAt, updatedAt: $updatedAt, noteId: $noteId, gatheringId: $gatheringId, seriesId: $seriesId, preacherId: $preacherId, title: $title, sermonDate: $sermonDate, contentJson: $contentJson, plainText: $plainText, tags: $tags, verses: $verses)';
}


}

/// @nodoc
abstract mixin class _$SermonNoteDraftModelCopyWith<$Res> implements $SermonNoteDraftModelCopyWith<$Res> {
  factory _$SermonNoteDraftModelCopyWith(_SermonNoteDraftModel value, $Res Function(_SermonNoteDraftModel) _then) = __$SermonNoteDraftModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue id, DateTime lastSavedAt, DateTime createdAt, DateTime updatedAt,@NullableUuidValueConverter() UuidValue? noteId,@NullableUuidValueConverter() UuidValue? gatheringId,@NullableUuidValueConverter() UuidValue? seriesId,@NullableUuidValueConverter() UuidValue? preacherId, String title, DateTime? sermonDate, String contentJson, String plainText,@StringListJsonConverter() List<String> tags,@NoteVerseListJsonConverter() List<NoteVerseModel> verses
});




}
/// @nodoc
class __$SermonNoteDraftModelCopyWithImpl<$Res>
    implements _$SermonNoteDraftModelCopyWith<$Res> {
  __$SermonNoteDraftModelCopyWithImpl(this._self, this._then);

  final _SermonNoteDraftModel _self;
  final $Res Function(_SermonNoteDraftModel) _then;

/// Create a copy of SermonNoteDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lastSavedAt = null,Object? createdAt = null,Object? updatedAt = null,Object? noteId = freezed,Object? gatheringId = freezed,Object? seriesId = freezed,Object? preacherId = freezed,Object? title = null,Object? sermonDate = freezed,Object? contentJson = null,Object? plainText = null,Object? tags = null,Object? verses = null,}) {
  return _then(_SermonNoteDraftModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,lastSavedAt: null == lastSavedAt ? _self.lastSavedAt : lastSavedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,noteId: freezed == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue?,gatheringId: freezed == gatheringId ? _self.gatheringId : gatheringId // ignore: cast_nullable_to_non_nullable
as UuidValue?,seriesId: freezed == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as UuidValue?,preacherId: freezed == preacherId ? _self.preacherId : preacherId // ignore: cast_nullable_to_non_nullable
as UuidValue?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sermonDate: freezed == sermonDate ? _self.sermonDate : sermonDate // ignore: cast_nullable_to_non_nullable
as DateTime?,contentJson: null == contentJson ? _self.contentJson : contentJson // ignore: cast_nullable_to_non_nullable
as String,plainText: null == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,verses: null == verses ? _self._verses : verses // ignore: cast_nullable_to_non_nullable
as List<NoteVerseModel>,
  ));
}


}

// dart format on
