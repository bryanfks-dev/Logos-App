// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notes_fts_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotesFtsModel {

@UuidValueConverter() UuidValue get noteId; String? get title; String? get preacherName; String? get plainText;@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? get note;
/// Create a copy of NotesFtsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotesFtsModelCopyWith<NotesFtsModel> get copyWith => _$NotesFtsModelCopyWithImpl<NotesFtsModel>(this as NotesFtsModel, _$identity);

  /// Serializes this NotesFtsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotesFtsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotesFtsModel&&(identical(other.noteId, _this.noteId) || other.noteId == _this.noteId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.preacherName, _this.preacherName) || other.preacherName == _this.preacherName)&&(identical(other.plainText, _this.plainText) || other.plainText == _this.plainText)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotesFtsModel;
  return Object.hash(runtimeType,_this.noteId,_this.title,_this.preacherName,_this.plainText,_this.note);
}

@override
String toString() {
  final _this = this as NotesFtsModel;
  return 'NotesFtsModel(noteId: ${_this.noteId}, title: ${_this.title}, preacherName: ${_this.preacherName}, plainText: ${_this.plainText}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $NotesFtsModelCopyWith<$Res>  {
  factory $NotesFtsModelCopyWith(NotesFtsModel value, $Res Function(NotesFtsModel) _then) = _$NotesFtsModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue noteId, String? title, String? preacherName, String? plainText,@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? note
});


$SermonNoteModelCopyWith<$Res>? get note;

}
/// @nodoc
class _$NotesFtsModelCopyWithImpl<$Res>
    implements $NotesFtsModelCopyWith<$Res> {
  _$NotesFtsModelCopyWithImpl(this._self, this._then);

  final NotesFtsModel _self;
  final $Res Function(NotesFtsModel) _then;

/// Create a copy of NotesFtsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noteId = null,Object? title = freezed,Object? preacherName = freezed,Object? plainText = freezed,Object? note = freezed,}) {
  return _then(NotesFtsModel(
noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,preacherName: freezed == preacherName ? _self.preacherName : preacherName // ignore: cast_nullable_to_non_nullable
as String?,plainText: freezed == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as SermonNoteModel?,
  ));
}
/// Create a copy of NotesFtsModel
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


/// Adds pattern-matching-related methods to [NotesFtsModel].
extension NotesFtsModelPatterns on NotesFtsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotesFtsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotesFtsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotesFtsModel value)  $default,){
final _that = this;
switch (_that) {
case _NotesFtsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotesFtsModel value)?  $default,){
final _that = this;
switch (_that) {
case _NotesFtsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue noteId,  String? title,  String? preacherName,  String? plainText, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotesFtsModel() when $default != null:
return $default(_that.noteId,_that.title,_that.preacherName,_that.plainText,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue noteId,  String? title,  String? preacherName,  String? plainText, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note)  $default,) {final _that = this;
switch (_that) {
case _NotesFtsModel():
return $default(_that.noteId,_that.title,_that.preacherName,_that.plainText,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue noteId,  String? title,  String? preacherName,  String? plainText, @JsonKey(includeFromJson: false, includeToJson: false)  SermonNoteModel? note)?  $default,) {final _that = this;
switch (_that) {
case _NotesFtsModel() when $default != null:
return $default(_that.noteId,_that.title,_that.preacherName,_that.plainText,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotesFtsModel extends NotesFtsModel {
  const _NotesFtsModel({@UuidValueConverter() required this.noteId, this.title, this.preacherName, this.plainText, @JsonKey(includeFromJson: false, includeToJson: false) this.note}): super._();
  factory _NotesFtsModel.fromJson(Map<String, dynamic> json) => _$NotesFtsModelFromJson(json);

@override@UuidValueConverter() final  UuidValue noteId;
@override final  String? title;
@override final  String? preacherName;
@override final  String? plainText;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  SermonNoteModel? note;

/// Create a copy of NotesFtsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotesFtsModelCopyWith<_NotesFtsModel> get copyWith => __$NotesFtsModelCopyWithImpl<_NotesFtsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotesFtsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotesFtsModel&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.title, title) || other.title == title)&&(identical(other.preacherName, preacherName) || other.preacherName == preacherName)&&(identical(other.plainText, plainText) || other.plainText == plainText)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,noteId,title,preacherName,plainText,note);
}

@override
String toString() {
    return 'NotesFtsModel(noteId: $noteId, title: $title, preacherName: $preacherName, plainText: $plainText, note: $note)';
}


}

/// @nodoc
abstract mixin class _$NotesFtsModelCopyWith<$Res> implements $NotesFtsModelCopyWith<$Res> {
  factory _$NotesFtsModelCopyWith(_NotesFtsModel value, $Res Function(_NotesFtsModel) _then) = __$NotesFtsModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue noteId, String? title, String? preacherName, String? plainText,@JsonKey(includeFromJson: false, includeToJson: false) SermonNoteModel? note
});


@override $SermonNoteModelCopyWith<$Res>? get note;

}
/// @nodoc
class __$NotesFtsModelCopyWithImpl<$Res>
    implements _$NotesFtsModelCopyWith<$Res> {
  __$NotesFtsModelCopyWithImpl(this._self, this._then);

  final _NotesFtsModel _self;
  final $Res Function(_NotesFtsModel) _then;

/// Create a copy of NotesFtsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noteId = null,Object? title = freezed,Object? preacherName = freezed,Object? plainText = freezed,Object? note = freezed,}) {
  return _then(_NotesFtsModel(
noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as UuidValue,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,preacherName: freezed == preacherName ? _self.preacherName : preacherName // ignore: cast_nullable_to_non_nullable
as String?,plainText: freezed == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as SermonNoteModel?,
  ));
}

/// Create a copy of NotesFtsModel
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
