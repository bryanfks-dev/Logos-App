// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scripture_verse_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScriptureVerseModel {

 String get book; int get chapter; int get verse; Map<String, String> get textsByTranslation; bool get isAvailableOffline;
/// Create a copy of ScriptureVerseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScriptureVerseModelCopyWith<ScriptureVerseModel> get copyWith => _$ScriptureVerseModelCopyWithImpl<ScriptureVerseModel>(this as ScriptureVerseModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScriptureVerseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScriptureVerseModel&&(identical(other.book, _this.book) || other.book == _this.book)&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.verse, _this.verse) || other.verse == _this.verse)&&const DeepCollectionEquality().equals(other.textsByTranslation, _this.textsByTranslation)&&(identical(other.isAvailableOffline, _this.isAvailableOffline) || other.isAvailableOffline == _this.isAvailableOffline));
}


@override
int get hashCode {
  final _this = this as ScriptureVerseModel;
  return Object.hash(runtimeType,_this.book,_this.chapter,_this.verse,const DeepCollectionEquality().hash(_this.textsByTranslation),_this.isAvailableOffline);
}

@override
String toString() {
  final _this = this as ScriptureVerseModel;
  return 'ScriptureVerseModel(book: ${_this.book}, chapter: ${_this.chapter}, verse: ${_this.verse}, textsByTranslation: ${_this.textsByTranslation}, isAvailableOffline: ${_this.isAvailableOffline})';
}


}

/// @nodoc
abstract mixin class $ScriptureVerseModelCopyWith<$Res>  {
  factory $ScriptureVerseModelCopyWith(ScriptureVerseModel value, $Res Function(ScriptureVerseModel) _then) = _$ScriptureVerseModelCopyWithImpl;
@useResult
$Res call({
 String book, int chapter, int verse, Map<String, String> textsByTranslation, bool isAvailableOffline
});




}
/// @nodoc
class _$ScriptureVerseModelCopyWithImpl<$Res>
    implements $ScriptureVerseModelCopyWith<$Res> {
  _$ScriptureVerseModelCopyWithImpl(this._self, this._then);

  final ScriptureVerseModel _self;
  final $Res Function(ScriptureVerseModel) _then;

/// Create a copy of ScriptureVerseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? book = null,Object? chapter = null,Object? verse = null,Object? textsByTranslation = null,Object? isAvailableOffline = null,}) {
  return _then(ScriptureVerseModel(
book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,verse: null == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int,textsByTranslation: null == textsByTranslation ? _self.textsByTranslation : textsByTranslation // ignore: cast_nullable_to_non_nullable
as Map<String, String>,isAvailableOffline: null == isAvailableOffline ? _self.isAvailableOffline : isAvailableOffline // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ScriptureVerseModel].
extension ScriptureVerseModelPatterns on ScriptureVerseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScriptureVerseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScriptureVerseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScriptureVerseModel value)  $default,){
final _that = this;
switch (_that) {
case _ScriptureVerseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScriptureVerseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ScriptureVerseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String book,  int chapter,  int verse,  Map<String, String> textsByTranslation,  bool isAvailableOffline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScriptureVerseModel() when $default != null:
return $default(_that.book,_that.chapter,_that.verse,_that.textsByTranslation,_that.isAvailableOffline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String book,  int chapter,  int verse,  Map<String, String> textsByTranslation,  bool isAvailableOffline)  $default,) {final _that = this;
switch (_that) {
case _ScriptureVerseModel():
return $default(_that.book,_that.chapter,_that.verse,_that.textsByTranslation,_that.isAvailableOffline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String book,  int chapter,  int verse,  Map<String, String> textsByTranslation,  bool isAvailableOffline)?  $default,) {final _that = this;
switch (_that) {
case _ScriptureVerseModel() when $default != null:
return $default(_that.book,_that.chapter,_that.verse,_that.textsByTranslation,_that.isAvailableOffline);case _:
  return null;

}
}

}

/// @nodoc


class _ScriptureVerseModel extends ScriptureVerseModel {
  const _ScriptureVerseModel({required this.book, required this.chapter, required this.verse, required  Map<String, String> textsByTranslation, this.isAvailableOffline = true}): _textsByTranslation = textsByTranslation,super._();
  

@override final  String book;
@override final  int chapter;
@override final  int verse;
 final  Map<String, String> _textsByTranslation;
@override Map<String, String> get textsByTranslation {
  if (_textsByTranslation is EqualUnmodifiableMapView) return _textsByTranslation;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_textsByTranslation);
}

@override@JsonKey() final  bool isAvailableOffline;

/// Create a copy of ScriptureVerseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScriptureVerseModelCopyWith<_ScriptureVerseModel> get copyWith => __$ScriptureVerseModelCopyWithImpl<_ScriptureVerseModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScriptureVerseModel&&(identical(other.book, book) || other.book == book)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.verse, verse) || other.verse == verse)&&const DeepCollectionEquality().equals(other.textsByTranslation, _textsByTranslation)&&(identical(other.isAvailableOffline, isAvailableOffline) || other.isAvailableOffline == isAvailableOffline));
}


@override
int get hashCode {
    return Object.hash(runtimeType,book,chapter,verse,const DeepCollectionEquality().hash(_textsByTranslation),isAvailableOffline);
}

@override
String toString() {
    return 'ScriptureVerseModel(book: $book, chapter: $chapter, verse: $verse, textsByTranslation: $textsByTranslation, isAvailableOffline: $isAvailableOffline)';
}


}

/// @nodoc
abstract mixin class _$ScriptureVerseModelCopyWith<$Res> implements $ScriptureVerseModelCopyWith<$Res> {
  factory _$ScriptureVerseModelCopyWith(_ScriptureVerseModel value, $Res Function(_ScriptureVerseModel) _then) = __$ScriptureVerseModelCopyWithImpl;
@override @useResult
$Res call({
 String book, int chapter, int verse, Map<String, String> textsByTranslation, bool isAvailableOffline
});




}
/// @nodoc
class __$ScriptureVerseModelCopyWithImpl<$Res>
    implements _$ScriptureVerseModelCopyWith<$Res> {
  __$ScriptureVerseModelCopyWithImpl(this._self, this._then);

  final _ScriptureVerseModel _self;
  final $Res Function(_ScriptureVerseModel) _then;

/// Create a copy of ScriptureVerseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? book = null,Object? chapter = null,Object? verse = null,Object? textsByTranslation = null,Object? isAvailableOffline = null,}) {
  return _then(_ScriptureVerseModel(
book: null == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,verse: null == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int,textsByTranslation: null == textsByTranslation ? _self._textsByTranslation : textsByTranslation // ignore: cast_nullable_to_non_nullable
as Map<String, String>,isAvailableOffline: null == isAvailableOffline ? _self.isAvailableOffline : isAvailableOffline // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
