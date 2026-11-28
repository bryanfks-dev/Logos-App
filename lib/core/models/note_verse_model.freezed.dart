// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_verse_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoteVerseModel {

@UuidValueConverter() UuidValue get id;@UuidValueConverter() UuidValue get noteId; String get translation; int get bookId; int get chapter; int get verseStart; String get displayRef; DateTime get createdAt; DateTime get updatedAt; int? get verseEnd;@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? get note;
/// Create a copy of NoteVerseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteVerseModelCopyWith<NoteVerseModel> get copyWith => _$NoteVerseModelCopyWithImpl<NoteVerseModel>(this as NoteVerseModel, _$identity);

  /// Serializes this NoteVerseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteVerseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteVerseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.noteId, _this.noteId) || other.noteId == _this.noteId)&&(identical(other.translation, _this.translation) || other.translation == _this.translation)&&(identical(other.bookId, _this.bookId) || other.bookId == _this.bookId)&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.verseStart, _this.verseStart) || other.verseStart == _this.verseStart)&&(identical(other.displayRef, _this.displayRef) || other.displayRef == _this.displayRef)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.verseEnd, _this.verseEnd) || other.verseEnd == _this.verseEnd)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteVerseModel;
  return Object.hash(runtimeType,_this.id,_this.noteId,_this.translation,_this.bookId,_this.chapter,_this.verseStart,_this.displayRef,_this.createdAt,_this.updatedAt,_this.verseEnd,_this.note);
}

@override
String toString() {
  final _this = this as NoteVerseModel;
  return 'NoteVerseModel(id: ${_this.id}, noteId: ${_this.noteId}, translation: ${_this.translation}, bookId: ${_this.bookId}, chapter: ${_this.chapter}, verseStart: ${_this.verseStart}, displayRef: ${_this.displayRef}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, verseEnd: ${_this.verseEnd}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $NoteVerseModelCopyWith<$Res>  {
  factory $NoteVerseModelCopyWith(NoteVerseModel value, $Res Function(NoteVerseModel) _then) = _$NoteVerseModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue id,@UuidValueConverter() UuidValue noteId, String translation, int bookId, int chapter, int verseStart, String displayRef, DateTime createdAt, DateTime updatedAt, int? verseEnd,@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? note
});


$SermonNoteModelCopyWith<$Res>? get note;

}
/// @nodoc
class _$NoteVerseModelCopyWithImpl<$Res>
    implements $NoteVerseModelCopyWith<$Res> {
  _$NoteVerseModelCopyWithImpl(this._self, this._then);

  final NoteVerseModel _self;
  final $Res Function(NoteVerseModel) _then;

/// Create a copy of NoteVerseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? noteId = null,Object? translation = null,Object? bookId = null,Object? chapter = null,Object? verseStart = null,Object? displayRef = null,Object? createdAt = null,Object? updatedAt = null,Object? verseEnd = freezed,Object? note = freezed,}) {
  return _then(NoteVerseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,bookId: null == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as int,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,verseStart: null == verseStart ? _self.verseStart : verseStart // ignore: cast_nullable_to_non_nullable
as int,displayRef: null == displayRef ? _self.displayRef : displayRef // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,verseEnd: freezed == verseEnd ? _self.verseEnd : verseEnd // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as SermonNoteModel?,
  ));
}
/// Create a copy of NoteVerseModel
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


/// Adds pattern-matching-related methods to [NoteVerseModel].
extension NoteVerseModelPatterns on NoteVerseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteVerseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteVerseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteVerseModel value)  $default,){
final _that = this;
switch (_that) {
case _NoteVerseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteVerseModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoteVerseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id, @UuidValueConverter()  UuidValue noteId,  String translation,  int bookId,  int chapter,  int verseStart,  String displayRef,  DateTime createdAt,  DateTime updatedAt,  int? verseEnd, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteVerseModel() when $default != null:
return $default(_that.id,_that.noteId,_that.translation,_that.bookId,_that.chapter,_that.verseStart,_that.displayRef,_that.createdAt,_that.updatedAt,_that.verseEnd,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id, @UuidValueConverter()  UuidValue noteId,  String translation,  int bookId,  int chapter,  int verseStart,  String displayRef,  DateTime createdAt,  DateTime updatedAt,  int? verseEnd, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note)  $default,) {final _that = this;
switch (_that) {
case _NoteVerseModel():
return $default(_that.id,_that.noteId,_that.translation,_that.bookId,_that.chapter,_that.verseStart,_that.displayRef,_that.createdAt,_that.updatedAt,_that.verseEnd,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue id, @UuidValueConverter()  UuidValue noteId,  String translation,  int bookId,  int chapter,  int verseStart,  String displayRef,  DateTime createdAt,  DateTime updatedAt,  int? verseEnd, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note)?  $default,) {final _that = this;
switch (_that) {
case _NoteVerseModel() when $default != null:
return $default(_that.id,_that.noteId,_that.translation,_that.bookId,_that.chapter,_that.verseStart,_that.displayRef,_that.createdAt,_that.updatedAt,_that.verseEnd,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteVerseModel extends NoteVerseModel {
  const _NoteVerseModel({@UuidValueConverter() required this.id, @UuidValueConverter() required this.noteId, required this.translation, required this.bookId, required this.chapter, required this.verseStart, required this.displayRef, required this.createdAt, required this.updatedAt, this.verseEnd, @JsonKey(includeFromJson: false, includeToJson: false) this.note}): super._();
  factory _NoteVerseModel.fromJson(Map<String, dynamic> json) => _$NoteVerseModelFromJson(json);

@override@UuidValueConverter() final  UuidValue id;
@override@UuidValueConverter() final  UuidValue noteId;
@override final  String translation;
@override final  int bookId;
@override final  int chapter;
@override final  int verseStart;
@override final  String displayRef;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int? verseEnd;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  SermonNoteModel? note;

/// Create a copy of NoteVerseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteVerseModelCopyWith<_NoteVerseModel> get copyWith => __$NoteVerseModelCopyWithImpl<_NoteVerseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteVerseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteVerseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.verseStart, verseStart) || other.verseStart == verseStart)&&(identical(other.displayRef, displayRef) || other.displayRef == displayRef)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.verseEnd, verseEnd) || other.verseEnd == verseEnd)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,noteId,translation,bookId,chapter,verseStart,displayRef,createdAt,updatedAt,verseEnd,note);
}

@override
String toString() {
    return 'NoteVerseModel(id: $id, noteId: $noteId, translation: $translation, bookId: $bookId, chapter: $chapter, verseStart: $verseStart, displayRef: $displayRef, createdAt: $createdAt, updatedAt: $updatedAt, verseEnd: $verseEnd, note: $note)';
}


}

/// @nodoc
abstract mixin class _$NoteVerseModelCopyWith<$Res> implements $NoteVerseModelCopyWith<$Res> {
  factory _$NoteVerseModelCopyWith(_NoteVerseModel value, $Res Function(_NoteVerseModel) _then) = __$NoteVerseModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue id,@UuidValueConverter() UuidValue noteId, String translation, int bookId, int chapter, int verseStart, String displayRef, DateTime createdAt, DateTime updatedAt, int? verseEnd,@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? note
});


@override $SermonNoteModelCopyWith<$Res>? get note;

}
/// @nodoc
class __$NoteVerseModelCopyWithImpl<$Res>
    implements _$NoteVerseModelCopyWith<$Res> {
  __$NoteVerseModelCopyWithImpl(this._self, this._then);

  final _NoteVerseModel _self;
  final $Res Function(_NoteVerseModel) _then;

/// Create a copy of NoteVerseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? noteId = null,Object? translation = null,Object? bookId = null,Object? chapter = null,Object? verseStart = null,Object? displayRef = null,Object? createdAt = null,Object? updatedAt = null,Object? verseEnd = freezed,Object? note = freezed,}) {
  return _then(_NoteVerseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,bookId: null == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as int,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,verseStart: null == verseStart ? _self.verseStart : verseStart // ignore: cast_nullable_to_non_nullable
as int,displayRef: null == displayRef ? _self.displayRef : displayRef // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,verseEnd: freezed == verseEnd ? _self.verseEnd : verseEnd // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as SermonNoteModel?,
  ));
}

/// Create a copy of NoteVerseModel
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
