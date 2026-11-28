// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchResultModel {

 String get id; SearchResultSource get source; String get title; String get matchedContent; String? get noteId; String? get verseId; String? get dateLabel; String? get speaker; String? get series; String? get category; String? get scriptureReference; List<String> get scriptureReferences; int get matchCount; bool get isRecent;
/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultModelCopyWith<SearchResultModel> get copyWith => _$SearchResultModelCopyWithImpl<SearchResultModel>(this as SearchResultModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SearchResultModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.matchedContent, _this.matchedContent) || other.matchedContent == _this.matchedContent)&&(identical(other.noteId, _this.noteId) || other.noteId == _this.noteId)&&(identical(other.verseId, _this.verseId) || other.verseId == _this.verseId)&&(identical(other.dateLabel, _this.dateLabel) || other.dateLabel == _this.dateLabel)&&(identical(other.speaker, _this.speaker) || other.speaker == _this.speaker)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.scriptureReference, _this.scriptureReference) || other.scriptureReference == _this.scriptureReference)&&const DeepCollectionEquality().equals(other.scriptureReferences, _this.scriptureReferences)&&(identical(other.matchCount, _this.matchCount) || other.matchCount == _this.matchCount)&&(identical(other.isRecent, _this.isRecent) || other.isRecent == _this.isRecent));
}


@override
int get hashCode {
  final _this = this as SearchResultModel;
  return Object.hash(runtimeType,_this.id,_this.source,_this.title,_this.matchedContent,_this.noteId,_this.verseId,_this.dateLabel,_this.speaker,_this.series,_this.category,_this.scriptureReference,const DeepCollectionEquality().hash(_this.scriptureReferences),_this.matchCount,_this.isRecent);
}

@override
String toString() {
  final _this = this as SearchResultModel;
  return 'SearchResultModel(id: ${_this.id}, source: ${_this.source}, title: ${_this.title}, matchedContent: ${_this.matchedContent}, noteId: ${_this.noteId}, verseId: ${_this.verseId}, dateLabel: ${_this.dateLabel}, speaker: ${_this.speaker}, series: ${_this.series}, category: ${_this.category}, scriptureReference: ${_this.scriptureReference}, scriptureReferences: ${_this.scriptureReferences}, matchCount: ${_this.matchCount}, isRecent: ${_this.isRecent})';
}


}

/// @nodoc
abstract mixin class $SearchResultModelCopyWith<$Res>  {
  factory $SearchResultModelCopyWith(SearchResultModel value, $Res Function(SearchResultModel) _then) = _$SearchResultModelCopyWithImpl;
@useResult
$Res call({
 String id, SearchResultSource source, String title, String matchedContent, String? noteId, String? verseId, String? dateLabel, String? speaker, String? series, String? category, String? scriptureReference, List<String> scriptureReferences, int matchCount, bool isRecent
});




}
/// @nodoc
class _$SearchResultModelCopyWithImpl<$Res>
    implements $SearchResultModelCopyWith<$Res> {
  _$SearchResultModelCopyWithImpl(this._self, this._then);

  final SearchResultModel _self;
  final $Res Function(SearchResultModel) _then;

/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? source = null,Object? title = null,Object? matchedContent = null,Object? noteId = freezed,Object? verseId = freezed,Object? dateLabel = freezed,Object? speaker = freezed,Object? series = freezed,Object? category = freezed,Object? scriptureReference = freezed,Object? scriptureReferences = null,Object? matchCount = null,Object? isRecent = null,}) {
  return _then(SearchResultModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SearchResultSource,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,matchedContent: null == matchedContent ? _self.matchedContent : matchedContent // ignore: cast_nullable_to_non_nullable
as String,noteId: freezed == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String?,verseId: freezed == verseId ? _self.verseId : verseId // ignore: cast_nullable_to_non_nullable
as String?,dateLabel: freezed == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String?,speaker: freezed == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,scriptureReference: freezed == scriptureReference ? _self.scriptureReference : scriptureReference // ignore: cast_nullable_to_non_nullable
as String?,scriptureReferences: null == scriptureReferences ? _self.scriptureReferences : scriptureReferences // ignore: cast_nullable_to_non_nullable
as List<String>,matchCount: null == matchCount ? _self.matchCount : matchCount // ignore: cast_nullable_to_non_nullable
as int,isRecent: null == isRecent ? _self.isRecent : isRecent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchResultModel].
extension SearchResultModelPatterns on SearchResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResultModel value)  $default,){
final _that = this;
switch (_that) {
case _SearchResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  SearchResultSource source,  String title,  String matchedContent,  String? noteId,  String? verseId,  String? dateLabel,  String? speaker,  String? series,  String? category,  String? scriptureReference,  List<String> scriptureReferences,  int matchCount,  bool isRecent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResultModel() when $default != null:
return $default(_that.id,_that.source,_that.title,_that.matchedContent,_that.noteId,_that.verseId,_that.dateLabel,_that.speaker,_that.series,_that.category,_that.scriptureReference,_that.scriptureReferences,_that.matchCount,_that.isRecent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  SearchResultSource source,  String title,  String matchedContent,  String? noteId,  String? verseId,  String? dateLabel,  String? speaker,  String? series,  String? category,  String? scriptureReference,  List<String> scriptureReferences,  int matchCount,  bool isRecent)  $default,) {final _that = this;
switch (_that) {
case _SearchResultModel():
return $default(_that.id,_that.source,_that.title,_that.matchedContent,_that.noteId,_that.verseId,_that.dateLabel,_that.speaker,_that.series,_that.category,_that.scriptureReference,_that.scriptureReferences,_that.matchCount,_that.isRecent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  SearchResultSource source,  String title,  String matchedContent,  String? noteId,  String? verseId,  String? dateLabel,  String? speaker,  String? series,  String? category,  String? scriptureReference,  List<String> scriptureReferences,  int matchCount,  bool isRecent)?  $default,) {final _that = this;
switch (_that) {
case _SearchResultModel() when $default != null:
return $default(_that.id,_that.source,_that.title,_that.matchedContent,_that.noteId,_that.verseId,_that.dateLabel,_that.speaker,_that.series,_that.category,_that.scriptureReference,_that.scriptureReferences,_that.matchCount,_that.isRecent);case _:
  return null;

}
}

}

/// @nodoc


class _SearchResultModel implements SearchResultModel {
  const _SearchResultModel({required this.id, required this.source, required this.title, required this.matchedContent, this.noteId, this.verseId, this.dateLabel, this.speaker, this.series, this.category, this.scriptureReference,  List<String> scriptureReferences = const <String>[], this.matchCount = 1, this.isRecent = false}): _scriptureReferences = scriptureReferences;
  

@override final  String id;
@override final  SearchResultSource source;
@override final  String title;
@override final  String matchedContent;
@override final  String? noteId;
@override final  String? verseId;
@override final  String? dateLabel;
@override final  String? speaker;
@override final  String? series;
@override final  String? category;
@override final  String? scriptureReference;
 final  List<String> _scriptureReferences;
@override@JsonKey() List<String> get scriptureReferences {
  if (_scriptureReferences is EqualUnmodifiableListView) return _scriptureReferences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scriptureReferences);
}

@override@JsonKey() final  int matchCount;
@override@JsonKey() final  bool isRecent;

/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResultModelCopyWith<_SearchResultModel> get copyWith => __$SearchResultModelCopyWithImpl<_SearchResultModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResultModel&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.title, title) || other.title == title)&&(identical(other.matchedContent, matchedContent) || other.matchedContent == matchedContent)&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.verseId, verseId) || other.verseId == verseId)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.speaker, speaker) || other.speaker == speaker)&&(identical(other.series, series) || other.series == series)&&(identical(other.category, category) || other.category == category)&&(identical(other.scriptureReference, scriptureReference) || other.scriptureReference == scriptureReference)&&const DeepCollectionEquality().equals(other.scriptureReferences, _scriptureReferences)&&(identical(other.matchCount, matchCount) || other.matchCount == matchCount)&&(identical(other.isRecent, isRecent) || other.isRecent == isRecent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,source,title,matchedContent,noteId,verseId,dateLabel,speaker,series,category,scriptureReference,const DeepCollectionEquality().hash(_scriptureReferences),matchCount,isRecent);
}

@override
String toString() {
    return 'SearchResultModel(id: $id, source: $source, title: $title, matchedContent: $matchedContent, noteId: $noteId, verseId: $verseId, dateLabel: $dateLabel, speaker: $speaker, series: $series, category: $category, scriptureReference: $scriptureReference, scriptureReferences: $scriptureReferences, matchCount: $matchCount, isRecent: $isRecent)';
}


}

/// @nodoc
abstract mixin class _$SearchResultModelCopyWith<$Res> implements $SearchResultModelCopyWith<$Res> {
  factory _$SearchResultModelCopyWith(_SearchResultModel value, $Res Function(_SearchResultModel) _then) = __$SearchResultModelCopyWithImpl;
@override @useResult
$Res call({
 String id, SearchResultSource source, String title, String matchedContent, String? noteId, String? verseId, String? dateLabel, String? speaker, String? series, String? category, String? scriptureReference, List<String> scriptureReferences, int matchCount, bool isRecent
});




}
/// @nodoc
class __$SearchResultModelCopyWithImpl<$Res>
    implements _$SearchResultModelCopyWith<$Res> {
  __$SearchResultModelCopyWithImpl(this._self, this._then);

  final _SearchResultModel _self;
  final $Res Function(_SearchResultModel) _then;

/// Create a copy of SearchResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? source = null,Object? title = null,Object? matchedContent = null,Object? noteId = freezed,Object? verseId = freezed,Object? dateLabel = freezed,Object? speaker = freezed,Object? series = freezed,Object? category = freezed,Object? scriptureReference = freezed,Object? scriptureReferences = null,Object? matchCount = null,Object? isRecent = null,}) {
  return _then(_SearchResultModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SearchResultSource,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,matchedContent: null == matchedContent ? _self.matchedContent : matchedContent // ignore: cast_nullable_to_non_nullable
as String,noteId: freezed == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String?,verseId: freezed == verseId ? _self.verseId : verseId // ignore: cast_nullable_to_non_nullable
as String?,dateLabel: freezed == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String?,speaker: freezed == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String?,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,scriptureReference: freezed == scriptureReference ? _self.scriptureReference : scriptureReference // ignore: cast_nullable_to_non_nullable
as String?,scriptureReferences: null == scriptureReferences ? _self._scriptureReferences : scriptureReferences // ignore: cast_nullable_to_non_nullable
as List<String>,matchCount: null == matchCount ? _self.matchCount : matchCount // ignore: cast_nullable_to_non_nullable
as int,isRecent: null == isRecent ? _self.isRecent : isRecent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
