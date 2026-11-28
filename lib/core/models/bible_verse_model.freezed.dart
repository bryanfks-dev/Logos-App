// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bible_verse_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BibleVerseModel {

@UuidValueConverter() UuidValue get id; String get translation; int get bookId; String get bookName; int get chapter; int get verse; String get text; DateTime get createdAt; DateTime get updatedAt;@JsonKey(includeFromJson: false, includeToJson: false) BibleFtsModel? get bibleFts;
/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BibleVerseModelCopyWith<BibleVerseModel> get copyWith => _$BibleVerseModelCopyWithImpl<BibleVerseModel>(this as BibleVerseModel, _$identity);

  /// Serializes this BibleVerseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BibleVerseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BibleVerseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.translation, _this.translation) || other.translation == _this.translation)&&(identical(other.bookId, _this.bookId) || other.bookId == _this.bookId)&&(identical(other.bookName, _this.bookName) || other.bookName == _this.bookName)&&(identical(other.chapter, _this.chapter) || other.chapter == _this.chapter)&&(identical(other.verse, _this.verse) || other.verse == _this.verse)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.bibleFts, _this.bibleFts) || other.bibleFts == _this.bibleFts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BibleVerseModel;
  return Object.hash(runtimeType,_this.id,_this.translation,_this.bookId,_this.bookName,_this.chapter,_this.verse,_this.text,_this.createdAt,_this.updatedAt,_this.bibleFts);
}

@override
String toString() {
  final _this = this as BibleVerseModel;
  return 'BibleVerseModel(id: ${_this.id}, translation: ${_this.translation}, bookId: ${_this.bookId}, bookName: ${_this.bookName}, chapter: ${_this.chapter}, verse: ${_this.verse}, text: ${_this.text}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, bibleFts: ${_this.bibleFts})';
}


}

/// @nodoc
abstract mixin class $BibleVerseModelCopyWith<$Res>  {
  factory $BibleVerseModelCopyWith(BibleVerseModel value, $Res Function(BibleVerseModel) _then) = _$BibleVerseModelCopyWithImpl;
@useResult
$Res call({
@UuidValueConverter() UuidValue id, String translation, int bookId, String bookName, int chapter, int verse, String text, DateTime createdAt, DateTime updatedAt,@JsonKey(includeFromJson: false, includeToJson: false) BibleFtsModel? bibleFts
});


$BibleFtsModelCopyWith<$Res>? get bibleFts;

}
/// @nodoc
class _$BibleVerseModelCopyWithImpl<$Res>
    implements $BibleVerseModelCopyWith<$Res> {
  _$BibleVerseModelCopyWithImpl(this._self, this._then);

  final BibleVerseModel _self;
  final $Res Function(BibleVerseModel) _then;

/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? translation = null,Object? bookId = null,Object? bookName = null,Object? chapter = null,Object? verse = null,Object? text = null,Object? createdAt = null,Object? updatedAt = null,Object? bibleFts = freezed,}) {
  return _then(BibleVerseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,bookId: null == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as int,bookName: null == bookName ? _self.bookName : bookName // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,verse: null == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,bibleFts: freezed == bibleFts ? _self.bibleFts : bibleFts // ignore: cast_nullable_to_non_nullable
as BibleFtsModel?,
  ));
}
/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleFtsModelCopyWith<$Res>? get bibleFts {
    if (_self.bibleFts == null) {
    return null;
  }

  return $BibleFtsModelCopyWith<$Res>(_self.bibleFts!, (value) {
    return _then(_self.copyWith(bibleFts: value));
  });
}
}


/// Adds pattern-matching-related methods to [BibleVerseModel].
extension BibleVerseModelPatterns on BibleVerseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BibleVerseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BibleVerseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BibleVerseModel value)  $default,){
final _that = this;
switch (_that) {
case _BibleVerseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BibleVerseModel value)?  $default,){
final _that = this;
switch (_that) {
case _BibleVerseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String translation,  int bookId,  String bookName,  int chapter,  int verse,  String text,  DateTime createdAt,  DateTime updatedAt, @JsonKey(includeFromJson: false, includeToJson: false)  BibleFtsModel? bibleFts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BibleVerseModel() when $default != null:
return $default(_that.id,_that.translation,_that.bookId,_that.bookName,_that.chapter,_that.verse,_that.text,_that.createdAt,_that.updatedAt,_that.bibleFts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@UuidValueConverter()  UuidValue id,  String translation,  int bookId,  String bookName,  int chapter,  int verse,  String text,  DateTime createdAt,  DateTime updatedAt, @JsonKey(includeFromJson: false, includeToJson: false)  BibleFtsModel? bibleFts)  $default,) {final _that = this;
switch (_that) {
case _BibleVerseModel():
return $default(_that.id,_that.translation,_that.bookId,_that.bookName,_that.chapter,_that.verse,_that.text,_that.createdAt,_that.updatedAt,_that.bibleFts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@UuidValueConverter()  UuidValue id,  String translation,  int bookId,  String bookName,  int chapter,  int verse,  String text,  DateTime createdAt,  DateTime updatedAt, @JsonKey(includeFromJson: false, includeToJson: false)  BibleFtsModel? bibleFts)?  $default,) {final _that = this;
switch (_that) {
case _BibleVerseModel() when $default != null:
return $default(_that.id,_that.translation,_that.bookId,_that.bookName,_that.chapter,_that.verse,_that.text,_that.createdAt,_that.updatedAt,_that.bibleFts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BibleVerseModel extends BibleVerseModel {
  const _BibleVerseModel({@UuidValueConverter() required this.id, required this.translation, required this.bookId, required this.bookName, required this.chapter, required this.verse, required this.text, required this.createdAt, required this.updatedAt, @JsonKey(includeFromJson: false, includeToJson: false) this.bibleFts}): super._();
  factory _BibleVerseModel.fromJson(Map<String, dynamic> json) => _$BibleVerseModelFromJson(json);

@override@UuidValueConverter() final  UuidValue id;
@override final  String translation;
@override final  int bookId;
@override final  String bookName;
@override final  int chapter;
@override final  int verse;
@override final  String text;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  BibleFtsModel? bibleFts;

/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BibleVerseModelCopyWith<_BibleVerseModel> get copyWith => __$BibleVerseModelCopyWithImpl<_BibleVerseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BibleVerseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BibleVerseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.translation, translation) || other.translation == translation)&&(identical(other.bookId, bookId) || other.bookId == bookId)&&(identical(other.bookName, bookName) || other.bookName == bookName)&&(identical(other.chapter, chapter) || other.chapter == chapter)&&(identical(other.verse, verse) || other.verse == verse)&&(identical(other.text, text) || other.text == text)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.bibleFts, bibleFts) || other.bibleFts == bibleFts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,translation,bookId,bookName,chapter,verse,text,createdAt,updatedAt,bibleFts);
}

@override
String toString() {
    return 'BibleVerseModel(id: $id, translation: $translation, bookId: $bookId, bookName: $bookName, chapter: $chapter, verse: $verse, text: $text, createdAt: $createdAt, updatedAt: $updatedAt, bibleFts: $bibleFts)';
}


}

/// @nodoc
abstract mixin class _$BibleVerseModelCopyWith<$Res> implements $BibleVerseModelCopyWith<$Res> {
  factory _$BibleVerseModelCopyWith(_BibleVerseModel value, $Res Function(_BibleVerseModel) _then) = __$BibleVerseModelCopyWithImpl;
@override @useResult
$Res call({
@UuidValueConverter() UuidValue id, String translation, int bookId, String bookName, int chapter, int verse, String text, DateTime createdAt, DateTime updatedAt,@JsonKey(includeFromJson: false, includeToJson: false) BibleFtsModel? bibleFts
});


@override $BibleFtsModelCopyWith<$Res>? get bibleFts;

}
/// @nodoc
class __$BibleVerseModelCopyWithImpl<$Res>
    implements _$BibleVerseModelCopyWith<$Res> {
  __$BibleVerseModelCopyWithImpl(this._self, this._then);

  final _BibleVerseModel _self;
  final $Res Function(_BibleVerseModel) _then;

/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? translation = null,Object? bookId = null,Object? bookName = null,Object? chapter = null,Object? verse = null,Object? text = null,Object? createdAt = null,Object? updatedAt = null,Object? bibleFts = freezed,}) {
  return _then(_BibleVerseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UuidValue,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,bookId: null == bookId ? _self.bookId : bookId // ignore: cast_nullable_to_non_nullable
as int,bookName: null == bookName ? _self.bookName : bookName // ignore: cast_nullable_to_non_nullable
as String,chapter: null == chapter ? _self.chapter : chapter // ignore: cast_nullable_to_non_nullable
as int,verse: null == verse ? _self.verse : verse // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,bibleFts: freezed == bibleFts ? _self.bibleFts : bibleFts // ignore: cast_nullable_to_non_nullable
as BibleFtsModel?,
  ));
}

/// Create a copy of BibleVerseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BibleFtsModelCopyWith<$Res>? get bibleFts {
    if (_self.bibleFts == null) {
    return null;
  }

  return $BibleFtsModelCopyWith<$Res>(_self.bibleFts!, (value) {
    return _then(_self.copyWith(bibleFts: value));
  });
}
}

// dart format on
