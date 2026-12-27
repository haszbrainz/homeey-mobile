// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'security_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SecurityEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SecurityEvent()';
}


}

/// @nodoc
class $SecurityEventCopyWith<$Res>  {
$SecurityEventCopyWith(SecurityEvent _, $Res Function(SecurityEvent) __);
}


/// Adds pattern-matching-related methods to [SecurityEvent].
extension SecurityEventPatterns on SecurityEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SecurityStarted value)?  started,TResult Function( _SecurityRefreshRequested value)?  refreshRequested,TResult Function( _RealtimeEventReceived value)?  realtimeEventReceived,TResult Function( _AdvancePressed value)?  advancePressed,TResult Function( _SecurityClearFeedback value)?  clearFeedback,TResult Function( _SecurityReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityStarted() when started != null:
return started(_that);case _SecurityRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _RealtimeEventReceived() when realtimeEventReceived != null:
return realtimeEventReceived(_that);case _AdvancePressed() when advancePressed != null:
return advancePressed(_that);case _SecurityClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _SecurityReset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SecurityStarted value)  started,required TResult Function( _SecurityRefreshRequested value)  refreshRequested,required TResult Function( _RealtimeEventReceived value)  realtimeEventReceived,required TResult Function( _AdvancePressed value)  advancePressed,required TResult Function( _SecurityClearFeedback value)  clearFeedback,required TResult Function( _SecurityReset value)  reset,}){
final _that = this;
switch (_that) {
case _SecurityStarted():
return started(_that);case _SecurityRefreshRequested():
return refreshRequested(_that);case _RealtimeEventReceived():
return realtimeEventReceived(_that);case _AdvancePressed():
return advancePressed(_that);case _SecurityClearFeedback():
return clearFeedback(_that);case _SecurityReset():
return reset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SecurityStarted value)?  started,TResult? Function( _SecurityRefreshRequested value)?  refreshRequested,TResult? Function( _RealtimeEventReceived value)?  realtimeEventReceived,TResult? Function( _AdvancePressed value)?  advancePressed,TResult? Function( _SecurityClearFeedback value)?  clearFeedback,TResult? Function( _SecurityReset value)?  reset,}){
final _that = this;
switch (_that) {
case _SecurityStarted() when started != null:
return started(_that);case _SecurityRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _RealtimeEventReceived() when realtimeEventReceived != null:
return realtimeEventReceived(_that);case _AdvancePressed() when advancePressed != null:
return advancePressed(_that);case _SecurityClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _SecurityReset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( SafetyReport report)?  realtimeEventReceived,TResult Function( String reportId)?  advancePressed,TResult Function()?  clearFeedback,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityStarted() when started != null:
return started();case _SecurityRefreshRequested() when refreshRequested != null:
return refreshRequested();case _RealtimeEventReceived() when realtimeEventReceived != null:
return realtimeEventReceived(_that.report);case _AdvancePressed() when advancePressed != null:
return advancePressed(_that.reportId);case _SecurityClearFeedback() when clearFeedback != null:
return clearFeedback();case _SecurityReset() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( SafetyReport report)  realtimeEventReceived,required TResult Function( String reportId)  advancePressed,required TResult Function()  clearFeedback,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case _SecurityStarted():
return started();case _SecurityRefreshRequested():
return refreshRequested();case _RealtimeEventReceived():
return realtimeEventReceived(_that.report);case _AdvancePressed():
return advancePressed(_that.reportId);case _SecurityClearFeedback():
return clearFeedback();case _SecurityReset():
return reset();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( SafetyReport report)?  realtimeEventReceived,TResult? Function( String reportId)?  advancePressed,TResult? Function()?  clearFeedback,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case _SecurityStarted() when started != null:
return started();case _SecurityRefreshRequested() when refreshRequested != null:
return refreshRequested();case _RealtimeEventReceived() when realtimeEventReceived != null:
return realtimeEventReceived(_that.report);case _AdvancePressed() when advancePressed != null:
return advancePressed(_that.reportId);case _SecurityClearFeedback() when clearFeedback != null:
return clearFeedback();case _SecurityReset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class _SecurityStarted implements SecurityEvent {
  const _SecurityStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SecurityEvent.started()';
}


}




/// @nodoc


class _SecurityRefreshRequested implements SecurityEvent {
  const _SecurityRefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SecurityEvent.refreshRequested()';
}


}




/// @nodoc


class _RealtimeEventReceived implements SecurityEvent {
  const _RealtimeEventReceived(this.report);
  

 final  SafetyReport report;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RealtimeEventReceivedCopyWith<_RealtimeEventReceived> get copyWith => __$RealtimeEventReceivedCopyWithImpl<_RealtimeEventReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RealtimeEventReceived&&(identical(other.report, report) || other.report == report));
}


@override
int get hashCode => Object.hash(runtimeType,report);

@override
String toString() {
  return 'SecurityEvent.realtimeEventReceived(report: $report)';
}


}

/// @nodoc
abstract mixin class _$RealtimeEventReceivedCopyWith<$Res> implements $SecurityEventCopyWith<$Res> {
  factory _$RealtimeEventReceivedCopyWith(_RealtimeEventReceived value, $Res Function(_RealtimeEventReceived) _then) = __$RealtimeEventReceivedCopyWithImpl;
@useResult
$Res call({
 SafetyReport report
});




}
/// @nodoc
class __$RealtimeEventReceivedCopyWithImpl<$Res>
    implements _$RealtimeEventReceivedCopyWith<$Res> {
  __$RealtimeEventReceivedCopyWithImpl(this._self, this._then);

  final _RealtimeEventReceived _self;
  final $Res Function(_RealtimeEventReceived) _then;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? report = null,}) {
  return _then(_RealtimeEventReceived(
null == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as SafetyReport,
  ));
}


}

/// @nodoc


class _AdvancePressed implements SecurityEvent {
  const _AdvancePressed(this.reportId);
  

 final  String reportId;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdvancePressedCopyWith<_AdvancePressed> get copyWith => __$AdvancePressedCopyWithImpl<_AdvancePressed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdvancePressed&&(identical(other.reportId, reportId) || other.reportId == reportId));
}


@override
int get hashCode => Object.hash(runtimeType,reportId);

@override
String toString() {
  return 'SecurityEvent.advancePressed(reportId: $reportId)';
}


}

/// @nodoc
abstract mixin class _$AdvancePressedCopyWith<$Res> implements $SecurityEventCopyWith<$Res> {
  factory _$AdvancePressedCopyWith(_AdvancePressed value, $Res Function(_AdvancePressed) _then) = __$AdvancePressedCopyWithImpl;
@useResult
$Res call({
 String reportId
});




}
/// @nodoc
class __$AdvancePressedCopyWithImpl<$Res>
    implements _$AdvancePressedCopyWith<$Res> {
  __$AdvancePressedCopyWithImpl(this._self, this._then);

  final _AdvancePressed _self;
  final $Res Function(_AdvancePressed) _then;

/// Create a copy of SecurityEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reportId = null,}) {
  return _then(_AdvancePressed(
null == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SecurityClearFeedback implements SecurityEvent {
  const _SecurityClearFeedback();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityClearFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SecurityEvent.clearFeedback()';
}


}




/// @nodoc


class _SecurityReset implements SecurityEvent {
  const _SecurityReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SecurityEvent.reset()';
}


}




/// @nodoc
mixin _$SecurityState {

 bool get isLoading; bool get isSubmitting; List<SafetyReport> get reports; String? get errorMessage; String? get successMessage;
/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SecurityStateCopyWith<SecurityState> get copyWith => _$SecurityStateCopyWithImpl<SecurityState>(this as SecurityState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecurityState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&const DeepCollectionEquality().equals(other.reports, reports)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSubmitting,const DeepCollectionEquality().hash(reports),errorMessage,successMessage);

@override
String toString() {
  return 'SecurityState(isLoading: $isLoading, isSubmitting: $isSubmitting, reports: $reports, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $SecurityStateCopyWith<$Res>  {
  factory $SecurityStateCopyWith(SecurityState value, $Res Function(SecurityState) _then) = _$SecurityStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isSubmitting, List<SafetyReport> reports, String? errorMessage, String? successMessage
});




}
/// @nodoc
class _$SecurityStateCopyWithImpl<$Res>
    implements $SecurityStateCopyWith<$Res> {
  _$SecurityStateCopyWithImpl(this._self, this._then);

  final SecurityState _self;
  final $Res Function(SecurityState) _then;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isSubmitting = null,Object? reports = null,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<SafetyReport>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SecurityState].
extension SecurityStatePatterns on SecurityState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SecurityState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SecurityState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SecurityState value)  $default,){
final _that = this;
switch (_that) {
case _SecurityState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SecurityState value)?  $default,){
final _that = this;
switch (_that) {
case _SecurityState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isSubmitting,  List<SafetyReport> reports,  String? errorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SecurityState() when $default != null:
return $default(_that.isLoading,_that.isSubmitting,_that.reports,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isSubmitting,  List<SafetyReport> reports,  String? errorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _SecurityState():
return $default(_that.isLoading,_that.isSubmitting,_that.reports,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isSubmitting,  List<SafetyReport> reports,  String? errorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _SecurityState() when $default != null:
return $default(_that.isLoading,_that.isSubmitting,_that.reports,_that.errorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SecurityState extends SecurityState {
  const _SecurityState({this.isLoading = false, this.isSubmitting = false, final  List<SafetyReport> reports = const [], this.errorMessage, this.successMessage}): _reports = reports,super._();
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSubmitting;
 final  List<SafetyReport> _reports;
@override@JsonKey() List<SafetyReport> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}

@override final  String? errorMessage;
@override final  String? successMessage;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SecurityStateCopyWith<_SecurityState> get copyWith => __$SecurityStateCopyWithImpl<_SecurityState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecurityState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&const DeepCollectionEquality().equals(other._reports, _reports)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSubmitting,const DeepCollectionEquality().hash(_reports),errorMessage,successMessage);

@override
String toString() {
  return 'SecurityState(isLoading: $isLoading, isSubmitting: $isSubmitting, reports: $reports, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$SecurityStateCopyWith<$Res> implements $SecurityStateCopyWith<$Res> {
  factory _$SecurityStateCopyWith(_SecurityState value, $Res Function(_SecurityState) _then) = __$SecurityStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isSubmitting, List<SafetyReport> reports, String? errorMessage, String? successMessage
});




}
/// @nodoc
class __$SecurityStateCopyWithImpl<$Res>
    implements _$SecurityStateCopyWith<$Res> {
  __$SecurityStateCopyWithImpl(this._self, this._then);

  final _SecurityState _self;
  final $Res Function(_SecurityState) _then;

/// Create a copy of SecurityState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isSubmitting = null,Object? reports = null,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_SecurityState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<SafetyReport>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
