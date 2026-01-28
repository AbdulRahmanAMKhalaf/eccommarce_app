// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _login value)?  login,TResult Function( _register value)?  register,TResult Function( _forgetpassword value)?  forgetPassword,TResult Function( _togglePasswordIcon value)?  tooglePasswordIcon,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _login() when login != null:
return login(_that);case _register() when register != null:
return register(_that);case _forgetpassword() when forgetPassword != null:
return forgetPassword(_that);case _togglePasswordIcon() when tooglePasswordIcon != null:
return tooglePasswordIcon(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _login value)  login,required TResult Function( _register value)  register,required TResult Function( _forgetpassword value)  forgetPassword,required TResult Function( _togglePasswordIcon value)  tooglePasswordIcon,}){
final _that = this;
switch (_that) {
case _login():
return login(_that);case _register():
return register(_that);case _forgetpassword():
return forgetPassword(_that);case _togglePasswordIcon():
return tooglePasswordIcon(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _login value)?  login,TResult? Function( _register value)?  register,TResult? Function( _forgetpassword value)?  forgetPassword,TResult? Function( _togglePasswordIcon value)?  tooglePasswordIcon,}){
final _that = this;
switch (_that) {
case _login() when login != null:
return login(_that);case _register() when register != null:
return register(_that);case _forgetpassword() when forgetPassword != null:
return forgetPassword(_that);case _togglePasswordIcon() when tooglePasswordIcon != null:
return tooglePasswordIcon(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String email,  String password)?  login,TResult Function( String firstName,  String lastName,  String phoneNumber,  String emailAddress,  String password)?  register,TResult Function( String emailAddress)?  forgetPassword,TResult Function()?  tooglePasswordIcon,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _login() when login != null:
return login(_that.email,_that.password);case _register() when register != null:
return register(_that.firstName,_that.lastName,_that.phoneNumber,_that.emailAddress,_that.password);case _forgetpassword() when forgetPassword != null:
return forgetPassword(_that.emailAddress);case _togglePasswordIcon() when tooglePasswordIcon != null:
return tooglePasswordIcon();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String email,  String password)  login,required TResult Function( String firstName,  String lastName,  String phoneNumber,  String emailAddress,  String password)  register,required TResult Function( String emailAddress)  forgetPassword,required TResult Function()  tooglePasswordIcon,}) {final _that = this;
switch (_that) {
case _login():
return login(_that.email,_that.password);case _register():
return register(_that.firstName,_that.lastName,_that.phoneNumber,_that.emailAddress,_that.password);case _forgetpassword():
return forgetPassword(_that.emailAddress);case _togglePasswordIcon():
return tooglePasswordIcon();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String email,  String password)?  login,TResult? Function( String firstName,  String lastName,  String phoneNumber,  String emailAddress,  String password)?  register,TResult? Function( String emailAddress)?  forgetPassword,TResult? Function()?  tooglePasswordIcon,}) {final _that = this;
switch (_that) {
case _login() when login != null:
return login(_that.email,_that.password);case _register() when register != null:
return register(_that.firstName,_that.lastName,_that.phoneNumber,_that.emailAddress,_that.password);case _forgetpassword() when forgetPassword != null:
return forgetPassword(_that.emailAddress);case _togglePasswordIcon() when tooglePasswordIcon != null:
return tooglePasswordIcon();case _:
  return null;

}
}

}

/// @nodoc


class _login implements AuthEvent {
  const _login({required this.email, required this.password});
  

 final  String email;
 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$loginCopyWith<_login> get copyWith => __$loginCopyWithImpl<_login>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _login&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,email,password);

@override
String toString() {
  return 'AuthEvent.login(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class _$loginCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$loginCopyWith(_login value, $Res Function(_login) _then) = __$loginCopyWithImpl;
@useResult
$Res call({
 String email, String password
});




}
/// @nodoc
class __$loginCopyWithImpl<$Res>
    implements _$loginCopyWith<$Res> {
  __$loginCopyWithImpl(this._self, this._then);

  final _login _self;
  final $Res Function(_login) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(_login(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _register implements AuthEvent {
  const _register({required this.firstName, required this.lastName, required this.phoneNumber, required this.emailAddress, required this.password});
  

 final  String firstName;
 final  String lastName;
 final  String phoneNumber;
 final  String emailAddress;
 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$registerCopyWith<_register> get copyWith => __$registerCopyWithImpl<_register>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _register&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.emailAddress, emailAddress) || other.emailAddress == emailAddress)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,firstName,lastName,phoneNumber,emailAddress,password);

@override
String toString() {
  return 'AuthEvent.register(firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber, emailAddress: $emailAddress, password: $password)';
}


}

/// @nodoc
abstract mixin class _$registerCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$registerCopyWith(_register value, $Res Function(_register) _then) = __$registerCopyWithImpl;
@useResult
$Res call({
 String firstName, String lastName, String phoneNumber, String emailAddress, String password
});




}
/// @nodoc
class __$registerCopyWithImpl<$Res>
    implements _$registerCopyWith<$Res> {
  __$registerCopyWithImpl(this._self, this._then);

  final _register _self;
  final $Res Function(_register) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? firstName = null,Object? lastName = null,Object? phoneNumber = null,Object? emailAddress = null,Object? password = null,}) {
  return _then(_register(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,emailAddress: null == emailAddress ? _self.emailAddress : emailAddress // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _forgetpassword implements AuthEvent {
  const _forgetpassword({required this.emailAddress});
  

 final  String emailAddress;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$forgetpasswordCopyWith<_forgetpassword> get copyWith => __$forgetpasswordCopyWithImpl<_forgetpassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _forgetpassword&&(identical(other.emailAddress, emailAddress) || other.emailAddress == emailAddress));
}


@override
int get hashCode => Object.hash(runtimeType,emailAddress);

@override
String toString() {
  return 'AuthEvent.forgetPassword(emailAddress: $emailAddress)';
}


}

/// @nodoc
abstract mixin class _$forgetpasswordCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$forgetpasswordCopyWith(_forgetpassword value, $Res Function(_forgetpassword) _then) = __$forgetpasswordCopyWithImpl;
@useResult
$Res call({
 String emailAddress
});




}
/// @nodoc
class __$forgetpasswordCopyWithImpl<$Res>
    implements _$forgetpasswordCopyWith<$Res> {
  __$forgetpasswordCopyWithImpl(this._self, this._then);

  final _forgetpassword _self;
  final $Res Function(_forgetpassword) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? emailAddress = null,}) {
  return _then(_forgetpassword(
emailAddress: null == emailAddress ? _self.emailAddress : emailAddress // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _togglePasswordIcon implements AuthEvent {
  const _togglePasswordIcon();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _togglePasswordIcon);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.tooglePasswordIcon()';
}


}




/// @nodoc
mixin _$AuthState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState()';
}


}

/// @nodoc
class $AuthStateCopyWith<$Res>  {
$AuthStateCopyWith(AuthState _, $Res Function(AuthState) __);
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _init value)?  init,TResult Function( _loading value)?  loading,TResult Function( _successSignin value)?  successSignin,TResult Function( _successCreateAccount value)?  successCreateAccount,TResult Function( _successForgetPassword value)?  successForgetPassword,TResult Function( _successToggle value)?  successToggle,TResult Function( _fail value)?  fail,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _init() when init != null:
return init(_that);case _loading() when loading != null:
return loading(_that);case _successSignin() when successSignin != null:
return successSignin(_that);case _successCreateAccount() when successCreateAccount != null:
return successCreateAccount(_that);case _successForgetPassword() when successForgetPassword != null:
return successForgetPassword(_that);case _successToggle() when successToggle != null:
return successToggle(_that);case _fail() when fail != null:
return fail(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _init value)  init,required TResult Function( _loading value)  loading,required TResult Function( _successSignin value)  successSignin,required TResult Function( _successCreateAccount value)  successCreateAccount,required TResult Function( _successForgetPassword value)  successForgetPassword,required TResult Function( _successToggle value)  successToggle,required TResult Function( _fail value)  fail,}){
final _that = this;
switch (_that) {
case _init():
return init(_that);case _loading():
return loading(_that);case _successSignin():
return successSignin(_that);case _successCreateAccount():
return successCreateAccount(_that);case _successForgetPassword():
return successForgetPassword(_that);case _successToggle():
return successToggle(_that);case _fail():
return fail(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _init value)?  init,TResult? Function( _loading value)?  loading,TResult? Function( _successSignin value)?  successSignin,TResult? Function( _successCreateAccount value)?  successCreateAccount,TResult? Function( _successForgetPassword value)?  successForgetPassword,TResult? Function( _successToggle value)?  successToggle,TResult? Function( _fail value)?  fail,}){
final _that = this;
switch (_that) {
case _init() when init != null:
return init(_that);case _loading() when loading != null:
return loading(_that);case _successSignin() when successSignin != null:
return successSignin(_that);case _successCreateAccount() when successCreateAccount != null:
return successCreateAccount(_that);case _successForgetPassword() when successForgetPassword != null:
return successForgetPassword(_that);case _successToggle() when successToggle != null:
return successToggle(_that);case _fail() when fail != null:
return fail(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function()?  loading,TResult Function( String message)?  successSignin,TResult Function( String message)?  successCreateAccount,TResult Function( String message)?  successForgetPassword,TResult Function( bool isShow)?  successToggle,TResult Function( String reason)?  fail,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _init() when init != null:
return init();case _loading() when loading != null:
return loading();case _successSignin() when successSignin != null:
return successSignin(_that.message);case _successCreateAccount() when successCreateAccount != null:
return successCreateAccount(_that.message);case _successForgetPassword() when successForgetPassword != null:
return successForgetPassword(_that.message);case _successToggle() when successToggle != null:
return successToggle(_that.isShow);case _fail() when fail != null:
return fail(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function()  loading,required TResult Function( String message)  successSignin,required TResult Function( String message)  successCreateAccount,required TResult Function( String message)  successForgetPassword,required TResult Function( bool isShow)  successToggle,required TResult Function( String reason)  fail,}) {final _that = this;
switch (_that) {
case _init():
return init();case _loading():
return loading();case _successSignin():
return successSignin(_that.message);case _successCreateAccount():
return successCreateAccount(_that.message);case _successForgetPassword():
return successForgetPassword(_that.message);case _successToggle():
return successToggle(_that.isShow);case _fail():
return fail(_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function()?  loading,TResult? Function( String message)?  successSignin,TResult? Function( String message)?  successCreateAccount,TResult? Function( String message)?  successForgetPassword,TResult? Function( bool isShow)?  successToggle,TResult? Function( String reason)?  fail,}) {final _that = this;
switch (_that) {
case _init() when init != null:
return init();case _loading() when loading != null:
return loading();case _successSignin() when successSignin != null:
return successSignin(_that.message);case _successCreateAccount() when successCreateAccount != null:
return successCreateAccount(_that.message);case _successForgetPassword() when successForgetPassword != null:
return successForgetPassword(_that.message);case _successToggle() when successToggle != null:
return successToggle(_that.isShow);case _fail() when fail != null:
return fail(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _init implements AuthState {
  const _init();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _init);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.init()';
}


}




/// @nodoc


class _loading implements AuthState {
  const _loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.loading()';
}


}




/// @nodoc


class _successSignin implements AuthState {
  const _successSignin({required this.message});
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successSigninCopyWith<_successSignin> get copyWith => __$successSigninCopyWithImpl<_successSignin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successSignin&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.successSignin(message: $message)';
}


}

/// @nodoc
abstract mixin class _$successSigninCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$successSigninCopyWith(_successSignin value, $Res Function(_successSignin) _then) = __$successSigninCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$successSigninCopyWithImpl<$Res>
    implements _$successSigninCopyWith<$Res> {
  __$successSigninCopyWithImpl(this._self, this._then);

  final _successSignin _self;
  final $Res Function(_successSignin) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_successSignin(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _successCreateAccount implements AuthState {
  const _successCreateAccount({required this.message});
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successCreateAccountCopyWith<_successCreateAccount> get copyWith => __$successCreateAccountCopyWithImpl<_successCreateAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successCreateAccount&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.successCreateAccount(message: $message)';
}


}

/// @nodoc
abstract mixin class _$successCreateAccountCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$successCreateAccountCopyWith(_successCreateAccount value, $Res Function(_successCreateAccount) _then) = __$successCreateAccountCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$successCreateAccountCopyWithImpl<$Res>
    implements _$successCreateAccountCopyWith<$Res> {
  __$successCreateAccountCopyWithImpl(this._self, this._then);

  final _successCreateAccount _self;
  final $Res Function(_successCreateAccount) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_successCreateAccount(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _successForgetPassword implements AuthState {
  const _successForgetPassword({required this.message});
  

 final  String message;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successForgetPasswordCopyWith<_successForgetPassword> get copyWith => __$successForgetPasswordCopyWithImpl<_successForgetPassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successForgetPassword&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthState.successForgetPassword(message: $message)';
}


}

/// @nodoc
abstract mixin class _$successForgetPasswordCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$successForgetPasswordCopyWith(_successForgetPassword value, $Res Function(_successForgetPassword) _then) = __$successForgetPasswordCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$successForgetPasswordCopyWithImpl<$Res>
    implements _$successForgetPasswordCopyWith<$Res> {
  __$successForgetPasswordCopyWithImpl(this._self, this._then);

  final _successForgetPassword _self;
  final $Res Function(_successForgetPassword) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_successForgetPassword(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _successToggle implements AuthState {
  const _successToggle({required this.isShow});
  

 final  bool isShow;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$successToggleCopyWith<_successToggle> get copyWith => __$successToggleCopyWithImpl<_successToggle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _successToggle&&(identical(other.isShow, isShow) || other.isShow == isShow));
}


@override
int get hashCode => Object.hash(runtimeType,isShow);

@override
String toString() {
  return 'AuthState.successToggle(isShow: $isShow)';
}


}

/// @nodoc
abstract mixin class _$successToggleCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$successToggleCopyWith(_successToggle value, $Res Function(_successToggle) _then) = __$successToggleCopyWithImpl;
@useResult
$Res call({
 bool isShow
});




}
/// @nodoc
class __$successToggleCopyWithImpl<$Res>
    implements _$successToggleCopyWith<$Res> {
  __$successToggleCopyWithImpl(this._self, this._then);

  final _successToggle _self;
  final $Res Function(_successToggle) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isShow = null,}) {
  return _then(_successToggle(
isShow: null == isShow ? _self.isShow : isShow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _fail implements AuthState {
  const _fail({required this.reason});
  

 final  String reason;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$failCopyWith<_fail> get copyWith => __$failCopyWithImpl<_fail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _fail&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'AuthState.fail(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$failCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$failCopyWith(_fail value, $Res Function(_fail) _then) = __$failCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class __$failCopyWithImpl<$Res>
    implements _$failCopyWith<$Res> {
  __$failCopyWithImpl(this._self, this._then);

  final _fail _self;
  final $Res Function(_fail) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_fail(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
