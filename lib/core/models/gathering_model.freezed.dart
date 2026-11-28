// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gathering_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GatheringModel {

@UuidValueConverter() UuidValue get id; String get name; DateTime get createdAt; DateTime get updatedAt; String? get colorHex; int get sortOrder; DateTime? get deletedAt;@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> get sermonNotes;
/// Create a copy of GatheringModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GatheringModelCopyWith<GatheringModel> get copyWith => _$GatheringModelCopyWithImpl<GatheringModel>(this as GatheringModel, _$identity);

  /// Serializes this GatheringModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GatheringModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GatheringModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.colorHex, _this.colorHex) || other.colorHex == _this.colorHex)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&const DeepCollectionEquality().equals(other.sermonNotes, _this.sermonNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GatheringModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.createdAt,_this.updatedAt,_this.colorHex,_this.sortOrder,_this.deletedAt,const DeepCollectionEquality().hash(_this.sermonNotes));
}

@override
String toString() {
  final _this = this as GatheringModel;
  return 'GatheringModel(id: ${_this.id}, name: ${_this.name}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, colorHex: ${_this.colorHex}, sortOrder: ${_this.sortOrder}, deletedAt: ${_this.deletedAt}, sermonNotes: ${_this.sermonNotes})';
}


}

/// @nodoc
abstract mixin class $GatheringModelCopyWith<$Res>  {
  factory $GatheringModelCopyWith(GatheringModel value, $Res Function(GatheringModel) _then) = _$GatheringModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue id, String name, DateTime createdAt, DateTime updatedAt, String? colorHex, int sortOrder, DateTime? deletedAt,@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> sermonNotes
});




}
/// @nodoc
class _$GatheringModelCopyWithImpl<$Res>
    implements $GatheringModelCopyWith<$Res> {
  _$GatheringModelCopyWithImpl(this._self, this._then);

  final GatheringModel _self;
  final $Res Function(GatheringModel) _then;

/// Create a copy of GatheringModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,Object? colorHex = freezed,Object? sortOrder = null,Object? deletedAt = freezed,Object? sermonNotes = null,}) {
  return _then(GatheringModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sermonNotes: null == sermonNotes ? _self.sermonNotes : sermonNotes // ignore: cast_nullable_to_non_nullable
as List<SermonNoteModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [GatheringModel].
extension GatheringModelPatterns on GatheringModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GatheringModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GatheringModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GatheringModel value)  $default,){
final _that = this;
switch (_that) {
case _GatheringModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GatheringModel value)?  $default,){
final _that = this;
switch (_that) {
case _GatheringModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String name,  DateTime createdAt,  DateTime updatedAt,  String? colorHex,  int sortOrder,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GatheringModel() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.colorHex,_that.sortOrder,_that.deletedAt,_that.sermonNotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String name,  DateTime createdAt,  DateTime updatedAt,  String? colorHex,  int sortOrder,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes)  $default,) {final _that = this;
switch (_that) {
case _GatheringModel():
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.colorHex,_that.sortOrder,_that.deletedAt,_that.sermonNotes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue id,  String name,  DateTime createdAt,  DateTime updatedAt,  String? colorHex,  int sortOrder,  DateTime? deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes)?  $default,) {final _that = this;
switch (_that) {
case _GatheringModel() when $default != null:
return $default(_that.id,_that.name,_that.createdAt,_that.updatedAt,_that.colorHex,_that.sortOrder,_that.deletedAt,_that.sermonNotes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GatheringModel extends GatheringModel {
  const _GatheringModel({@UuidValueConverter() required this.id, required this.name, required this.createdAt, required this.updatedAt, this.colorHex, this.sortOrder = 0, this.deletedAt, @JsonKey(includeFromJson: false, includeToJson: false)  List<SermonNoteModel> sermonNotes = const []}): _sermonNotes = sermonNotes,super._();
  factory _GatheringModel.fromJson(Map<String, dynamic> json) => _$GatheringModelFromJson(json);

@override@UuidValueConverter() final  UuidValue id;
@override final  String name;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String? colorHex;
@override@JsonKey() final  int sortOrder;
@override final  DateTime? deletedAt;
 final  List<SermonNoteModel> _sermonNotes;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> get sermonNotes {
  if (_sermonNotes is EqualUnmodifiableListView) return _sermonNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sermonNotes);
}


/// Create a copy of GatheringModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GatheringModelCopyWith<_GatheringModel> get copyWith => __$GatheringModelCopyWithImpl<_GatheringModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GatheringModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GatheringModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&const DeepCollectionEquality().equals(other.sermonNotes, _sermonNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,createdAt,updatedAt,colorHex,sortOrder,deletedAt,const DeepCollectionEquality().hash(_sermonNotes));
}

@override
String toString() {
    return 'GatheringModel(id: $id, name: $name, createdAt: $createdAt, updatedAt: $updatedAt, colorHex: $colorHex, sortOrder: $sortOrder, deletedAt: $deletedAt, sermonNotes: $sermonNotes)';
}


}

/// @nodoc
abstract mixin class _$GatheringModelCopyWith<$Res> implements $GatheringModelCopyWith<$Res> {
  factory _$GatheringModelCopyWith(_GatheringModel value, $Res Function(_GatheringModel) _then) = __$GatheringModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue id, String name, DateTime createdAt, DateTime updatedAt, String? colorHex, int sortOrder, DateTime? deletedAt,@JsonKey(includeFromJson: false, includeToJson: false) List<SermonNoteModel> sermonNotes
});




}
/// @nodoc
class __$GatheringModelCopyWithImpl<$Res>
    implements _$GatheringModelCopyWith<$Res> {
  __$GatheringModelCopyWithImpl(this._self, this._then);

  final _GatheringModel _self;
  final $Res Function(_GatheringModel) _then;

/// Create a copy of GatheringModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? createdAt = null,Object? updatedAt = null,Object? colorHex = freezed,Object? sortOrder = null,Object? deletedAt = freezed,Object? sermonNotes = null,}) {
  return _then(_GatheringModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,colorHex: freezed == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sermonNotes: null == sermonNotes ? _self._sermonNotes : sermonNotes // ignore: cast_nullable_to_non_nullable
as List<SermonNoteModel>,
  ));
}


}

// dart format on
