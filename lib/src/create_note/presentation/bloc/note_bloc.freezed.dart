// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteEvent()';
}


}

/// @nodoc
class $NoteEventCopyWith<$Res>  {
$NoteEventCopyWith(NoteEvent _, $Res Function(NoteEvent) __);
}


/// Adds pattern-matching-related methods to [NoteEvent].
extension NoteEventPatterns on NoteEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreateNote value)?  createNote,TResult Function( _UpdateNote value)?  updateNote,TResult Function( _NoteFind value)?  noteFind,TResult Function( _CategoryType value)?  selectCategoryType,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateNote() when createNote != null:
return createNote(_that);case _UpdateNote() when updateNote != null:
return updateNote(_that);case _NoteFind() when noteFind != null:
return noteFind(_that);case _CategoryType() when selectCategoryType != null:
return selectCategoryType(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreateNote value)  createNote,required TResult Function( _UpdateNote value)  updateNote,required TResult Function( _NoteFind value)  noteFind,required TResult Function( _CategoryType value)  selectCategoryType,}){
final _that = this;
switch (_that) {
case _CreateNote():
return createNote(_that);case _UpdateNote():
return updateNote(_that);case _NoteFind():
return noteFind(_that);case _CategoryType():
return selectCategoryType(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreateNote value)?  createNote,TResult? Function( _UpdateNote value)?  updateNote,TResult? Function( _NoteFind value)?  noteFind,TResult? Function( _CategoryType value)?  selectCategoryType,}){
final _that = this;
switch (_that) {
case _CreateNote() when createNote != null:
return createNote(_that);case _UpdateNote() when updateNote != null:
return updateNote(_that);case _NoteFind() when noteFind != null:
return noteFind(_that);case _CategoryType() when selectCategoryType != null:
return selectCategoryType(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( NoteEntity note)?  createNote,TResult Function( NoteEntity note)?  updateNote,TResult Function( String id)?  noteFind,TResult Function( String category)?  selectCategoryType,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateNote() when createNote != null:
return createNote(_that.note);case _UpdateNote() when updateNote != null:
return updateNote(_that.note);case _NoteFind() when noteFind != null:
return noteFind(_that.id);case _CategoryType() when selectCategoryType != null:
return selectCategoryType(_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( NoteEntity note)  createNote,required TResult Function( NoteEntity note)  updateNote,required TResult Function( String id)  noteFind,required TResult Function( String category)  selectCategoryType,}) {final _that = this;
switch (_that) {
case _CreateNote():
return createNote(_that.note);case _UpdateNote():
return updateNote(_that.note);case _NoteFind():
return noteFind(_that.id);case _CategoryType():
return selectCategoryType(_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( NoteEntity note)?  createNote,TResult? Function( NoteEntity note)?  updateNote,TResult? Function( String id)?  noteFind,TResult? Function( String category)?  selectCategoryType,}) {final _that = this;
switch (_that) {
case _CreateNote() when createNote != null:
return createNote(_that.note);case _UpdateNote() when updateNote != null:
return updateNote(_that.note);case _NoteFind() when noteFind != null:
return noteFind(_that.id);case _CategoryType() when selectCategoryType != null:
return selectCategoryType(_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _CreateNote implements NoteEvent {
  const _CreateNote(this.note);
  

 final  NoteEntity note;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateNoteCopyWith<_CreateNote> get copyWith => __$CreateNoteCopyWithImpl<_CreateNote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateNote&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,note);

@override
String toString() {
  return 'NoteEvent.createNote(note: $note)';
}


}

/// @nodoc
abstract mixin class _$CreateNoteCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$CreateNoteCopyWith(_CreateNote value, $Res Function(_CreateNote) _then) = __$CreateNoteCopyWithImpl;
@useResult
$Res call({
 NoteEntity note
});


$NoteEntityCopyWith<$Res> get note;

}
/// @nodoc
class __$CreateNoteCopyWithImpl<$Res>
    implements _$CreateNoteCopyWith<$Res> {
  __$CreateNoteCopyWithImpl(this._self, this._then);

  final _CreateNote _self;
  final $Res Function(_CreateNote) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? note = null,}) {
  return _then(_CreateNote(
null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as NoteEntity,
  ));
}

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteEntityCopyWith<$Res> get note {
  
  return $NoteEntityCopyWith<$Res>(_self.note, (value) {
    return _then(_self.copyWith(note: value));
  });
}
}

/// @nodoc


class _UpdateNote implements NoteEvent {
  const _UpdateNote(this.note);
  

 final  NoteEntity note;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateNoteCopyWith<_UpdateNote> get copyWith => __$UpdateNoteCopyWithImpl<_UpdateNote>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateNote&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,note);

@override
String toString() {
  return 'NoteEvent.updateNote(note: $note)';
}


}

/// @nodoc
abstract mixin class _$UpdateNoteCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$UpdateNoteCopyWith(_UpdateNote value, $Res Function(_UpdateNote) _then) = __$UpdateNoteCopyWithImpl;
@useResult
$Res call({
 NoteEntity note
});


$NoteEntityCopyWith<$Res> get note;

}
/// @nodoc
class __$UpdateNoteCopyWithImpl<$Res>
    implements _$UpdateNoteCopyWith<$Res> {
  __$UpdateNoteCopyWithImpl(this._self, this._then);

  final _UpdateNote _self;
  final $Res Function(_UpdateNote) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? note = null,}) {
  return _then(_UpdateNote(
null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as NoteEntity,
  ));
}

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteEntityCopyWith<$Res> get note {
  
  return $NoteEntityCopyWith<$Res>(_self.note, (value) {
    return _then(_self.copyWith(note: value));
  });
}
}

/// @nodoc


class _NoteFind implements NoteEvent {
  const _NoteFind(this.id);
  

 final  String id;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteFindCopyWith<_NoteFind> get copyWith => __$NoteFindCopyWithImpl<_NoteFind>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteFind&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'NoteEvent.noteFind(id: $id)';
}


}

/// @nodoc
abstract mixin class _$NoteFindCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$NoteFindCopyWith(_NoteFind value, $Res Function(_NoteFind) _then) = __$NoteFindCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$NoteFindCopyWithImpl<$Res>
    implements _$NoteFindCopyWith<$Res> {
  __$NoteFindCopyWithImpl(this._self, this._then);

  final _NoteFind _self;
  final $Res Function(_NoteFind) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_NoteFind(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CategoryType implements NoteEvent {
  const _CategoryType(this.category);
  

 final  String category;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryTypeCopyWith<_CategoryType> get copyWith => __$CategoryTypeCopyWithImpl<_CategoryType>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryType&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'NoteEvent.selectCategoryType(category: $category)';
}


}

/// @nodoc
abstract mixin class _$CategoryTypeCopyWith<$Res> implements $NoteEventCopyWith<$Res> {
  factory _$CategoryTypeCopyWith(_CategoryType value, $Res Function(_CategoryType) _then) = __$CategoryTypeCopyWithImpl;
@useResult
$Res call({
 String category
});




}
/// @nodoc
class __$CategoryTypeCopyWithImpl<$Res>
    implements _$CategoryTypeCopyWith<$Res> {
  __$CategoryTypeCopyWithImpl(this._self, this._then);

  final _CategoryType _self;
  final $Res Function(_CategoryType) _then;

/// Create a copy of NoteEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = null,}) {
  return _then(_CategoryType(
null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$NoteState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteState()';
}


}

/// @nodoc
class $NoteStateCopyWith<$Res>  {
$NoteStateCopyWith(NoteState _, $Res Function(NoteState) __);
}


/// Adds pattern-matching-related methods to [NoteState].
extension NoteStatePatterns on NoteState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _SuccessCreate value)?  successCreate,TResult Function( _SuccessUpdate value)?  successUpdate,TResult Function( _Error value)?  error,TResult Function( _SuccessFind value)?  successFind,TResult Function( _SuccessGetCategoryType value)?  successGetCategoryType,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _SuccessCreate() when successCreate != null:
return successCreate(_that);case _SuccessUpdate() when successUpdate != null:
return successUpdate(_that);case _Error() when error != null:
return error(_that);case _SuccessFind() when successFind != null:
return successFind(_that);case _SuccessGetCategoryType() when successGetCategoryType != null:
return successGetCategoryType(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _SuccessCreate value)  successCreate,required TResult Function( _SuccessUpdate value)  successUpdate,required TResult Function( _Error value)  error,required TResult Function( _SuccessFind value)  successFind,required TResult Function( _SuccessGetCategoryType value)  successGetCategoryType,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _SuccessCreate():
return successCreate(_that);case _SuccessUpdate():
return successUpdate(_that);case _Error():
return error(_that);case _SuccessFind():
return successFind(_that);case _SuccessGetCategoryType():
return successGetCategoryType(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _SuccessCreate value)?  successCreate,TResult? Function( _SuccessUpdate value)?  successUpdate,TResult? Function( _Error value)?  error,TResult? Function( _SuccessFind value)?  successFind,TResult? Function( _SuccessGetCategoryType value)?  successGetCategoryType,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _SuccessCreate() when successCreate != null:
return successCreate(_that);case _SuccessUpdate() when successUpdate != null:
return successUpdate(_that);case _Error() when error != null:
return error(_that);case _SuccessFind() when successFind != null:
return successFind(_that);case _SuccessGetCategoryType() when successGetCategoryType != null:
return successGetCategoryType(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  successCreate,TResult Function()?  successUpdate,TResult Function( String message)?  error,TResult Function( bool status,  String? id)?  successFind,TResult Function( String category)?  successGetCategoryType,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _SuccessCreate() when successCreate != null:
return successCreate();case _SuccessUpdate() when successUpdate != null:
return successUpdate();case _Error() when error != null:
return error(_that.message);case _SuccessFind() when successFind != null:
return successFind(_that.status,_that.id);case _SuccessGetCategoryType() when successGetCategoryType != null:
return successGetCategoryType(_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  successCreate,required TResult Function()  successUpdate,required TResult Function( String message)  error,required TResult Function( bool status,  String? id)  successFind,required TResult Function( String category)  successGetCategoryType,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _SuccessCreate():
return successCreate();case _SuccessUpdate():
return successUpdate();case _Error():
return error(_that.message);case _SuccessFind():
return successFind(_that.status,_that.id);case _SuccessGetCategoryType():
return successGetCategoryType(_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  successCreate,TResult? Function()?  successUpdate,TResult? Function( String message)?  error,TResult? Function( bool status,  String? id)?  successFind,TResult? Function( String category)?  successGetCategoryType,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _SuccessCreate() when successCreate != null:
return successCreate();case _SuccessUpdate() when successUpdate != null:
return successUpdate();case _Error() when error != null:
return error(_that.message);case _SuccessFind() when successFind != null:
return successFind(_that.status,_that.id);case _SuccessGetCategoryType() when successGetCategoryType != null:
return successGetCategoryType(_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements NoteState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteState.initial()';
}


}




/// @nodoc


class _Loading implements NoteState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteState.loading()';
}


}




/// @nodoc


class _SuccessCreate implements NoteState {
  const _SuccessCreate();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessCreate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteState.successCreate()';
}


}




/// @nodoc


class _SuccessUpdate implements NoteState {
  const _SuccessUpdate();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessUpdate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteState.successUpdate()';
}


}




/// @nodoc


class _Error implements NoteState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NoteState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $NoteStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SuccessFind implements NoteState {
  const _SuccessFind(this.status, {this.id});
  

 final  bool status;
 final  String? id;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessFindCopyWith<_SuccessFind> get copyWith => __$SuccessFindCopyWithImpl<_SuccessFind>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessFind&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,status,id);

@override
String toString() {
  return 'NoteState.successFind(status: $status, id: $id)';
}


}

/// @nodoc
abstract mixin class _$SuccessFindCopyWith<$Res> implements $NoteStateCopyWith<$Res> {
  factory _$SuccessFindCopyWith(_SuccessFind value, $Res Function(_SuccessFind) _then) = __$SuccessFindCopyWithImpl;
@useResult
$Res call({
 bool status, String? id
});




}
/// @nodoc
class __$SuccessFindCopyWithImpl<$Res>
    implements _$SuccessFindCopyWith<$Res> {
  __$SuccessFindCopyWithImpl(this._self, this._then);

  final _SuccessFind _self;
  final $Res Function(_SuccessFind) _then;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,Object? id = freezed,}) {
  return _then(_SuccessFind(
null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _SuccessGetCategoryType implements NoteState {
  const _SuccessGetCategoryType(this.category);
  

 final  String category;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessGetCategoryTypeCopyWith<_SuccessGetCategoryType> get copyWith => __$SuccessGetCategoryTypeCopyWithImpl<_SuccessGetCategoryType>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessGetCategoryType&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'NoteState.successGetCategoryType(category: $category)';
}


}

/// @nodoc
abstract mixin class _$SuccessGetCategoryTypeCopyWith<$Res> implements $NoteStateCopyWith<$Res> {
  factory _$SuccessGetCategoryTypeCopyWith(_SuccessGetCategoryType value, $Res Function(_SuccessGetCategoryType) _then) = __$SuccessGetCategoryTypeCopyWithImpl;
@useResult
$Res call({
 String category
});




}
/// @nodoc
class __$SuccessGetCategoryTypeCopyWithImpl<$Res>
    implements _$SuccessGetCategoryTypeCopyWith<$Res> {
  __$SuccessGetCategoryTypeCopyWithImpl(this._self, this._then);

  final _SuccessGetCategoryType _self;
  final $Res Function(_SuccessGetCategoryType) _then;

/// Create a copy of NoteState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = null,}) {
  return _then(_SuccessGetCategoryType(
null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
