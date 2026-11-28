// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'preacher_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PreacherModel {

@UuidValueConverter() UuidValue get id; String get name; DateTime get createdAt; DateTime get updatedAt; String? get churchName; DateTime? get deletedAt;@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> get sermonNotes;
/// Create a copy of PreacherModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreacherModelCopyWith<PreacherModel> get copyWith => _$PreacherModelCopyWithImpl<PreacherModel>(this as PreacherModel, _$identity);

  /// Serializes this PreacherModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PreacherModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PreacherModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.churchName, _this.churchName) || other.churchName == _this.churchName)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&const DeepCollectionEquality().equals(other.sermonNotes, _this.sermonNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PreacherModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAt,_this.updatedAt,_this.churchName,_this.deletedAt,const DeepCollectionEquality().hash(_this.sermonNotes));
}

@override
String toString() {
  final _this = this as PreacherModel;
  return 'PreacherModel(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, churchName: ${_this.churchName}, deletedAt: ${_this.deletedAt}, sermonNotes: ${_this.sermonNotes})';
}


}

/// @nodoc
abstract mixin class $PreacherModelCopyWith<$Res>  {
  factory $PreacherModelCopyWith(PreacherModel value, $Res Function(PreacherModel) _then) = _$PreacherModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue id, String name, DateTime createdAt, DateTime updatedAt, String? churchName, DateTime? deletedAt,@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> sermonNotes
});




}
/// @nodoc
class _$PreacherModelCopyWithImpl<$Res>
    implements $PreacherModelCopyWith<$Res> {
  _$PreacherModelCopyWithImpl(this._self, this._then);

  final PreacherModel _self;
  final $Res Function(PreacherModel) _then;

/// Create a copy of PreacherModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,Object? churchName = freezed,Object? deletedAt = freezed,Object? sermonNotes = null,}) {
  return _then(PreacherModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,churchName: freezed == churchName ? _self.churchName : churchName // ignore: cast_nullable_to_non_nullable
as String?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sermonNotes: null == sermonNotes ? _self.sermonNotes : sermonNotes // ignore: cast_nullable_to_non_nullable
as List<SermonNoteModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [PreacherModel].
extension PreacherModelPatterns on PreacherModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PreacherModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PreacherModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PreacherModel value)  $default,){
final _that = this;
switch (_that) {
case _PreacherModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PreacherModel value)?  $default,){
final _that = this;
switch (_that) {
case _PreacherModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String name,  DateTime createdAt,  DateTime updatedAt,  String? churchName,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PreacherModel() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.churchName,_that.deletedAt,_that.sermonNotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String name,  DateTime createdAt,  DateTime updatedAt,  String? churchName,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes)  $default,) {final _that = this;
switch (_that) {
case _PreacherModel():
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.churchName,_that.deletedAt,_that.sermonNotes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue id,  String name,  DateTime createdAt,  DateTime updatedAt,  String? churchName,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes)?  $default,) {final _that = this;
switch (_that) {
case _PreacherModel() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.churchName,_that.deletedAt,_that.sermonNotes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PreacherModel extends PreacherModel {
  const _PreacherModel({@UuidValueConverter() required this.id, required this.name, required this.createdAt, required this.updatedAt, this.churchName, this.deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes = const []}): _sermonNotes = sermonNotes,super._();
  factory _PreacherModel.fromJson(Map<String, dynamic> json) => _$PreacherModelFromJson(json);

@override@UuidValueConverter() final  UuidValue id;
@override final  String name;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String? churchName;
@override final  DateTime? deletedAt;
 final  List<SermonNoteModel> _sermonNotes;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> get sermonNotes {
  if (_sermonNotes is EqualUnmodifiableListView) return _sermonNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sermonNotes);
}


/// Create a copy of PreacherModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreacherModelCopyWith<_PreacherModel> get copyWith => __$PreacherModelCopyWithImpl<_PreacherModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PreacherModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreacherModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.churchName, churchName) || other.churchName == churchName)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&const DeepCollectionEquality().equals(other.sermonNotes, _sermonNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAt,updatedAt,churchName,deletedAt,const DeepCollectionEquality().hash(_sermonNotes));
}

@override
String toString() {
    return 'PreacherModel(id: $id, name: $name, createdAt: $createdAt, updatedAt: $updatedAt, churchName: $churchName, deletedAt: $deletedAt, sermonNotes: $sermonNotes)';
}


}

/// @nodoc
abstract mixin class _$PreacherModelCopyWith<$Res> implements $PreacherModelCopyWith<$Res> {
  factory _$PreacherModelCopyWith(_PreacherModel value, $Res Function(_PreacherModel) _then) = __$PreacherModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue id, String name, DateTime createdAt, DateTime updatedAt, String? churchName, DateTime? deletedAt,@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> sermonNotes
});




}
/// @nodoc
class __$PreacherModelCopyWithImpl<$Res>
    implements _$PreacherModelCopyWith<$Res> {
  __$PreacherModelCopyWithImpl(this._self, this._then);

  final _PreacherModel _self;
  final $Res Function(_PreacherModel) _then;

/// Create a copy of PreacherModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,Object? churchName = freezed,Object? deletedAt = freezed,Object? sermonNotes = null,}) {
  return _then(_PreacherModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,churchName: freezed == churchName ? _self.churchName : churchName // ignore: cast_nullable_to_non_nullable
as String?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sermonNotes: null == sermonNotes ? _self._sermonNotes : sermonNotes // ignore: cast_nullable_to_non_nullable
as List<SermonNoteModel>,
  ));
}


}

// dart format on
