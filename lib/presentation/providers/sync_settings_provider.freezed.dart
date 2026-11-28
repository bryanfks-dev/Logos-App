// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_settings_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncSettingsState {

 bool get isSynced; bool get isSyncing; bool get autoSyncOverVpn; bool get hasSyncedManually;
/// Create a copy of SyncSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncSettingsStateCopyWith<SyncSettingsState> get copyWith => _$SyncSettingsStateCopyWithImpl<SyncSettingsState>(this as SyncSettingsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncSettingsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncSettingsState&&(identical(other.isSynced, _this.isSynced) || other.isSynced == _this.isSynced)&&(identical(other.isSyncing, _this.isSyncing) || other.isSyncing == _this.isSyncing)&&(identical(other.autoSyncOverVpn, _this.autoSyncOverVpn) || other.autoSyncOverVpn == _this.autoSyncOverVpn)&&(identical(other.hasSyncedManually, _this.hasSyncedManually) || other.hasSyncedManually == _this.hasSyncedManually));
}


@override
int get hashCode {
  final _this = this as SyncSettingsState;
  return Object.hash(runtimeType,_this.isSynced,_this.isSyncing,_this.autoSyncOverVpn,_this.hasSyncedManually);
}

@override
String toString() {
  final _this = this as SyncSettingsState;
  return 'SyncSettingsState(isSynced: ${_this.isSynced}, isSyncing: ${_this.isSyncing}, autoSyncOverVpn: ${_this.autoSyncOverVpn}, hasSyncedManually: ${_this.hasSyncedManually})';
}


}

/// @nodoc
abstract mixin class $SyncSettingsStateCopyWith<$Res>  {
  factory $SyncSettingsStateCopyWith(SyncSettingsState value, $Res Function(SyncSettingsState) _then) = _$SyncSettingsStateCopyWithImpl;
@useResult
$Res call({
 bool isSynced, bool isSyncing, bool autoSyncOverVpn, bool hasSyncedManually
});




}
/// @nodoc
class _$SyncSettingsStateCopyWithImpl<$Res>
    implements $SyncSettingsStateCopyWith<$Res> {
  _$SyncSettingsStateCopyWithImpl(this._self, this._then);

  final SyncSettingsState _self;
  final $Res Function(SyncSettingsState) _then;

/// Create a copy of SyncSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isSynced = null,Object? isSyncing = null,Object? autoSyncOverVpn = null,Object? hasSyncedManually = null,}) {
  return _then(SyncSettingsState(
isSynced: null == isSynced ? _self.isSynced : isSynced // ignore: cast_nullable_to_non_nullable
as bool,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,autoSyncOverVpn: null == autoSyncOverVpn ? _self.autoSyncOverVpn : autoSyncOverVpn // ignore: cast_nullable_to_non_nullable
as bool,hasSyncedManually: null == hasSyncedManually ? _self.hasSyncedManually : hasSyncedManually // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncSettingsState].
extension SyncSettingsStatePatterns on SyncSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncSettingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncSettingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncSettingsState value)  $default,){
final _that = this;
switch (_that) {
case _SyncSettingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncSettingsState value)?  $default,){
final _that = this;
switch (_that) {
case _SyncSettingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isSynced,  bool isSyncing,  bool autoSyncOverVpn,  bool hasSyncedManually)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncSettingsState() when $default != null:
return $default(_that.isSynced,_that.isSyncing,_that.autoSyncOverVpn,_that.hasSyncedManually);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isSynced,  bool isSyncing,  bool autoSyncOverVpn,  bool hasSyncedManually)  $default,) {final _that = this;
switch (_that) {
case _SyncSettingsState():
return $default(_that.isSynced,_that.isSyncing,_that.autoSyncOverVpn,_that.hasSyncedManually);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isSynced,  bool isSyncing,  bool autoSyncOverVpn,  bool hasSyncedManually)?  $default,) {final _that = this;
switch (_that) {
case _SyncSettingsState() when $default != null:
return $default(_that.isSynced,_that.isSyncing,_that.autoSyncOverVpn,_that.hasSyncedManually);case _:
  return null;

}
}

}

/// @nodoc


class _SyncSettingsState extends SyncSettingsState {
  const _SyncSettingsState({this.isSynced = true, this.isSyncing = false, this.autoSyncOverVpn = false, this.hasSyncedManually = false}): super._();
  

@override@JsonKey() final  bool isSynced;
@override@JsonKey() final  bool isSyncing;
@override@JsonKey() final  bool autoSyncOverVpn;
@override@JsonKey() final  bool hasSyncedManually;

/// Create a copy of SyncSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncSettingsStateCopyWith<_SyncSettingsState> get copyWith => __$SyncSettingsStateCopyWithImpl<_SyncSettingsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncSettingsState&&(identical(other.isSynced, isSynced) || other.isSynced == isSynced)&&(identical(other.isSyncing, isSyncing) || other.isSyncing == isSyncing)&&(identical(other.autoSyncOverVpn, autoSyncOverVpn) || other.autoSyncOverVpn == autoSyncOverVpn)&&(identical(other.hasSyncedManually, hasSyncedManually) || other.hasSyncedManually == hasSyncedManually));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isSynced,isSyncing,autoSyncOverVpn,hasSyncedManually);
}

@override
String toString() {
    return 'SyncSettingsState(isSynced: $isSynced, isSyncing: $isSyncing, autoSyncOverVpn: $autoSyncOverVpn, hasSyncedManually: $hasSyncedManually)';
}


}

/// @nodoc
abstract mixin class _$SyncSettingsStateCopyWith<$Res> implements $SyncSettingsStateCopyWith<$Res> {
  factory _$SyncSettingsStateCopyWith(_SyncSettingsState value, $Res Function(_SyncSettingsState) _then) = __$SyncSettingsStateCopyWithImpl;
@override @useResult
$Res call({
 bool isSynced, bool isSyncing, bool autoSyncOverVpn, bool hasSyncedManually
});




}
/// @nodoc
class __$SyncSettingsStateCopyWithImpl<$Res>
    implements _$SyncSettingsStateCopyWith<$Res> {
  __$SyncSettingsStateCopyWithImpl(this._self, this._then);

  final _SyncSettingsState _self;
  final $Res Function(_SyncSettingsState) _then;

/// Create a copy of SyncSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isSynced = null,Object? isSyncing = null,Object? autoSyncOverVpn = null,Object? hasSyncedManually = null,}) {
  return _then(_SyncSettingsState(
isSynced: null == isSynced ? _self.isSynced : isSynced // ignore: cast_nullable_to_non_nullable
as bool,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,autoSyncOverVpn: null == autoSyncOverVpn ? _self.autoSyncOverVpn : autoSyncOverVpn // ignore: cast_nullable_to_non_nullable
as bool,hasSyncedManually: null == hasSyncedManually ? _self.hasSyncedManually : hasSyncedManually // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
