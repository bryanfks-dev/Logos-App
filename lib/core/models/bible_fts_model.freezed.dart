// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_fts_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BibleFtsModel {

@UuidValueConverter() UuidValue get verseId; String get translation; String get displayRef; String get text;@JsonKey(includeFromJson: false, includeToJson: false) BibleVerseModel? get verse;
/// Create a copy of BibleFtsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleFtsModelCopyWith<BibleFtsModel> get copyWith => _$BibleFtsModelCopyWithImpl<BibleFtsModel>(this as BibleFtsModel, _$identity);

  /// Serializes this BibleFtsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BibleFtsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleFtsModel&&(identical(other.verseId, _this.verseId) || other.verseId == _this.verseId)&&(identical(other.translation, _this.translation) || other.translation == _this.translation)&&(identical(other.displayRef, _this.displayRef) || other.displayRef == _this.displayRef)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.verse, _this.verse) || other.verse == _this.verse));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BibleFtsModel;
  return Object.hash(runtimeType,_this.verseId,_this.translation,_this.displayRef,_this.text,_this.verse);
}

@override
String toString() {
  final _this = this as BibleFtsModel;
  return 'BibleFtsModel(verseId: ${_this.verseId}, translation: ${_this.translation}, displayRef: ${_this.displayRef}, text: ${_this.text}, verse: ${_this.verse})';
}


}

/// @nodoc
abstract mixin class $BibleFtsModelCopyWith<$Res>  {
  factory $BibleFtsModelCopyWith(BibleFtsModel value, $Res Function(BibleFtsModel) _then) = _$BibleFtsModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue verseId, String translation, String displayRef, String text,@JsonKey(includeFromJson: false, includeToJson: false) BibleVerseModel? verse
});


$BibleVerseModelCopyWith<$Res>? get verse;

}
/// @nodoc
class _$BibleFtsModelCopyWithImpl<$Res>
    implements $BibleFtsModelCopyWith<$Res> {
  _$BibleFtsModelCopyWithImpl(this._self, this._then);

  final BibleFtsModel _self;
  final $Res Function(BibleFtsModel) _then;

/// Create a copy of BibleFtsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? verseId = null,Object? translation = null,Object? displayRef = null,Object? text = null,Object? verse = freezed,}) {
  return _then(BibleFtsModel(
verseId: null == verseId ? _self.verseId : verseId // ignore: cast_nullable_to_non_nullable
as UuidValue,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,displayRef: null == displayRef ? _self.displayRef : displayRef // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,verse: freezed == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as BibleVerseModel?,
  ));
}
/// Create a copy of BibleFtsModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleVerseModelCopyWith<$Res>? get verse {
    if (_self.verse == null) {
    return null;
  }

  return $BibleVerseModelCopyWith<$Res>(_self.verse!, (value) {
    return _then(_self.copyWith(verse: value));
  });
}
}


/// Adds pattern-matching-related methods to [BibleFtsModel].
extension BibleFtsModelPatterns on BibleFtsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleFtsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleFtsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleFtsModel value)  $default,){
final _that = this;
switch (_that) {
case _BibleFtsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleFtsModel value)?  $default,){
final _that = this;
switch (_that) {
case _BibleFtsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue verseId,  String translation,  String displayRef,  String text, @JsonKey(includeFromJson: false, includeToJson: false)  BibleVerseModel? verse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleFtsModel() when $default != null:
return $default(_that.verseId,_that.translation,_that.displayRef,_that.text,_that.verse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue verseId,  String translation,  String displayRef,  String text, @JsonKey(includeFromJson: false, includeToJson: false)  BibleVerseModel? verse)  $default,) {final _that = this;
switch (_that) {
case _BibleFtsModel():
return $default(_that.verseId,_that.translation,_that.displayRef,_that.text,_that.verse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue verseId,  String translation,  String displayRef,  String text, @JsonKey(includeFromJson: false, includeToJson: false)  BibleVerseModel? verse)?  $default,) {final _that = this;
switch (_that) {
case _BibleFtsModel() when $default != null:
return $default(_that.verseId,_that.translation,_that.displayRef,_that.text,_that.verse);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleFtsModel extends BibleFtsModel {
  const _BibleFtsModel({@UuidValueConverter() required this.verseId, required this.translation, required this.displayRef, required this.text, @JsonKey(includeFromJson: false, includeToJson: false) this.verse}): super._();
  factory _BibleFtsModel.fromJson(Map<String, dynamic> json) => _$BibleFtsModelFromJson(json);

@override@UuidValueConverter() final  UuidValue verseId;
@override final  String translation;
@override final  String displayRef;
@override final  String text;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  BibleVerseModel? verse;

/// Create a copy of BibleFtsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleFtsModelCopyWith<_BibleFtsModel> get copyWith => __$BibleFtsModelCopyWithImpl<_BibleFtsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleFtsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleFtsModel&&(identical(other.verseId, verseId) || other.verseId == verseId)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.displayRef, displayRef) || other.displayRef == displayRef)&&(identical(other.text, text) || other.text == text)&&(identical(other.verse, verse) || other.verse == verse));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,verseId,translation,displayRef,text,verse);
}

@override
String toString() {
    return 'BibleFtsModel(verseId: $verseId, translation: $translation, displayRef: $displayRef, text: $text, verse: $verse)';
}


}

/// @nodoc
abstract mixin class _$BibleFtsModelCopyWith<$Res> implements $BibleFtsModelCopyWith<$Res> {
  factory _$BibleFtsModelCopyWith(_BibleFtsModel value, $Res Function(_BibleFtsModel) _then) = __$BibleFtsModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue verseId, String translation, String displayRef, String text,@JsonKey(includeFromJson: false, includeToJson: false) BibleVerseModel? verse
});


@override $BibleVerseModelCopyWith<$Res>? get verse;

}
/// @nodoc
class __$BibleFtsModelCopyWithImpl<$Res>
    implements _$BibleFtsModelCopyWith<$Res> {
  __$BibleFtsModelCopyWithImpl(this._self, this._then);

  final _BibleFtsModel _self;
  final $Res Function(_BibleFtsModel) _then;

/// Create a copy of BibleFtsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? verseId = null,Object? translation = null,Object? displayRef = null,Object? text = null,Object? verse = freezed,}) {
  return _then(_BibleFtsModel(
verseId: null == verseId ? _self.verseId : verseId // ignore: cast_nullable_to_non_nullable
as UuidValue,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,displayRef: null == displayRef ? _self.displayRef : displayRef // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,verse: freezed == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as BibleVerseModel?,
  ));
}

/// Create a copy of BibleFtsModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleVerseModelCopyWith<$Res>? get verse {
    if (_self.verse == null) {
    return null;
  }

  return $BibleVerseModelCopyWith<$Res>(_self.verse!, (value) {
    return _then(_self.copyWith(verse: value));
  });
}
}

// dart format on
