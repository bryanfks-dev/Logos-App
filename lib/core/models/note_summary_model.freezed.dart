// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoteSummaryModel {

 String get id; String get title; String get dateLabel; String get speaker; String get excerpt; List<String> get scriptureReferences; String? get series; String? get category; String? get book; bool get isRecent;
/// Create a copy of NoteSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteSummaryModelCopyWith<NoteSummaryModel> get copyWith => _$NoteSummaryModelCopyWithImpl<NoteSummaryModel>(this as NoteSummaryModel, _$identity);

  /// Serializes this NoteSummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteSummaryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteSummaryModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.dateLabel, _this.dateLabel) || other.dateLabel == _this.dateLabel)&&(identical(other.speaker, _this.speaker) || other.speaker == _this.speaker)&&(identical(other.excerpt, _this.excerpt) || other.excerpt == _this.excerpt)&&const DeepCollectionEquality().equals(other.scriptureReferences, _this.scriptureReferences)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.book, _this.book) || other.book == _this.book)&&(identical(other.isRecent, _this.isRecent) || other.isRecent == _this.isRecent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteSummaryModel;
  return Object.hash(runtimeType,_this.id,_this.title,_this.dateLabel,_this.speaker,_this.excerpt,const DeepCollectionEquality().hash(_this.scriptureReferences),_this.series,_this.category,_this.book,_this.isRecent);
}

@override
String toString() {
  final _this = this as NoteSummaryModel;
  return 'NoteSummaryModel(id: ${_this.id}, title: ${_this.title}, dateLabel: ${_this.dateLabel}, speaker: ${_this.speaker}, excerpt: ${_this.excerpt}, scriptureReferences: ${_this.scriptureReferences}, series: ${_this.series}, category: ${_this.category}, book: ${_this.book}, isRecent: ${_this.isRecent})';
}


}

/// @nodoc
abstract mixin class $NoteSummaryModelCopyWith<$Res>  {
  factory $NoteSummaryModelCopyWith(NoteSummaryModel value, $Res Function(NoteSummaryModel) _then) = _$NoteSummaryModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String dateLabel, String speaker, String excerpt, List<String> scriptureReferences, String? series, String? category, String? book, bool isRecent
});




}
/// @nodoc
class _$NoteSummaryModelCopyWithImpl<$Res>
    implements $NoteSummaryModelCopyWith<$Res> {
  _$NoteSummaryModelCopyWithImpl(this._self, this._then);

  final NoteSummaryModel _self;
  final $Res Function(NoteSummaryModel) _then;

/// Create a copy of NoteSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? dateLabel = null,Object? speaker = null,Object? excerpt = null,Object? scriptureReferences = null,Object? series = freezed,Object? category = freezed,Object? book = freezed,Object? isRecent = null,}) {
  return _then(NoteSummaryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,speaker: null == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String,excerpt: null == excerpt ? _self.excerpt : excerpt // ignore: cast_nullable_to_non_nullable
as String,scriptureReferences: null == scriptureReferences ? _self.scriptureReferences : scriptureReferences // ignore: cast_nullable_to_non_nullable
as List<String>,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,isRecent: null == isRecent ? _self.isRecent : isRecent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteSummaryModel].
extension NoteSummaryModelPatterns on NoteSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _NoteSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoteSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String dateLabel,  String speaker,  String excerpt,  List<String> scriptureReferences,  String? series,  String? category,  String? book,  bool isRecent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteSummaryModel() when $default != null:
return $default(_that.id,_that.title,_that.dateLabel,_that.speaker,_that.excerpt,_that.scriptureReferences,_that.series,_that.category,_that.book,_that.isRecent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String dateLabel,  String speaker,  String excerpt,  List<String> scriptureReferences,  String? series,  String? category,  String? book,  bool isRecent)  $default,) {final _that = this;
switch (_that) {
case _NoteSummaryModel():
return $default(_that.id,_that.title,_that.dateLabel,_that.speaker,_that.excerpt,_that.scriptureReferences,_that.series,_that.category,_that.book,_that.isRecent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String dateLabel,  String speaker,  String excerpt,  List<String> scriptureReferences,  String? series,  String? category,  String? book,  bool isRecent)?  $default,) {final _that = this;
switch (_that) {
case _NoteSummaryModel() when $default != null:
return $default(_that.id,_that.title,_that.dateLabel,_that.speaker,_that.excerpt,_that.scriptureReferences,_that.series,_that.category,_that.book,_that.isRecent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteSummaryModel extends NoteSummaryModel {
  const _NoteSummaryModel({required this.id, required this.title, required this.dateLabel, required this.speaker, required this.excerpt, required  List<String> scriptureReferences, this.series, this.category, this.book, this.isRecent = false}): _scriptureReferences = scriptureReferences,super._();
  factory _NoteSummaryModel.fromJson(Map<String, dynamic> json) => _$NoteSummaryModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  String dateLabel;
@override final  String speaker;
@override final  String excerpt;
 final  List<String> _scriptureReferences;
@override List<String> get scriptureReferences {
  if (_scriptureReferences is EqualUnmodifiableListView) return _scriptureReferences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scriptureReferences);
}

@override final  String? series;
@override final  String? category;
@override final  String? book;
@override@JsonKey() final  bool isRecent;

/// Create a copy of NoteSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteSummaryModelCopyWith<_NoteSummaryModel> get copyWith => __$NoteSummaryModelCopyWithImpl<_NoteSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteSummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteSummaryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.speaker, speaker) || other.speaker == speaker)&&(identical(other.excerpt, excerpt) || other.excerpt == excerpt)&&const DeepCollectionEquality().equals(other.scriptureReferences, _scriptureReferences)&&(identical(other.series, series) || other.series == series)&&(identical(other.category, category) || other.category == category)&&(identical(other.book, book) || other.book == book)&&(identical(other.isRecent, isRecent) || other.isRecent == isRecent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,dateLabel,speaker,excerpt,const DeepCollectionEquality().hash(_scriptureReferences),series,category,book,isRecent);
}

@override
String toString() {
    return 'NoteSummaryModel(id: $id, title: $title, dateLabel: $dateLabel, speaker: $speaker, excerpt: $excerpt, scriptureReferences: $scriptureReferences, series: $series, category: $category, book: $book, isRecent: $isRecent)';
}


}

/// @nodoc
abstract mixin class _$NoteSummaryModelCopyWith<$Res> implements $NoteSummaryModelCopyWith<$Res> {
  factory _$NoteSummaryModelCopyWith(_NoteSummaryModel value, $Res Function(_NoteSummaryModel) _then) = __$NoteSummaryModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String dateLabel, String speaker, String excerpt, List<String> scriptureReferences, String? series, String? category, String? book, bool isRecent
});




}
/// @nodoc
class __$NoteSummaryModelCopyWithImpl<$Res>
    implements _$NoteSummaryModelCopyWith<$Res> {
  __$NoteSummaryModelCopyWithImpl(this._self, this._then);

  final _NoteSummaryModel _self;
  final $Res Function(_NoteSummaryModel) _then;

/// Create a copy of NoteSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? dateLabel = null,Object? speaker = null,Object? excerpt = null,Object? scriptureReferences = null,Object? series = freezed,Object? category = freezed,Object? book = freezed,Object? isRecent = null,}) {
  return _then(_NoteSummaryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,speaker: null == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String,excerpt: null == excerpt ? _self.excerpt : excerpt // ignore: cast_nullable_to_non_nullable
as String,scriptureReferences: null == scriptureReferences ? _self._scriptureReferences : scriptureReferences // ignore: cast_nullable_to_non_nullable
as List<String>,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,book: freezed == book ? _self.book : book // ignore: cast_nullable_to_non_nullable
as String?,isRecent: null == isRecent ? _self.isRecent : isRecent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
