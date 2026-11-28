// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notes_library_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteDetailData {

 String get id; String get title; String get preacher; String get dateLabel; String get body; String? get series; String? get category; String get translation; List<NoteEditorVerseItem> get verses; bool get isRecent;
/// Create a copy of NoteDetailData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteDetailDataCopyWith<NoteDetailData> get copyWith => _$NoteDetailDataCopyWithImpl<NoteDetailData>(this as NoteDetailData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoteDetailData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteDetailData&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.preacher, _this.preacher) || other.preacher == _this.preacher)&&(identical(other.dateLabel, _this.dateLabel) || other.dateLabel == _this.dateLabel)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.translation, _this.translation) || other.translation == _this.translation)&&const DeepCollectionEquality().equals(other.verses, _this.verses)&&(identical(other.isRecent, _this.isRecent) || other.isRecent == _this.isRecent));
}


@override
int get hashCode {
  final _this = this as NoteDetailData;
  return Object.hash(runtimeType,_this.id,_this.title,_this.preacher,_this.dateLabel,_this.body,_this.series,_this.category,_this.translation,const DeepCollectionEquality().hash(_this.verses),_this.isRecent);
}

@override
String toString() {
  final _this = this as NoteDetailData;
  return 'NoteDetailData(id: ${_this.id}, title: ${_this.title}, preacher: ${_this.preacher}, dateLabel: ${_this.dateLabel}, body: ${_this.body}, series: ${_this.series}, category: ${_this.category}, translation: ${_this.translation}, verses: ${_this.verses}, isRecent: ${_this.isRecent})';
}


}

/// @nodoc
abstract mixin class $NoteDetailDataCopyWith<$Res>  {
  factory $NoteDetailDataCopyWith(NoteDetailData value, $Res Function(NoteDetailData) _then) = _$NoteDetailDataCopyWithImpl;
@useResult
$Res call({
 String id, String title, String preacher, String dateLabel, String body, String? series, String? category, String translation, List<NoteEditorVerseItem> verses, bool isRecent
});




}
/// @nodoc
class _$NoteDetailDataCopyWithImpl<$Res>
    implements $NoteDetailDataCopyWith<$Res> {
  _$NoteDetailDataCopyWithImpl(this._self, this._then);

  final NoteDetailData _self;
  final $Res Function(NoteDetailData) _then;

/// Create a copy of NoteDetailData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? preacher = null,Object? dateLabel = null,Object? body = null,Object? series = freezed,Object? category = freezed,Object? translation = null,Object? verses = null,Object? isRecent = null,}) {
  return _then(NoteDetailData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,preacher: null == preacher ? _self.preacher : preacher // ignore: cast_nullable_to_non_nullable
as String,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,verses: null == verses ? _self.verses : verses // ignore: cast_nullable_to_non_nullable
as List<NoteEditorVerseItem>,isRecent: null == isRecent ? _self.isRecent : isRecent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteDetailData].
extension NoteDetailDataPatterns on NoteDetailData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteDetailData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteDetailData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteDetailData value)  $default,){
final _that = this;
switch (_that) {
case _NoteDetailData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteDetailData value)?  $default,){
final _that = this;
switch (_that) {
case _NoteDetailData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String preacher,  String dateLabel,  String body,  String? series,  String? category,  String translation,  List<NoteEditorVerseItem> verses,  bool isRecent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteDetailData() when $default != null:
return $default(_that.id,_that.title,_that.preacher,_that.dateLabel,_that.body,_that.series,_that.category,_that.translation,_that.verses,_that.isRecent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String preacher,  String dateLabel,  String body,  String? series,  String? category,  String translation,  List<NoteEditorVerseItem> verses,  bool isRecent)  $default,) {final _that = this;
switch (_that) {
case _NoteDetailData():
return $default(_that.id,_that.title,_that.preacher,_that.dateLabel,_that.body,_that.series,_that.category,_that.translation,_that.verses,_that.isRecent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String preacher,  String dateLabel,  String body,  String? series,  String? category,  String translation,  List<NoteEditorVerseItem> verses,  bool isRecent)?  $default,) {final _that = this;
switch (_that) {
case _NoteDetailData() when $default != null:
return $default(_that.id,_that.title,_that.preacher,_that.dateLabel,_that.body,_that.series,_that.category,_that.translation,_that.verses,_that.isRecent);case _:
  return null;

}
}

}

/// @nodoc


class _NoteDetailData extends NoteDetailData {
  const _NoteDetailData({required this.id, required this.title, required this.preacher, required this.dateLabel, required this.body, this.series, this.category, this.translation = 'KJV',  List<NoteEditorVerseItem> verses = const [], this.isRecent = false}): _verses = verses,super._();
  

@override final  String id;
@override final  String title;
@override final  String preacher;
@override final  String dateLabel;
@override final  String body;
@override final  String? series;
@override final  String? category;
@override@JsonKey() final  String translation;
 final  List<NoteEditorVerseItem> _verses;
@override@JsonKey() List<NoteEditorVerseItem> get verses {
  if (_verses is EqualUnmodifiableListView) return _verses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_verses);
}

@override@JsonKey() final  bool isRecent;

/// Create a copy of NoteDetailData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteDetailDataCopyWith<_NoteDetailData> get copyWith => __$NoteDetailDataCopyWithImpl<_NoteDetailData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteDetailData&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.preacher, preacher) || other.preacher == preacher)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.body, body) || other.body == body)&&(identical(other.series, series) || other.series == series)&&(identical(other.category, category) || other.category == category)&&(identical(other.translation, translation) || other.translation == translation)&&const DeepCollectionEquality().equals(other.verses, _verses)&&(identical(other.isRecent, isRecent) || other.isRecent == isRecent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,preacher,dateLabel,body,series,category,translation,const DeepCollectionEquality().hash(_verses),isRecent);
}

@override
String toString() {
    return 'NoteDetailData(id: $id, title: $title, preacher: $preacher, dateLabel: $dateLabel, body: $body, series: $series, category: $category, translation: $translation, verses: $verses, isRecent: $isRecent)';
}


}

/// @nodoc
abstract mixin class _$NoteDetailDataCopyWith<$Res> implements $NoteDetailDataCopyWith<$Res> {
  factory _$NoteDetailDataCopyWith(_NoteDetailData value, $Res Function(_NoteDetailData) _then) = __$NoteDetailDataCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String preacher, String dateLabel, String body, String? series, String? category, String translation, List<NoteEditorVerseItem> verses, bool isRecent
});




}
/// @nodoc
class __$NoteDetailDataCopyWithImpl<$Res>
    implements _$NoteDetailDataCopyWith<$Res> {
  __$NoteDetailDataCopyWithImpl(this._self, this._then);

  final _NoteDetailData _self;
  final $Res Function(_NoteDetailData) _then;

/// Create a copy of NoteDetailData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? preacher = null,Object? dateLabel = null,Object? body = null,Object? series = freezed,Object? category = freezed,Object? translation = null,Object? verses = null,Object? isRecent = null,}) {
  return _then(_NoteDetailData(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,preacher: null == preacher ? _self.preacher : preacher // ignore: cast_nullable_to_non_nullable
as String,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,series: freezed == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,translation: null == translation ? _self.translation : translation // ignore: cast_nullable_to_non_nullable
as String,verses: null == verses ? _self._verses : verses // ignore: cast_nullable_to_non_nullable
as List<NoteEditorVerseItem>,isRecent: null == isRecent ? _self.isRecent : isRecent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NotesLibraryState {

 List<NoteSummaryModel> get notes; Map<String, NoteDetailData> get detailsById;
/// Create a copy of NotesLibraryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotesLibraryStateCopyWith<NotesLibraryState> get copyWith => _$NotesLibraryStateCopyWithImpl<NotesLibraryState>(this as NotesLibraryState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotesLibraryState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotesLibraryState&&const DeepCollectionEquality().equals(other.notes, _this.notes)&&const DeepCollectionEquality().equals(other.detailsById, _this.detailsById));
}


@override
int get hashCode {
  final _this = this as NotesLibraryState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notes),const DeepCollectionEquality().hash(_this.detailsById));
}

@override
String toString() {
  final _this = this as NotesLibraryState;
  return 'NotesLibraryState(notes: ${_this.notes}, detailsById: ${_this.detailsById})';
}


}

/// @nodoc
abstract mixin class $NotesLibraryStateCopyWith<$Res>  {
  factory $NotesLibraryStateCopyWith(NotesLibraryState value, $Res Function(NotesLibraryState) _then) = _$NotesLibraryStateCopyWithImpl;
@useResult
$Res call({
 List<NoteSummaryModel> notes, Map<String, NoteDetailData> detailsById
});




}
/// @nodoc
class _$NotesLibraryStateCopyWithImpl<$Res>
    implements $NotesLibraryStateCopyWith<$Res> {
  _$NotesLibraryStateCopyWithImpl(this._self, this._then);

  final NotesLibraryState _self;
  final $Res Function(NotesLibraryState) _then;

/// Create a copy of NotesLibraryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notes = null,Object? detailsById = null,}) {
  return _then(NotesLibraryState(
notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<NoteSummaryModel>,detailsById: null == detailsById ? _self.detailsById : detailsById // ignore: cast_nullable_to_non_nullable
as Map<String, NoteDetailData>,
  ));
}

}


/// Adds pattern-matching-related methods to [NotesLibraryState].
extension NotesLibraryStatePatterns on NotesLibraryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotesLibraryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotesLibraryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotesLibraryState value)  $default,){
final _that = this;
switch (_that) {
case _NotesLibraryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotesLibraryState value)?  $default,){
final _that = this;
switch (_that) {
case _NotesLibraryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NoteSummaryModel> notes,  Map<String, NoteDetailData> detailsById)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotesLibraryState() when $default != null:
return $default(_that.notes,_that.detailsById);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NoteSummaryModel> notes,  Map<String, NoteDetailData> detailsById)  $default,) {final _that = this;
switch (_that) {
case _NotesLibraryState():
return $default(_that.notes,_that.detailsById);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NoteSummaryModel> notes,  Map<String, NoteDetailData> detailsById)?  $default,) {final _that = this;
switch (_that) {
case _NotesLibraryState() when $default != null:
return $default(_that.notes,_that.detailsById);case _:
  return null;

}
}

}

/// @nodoc


class _NotesLibraryState extends NotesLibraryState {
  const _NotesLibraryState({ List<NoteSummaryModel> notes = kSampleNotes,  Map<String, NoteDetailData> detailsById = const {}}): _notes = notes,_detailsById = detailsById,super._();
  

 final  List<NoteSummaryModel> _notes;
@override@JsonKey() List<NoteSummaryModel> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}

 final  Map<String, NoteDetailData> _detailsById;
@override@JsonKey() Map<String, NoteDetailData> get detailsById {
  if (_detailsById is EqualUnmodifiableMapView) return _detailsById;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_detailsById);
}


/// Create a copy of NotesLibraryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotesLibraryStateCopyWith<_NotesLibraryState> get copyWith => __$NotesLibraryStateCopyWithImpl<_NotesLibraryState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotesLibraryState&&const DeepCollectionEquality().equals(other.notes, _notes)&&const DeepCollectionEquality().equals(other.detailsById, _detailsById));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notes),const DeepCollectionEquality().hash(_detailsById));
}

@override
String toString() {
    return 'NotesLibraryState(notes: $notes, detailsById: $detailsById)';
}


}

/// @nodoc
abstract mixin class _$NotesLibraryStateCopyWith<$Res> implements $NotesLibraryStateCopyWith<$Res> {
  factory _$NotesLibraryStateCopyWith(_NotesLibraryState value, $Res Function(_NotesLibraryState) _then) = __$NotesLibraryStateCopyWithImpl;
@override @useResult
$Res call({
 List<NoteSummaryModel> notes, Map<String, NoteDetailData> detailsById
});




}
/// @nodoc
class __$NotesLibraryStateCopyWithImpl<$Res>
    implements _$NotesLibraryStateCopyWith<$Res> {
  __$NotesLibraryStateCopyWithImpl(this._self, this._then);

  final _NotesLibraryState _self;
  final $Res Function(_NotesLibraryState) _then;

/// Create a copy of NotesLibraryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notes = null,Object? detailsById = null,}) {
  return _then(_NotesLibraryState(
notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<NoteSummaryModel>,detailsById: null == detailsById ? _self._detailsById : detailsById // ignore: cast_nullable_to_non_nullable
as Map<String, NoteDetailData>,
  ));
}


}

// dart format on
