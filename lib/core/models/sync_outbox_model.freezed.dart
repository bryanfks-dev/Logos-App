// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_outbox_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncOutboxModel {

@UuidValueConverter() UuidValue get id; String get entityType;@UuidValueConverter() UuidValue get entityId; String get operation; DateTime get queuedAt; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of SyncOutboxModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncOutboxModelCopyWith<SyncOutboxModel> get copyWith => _$SyncOutboxModelCopyWithImpl<SyncOutboxModel>(this as SyncOutboxModel, _$identity);

  /// Serializes this SyncOutboxModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncOutboxModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncOutboxModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.entityType, _this.entityType) || other.entityType == _this.entityType)&&(identical(other.entityId, _this.entityId) || other.entityId == _this.entityId)&&(identical(other.operation, _this.operation) || other.operation == _this.operation)&&(identical(other.queuedAt, _this.queuedAt) || other.queuedAt == _this.queuedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncOutboxModel;
  return Object.hash(runtimeType,_this.id,_this.entityType,_this.entityId,_this.operation,_this.queuedAt,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as SyncOutboxModel;
  return 'SyncOutboxModel(id: ${_this.id}, entityType: ${_this.entityType}, entityId: ${_this.entityId}, operation: ${_this.operation}, queuedAt: ${_this.queuedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SyncOutboxModelCopyWith<$Res>  {
  factory $SyncOutboxModelCopyWith(SyncOutboxModel value, $Res Function(SyncOutboxModel) _then) = _$SyncOutboxModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue id, String entityType,@UuidValueConverter() UuidValue entityId, String operation, DateTime queuedAt, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$SyncOutboxModelCopyWithImpl<$Res>
    implements $SyncOutboxModelCopyWith<$Res> {
  _$SyncOutboxModelCopyWithImpl(this._self, this._then);

  final SyncOutboxModel _self;
  final $Res Function(SyncOutboxModel) _then;

/// Create a copy of SyncOutboxModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? entityType = null,Object? entityId = null,Object? operation = null,Object? queuedAt = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(SyncOutboxModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as UuidValue,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String,queuedAt: null == queuedAt ? _self.queuedAt : queuedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncOutboxModel].
extension SyncOutboxModelPatterns on SyncOutboxModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncOutboxModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncOutboxModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncOutboxModel value)  $default,){
final _that = this;
switch (_that) {
case _SyncOutboxModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncOutboxModel value)?  $default,){
final _that = this;
switch (_that) {
case _SyncOutboxModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String entityType, @UuidValueConverter()  UuidValue entityId,  String operation,  DateTime queuedAt,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncOutboxModel() when $default != null:
return $default(_that.id,_that.entityType,_that.entityId,_that.operation,_that.queuedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String entityType, @UuidValueConverter()  UuidValue entityId,  String operation,  DateTime queuedAt,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SyncOutboxModel():
return $default(_that.id,_that.entityType,_that.entityId,_that.operation,_that.queuedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue id,  String entityType, @UuidValueConverter()  UuidValue entityId,  String operation,  DateTime queuedAt,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SyncOutboxModel() when $default != null:
return $default(_that.id,_that.entityType,_that.entityId,_that.operation,_that.queuedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncOutboxModel extends SyncOutboxModel {
  const _SyncOutboxModel({@UuidValueConverter() required this.id, required this.entityType, @UuidValueConverter() required this.entityId, required this.operation, required this.queuedAt, required this.createdAt, required this.updatedAt}): super._();
  factory _SyncOutboxModel.fromJson(Map<String, dynamic> json) => _$SyncOutboxModelFromJson(json);

@override@UuidValueConverter() final  UuidValue id;
@override final  String entityType;
@override@UuidValueConverter() final  UuidValue entityId;
@override final  String operation;
@override final  DateTime queuedAt;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of SyncOutboxModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncOutboxModelCopyWith<_SyncOutboxModel> get copyWith => __$SyncOutboxModelCopyWithImpl<_SyncOutboxModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncOutboxModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncOutboxModel&&(identical(other.id, id) || other.id == id)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.operation, operation) || other.operation == operation)&&(identical(other.queuedAt, queuedAt) || other.queuedAt == queuedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,entityType,entityId,operation,queuedAt,createdAt,updatedAt);
}

@override
String toString() {
    return 'SyncOutboxModel(id: $id, entityType: $entityType, entityId: $entityId, operation: $operation, queuedAt: $queuedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SyncOutboxModelCopyWith<$Res> implements $SyncOutboxModelCopyWith<$Res> {
  factory _$SyncOutboxModelCopyWith(_SyncOutboxModel value, $Res Function(_SyncOutboxModel) _then) = __$SyncOutboxModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue id, String entityType,@UuidValueConverter() UuidValue entityId, String operation, DateTime queuedAt, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$SyncOutboxModelCopyWithImpl<$Res>
    implements _$SyncOutboxModelCopyWith<$Res> {
  __$SyncOutboxModelCopyWithImpl(this._self, this._then);

  final _SyncOutboxModel _self;
  final $Res Function(_SyncOutboxModel) _then;

/// Create a copy of SyncOutboxModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? entityType = null,Object? entityId = null,Object? operation = null,Object? queuedAt = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_SyncOutboxModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as UuidValue,operation: null == operation ? _self.operation : operation // ignore: cast_nullable_to_non_nullable
as String,queuedAt: null == queuedAt ? _self.queuedAt : queuedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
