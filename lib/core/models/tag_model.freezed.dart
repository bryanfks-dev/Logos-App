// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tag_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TagModel {

@UuidValueConverter() UuidValue get id; String get name; DateTime get createdAt; DateTime get updatedAt;@JsonKey(includeFromJson: false, includeToJson: false) int get usageCount;@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> get sermonNotes;@JsonKey(includeFromJson: false, includeToJson: false) List<NoteTagModel> get noteTags;
/// Create a copy of TagModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagModelCopyWith<TagModel> get copyWith => _$TagModelCopyWithImpl<TagModel>(this as TagModel, _$identity);

  /// Serializes this TagModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.usageCount, _this.usageCount) || other.usageCount == _this.usageCount)&&const DeepCollectionEquality().equals(other.sermonNotes, _this.sermonNotes)&&const DeepCollectionEquality().equals(other.noteTags, _this.noteTags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAt,_this.updatedAt,_this.usageCount,const DeepCollectionEquality().hash(_this.sermonNotes),const DeepCollectionEquality().hash(_this.noteTags));
}

@override
String toString() {
  final _this = this as TagModel;
  return 'TagModel(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, usageCount: ${_this.usageCount}, sermonNotes: ${_this.sermonNotes}, noteTags: ${_this.noteTags})';
}


}

/// @nodoc
abstract mixin class $TagModelCopyWith<$Res>  {
  factory $TagModelCopyWith(TagModel value, $Res Function(TagModel) _then) = _$TagModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue id, String name, DateTime createdAt, DateTime updatedAt,@JsonKey(includeFromJson: false, includeToJson: false) int usageCount,@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> sermonNotes,@JsonKey(includeFromJson: false, includeToJson: false) List<NoteTagModel> noteTags
});




}
/// @nodoc
class _$TagModelCopyWithImpl<$Res>
    implements $TagModelCopyWith<$Res> {
  _$TagModelCopyWithImpl(this._self, this._then);

  final TagModel _self;
  final $Res Function(TagModel) _then;

/// Create a copy of TagModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,Object? usageCount = null,Object? sermonNotes = null,Object? noteTags = null,}) {
  return _then(TagModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,sermonNotes: null == sermonNotes ? _self.sermonNotes : sermonNotes // ignore: cast_nullable_to_non_nullable
as List<SermonNoteModel>,noteTags: null == noteTags ? _self.noteTags : noteTags // ignore: cast_nullable_to_non_nullable
as List<NoteTagModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [TagModel].
extension TagModelPatterns on TagModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagModel value)  $default,){
final _that = this;
switch (_that) {
case _TagModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagModel value)?  $default,){
final _that = this;
switch (_that) {
case _TagModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String name,  DateTime createdAt,  DateTime updatedAt, @JsonKey(includeFromJson: false, includeToJson: false)  int usageCount, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes, @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteTagModel> noteTags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagModel() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.usageCount,_that.sermonNotes,_that.noteTags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String name,  DateTime createdAt,  DateTime updatedAt, @JsonKey(includeFromJson: false, includeToJson: false)  int usageCount, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes, @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteTagModel> noteTags)  $default,) {final _that = this;
switch (_that) {
case _TagModel():
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.usageCount,_that.sermonNotes,_that.noteTags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue id,  String name,  DateTime createdAt,  DateTime updatedAt, @JsonKey(includeFromJson: false, includeToJson: false)  int usageCount, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes, @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteTagModel> noteTags)?  $default,) {final _that = this;
switch (_that) {
case _TagModel() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.usageCount,_that.sermonNotes,_that.noteTags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagModel extends TagModel {
  const _TagModel({@UuidValueConverter() required this.id, required this.name, required this.createdAt, required this.updatedAt, @JsonKey(includeFromJson: false, includeToJson: false) this.usageCount = 0, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes = const [], @JsonKey(includeFromJson: false, includeToJson: false)  List<NoteTagModel> noteTags = const []}): _sermonNotes = sermonNotes,_noteTags = noteTags,super._();
  factory _TagModel.fromJson(Map<String, dynamic> json) => _$TagModelFromJson(json);

@override@UuidValueConverter() final  UuidValue id;
@override final  String name;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  int usageCount;
 final  List<SermonNoteModel> _sermonNotes;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> get sermonNotes {
  if (_sermonNotes is EqualUnmodifiableListView) return _sermonNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sermonNotes);
}

 final  List<NoteTagModel> _noteTags;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<NoteTagModel> get noteTags {
  if (_noteTags is EqualUnmodifiableListView) return _noteTags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_noteTags);
}


/// Create a copy of TagModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagModelCopyWith<_TagModel> get copyWith => __$TagModelCopyWithImpl<_TagModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.usageCount, usageCount) || other.usageCount == usageCount)&&const DeepCollectionEquality().equals(other.sermonNotes, _sermonNotes)&&const DeepCollectionEquality().equals(other.noteTags, _noteTags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAt,updatedAt,usageCount,const DeepCollectionEquality().hash(_sermonNotes),const DeepCollectionEquality().hash(_noteTags));
}

@override
String toString() {
    return 'TagModel(id: $id, name: $name, createdAt: $createdAt, updatedAt: $updatedAt, usageCount: $usageCount, sermonNotes: $sermonNotes, noteTags: $noteTags)';
}


}

/// @nodoc
abstract mixin class _$TagModelCopyWith<$Res> implements $TagModelCopyWith<$Res> {
  factory _$TagModelCopyWith(_TagModel value, $Res Function(_TagModel) _then) = __$TagModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue id, String name, DateTime createdAt, DateTime updatedAt,@JsonKey(includeFromJson: false, includeToJson: false) int usageCount,@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> sermonNotes,@JsonKey(includeFromJson: false, includeToJson: false) List<NoteTagModel> noteTags
});




}
/// @nodoc
class __$TagModelCopyWithImpl<$Res>
    implements _$TagModelCopyWith<$Res> {
  __$TagModelCopyWithImpl(this._self, this._then);

  final _TagModel _self;
  final $Res Function(_TagModel) _then;

/// Create a copy of TagModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,Object? usageCount = null,Object? sermonNotes = null,Object? noteTags = null,}) {
  return _then(_TagModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,usageCount: null == usageCount ? _self.usageCount : usageCount // ignore: cast_nullable_to_non_nullable
as int,sermonNotes: null == sermonNotes ? _self._sermonNotes : sermonNotes // ignore: cast_nullable_to_non_nullable
as List<SermonNoteModel>,noteTags: null == noteTags ? _self._noteTags : noteTags // ignore: cast_nullable_to_non_nullable
as List<NoteTagModel>,
  ));
}


}

// dart format on
