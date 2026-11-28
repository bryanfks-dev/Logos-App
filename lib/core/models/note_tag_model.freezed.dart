// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_tag_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoteTagModel {

@UuidValueConverter() UuidValue get noteId;@UuidValueConverter() UuidValue get tagId; DateTime get createdAt; DateTime get updatedAt;@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? get note;@JsonKey(includeFromJson: false, includeToJson: false) TagModel? get tag;
/// Create a copy of NoteTagModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteTagModelCopyWith<NoteTagModel> get copyWith => _$NoteTagModelCopyWithImpl<NoteTagModel>(this as NoteTagModel, _$identity);

  /// Serializes this NoteTagModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteTagModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteTagModel&&(identical(other.noteId, _this.noteId) || other.noteId == _this.noteId)&&(identical(other.tagId, _this.tagId) || other.tagId == _this.tagId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.tag, _this.tag) || other.tag == _this.tag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteTagModel;
  return Object.hash(runtimeType,_this.noteId,_this.tagId,_this.createdAt,_this.updatedAt,_this.note,_this.tag);
}

@override
String toString() {
  final _this = this as NoteTagModel;
  return 'NoteTagModel(noteId: ${_this.noteId}, tagId: ${_this.tagId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, note: ${_this.note}, tag: ${_this.tag})';
}


}

/// @nodoc
abstract mixin class $NoteTagModelCopyWith<$Res>  {
  factory $NoteTagModelCopyWith(NoteTagModel value, $Res Function(NoteTagModel) _then) = _$NoteTagModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue noteId,@UuidValueConverter() UuidValue tagId, DateTime createdAt, DateTime updatedAt,@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? note,@JsonKey(includeFromJson: false, includeToJson: false) TagModel? tag
});


$SermonNoteModelCopyWith<$Res>? get note;$TagModelCopyWith<$Res>? get tag;

}
/// @nodoc
class _$NoteTagModelCopyWithImpl<$Res>
    implements $NoteTagModelCopyWith<$Res> {
  _$NoteTagModelCopyWithImpl(this._self, this._then);

  final NoteTagModel _self;
  final $Res Function(NoteTagModel) _then;

/// Create a copy of NoteTagModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noteId = null,Object? tagId = null,Object? createdAt = null,Object? updatedAt = null,Object? note = freezed,Object? tag = freezed,}) {
  return _then(NoteTagModel(
noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue,tagId: null == tagId ? _self.tagId : tagId // ignore: cast_nullable_to_non_nullable
as UuidValue,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as SermonNoteModel?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as TagModel?,
  ));
}
/// Create a copy of NoteTagModel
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
}/// Create a copy of NoteTagModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TagModelCopyWith<$Res>? get tag {
    if (_self.tag == null) {
    return null;
  }

  return $TagModelCopyWith<$Res>(_self.tag!, (value) {
    return _then(_self.copyWith(tag: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoteTagModel].
extension NoteTagModelPatterns on NoteTagModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteTagModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteTagModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteTagModel value)  $default,){
final _that = this;
switch (_that) {
case _NoteTagModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteTagModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoteTagModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue noteId, @UuidValueConverter()  UuidValue tagId,  DateTime createdAt,  DateTime updatedAt, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note, @JsonKey(includeFromJson: false, includeToJson: false)  TagModel? tag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteTagModel() when $default != null:
return $default(_that.noteId,_that.tagId,_that.createdAt,_that.updatedAt,_that.note,_that.tag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue noteId, @UuidValueConverter()  UuidValue tagId,  DateTime createdAt,  DateTime updatedAt, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note, @JsonKey(includeFromJson: false, includeToJson: false)  TagModel? tag)  $default,) {final _that = this;
switch (_that) {
case _NoteTagModel():
return $default(_that.noteId,_that.tagId,_that.createdAt,_that.updatedAt,_that.note,_that.tag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue noteId, @UuidValueConverter()  UuidValue tagId,  DateTime createdAt,  DateTime updatedAt, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note, @JsonKey(includeFromJson: false, includeToJson: false)  TagModel? tag)?  $default,) {final _that = this;
switch (_that) {
case _NoteTagModel() when $default != null:
return $default(_that.noteId,_that.tagId,_that.createdAt,_that.updatedAt,_that.note,_that.tag);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteTagModel extends NoteTagModel {
  const _NoteTagModel({@UuidValueConverter() required this.noteId, @UuidValueConverter() required this.tagId, required this.createdAt, required this.updatedAt, @JsonKey(includeFromJson: false, includeToJson: false) this.note, @JsonKey(includeFromJson: false, includeToJson: false) this.tag}): super._();
  factory _NoteTagModel.fromJson(Map<String, dynamic> json) => _$NoteTagModelFromJson(json);

@override@UuidValueConverter() final  UuidValue noteId;
@override@UuidValueConverter() final  UuidValue tagId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  SermonNoteModel? note;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  TagModel? tag;

/// Create a copy of NoteTagModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteTagModelCopyWith<_NoteTagModel> get copyWith => __$NoteTagModelCopyWithImpl<_NoteTagModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteTagModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteTagModel&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.tagId, tagId) || other.tagId == tagId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.note, note) || other.note == note)&&(identical(other.tag, tag) || other.tag == tag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,noteId,tagId,createdAt,updatedAt,note,tag);
}

@override
String toString() {
    return 'NoteTagModel(noteId: $noteId, tagId: $tagId, createdAt: $createdAt, updatedAt: $updatedAt, note: $note, tag: $tag)';
}


}

/// @nodoc
abstract mixin class _$NoteTagModelCopyWith<$Res> implements $NoteTagModelCopyWith<$Res> {
  factory _$NoteTagModelCopyWith(_NoteTagModel value, $Res Function(_NoteTagModel) _then) = __$NoteTagModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue noteId,@UuidValueConverter() UuidValue tagId, DateTime createdAt, DateTime updatedAt,@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? note,@JsonKey(includeFromJson: false, includeToJson: false) TagModel? tag
});


@override $SermonNoteModelCopyWith<$Res>? get note;@override $TagModelCopyWith<$Res>? get tag;

}
/// @nodoc
class __$NoteTagModelCopyWithImpl<$Res>
    implements _$NoteTagModelCopyWith<$Res> {
  __$NoteTagModelCopyWithImpl(this._self, this._then);

  final _NoteTagModel _self;
  final $Res Function(_NoteTagModel) _then;

/// Create a copy of NoteTagModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noteId = null,Object? tagId = null,Object? createdAt = null,Object? updatedAt = null,Object? note = freezed,Object? tag = freezed,}) {
  return _then(_NoteTagModel(
noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue,tagId: null == tagId ? _self.tagId : tagId // ignore: cast_nullable_to_non_nullable
as UuidValue,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as SermonNoteModel?,tag: freezed == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as TagModel?,
  ));
}

/// Create a copy of NoteTagModel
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
}/// Create a copy of NoteTagModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TagModelCopyWith<$Res>? get tag {
    if (_self.tag == null) {
    return null;
  }

  return $TagModelCopyWith<$Res>(_self.tag!, (value) {
    return _then(_self.copyWith(tag: value));
  });
}
}

// dart format on
