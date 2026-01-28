// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent()';
}


}

/// @nodoc
class $SettingsEventCopyWith<$Res>  {
$SettingsEventCopyWith(SettingsEvent _, $Res Function(SettingsEvent) __);
}


/// Adds pattern-matching-related methods to [SettingsEvent].
extension SettingsEventPatterns on SettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _getInfo value)?  getInfo,TResult Function( _editInfo value)?  editinfo,TResult Function( _accessNotifications value)?  accessNotifications,TResult Function( _changePassword value)?  changePassword,TResult Function( _signout value)?  signout,TResult Function( _deleteAccount value)?  deleteAccount,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _getInfo() when getInfo != null:
return getInfo(_that);case _editInfo() when editinfo != null:
return editinfo(_that);case _accessNotifications() when accessNotifications != null:
return accessNotifications(_that);case _changePassword() when changePassword != null:
return changePassword(_that);case _signout() when signout != null:
return signout(_that);case _deleteAccount() when deleteAccount != null:
return deleteAccount(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _getInfo value)  getInfo,required TResult Function( _editInfo value)  editinfo,required TResult Function( _accessNotifications value)  accessNotifications,required TResult Function( _changePassword value)  changePassword,required TResult Function( _signout value)  signout,required TResult Function( _deleteAccount value)  deleteAccount,}){
final _that = this;
switch (_that) {
case _getInfo():
return getInfo(_that);case _editInfo():
return editinfo(_that);case _accessNotifications():
return accessNotifications(_that);case _changePassword():
return changePassword(_that);case _signout():
return signout(_that);case _deleteAccount():
return deleteAccount(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _getInfo value)?  getInfo,TResult? Function( _editInfo value)?  editinfo,TResult? Function( _accessNotifications value)?  accessNotifications,TResult? Function( _changePassword value)?  changePassword,TResult? Function( _signout value)?  signout,TResult? Function( _deleteAccount value)?  deleteAccount,}){
final _that = this;
switch (_that) {
case _getInfo() when getInfo != null:
return getInfo(_that);case _editInfo() when editinfo != null:
return editinfo(_that);case _accessNotifications() when accessNotifications != null:
return accessNotifications(_that);case _changePassword() when changePassword != null:
return changePassword(_that);case _signout() when signout != null:
return signout(_that);case _deleteAccount() when deleteAccount != null:
return deleteAccount(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getInfo,TResult Function( String newEmailAddress,  String newUserName,  String newPhoneNumber)?  editinfo,TResult Function()?  accessNotifications,TResult Function( String currentPassword,  String newPassword,  String confirmNewPassword)?  changePassword,TResult Function()?  signout,TResult Function()?  deleteAccount,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _getInfo() when getInfo != null:
return getInfo();case _editInfo() when editinfo != null:
return editinfo(_that.newEmailAddress,_that.newUserName,_that.newPhoneNumber);case _accessNotifications() when accessNotifications != null:
return accessNotifications();case _changePassword() when changePassword != null:
return changePassword(_that.currentPassword,_that.newPassword,_that.confirmNewPassword);case _signout() when signout != null:
return signout();case _deleteAccount() when deleteAccount != null:
return deleteAccount();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getInfo,required TResult Function( String newEmailAddress,  String newUserName,  String newPhoneNumber)  editinfo,required TResult Function()  accessNotifications,required TResult Function( String currentPassword,  String newPassword,  String confirmNewPassword)  changePassword,required TResult Function()  signout,required TResult Function()  deleteAccount,}) {final _that = this;
switch (_that) {
case _getInfo():
return getInfo();case _editInfo():
return editinfo(_that.newEmailAddress,_that.newUserName,_that.newPhoneNumber);case _accessNotifications():
return accessNotifications();case _changePassword():
return changePassword(_that.currentPassword,_that.newPassword,_that.confirmNewPassword);case _signout():
return signout();case _deleteAccount():
return deleteAccount();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getInfo,TResult? Function( String newEmailAddress,  String newUserName,  String newPhoneNumber)?  editinfo,TResult? Function()?  accessNotifications,TResult? Function( String currentPassword,  String newPassword,  String confirmNewPassword)?  changePassword,TResult? Function()?  signout,TResult? Function()?  deleteAccount,}) {final _that = this;
switch (_that) {
case _getInfo() when getInfo != null:
return getInfo();case _editInfo() when editinfo != null:
return editinfo(_that.newEmailAddress,_that.newUserName,_that.newPhoneNumber);case _accessNotifications() when accessNotifications != null:
return accessNotifications();case _changePassword() when changePassword != null:
return changePassword(_that.currentPassword,_that.newPassword,_that.confirmNewPassword);case _signout() when signout != null:
return signout();case _deleteAccount() when deleteAccount != null:
return deleteAccount();case _:
  return null;

}
}

}

/// @nodoc


class _getInfo implements SettingsEvent {
  const _getInfo();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _getInfo);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.getInfo()';
}


}




/// @nodoc


class _editInfo implements SettingsEvent {
  const _editInfo({required this.newEmailAddress, required this.newUserName, required this.newPhoneNumber});
  

 final  String newEmailAddress;
 final  String newUserName;
 final  String newPhoneNumber;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$editInfoCopyWith<_editInfo> get copyWith => __$editInfoCopyWithImpl<_editInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _editInfo&&(identical(other.newEmailAddress, newEmailAddress) || other.newEmailAddress == newEmailAddress)&&(identical(other.newUserName, newUserName) || other.newUserName == newUserName)&&(identical(other.newPhoneNumber, newPhoneNumber) || other.newPhoneNumber == newPhoneNumber));
}


@override
int get hashCode => Object.hash(runtimeType,newEmailAddress,newUserName,newPhoneNumber);

@override
String toString() {
  return 'SettingsEvent.editinfo(newEmailAddress: $newEmailAddress, newUserName: $newUserName, newPhoneNumber: $newPhoneNumber)';
}


}

/// @nodoc
abstract mixin class _$editInfoCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$editInfoCopyWith(_editInfo value, $Res Function(_editInfo) _then) = __$editInfoCopyWithImpl;
@useResult
$Res call({
 String newEmailAddress, String newUserName, String newPhoneNumber
});




}
/// @nodoc
class __$editInfoCopyWithImpl<$Res>
    implements _$editInfoCopyWith<$Res> {
  __$editInfoCopyWithImpl(this._self, this._then);

  final _editInfo _self;
  final $Res Function(_editInfo) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newEmailAddress = null,Object? newUserName = null,Object? newPhoneNumber = null,}) {
  return _then(_editInfo(
newEmailAddress: null == newEmailAddress ? _self.newEmailAddress : newEmailAddress // ignore: cast_nullable_to_non_nullable
as String,newUserName: null == newUserName ? _self.newUserName : newUserName // ignore: cast_nullable_to_non_nullable
as String,newPhoneNumber: null == newPhoneNumber ? _self.newPhoneNumber : newPhoneNumber // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _accessNotifications implements SettingsEvent {
  const _accessNotifications();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _accessNotifications);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.accessNotifications()';
}


}




/// @nodoc


class _changePassword implements SettingsEvent {
  const _changePassword({required this.currentPassword, required this.newPassword, required this.confirmNewPassword});
  

 final  String currentPassword;
 final  String newPassword;
 final  String confirmNewPassword;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$changePasswordCopyWith<_changePassword> get copyWith => __$changePasswordCopyWithImpl<_changePassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _changePassword&&(identical(other.currentPassword, currentPassword) || other.currentPassword == currentPassword)&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword)&&(identical(other.confirmNewPassword, confirmNewPassword) || other.confirmNewPassword == confirmNewPassword));
}


@override
int get hashCode => Object.hash(runtimeType,currentPassword,newPassword,confirmNewPassword);

@override
String toString() {
  return 'SettingsEvent.changePassword(currentPassword: $currentPassword, newPassword: $newPassword, confirmNewPassword: $confirmNewPassword)';
}


}

/// @nodoc
abstract mixin class _$changePasswordCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory _$changePasswordCopyWith(_changePassword value, $Res Function(_changePassword) _then) = __$changePasswordCopyWithImpl;
@useResult
$Res call({
 String currentPassword, String newPassword, String confirmNewPassword
});




}
/// @nodoc
class __$changePasswordCopyWithImpl<$Res>
    implements _$changePasswordCopyWith<$Res> {
  __$changePasswordCopyWithImpl(this._self, this._then);

  final _changePassword _self;
  final $Res Function(_changePassword) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currentPassword = null,Object? newPassword = null,Object? confirmNewPassword = null,}) {
  return _then(_changePassword(
currentPassword: null == currentPassword ? _self.currentPassword : currentPassword // ignore: cast_nullable_to_non_nullable
as String,newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,confirmNewPassword: null == confirmNewPassword ? _self.confirmNewPassword : confirmNewPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _signout implements SettingsEvent {
  const _signout();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _signout);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.signout()';
}


}




/// @nodoc


class _deleteAccount implements SettingsEvent {
  const _deleteAccount();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _deleteAccount);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.deleteAccount()';
}


}




/// @nodoc
mixin _$SettingsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsState()';
}


}

/// @nodoc
class $SettingsStateCopyWith<$Res>  {
$SettingsStateCopyWith(SettingsState _, $Res Function(SettingsState) __);
}


/// Adds pattern-matching-related methods to [SettingsState].
extension SettingsStatePatterns on SettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _init value)?  init,TResult Function( _loading value)?  loading,TResult Function( _fail value)?  fail,TResult Function( _successGetInfo value)?  successGetInfo,TResult Function( _successSignout value)?  successSignout,TResult Function( _successDeleteAccount value)?  successDeleteAccount,TResult Function( _successtogglePFcm value)?  successtogglePFcm,TResult Function( _successChnagePassword value)?  successChnagePassword,TResult Function( _successUpdateInfo value)?  successUpdateInfo,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _init() when init != null:
return init(_that);case _loading() when loading != null:
return loading(_that);case _fail() when fail != null:
return fail(_that);case _successGetInfo() when successGetInfo != null:
return successGetInfo(_that);case _successSignout() when successSignout != null:
return successSignout(_that);case _successDeleteAccount() when successDeleteAccount != null:
return successDeleteAccount(_that);case _successtogglePFcm() when successtogglePFcm != null:
return successtogglePFcm(_that);case _successChnagePassword() when successChnagePassword != null:
return successChnagePassword(_that);case _successUpdateInfo() when successUpdateInfo != null:
return successUpdateInfo(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _init value)  init,required TResult Function( _loading value)  loading,required TResult Function( _fail value)  fail,required TResult Function( _successGetInfo value)  successGetInfo,required TResult Function( _successSignout value)  successSignout,required TResult Function( _successDeleteAccount value)  successDeleteAccount,required TResult Function( _successtogglePFcm value)  successtogglePFcm,required TResult Function( _successChnagePassword value)  successChnagePassword,required TResult Function( _successUpdateInfo value)  successUpdateInfo,}){
final _that = this;
switch (_that) {
case _init():
return init(_that);case _loading():
return loading(_that);case _fail():
return fail(_that);case _successGetInfo():
return successGetInfo(_that);case _successSignout():
return successSignout(_that);case _successDeleteAccount():
return successDeleteAccount(_that);case _successtogglePFcm():
return successtogglePFcm(_that);case _successChnagePassword():
return successChnagePassword(_that);case _successUpdateInfo():
return successUpdateInfo(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _init value)?  init,TResult? Function( _loading value)?  loading,TResult? Function( _fail value)?  fail,TResult? Function( _successGetInfo value)?  successGetInfo,TResult? Function( _successSignout value)?  successSignout,TResult? Function( _successDeleteAccount value)?  successDeleteAccount,TResult? Function( _successtogglePFcm value)?  successtogglePFcm,TResult? Function( _successChnagePassword value)?  successChnagePassword,TResult? Function( _successUpdateInfo value)?  successUpdateInfo,}){
final _that = this;
switch (_that) {
case _init() when init != null:
return init(_that);case _loading() when loading != null:
return loading(_that);case _fail() when fail != null:
return fail(_that);case _successGetInfo() when successGetInfo != null:
return successGetInfo(_that);case _successSignout() when successSignout != null:
return successSignout(_that);case _successDeleteAccount() when successDeleteAccount != null:
return successDeleteAccount(_that);case _successtogglePFcm() when successtogglePFcm != null:
return successtogglePFcm(_that);case _successChnagePassword() when successChnagePassword != null:
return successChnagePassword(_that);case _successUpdateInfo() when successUpdateInfo != null:
return successUpdateInfo(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function()?  loading,TResult Function( String message)?  fail,TResult Function( UserEntity user)?  successGetInfo,TResult Function( String? message)?  successSignout,TResult Function( String? message)?  successDeleteAccount,TResult Function( String? message,  bool isActivate)?  successtogglePFcm,TResult Function( String? message)?  successChnagePassword,TResult Function( String? message)?  successUpdateInfo,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _init() when init != null:
return init();case _loading() when loading != null:
return loading();case _fail() when fail != null:
return fail(_that.message);case _successGetInfo() when successGetInfo != null:
return successGetInfo(_that.user);case _successSignout() when successSignout != null:
return successSignout(_that.message);case _successDeleteAccount() when successDeleteAccount != null:
return successDeleteAccount(_that.message);case _successtogglePFcm() when successtogglePFcm != null:
return successtogglePFcm(_that.message,_that.isActivate);case _successChnagePassword() when successChnagePassword != null:
return successChnagePassword(_that.message);case _successUpdateInfo() when successUpdateInfo != null:
return successUpdateInfo(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function()  loading,required TResult Function( String message)  fail,required TResult Function( UserEntity user)  successGetInfo,required TResult Function( String? message)  successSignout,required TResult Function( String? message)  successDeleteAccount,required TResult Function( String? message,  bool isActivate)  successtogglePFcm,required TResult Function( String? message)  successChnagePassword,required TResult Function( String? message)  successUpdateInfo,}) {final _that = this;
switch (_that) {
case _init():
return init();case _loading():
return loading();case _fail():
return fail(_that.message);case _successGetInfo():
return successGetInfo(_that.user);case _successSignout():
return successSignout(_that.message);case _successDeleteAccount():
return successDeleteAccount(_that.message);case _successtogglePFcm():
return successtogglePFcm(_that.message,_that.isActivate);case _successChnagePassword():
return successChnagePassword(_that.message);case _successUpdateInfo():
return successUpdateInfo(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function()?  loading,TResult? Function( String message)?  fail,TResult? Function( UserEntity user)?  successGetInfo,TResult? Function( String? message)?  successSignout,TResult? Function( String? message)?  successDeleteAccount,TResult? Function( String? message,  bool isActivate)?  successtogglePFcm,TResult? Function( String? message)?  successChnagePassword,TResult? Function( String? message)?  successUpdateInfo,}) {final _that = this;
switch (_that) {
case _init() when init != null:
return init();case _loading() when loading != null:
return loading();case _fail() when fail != null:
return fail(_that.message);case _successGetInfo() when successGetInfo != null:
return successGetInfo(_that.user);case _successSignout() when successSignout != null:
return successSignout(_that.message);case _successDeleteAccount() when successDeleteAccount != null:
return successDeleteAccount(_that.message);case _successtogglePFcm() when successtogglePFcm != null:
return successtogglePFcm(_that.message,_that.isActivate);case _successChnagePassword() when successChnagePassword != null:
return successChnagePassword(_that.message);case _successUpdateInfo() when successUpdateInfo != null:
return successUpdateInfo(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _init implements SettingsState {
  const _init();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _init);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsState.init()';
}


}




/// @nodoc


class _loading implements SettingsState {
  const _loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsState.loading()';
}


}




/// @nodoc


class _fail implements SettingsState {
  const _fail({required this.message});
  

 final  String message;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$failCopyWith<_fail> get copyWith => __$failCopyWithImpl<_fail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _fail&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SettingsState.fail(message: $message)';
}


}

/// @nodoc
abstract mixin class _$failCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$failCopyWith(_fail value, $Res Function(_fail) _then) = __$failCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$failCopyWithImpl<$Res>
    implements _$failCopyWith<$Res> {
  __$failCopyWithImpl(this._self, this._then);

  final _fail _self;
  final $Res Function(_fail) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_fail(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _successGetInfo implements SettingsState {
  const _successGetInfo({required this.user});
  

 final  UserEntity user;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successGetInfoCopyWith<_successGetInfo> get copyWith => __$successGetInfoCopyWithImpl<_successGetInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successGetInfo&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'SettingsState.successGetInfo(user: $user)';
}


}

/// @nodoc
abstract mixin class _$successGetInfoCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$successGetInfoCopyWith(_successGetInfo value, $Res Function(_successGetInfo) _then) = __$successGetInfoCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});




}
/// @nodoc
class __$successGetInfoCopyWithImpl<$Res>
    implements _$successGetInfoCopyWith<$Res> {
  __$successGetInfoCopyWithImpl(this._self, this._then);

  final _successGetInfo _self;
  final $Res Function(_successGetInfo) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_successGetInfo(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}


}

/// @nodoc


class _successSignout implements SettingsState {
  const _successSignout({this.message});
  

 final  String? message;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successSignoutCopyWith<_successSignout> get copyWith => __$successSignoutCopyWithImpl<_successSignout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successSignout&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SettingsState.successSignout(message: $message)';
}


}

/// @nodoc
abstract mixin class _$successSignoutCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$successSignoutCopyWith(_successSignout value, $Res Function(_successSignout) _then) = __$successSignoutCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class __$successSignoutCopyWithImpl<$Res>
    implements _$successSignoutCopyWith<$Res> {
  __$successSignoutCopyWithImpl(this._self, this._then);

  final _successSignout _self;
  final $Res Function(_successSignout) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(_successSignout(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _successDeleteAccount implements SettingsState {
  const _successDeleteAccount({this.message});
  

 final  String? message;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successDeleteAccountCopyWith<_successDeleteAccount> get copyWith => __$successDeleteAccountCopyWithImpl<_successDeleteAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successDeleteAccount&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SettingsState.successDeleteAccount(message: $message)';
}


}

/// @nodoc
abstract mixin class _$successDeleteAccountCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$successDeleteAccountCopyWith(_successDeleteAccount value, $Res Function(_successDeleteAccount) _then) = __$successDeleteAccountCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class __$successDeleteAccountCopyWithImpl<$Res>
    implements _$successDeleteAccountCopyWith<$Res> {
  __$successDeleteAccountCopyWithImpl(this._self, this._then);

  final _successDeleteAccount _self;
  final $Res Function(_successDeleteAccount) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(_successDeleteAccount(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _successtogglePFcm implements SettingsState {
  const _successtogglePFcm({this.message, required this.isActivate});
  

 final  String? message;
 final  bool isActivate;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successtogglePFcmCopyWith<_successtogglePFcm> get copyWith => __$successtogglePFcmCopyWithImpl<_successtogglePFcm>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successtogglePFcm&&(identical(other.message, message) || other.message == message)&&(identical(other.isActivate, isActivate) || other.isActivate == isActivate));
}


@override
int get hashCode => Object.hash(runtimeType,message,isActivate);

@override
String toString() {
  return 'SettingsState.successtogglePFcm(message: $message, isActivate: $isActivate)';
}


}

/// @nodoc
abstract mixin class _$successtogglePFcmCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$successtogglePFcmCopyWith(_successtogglePFcm value, $Res Function(_successtogglePFcm) _then) = __$successtogglePFcmCopyWithImpl;
@useResult
$Res call({
 String? message, bool isActivate
});




}
/// @nodoc
class __$successtogglePFcmCopyWithImpl<$Res>
    implements _$successtogglePFcmCopyWith<$Res> {
  __$successtogglePFcmCopyWithImpl(this._self, this._then);

  final _successtogglePFcm _self;
  final $Res Function(_successtogglePFcm) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,Object? isActivate = null,}) {
  return _then(_successtogglePFcm(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,isActivate: null == isActivate ? _self.isActivate : isActivate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _successChnagePassword implements SettingsState {
  const _successChnagePassword({this.message});
  

 final  String? message;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successChnagePasswordCopyWith<_successChnagePassword> get copyWith => __$successChnagePasswordCopyWithImpl<_successChnagePassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successChnagePassword&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SettingsState.successChnagePassword(message: $message)';
}


}

/// @nodoc
abstract mixin class _$successChnagePasswordCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$successChnagePasswordCopyWith(_successChnagePassword value, $Res Function(_successChnagePassword) _then) = __$successChnagePasswordCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class __$successChnagePasswordCopyWithImpl<$Res>
    implements _$successChnagePasswordCopyWith<$Res> {
  __$successChnagePasswordCopyWithImpl(this._self, this._then);

  final _successChnagePassword _self;
  final $Res Function(_successChnagePassword) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(_successChnagePassword(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _successUpdateInfo implements SettingsState {
  const _successUpdateInfo({this.message});
  

 final  String? message;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successUpdateInfoCopyWith<_successUpdateInfo> get copyWith => __$successUpdateInfoCopyWithImpl<_successUpdateInfo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successUpdateInfo&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SettingsState.successUpdateInfo(message: $message)';
}


}

/// @nodoc
abstract mixin class _$successUpdateInfoCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$successUpdateInfoCopyWith(_successUpdateInfo value, $Res Function(_successUpdateInfo) _then) = __$successUpdateInfoCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class __$successUpdateInfoCopyWithImpl<$Res>
    implements _$successUpdateInfoCopyWith<$Res> {
  __$successUpdateInfoCopyWithImpl(this._self, this._then);

  final _successUpdateInfo _self;
  final $Res Function(_successUpdateInfo) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(_successUpdateInfo(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
