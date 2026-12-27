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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CheckSession value)?  checkSession,TResult Function( _LoginSubmitted value)?  loginSubmitted,TResult Function( _PasswordResetRequested value)?  passwordResetRequested,TResult Function( _NewPasswordSubmitted value)?  newPasswordSubmitted,TResult Function( _RecoveryLinkOpened value)?  recoveryLinkOpened,TResult Function( _SignedInLinkOpened value)?  signedInLinkOpened,TResult Function( _LogoutRequested value)?  logoutRequested,TResult Function( _PrivacyUpdated value)?  privacyUpdated,TResult Function( _WhatsappPhoneUpdated value)?  whatsappPhoneUpdated,TResult Function( _ResidentProfileUpdated value)?  residentProfileUpdated,TResult Function( _HouseHandoverSubmitted value)?  houseHandoverSubmitted,TResult Function( _OccupantHistoryRequested value)?  occupantHistoryRequested,TResult Function( _ClearAuthFlows value)?  clearAuthFlows,TResult Function( _ClearFeedback value)?  clearFeedback,TResult Function( _ClearError value)?  clearError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckSession() when checkSession != null:
return checkSession(_that);case _LoginSubmitted() when loginSubmitted != null:
return loginSubmitted(_that);case _PasswordResetRequested() when passwordResetRequested != null:
return passwordResetRequested(_that);case _NewPasswordSubmitted() when newPasswordSubmitted != null:
return newPasswordSubmitted(_that);case _RecoveryLinkOpened() when recoveryLinkOpened != null:
return recoveryLinkOpened(_that);case _SignedInLinkOpened() when signedInLinkOpened != null:
return signedInLinkOpened(_that);case _LogoutRequested() when logoutRequested != null:
return logoutRequested(_that);case _PrivacyUpdated() when privacyUpdated != null:
return privacyUpdated(_that);case _WhatsappPhoneUpdated() when whatsappPhoneUpdated != null:
return whatsappPhoneUpdated(_that);case _ResidentProfileUpdated() when residentProfileUpdated != null:
return residentProfileUpdated(_that);case _HouseHandoverSubmitted() when houseHandoverSubmitted != null:
return houseHandoverSubmitted(_that);case _OccupantHistoryRequested() when occupantHistoryRequested != null:
return occupantHistoryRequested(_that);case _ClearAuthFlows() when clearAuthFlows != null:
return clearAuthFlows(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _ClearError() when clearError != null:
return clearError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CheckSession value)  checkSession,required TResult Function( _LoginSubmitted value)  loginSubmitted,required TResult Function( _PasswordResetRequested value)  passwordResetRequested,required TResult Function( _NewPasswordSubmitted value)  newPasswordSubmitted,required TResult Function( _RecoveryLinkOpened value)  recoveryLinkOpened,required TResult Function( _SignedInLinkOpened value)  signedInLinkOpened,required TResult Function( _LogoutRequested value)  logoutRequested,required TResult Function( _PrivacyUpdated value)  privacyUpdated,required TResult Function( _WhatsappPhoneUpdated value)  whatsappPhoneUpdated,required TResult Function( _ResidentProfileUpdated value)  residentProfileUpdated,required TResult Function( _HouseHandoverSubmitted value)  houseHandoverSubmitted,required TResult Function( _OccupantHistoryRequested value)  occupantHistoryRequested,required TResult Function( _ClearAuthFlows value)  clearAuthFlows,required TResult Function( _ClearFeedback value)  clearFeedback,required TResult Function( _ClearError value)  clearError,}){
final _that = this;
switch (_that) {
case _CheckSession():
return checkSession(_that);case _LoginSubmitted():
return loginSubmitted(_that);case _PasswordResetRequested():
return passwordResetRequested(_that);case _NewPasswordSubmitted():
return newPasswordSubmitted(_that);case _RecoveryLinkOpened():
return recoveryLinkOpened(_that);case _SignedInLinkOpened():
return signedInLinkOpened(_that);case _LogoutRequested():
return logoutRequested(_that);case _PrivacyUpdated():
return privacyUpdated(_that);case _WhatsappPhoneUpdated():
return whatsappPhoneUpdated(_that);case _ResidentProfileUpdated():
return residentProfileUpdated(_that);case _HouseHandoverSubmitted():
return houseHandoverSubmitted(_that);case _OccupantHistoryRequested():
return occupantHistoryRequested(_that);case _ClearAuthFlows():
return clearAuthFlows(_that);case _ClearFeedback():
return clearFeedback(_that);case _ClearError():
return clearError(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CheckSession value)?  checkSession,TResult? Function( _LoginSubmitted value)?  loginSubmitted,TResult? Function( _PasswordResetRequested value)?  passwordResetRequested,TResult? Function( _NewPasswordSubmitted value)?  newPasswordSubmitted,TResult? Function( _RecoveryLinkOpened value)?  recoveryLinkOpened,TResult? Function( _SignedInLinkOpened value)?  signedInLinkOpened,TResult? Function( _LogoutRequested value)?  logoutRequested,TResult? Function( _PrivacyUpdated value)?  privacyUpdated,TResult? Function( _WhatsappPhoneUpdated value)?  whatsappPhoneUpdated,TResult? Function( _ResidentProfileUpdated value)?  residentProfileUpdated,TResult? Function( _HouseHandoverSubmitted value)?  houseHandoverSubmitted,TResult? Function( _OccupantHistoryRequested value)?  occupantHistoryRequested,TResult? Function( _ClearAuthFlows value)?  clearAuthFlows,TResult? Function( _ClearFeedback value)?  clearFeedback,TResult? Function( _ClearError value)?  clearError,}){
final _that = this;
switch (_that) {
case _CheckSession() when checkSession != null:
return checkSession(_that);case _LoginSubmitted() when loginSubmitted != null:
return loginSubmitted(_that);case _PasswordResetRequested() when passwordResetRequested != null:
return passwordResetRequested(_that);case _NewPasswordSubmitted() when newPasswordSubmitted != null:
return newPasswordSubmitted(_that);case _RecoveryLinkOpened() when recoveryLinkOpened != null:
return recoveryLinkOpened(_that);case _SignedInLinkOpened() when signedInLinkOpened != null:
return signedInLinkOpened(_that);case _LogoutRequested() when logoutRequested != null:
return logoutRequested(_that);case _PrivacyUpdated() when privacyUpdated != null:
return privacyUpdated(_that);case _WhatsappPhoneUpdated() when whatsappPhoneUpdated != null:
return whatsappPhoneUpdated(_that);case _ResidentProfileUpdated() when residentProfileUpdated != null:
return residentProfileUpdated(_that);case _HouseHandoverSubmitted() when houseHandoverSubmitted != null:
return houseHandoverSubmitted(_that);case _OccupantHistoryRequested() when occupantHistoryRequested != null:
return occupantHistoryRequested(_that);case _ClearAuthFlows() when clearAuthFlows != null:
return clearAuthFlows(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _ClearError() when clearError != null:
return clearError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  checkSession,TResult Function( String identifier,  String password)?  loginSubmitted,TResult Function( String email)?  passwordResetRequested,TResult Function( String newPassword)?  newPasswordSubmitted,TResult Function()?  recoveryLinkOpened,TResult Function()?  signedInLinkOpened,TResult Function()?  logoutRequested,TResult Function( bool consentSensor,  bool consentDeveloperTech,  bool consentWa)?  privacyUpdated,TResult Function( String phoneWa)?  whatsappPhoneUpdated,TResult Function( String fullName,  String residentType,  String residentEmail,  String phoneWa,  bool isInitialOnboarding)?  residentProfileUpdated,TResult Function( String newFullName,  String newResidentType,  String newEmail,  String newPhoneWa,  String handoverNote,  String? newPassword)?  houseHandoverSubmitted,TResult Function()?  occupantHistoryRequested,TResult Function()?  clearAuthFlows,TResult Function()?  clearFeedback,TResult Function()?  clearError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckSession() when checkSession != null:
return checkSession();case _LoginSubmitted() when loginSubmitted != null:
return loginSubmitted(_that.identifier,_that.password);case _PasswordResetRequested() when passwordResetRequested != null:
return passwordResetRequested(_that.email);case _NewPasswordSubmitted() when newPasswordSubmitted != null:
return newPasswordSubmitted(_that.newPassword);case _RecoveryLinkOpened() when recoveryLinkOpened != null:
return recoveryLinkOpened();case _SignedInLinkOpened() when signedInLinkOpened != null:
return signedInLinkOpened();case _LogoutRequested() when logoutRequested != null:
return logoutRequested();case _PrivacyUpdated() when privacyUpdated != null:
return privacyUpdated(_that.consentSensor,_that.consentDeveloperTech,_that.consentWa);case _WhatsappPhoneUpdated() when whatsappPhoneUpdated != null:
return whatsappPhoneUpdated(_that.phoneWa);case _ResidentProfileUpdated() when residentProfileUpdated != null:
return residentProfileUpdated(_that.fullName,_that.residentType,_that.residentEmail,_that.phoneWa,_that.isInitialOnboarding);case _HouseHandoverSubmitted() when houseHandoverSubmitted != null:
return houseHandoverSubmitted(_that.newFullName,_that.newResidentType,_that.newEmail,_that.newPhoneWa,_that.handoverNote,_that.newPassword);case _OccupantHistoryRequested() when occupantHistoryRequested != null:
return occupantHistoryRequested();case _ClearAuthFlows() when clearAuthFlows != null:
return clearAuthFlows();case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _ClearError() when clearError != null:
return clearError();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  checkSession,required TResult Function( String identifier,  String password)  loginSubmitted,required TResult Function( String email)  passwordResetRequested,required TResult Function( String newPassword)  newPasswordSubmitted,required TResult Function()  recoveryLinkOpened,required TResult Function()  signedInLinkOpened,required TResult Function()  logoutRequested,required TResult Function( bool consentSensor,  bool consentDeveloperTech,  bool consentWa)  privacyUpdated,required TResult Function( String phoneWa)  whatsappPhoneUpdated,required TResult Function( String fullName,  String residentType,  String residentEmail,  String phoneWa,  bool isInitialOnboarding)  residentProfileUpdated,required TResult Function( String newFullName,  String newResidentType,  String newEmail,  String newPhoneWa,  String handoverNote,  String? newPassword)  houseHandoverSubmitted,required TResult Function()  occupantHistoryRequested,required TResult Function()  clearAuthFlows,required TResult Function()  clearFeedback,required TResult Function()  clearError,}) {final _that = this;
switch (_that) {
case _CheckSession():
return checkSession();case _LoginSubmitted():
return loginSubmitted(_that.identifier,_that.password);case _PasswordResetRequested():
return passwordResetRequested(_that.email);case _NewPasswordSubmitted():
return newPasswordSubmitted(_that.newPassword);case _RecoveryLinkOpened():
return recoveryLinkOpened();case _SignedInLinkOpened():
return signedInLinkOpened();case _LogoutRequested():
return logoutRequested();case _PrivacyUpdated():
return privacyUpdated(_that.consentSensor,_that.consentDeveloperTech,_that.consentWa);case _WhatsappPhoneUpdated():
return whatsappPhoneUpdated(_that.phoneWa);case _ResidentProfileUpdated():
return residentProfileUpdated(_that.fullName,_that.residentType,_that.residentEmail,_that.phoneWa,_that.isInitialOnboarding);case _HouseHandoverSubmitted():
return houseHandoverSubmitted(_that.newFullName,_that.newResidentType,_that.newEmail,_that.newPhoneWa,_that.handoverNote,_that.newPassword);case _OccupantHistoryRequested():
return occupantHistoryRequested();case _ClearAuthFlows():
return clearAuthFlows();case _ClearFeedback():
return clearFeedback();case _ClearError():
return clearError();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  checkSession,TResult? Function( String identifier,  String password)?  loginSubmitted,TResult? Function( String email)?  passwordResetRequested,TResult? Function( String newPassword)?  newPasswordSubmitted,TResult? Function()?  recoveryLinkOpened,TResult? Function()?  signedInLinkOpened,TResult? Function()?  logoutRequested,TResult? Function( bool consentSensor,  bool consentDeveloperTech,  bool consentWa)?  privacyUpdated,TResult? Function( String phoneWa)?  whatsappPhoneUpdated,TResult? Function( String fullName,  String residentType,  String residentEmail,  String phoneWa,  bool isInitialOnboarding)?  residentProfileUpdated,TResult? Function( String newFullName,  String newResidentType,  String newEmail,  String newPhoneWa,  String handoverNote,  String? newPassword)?  houseHandoverSubmitted,TResult? Function()?  occupantHistoryRequested,TResult? Function()?  clearAuthFlows,TResult? Function()?  clearFeedback,TResult? Function()?  clearError,}) {final _that = this;
switch (_that) {
case _CheckSession() when checkSession != null:
return checkSession();case _LoginSubmitted() when loginSubmitted != null:
return loginSubmitted(_that.identifier,_that.password);case _PasswordResetRequested() when passwordResetRequested != null:
return passwordResetRequested(_that.email);case _NewPasswordSubmitted() when newPasswordSubmitted != null:
return newPasswordSubmitted(_that.newPassword);case _RecoveryLinkOpened() when recoveryLinkOpened != null:
return recoveryLinkOpened();case _SignedInLinkOpened() when signedInLinkOpened != null:
return signedInLinkOpened();case _LogoutRequested() when logoutRequested != null:
return logoutRequested();case _PrivacyUpdated() when privacyUpdated != null:
return privacyUpdated(_that.consentSensor,_that.consentDeveloperTech,_that.consentWa);case _WhatsappPhoneUpdated() when whatsappPhoneUpdated != null:
return whatsappPhoneUpdated(_that.phoneWa);case _ResidentProfileUpdated() when residentProfileUpdated != null:
return residentProfileUpdated(_that.fullName,_that.residentType,_that.residentEmail,_that.phoneWa,_that.isInitialOnboarding);case _HouseHandoverSubmitted() when houseHandoverSubmitted != null:
return houseHandoverSubmitted(_that.newFullName,_that.newResidentType,_that.newEmail,_that.newPhoneWa,_that.handoverNote,_that.newPassword);case _OccupantHistoryRequested() when occupantHistoryRequested != null:
return occupantHistoryRequested();case _ClearAuthFlows() when clearAuthFlows != null:
return clearAuthFlows();case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _ClearError() when clearError != null:
return clearError();case _:
  return null;

}
}

}

/// @nodoc


class _CheckSession implements AuthEvent {
  const _CheckSession();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckSession);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.checkSession()';
}


}




/// @nodoc


class _LoginSubmitted implements AuthEvent {
  const _LoginSubmitted({required this.identifier, required this.password});
  

 final  String identifier;
 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginSubmittedCopyWith<_LoginSubmitted> get copyWith => __$LoginSubmittedCopyWithImpl<_LoginSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginSubmitted&&(identical(other.identifier, identifier) || other.identifier == identifier)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,identifier,password);

@override
String toString() {
  return 'AuthEvent.loginSubmitted(identifier: $identifier, password: $password)';
}


}

/// @nodoc
abstract mixin class _$LoginSubmittedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$LoginSubmittedCopyWith(_LoginSubmitted value, $Res Function(_LoginSubmitted) _then) = __$LoginSubmittedCopyWithImpl;
@useResult
$Res call({
 String identifier, String password
});




}
/// @nodoc
class __$LoginSubmittedCopyWithImpl<$Res>
    implements _$LoginSubmittedCopyWith<$Res> {
  __$LoginSubmittedCopyWithImpl(this._self, this._then);

  final _LoginSubmitted _self;
  final $Res Function(_LoginSubmitted) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? identifier = null,Object? password = null,}) {
  return _then(_LoginSubmitted(
identifier: null == identifier ? _self.identifier : identifier // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PasswordResetRequested implements AuthEvent {
  const _PasswordResetRequested(this.email);
  

 final  String email;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PasswordResetRequestedCopyWith<_PasswordResetRequested> get copyWith => __$PasswordResetRequestedCopyWithImpl<_PasswordResetRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PasswordResetRequested&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'AuthEvent.passwordResetRequested(email: $email)';
}


}

/// @nodoc
abstract mixin class _$PasswordResetRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$PasswordResetRequestedCopyWith(_PasswordResetRequested value, $Res Function(_PasswordResetRequested) _then) = __$PasswordResetRequestedCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class __$PasswordResetRequestedCopyWithImpl<$Res>
    implements _$PasswordResetRequestedCopyWith<$Res> {
  __$PasswordResetRequestedCopyWithImpl(this._self, this._then);

  final _PasswordResetRequested _self;
  final $Res Function(_PasswordResetRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_PasswordResetRequested(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NewPasswordSubmitted implements AuthEvent {
  const _NewPasswordSubmitted(this.newPassword);
  

 final  String newPassword;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewPasswordSubmittedCopyWith<_NewPasswordSubmitted> get copyWith => __$NewPasswordSubmittedCopyWithImpl<_NewPasswordSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewPasswordSubmitted&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword));
}


@override
int get hashCode => Object.hash(runtimeType,newPassword);

@override
String toString() {
  return 'AuthEvent.newPasswordSubmitted(newPassword: $newPassword)';
}


}

/// @nodoc
abstract mixin class _$NewPasswordSubmittedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$NewPasswordSubmittedCopyWith(_NewPasswordSubmitted value, $Res Function(_NewPasswordSubmitted) _then) = __$NewPasswordSubmittedCopyWithImpl;
@useResult
$Res call({
 String newPassword
});




}
/// @nodoc
class __$NewPasswordSubmittedCopyWithImpl<$Res>
    implements _$NewPasswordSubmittedCopyWith<$Res> {
  __$NewPasswordSubmittedCopyWithImpl(this._self, this._then);

  final _NewPasswordSubmitted _self;
  final $Res Function(_NewPasswordSubmitted) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newPassword = null,}) {
  return _then(_NewPasswordSubmitted(
null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RecoveryLinkOpened implements AuthEvent {
  const _RecoveryLinkOpened();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecoveryLinkOpened);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.recoveryLinkOpened()';
}


}




/// @nodoc


class _SignedInLinkOpened implements AuthEvent {
  const _SignedInLinkOpened();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignedInLinkOpened);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.signedInLinkOpened()';
}


}




/// @nodoc


class _LogoutRequested implements AuthEvent {
  const _LogoutRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogoutRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.logoutRequested()';
}


}




/// @nodoc


class _PrivacyUpdated implements AuthEvent {
  const _PrivacyUpdated({required this.consentSensor, required this.consentDeveloperTech, required this.consentWa});
  

 final  bool consentSensor;
 final  bool consentDeveloperTech;
 final  bool consentWa;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrivacyUpdatedCopyWith<_PrivacyUpdated> get copyWith => __$PrivacyUpdatedCopyWithImpl<_PrivacyUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrivacyUpdated&&(identical(other.consentSensor, consentSensor) || other.consentSensor == consentSensor)&&(identical(other.consentDeveloperTech, consentDeveloperTech) || other.consentDeveloperTech == consentDeveloperTech)&&(identical(other.consentWa, consentWa) || other.consentWa == consentWa));
}


@override
int get hashCode => Object.hash(runtimeType,consentSensor,consentDeveloperTech,consentWa);

@override
String toString() {
  return 'AuthEvent.privacyUpdated(consentSensor: $consentSensor, consentDeveloperTech: $consentDeveloperTech, consentWa: $consentWa)';
}


}

/// @nodoc
abstract mixin class _$PrivacyUpdatedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$PrivacyUpdatedCopyWith(_PrivacyUpdated value, $Res Function(_PrivacyUpdated) _then) = __$PrivacyUpdatedCopyWithImpl;
@useResult
$Res call({
 bool consentSensor, bool consentDeveloperTech, bool consentWa
});




}
/// @nodoc
class __$PrivacyUpdatedCopyWithImpl<$Res>
    implements _$PrivacyUpdatedCopyWith<$Res> {
  __$PrivacyUpdatedCopyWithImpl(this._self, this._then);

  final _PrivacyUpdated _self;
  final $Res Function(_PrivacyUpdated) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? consentSensor = null,Object? consentDeveloperTech = null,Object? consentWa = null,}) {
  return _then(_PrivacyUpdated(
consentSensor: null == consentSensor ? _self.consentSensor : consentSensor // ignore: cast_nullable_to_non_nullable
as bool,consentDeveloperTech: null == consentDeveloperTech ? _self.consentDeveloperTech : consentDeveloperTech // ignore: cast_nullable_to_non_nullable
as bool,consentWa: null == consentWa ? _self.consentWa : consentWa // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _WhatsappPhoneUpdated implements AuthEvent {
  const _WhatsappPhoneUpdated(this.phoneWa);
  

 final  String phoneWa;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WhatsappPhoneUpdatedCopyWith<_WhatsappPhoneUpdated> get copyWith => __$WhatsappPhoneUpdatedCopyWithImpl<_WhatsappPhoneUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WhatsappPhoneUpdated&&(identical(other.phoneWa, phoneWa) || other.phoneWa == phoneWa));
}


@override
int get hashCode => Object.hash(runtimeType,phoneWa);

@override
String toString() {
  return 'AuthEvent.whatsappPhoneUpdated(phoneWa: $phoneWa)';
}


}

/// @nodoc
abstract mixin class _$WhatsappPhoneUpdatedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$WhatsappPhoneUpdatedCopyWith(_WhatsappPhoneUpdated value, $Res Function(_WhatsappPhoneUpdated) _then) = __$WhatsappPhoneUpdatedCopyWithImpl;
@useResult
$Res call({
 String phoneWa
});




}
/// @nodoc
class __$WhatsappPhoneUpdatedCopyWithImpl<$Res>
    implements _$WhatsappPhoneUpdatedCopyWith<$Res> {
  __$WhatsappPhoneUpdatedCopyWithImpl(this._self, this._then);

  final _WhatsappPhoneUpdated _self;
  final $Res Function(_WhatsappPhoneUpdated) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phoneWa = null,}) {
  return _then(_WhatsappPhoneUpdated(
null == phoneWa ? _self.phoneWa : phoneWa // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ResidentProfileUpdated implements AuthEvent {
  const _ResidentProfileUpdated({required this.fullName, required this.residentType, required this.residentEmail, required this.phoneWa, this.isInitialOnboarding = false});
  

 final  String fullName;
 final  String residentType;
 final  String residentEmail;
 final  String phoneWa;
@JsonKey() final  bool isInitialOnboarding;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResidentProfileUpdatedCopyWith<_ResidentProfileUpdated> get copyWith => __$ResidentProfileUpdatedCopyWithImpl<_ResidentProfileUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResidentProfileUpdated&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.residentType, residentType) || other.residentType == residentType)&&(identical(other.residentEmail, residentEmail) || other.residentEmail == residentEmail)&&(identical(other.phoneWa, phoneWa) || other.phoneWa == phoneWa)&&(identical(other.isInitialOnboarding, isInitialOnboarding) || other.isInitialOnboarding == isInitialOnboarding));
}


@override
int get hashCode => Object.hash(runtimeType,fullName,residentType,residentEmail,phoneWa,isInitialOnboarding);

@override
String toString() {
  return 'AuthEvent.residentProfileUpdated(fullName: $fullName, residentType: $residentType, residentEmail: $residentEmail, phoneWa: $phoneWa, isInitialOnboarding: $isInitialOnboarding)';
}


}

/// @nodoc
abstract mixin class _$ResidentProfileUpdatedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$ResidentProfileUpdatedCopyWith(_ResidentProfileUpdated value, $Res Function(_ResidentProfileUpdated) _then) = __$ResidentProfileUpdatedCopyWithImpl;
@useResult
$Res call({
 String fullName, String residentType, String residentEmail, String phoneWa, bool isInitialOnboarding
});




}
/// @nodoc
class __$ResidentProfileUpdatedCopyWithImpl<$Res>
    implements _$ResidentProfileUpdatedCopyWith<$Res> {
  __$ResidentProfileUpdatedCopyWithImpl(this._self, this._then);

  final _ResidentProfileUpdated _self;
  final $Res Function(_ResidentProfileUpdated) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? residentType = null,Object? residentEmail = null,Object? phoneWa = null,Object? isInitialOnboarding = null,}) {
  return _then(_ResidentProfileUpdated(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,residentType: null == residentType ? _self.residentType : residentType // ignore: cast_nullable_to_non_nullable
as String,residentEmail: null == residentEmail ? _self.residentEmail : residentEmail // ignore: cast_nullable_to_non_nullable
as String,phoneWa: null == phoneWa ? _self.phoneWa : phoneWa // ignore: cast_nullable_to_non_nullable
as String,isInitialOnboarding: null == isInitialOnboarding ? _self.isInitialOnboarding : isInitialOnboarding // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _HouseHandoverSubmitted implements AuthEvent {
  const _HouseHandoverSubmitted({required this.newFullName, required this.newResidentType, required this.newEmail, required this.newPhoneWa, required this.handoverNote, this.newPassword});
  

 final  String newFullName;
 final  String newResidentType;
 final  String newEmail;
 final  String newPhoneWa;
 final  String handoverNote;
 final  String? newPassword;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HouseHandoverSubmittedCopyWith<_HouseHandoverSubmitted> get copyWith => __$HouseHandoverSubmittedCopyWithImpl<_HouseHandoverSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HouseHandoverSubmitted&&(identical(other.newFullName, newFullName) || other.newFullName == newFullName)&&(identical(other.newResidentType, newResidentType) || other.newResidentType == newResidentType)&&(identical(other.newEmail, newEmail) || other.newEmail == newEmail)&&(identical(other.newPhoneWa, newPhoneWa) || other.newPhoneWa == newPhoneWa)&&(identical(other.handoverNote, handoverNote) || other.handoverNote == handoverNote)&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword));
}


@override
int get hashCode => Object.hash(runtimeType,newFullName,newResidentType,newEmail,newPhoneWa,handoverNote,newPassword);

@override
String toString() {
  return 'AuthEvent.houseHandoverSubmitted(newFullName: $newFullName, newResidentType: $newResidentType, newEmail: $newEmail, newPhoneWa: $newPhoneWa, handoverNote: $handoverNote, newPassword: $newPassword)';
}


}

/// @nodoc
abstract mixin class _$HouseHandoverSubmittedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$HouseHandoverSubmittedCopyWith(_HouseHandoverSubmitted value, $Res Function(_HouseHandoverSubmitted) _then) = __$HouseHandoverSubmittedCopyWithImpl;
@useResult
$Res call({
 String newFullName, String newResidentType, String newEmail, String newPhoneWa, String handoverNote, String? newPassword
});




}
/// @nodoc
class __$HouseHandoverSubmittedCopyWithImpl<$Res>
    implements _$HouseHandoverSubmittedCopyWith<$Res> {
  __$HouseHandoverSubmittedCopyWithImpl(this._self, this._then);

  final _HouseHandoverSubmitted _self;
  final $Res Function(_HouseHandoverSubmitted) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newFullName = null,Object? newResidentType = null,Object? newEmail = null,Object? newPhoneWa = null,Object? handoverNote = null,Object? newPassword = freezed,}) {
  return _then(_HouseHandoverSubmitted(
newFullName: null == newFullName ? _self.newFullName : newFullName // ignore: cast_nullable_to_non_nullable
as String,newResidentType: null == newResidentType ? _self.newResidentType : newResidentType // ignore: cast_nullable_to_non_nullable
as String,newEmail: null == newEmail ? _self.newEmail : newEmail // ignore: cast_nullable_to_non_nullable
as String,newPhoneWa: null == newPhoneWa ? _self.newPhoneWa : newPhoneWa // ignore: cast_nullable_to_non_nullable
as String,handoverNote: null == handoverNote ? _self.handoverNote : handoverNote // ignore: cast_nullable_to_non_nullable
as String,newPassword: freezed == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _OccupantHistoryRequested implements AuthEvent {
  const _OccupantHistoryRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OccupantHistoryRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.occupantHistoryRequested()';
}


}




/// @nodoc


class _ClearAuthFlows implements AuthEvent {
  const _ClearAuthFlows();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearAuthFlows);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.clearAuthFlows()';
}


}




/// @nodoc


class _ClearFeedback implements AuthEvent {
  const _ClearFeedback();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.clearFeedback()';
}


}




/// @nodoc


class _ClearError implements AuthEvent {
  const _ClearError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.clearError()';
}


}




/// @nodoc
mixin _$AuthState {

 AuthStatus get status; UserProfile? get profile; List<UnitOccupantRecord> get occupantHistory; String? get errorMessage; String? get feedbackMessage; String? get passwordResetEmailSent; bool get isPasswordRecovery; int get lockRemainingSeconds; bool get isUpdatingPrivacy; bool get isUpdatingPhone; bool get isUpdatingProfile; bool get isLoadingHistory; bool get isAuthActionLoading; bool get handoverSuccess;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.status, status) || other.status == status)&&(identical(other.profile, profile) || other.profile == profile)&&const DeepCollectionEquality().equals(other.occupantHistory, occupantHistory)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.feedbackMessage, feedbackMessage) || other.feedbackMessage == feedbackMessage)&&(identical(other.passwordResetEmailSent, passwordResetEmailSent) || other.passwordResetEmailSent == passwordResetEmailSent)&&(identical(other.isPasswordRecovery, isPasswordRecovery) || other.isPasswordRecovery == isPasswordRecovery)&&(identical(other.lockRemainingSeconds, lockRemainingSeconds) || other.lockRemainingSeconds == lockRemainingSeconds)&&(identical(other.isUpdatingPrivacy, isUpdatingPrivacy) || other.isUpdatingPrivacy == isUpdatingPrivacy)&&(identical(other.isUpdatingPhone, isUpdatingPhone) || other.isUpdatingPhone == isUpdatingPhone)&&(identical(other.isUpdatingProfile, isUpdatingProfile) || other.isUpdatingProfile == isUpdatingProfile)&&(identical(other.isLoadingHistory, isLoadingHistory) || other.isLoadingHistory == isLoadingHistory)&&(identical(other.isAuthActionLoading, isAuthActionLoading) || other.isAuthActionLoading == isAuthActionLoading)&&(identical(other.handoverSuccess, handoverSuccess) || other.handoverSuccess == handoverSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,status,profile,const DeepCollectionEquality().hash(occupantHistory),errorMessage,feedbackMessage,passwordResetEmailSent,isPasswordRecovery,lockRemainingSeconds,isUpdatingPrivacy,isUpdatingPhone,isUpdatingProfile,isLoadingHistory,isAuthActionLoading,handoverSuccess);

@override
String toString() {
  return 'AuthState(status: $status, profile: $profile, occupantHistory: $occupantHistory, errorMessage: $errorMessage, feedbackMessage: $feedbackMessage, passwordResetEmailSent: $passwordResetEmailSent, isPasswordRecovery: $isPasswordRecovery, lockRemainingSeconds: $lockRemainingSeconds, isUpdatingPrivacy: $isUpdatingPrivacy, isUpdatingPhone: $isUpdatingPhone, isUpdatingProfile: $isUpdatingProfile, isLoadingHistory: $isLoadingHistory, isAuthActionLoading: $isAuthActionLoading, handoverSuccess: $handoverSuccess)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 AuthStatus status, UserProfile? profile, List<UnitOccupantRecord> occupantHistory, String? errorMessage, String? feedbackMessage, String? passwordResetEmailSent, bool isPasswordRecovery, int lockRemainingSeconds, bool isUpdatingPrivacy, bool isUpdatingPhone, bool isUpdatingProfile, bool isLoadingHistory, bool isAuthActionLoading, bool handoverSuccess
});




}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? profile = freezed,Object? occupantHistory = null,Object? errorMessage = freezed,Object? feedbackMessage = freezed,Object? passwordResetEmailSent = freezed,Object? isPasswordRecovery = null,Object? lockRemainingSeconds = null,Object? isUpdatingPrivacy = null,Object? isUpdatingPhone = null,Object? isUpdatingProfile = null,Object? isLoadingHistory = null,Object? isAuthActionLoading = null,Object? handoverSuccess = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthStatus,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserProfile?,occupantHistory: null == occupantHistory ? _self.occupantHistory : occupantHistory // ignore: cast_nullable_to_non_nullable
as List<UnitOccupantRecord>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,feedbackMessage: freezed == feedbackMessage ? _self.feedbackMessage : feedbackMessage // ignore: cast_nullable_to_non_nullable
as String?,passwordResetEmailSent: freezed == passwordResetEmailSent ? _self.passwordResetEmailSent : passwordResetEmailSent // ignore: cast_nullable_to_non_nullable
as String?,isPasswordRecovery: null == isPasswordRecovery ? _self.isPasswordRecovery : isPasswordRecovery // ignore: cast_nullable_to_non_nullable
as bool,lockRemainingSeconds: null == lockRemainingSeconds ? _self.lockRemainingSeconds : lockRemainingSeconds // ignore: cast_nullable_to_non_nullable
as int,isUpdatingPrivacy: null == isUpdatingPrivacy ? _self.isUpdatingPrivacy : isUpdatingPrivacy // ignore: cast_nullable_to_non_nullable
as bool,isUpdatingPhone: null == isUpdatingPhone ? _self.isUpdatingPhone : isUpdatingPhone // ignore: cast_nullable_to_non_nullable
as bool,isUpdatingProfile: null == isUpdatingProfile ? _self.isUpdatingProfile : isUpdatingProfile // ignore: cast_nullable_to_non_nullable
as bool,isLoadingHistory: null == isLoadingHistory ? _self.isLoadingHistory : isLoadingHistory // ignore: cast_nullable_to_non_nullable
as bool,isAuthActionLoading: null == isAuthActionLoading ? _self.isAuthActionLoading : isAuthActionLoading // ignore: cast_nullable_to_non_nullable
as bool,handoverSuccess: null == handoverSuccess ? _self.handoverSuccess : handoverSuccess // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AuthStatus status,  UserProfile? profile,  List<UnitOccupantRecord> occupantHistory,  String? errorMessage,  String? feedbackMessage,  String? passwordResetEmailSent,  bool isPasswordRecovery,  int lockRemainingSeconds,  bool isUpdatingPrivacy,  bool isUpdatingPhone,  bool isUpdatingProfile,  bool isLoadingHistory,  bool isAuthActionLoading,  bool handoverSuccess)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.status,_that.profile,_that.occupantHistory,_that.errorMessage,_that.feedbackMessage,_that.passwordResetEmailSent,_that.isPasswordRecovery,_that.lockRemainingSeconds,_that.isUpdatingPrivacy,_that.isUpdatingPhone,_that.isUpdatingProfile,_that.isLoadingHistory,_that.isAuthActionLoading,_that.handoverSuccess);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AuthStatus status,  UserProfile? profile,  List<UnitOccupantRecord> occupantHistory,  String? errorMessage,  String? feedbackMessage,  String? passwordResetEmailSent,  bool isPasswordRecovery,  int lockRemainingSeconds,  bool isUpdatingPrivacy,  bool isUpdatingPhone,  bool isUpdatingProfile,  bool isLoadingHistory,  bool isAuthActionLoading,  bool handoverSuccess)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.status,_that.profile,_that.occupantHistory,_that.errorMessage,_that.feedbackMessage,_that.passwordResetEmailSent,_that.isPasswordRecovery,_that.lockRemainingSeconds,_that.isUpdatingPrivacy,_that.isUpdatingPhone,_that.isUpdatingProfile,_that.isLoadingHistory,_that.isAuthActionLoading,_that.handoverSuccess);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AuthStatus status,  UserProfile? profile,  List<UnitOccupantRecord> occupantHistory,  String? errorMessage,  String? feedbackMessage,  String? passwordResetEmailSent,  bool isPasswordRecovery,  int lockRemainingSeconds,  bool isUpdatingPrivacy,  bool isUpdatingPhone,  bool isUpdatingProfile,  bool isLoadingHistory,  bool isAuthActionLoading,  bool handoverSuccess)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.status,_that.profile,_that.occupantHistory,_that.errorMessage,_that.feedbackMessage,_that.passwordResetEmailSent,_that.isPasswordRecovery,_that.lockRemainingSeconds,_that.isUpdatingPrivacy,_that.isUpdatingPhone,_that.isUpdatingProfile,_that.isLoadingHistory,_that.isAuthActionLoading,_that.handoverSuccess);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState implements AuthState {
  const _AuthState({this.status = AuthStatus.initial, this.profile, final  List<UnitOccupantRecord> occupantHistory = const <UnitOccupantRecord>[], this.errorMessage, this.feedbackMessage, this.passwordResetEmailSent, this.isPasswordRecovery = false, this.lockRemainingSeconds = 0, this.isUpdatingPrivacy = false, this.isUpdatingPhone = false, this.isUpdatingProfile = false, this.isLoadingHistory = false, this.isAuthActionLoading = false, this.handoverSuccess = false}): _occupantHistory = occupantHistory;
  

@override@JsonKey() final  AuthStatus status;
@override final  UserProfile? profile;
 final  List<UnitOccupantRecord> _occupantHistory;
@override@JsonKey() List<UnitOccupantRecord> get occupantHistory {
  if (_occupantHistory is EqualUnmodifiableListView) return _occupantHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_occupantHistory);
}

@override final  String? errorMessage;
@override final  String? feedbackMessage;
@override final  String? passwordResetEmailSent;
@override@JsonKey() final  bool isPasswordRecovery;
@override@JsonKey() final  int lockRemainingSeconds;
@override@JsonKey() final  bool isUpdatingPrivacy;
@override@JsonKey() final  bool isUpdatingPhone;
@override@JsonKey() final  bool isUpdatingProfile;
@override@JsonKey() final  bool isLoadingHistory;
@override@JsonKey() final  bool isAuthActionLoading;
@override@JsonKey() final  bool handoverSuccess;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.status, status) || other.status == status)&&(identical(other.profile, profile) || other.profile == profile)&&const DeepCollectionEquality().equals(other._occupantHistory, _occupantHistory)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.feedbackMessage, feedbackMessage) || other.feedbackMessage == feedbackMessage)&&(identical(other.passwordResetEmailSent, passwordResetEmailSent) || other.passwordResetEmailSent == passwordResetEmailSent)&&(identical(other.isPasswordRecovery, isPasswordRecovery) || other.isPasswordRecovery == isPasswordRecovery)&&(identical(other.lockRemainingSeconds, lockRemainingSeconds) || other.lockRemainingSeconds == lockRemainingSeconds)&&(identical(other.isUpdatingPrivacy, isUpdatingPrivacy) || other.isUpdatingPrivacy == isUpdatingPrivacy)&&(identical(other.isUpdatingPhone, isUpdatingPhone) || other.isUpdatingPhone == isUpdatingPhone)&&(identical(other.isUpdatingProfile, isUpdatingProfile) || other.isUpdatingProfile == isUpdatingProfile)&&(identical(other.isLoadingHistory, isLoadingHistory) || other.isLoadingHistory == isLoadingHistory)&&(identical(other.isAuthActionLoading, isAuthActionLoading) || other.isAuthActionLoading == isAuthActionLoading)&&(identical(other.handoverSuccess, handoverSuccess) || other.handoverSuccess == handoverSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,status,profile,const DeepCollectionEquality().hash(_occupantHistory),errorMessage,feedbackMessage,passwordResetEmailSent,isPasswordRecovery,lockRemainingSeconds,isUpdatingPrivacy,isUpdatingPhone,isUpdatingProfile,isLoadingHistory,isAuthActionLoading,handoverSuccess);

@override
String toString() {
  return 'AuthState(status: $status, profile: $profile, occupantHistory: $occupantHistory, errorMessage: $errorMessage, feedbackMessage: $feedbackMessage, passwordResetEmailSent: $passwordResetEmailSent, isPasswordRecovery: $isPasswordRecovery, lockRemainingSeconds: $lockRemainingSeconds, isUpdatingPrivacy: $isUpdatingPrivacy, isUpdatingPhone: $isUpdatingPhone, isUpdatingProfile: $isUpdatingProfile, isLoadingHistory: $isLoadingHistory, isAuthActionLoading: $isAuthActionLoading, handoverSuccess: $handoverSuccess)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 AuthStatus status, UserProfile? profile, List<UnitOccupantRecord> occupantHistory, String? errorMessage, String? feedbackMessage, String? passwordResetEmailSent, bool isPasswordRecovery, int lockRemainingSeconds, bool isUpdatingPrivacy, bool isUpdatingPhone, bool isUpdatingProfile, bool isLoadingHistory, bool isAuthActionLoading, bool handoverSuccess
});




}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? profile = freezed,Object? occupantHistory = null,Object? errorMessage = freezed,Object? feedbackMessage = freezed,Object? passwordResetEmailSent = freezed,Object? isPasswordRecovery = null,Object? lockRemainingSeconds = null,Object? isUpdatingPrivacy = null,Object? isUpdatingPhone = null,Object? isUpdatingProfile = null,Object? isLoadingHistory = null,Object? isAuthActionLoading = null,Object? handoverSuccess = null,}) {
  return _then(_AuthState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthStatus,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserProfile?,occupantHistory: null == occupantHistory ? _self._occupantHistory : occupantHistory // ignore: cast_nullable_to_non_nullable
as List<UnitOccupantRecord>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,feedbackMessage: freezed == feedbackMessage ? _self.feedbackMessage : feedbackMessage // ignore: cast_nullable_to_non_nullable
as String?,passwordResetEmailSent: freezed == passwordResetEmailSent ? _self.passwordResetEmailSent : passwordResetEmailSent // ignore: cast_nullable_to_non_nullable
as String?,isPasswordRecovery: null == isPasswordRecovery ? _self.isPasswordRecovery : isPasswordRecovery // ignore: cast_nullable_to_non_nullable
as bool,lockRemainingSeconds: null == lockRemainingSeconds ? _self.lockRemainingSeconds : lockRemainingSeconds // ignore: cast_nullable_to_non_nullable
as int,isUpdatingPrivacy: null == isUpdatingPrivacy ? _self.isUpdatingPrivacy : isUpdatingPrivacy // ignore: cast_nullable_to_non_nullable
as bool,isUpdatingPhone: null == isUpdatingPhone ? _self.isUpdatingPhone : isUpdatingPhone // ignore: cast_nullable_to_non_nullable
as bool,isUpdatingProfile: null == isUpdatingProfile ? _self.isUpdatingProfile : isUpdatingProfile // ignore: cast_nullable_to_non_nullable
as bool,isLoadingHistory: null == isLoadingHistory ? _self.isLoadingHistory : isLoadingHistory // ignore: cast_nullable_to_non_nullable
as bool,isAuthActionLoading: null == isAuthActionLoading ? _self.isAuthActionLoading : isAuthActionLoading // ignore: cast_nullable_to_non_nullable
as bool,handoverSuccess: null == handoverSuccess ? _self.handoverSuccess : handoverSuccess // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
