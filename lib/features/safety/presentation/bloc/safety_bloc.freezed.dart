// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'safety_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SafetyEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SafetyEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SafetyEvent()';
}


}

/// @nodoc
class $SafetyEventCopyWith<$Res>  {
$SafetyEventCopyWith(SafetyEvent _, $Res Function(SafetyEvent) __);
}


/// Adds pattern-matching-related methods to [SafetyEvent].
extension SafetyEventPatterns on SafetyEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadMyReports value)?  loadMyReports,TResult Function( _SosSubmitted value)?  sosSubmitted,TResult Function( _ObservationSubmitted value)?  observationSubmitted,TResult Function( _ClearFeedback value)?  clearFeedback,TResult Function( _ResetSafety value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadMyReports() when loadMyReports != null:
return loadMyReports(_that);case _SosSubmitted() when sosSubmitted != null:
return sosSubmitted(_that);case _ObservationSubmitted() when observationSubmitted != null:
return observationSubmitted(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _ResetSafety() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadMyReports value)  loadMyReports,required TResult Function( _SosSubmitted value)  sosSubmitted,required TResult Function( _ObservationSubmitted value)  observationSubmitted,required TResult Function( _ClearFeedback value)  clearFeedback,required TResult Function( _ResetSafety value)  reset,}){
final _that = this;
switch (_that) {
case _LoadMyReports():
return loadMyReports(_that);case _SosSubmitted():
return sosSubmitted(_that);case _ObservationSubmitted():
return observationSubmitted(_that);case _ClearFeedback():
return clearFeedback(_that);case _ResetSafety():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadMyReports value)?  loadMyReports,TResult? Function( _SosSubmitted value)?  sosSubmitted,TResult? Function( _ObservationSubmitted value)?  observationSubmitted,TResult? Function( _ClearFeedback value)?  clearFeedback,TResult? Function( _ResetSafety value)?  reset,}){
final _that = this;
switch (_that) {
case _LoadMyReports() when loadMyReports != null:
return loadMyReports(_that);case _SosSubmitted() when sosSubmitted != null:
return sosSubmitted(_that);case _ObservationSubmitted() when observationSubmitted != null:
return observationSubmitted(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _ResetSafety() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadMyReports,TResult Function( String reportType,  String note)?  sosSubmitted,TResult Function( String reportType,  String targetLocation,  String description,  bool isAnonymous)?  observationSubmitted,TResult Function()?  clearFeedback,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadMyReports() when loadMyReports != null:
return loadMyReports();case _SosSubmitted() when sosSubmitted != null:
return sosSubmitted(_that.reportType,_that.note);case _ObservationSubmitted() when observationSubmitted != null:
return observationSubmitted(_that.reportType,_that.targetLocation,_that.description,_that.isAnonymous);case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _ResetSafety() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadMyReports,required TResult Function( String reportType,  String note)  sosSubmitted,required TResult Function( String reportType,  String targetLocation,  String description,  bool isAnonymous)  observationSubmitted,required TResult Function()  clearFeedback,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case _LoadMyReports():
return loadMyReports();case _SosSubmitted():
return sosSubmitted(_that.reportType,_that.note);case _ObservationSubmitted():
return observationSubmitted(_that.reportType,_that.targetLocation,_that.description,_that.isAnonymous);case _ClearFeedback():
return clearFeedback();case _ResetSafety():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadMyReports,TResult? Function( String reportType,  String note)?  sosSubmitted,TResult? Function( String reportType,  String targetLocation,  String description,  bool isAnonymous)?  observationSubmitted,TResult? Function()?  clearFeedback,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case _LoadMyReports() when loadMyReports != null:
return loadMyReports();case _SosSubmitted() when sosSubmitted != null:
return sosSubmitted(_that.reportType,_that.note);case _ObservationSubmitted() when observationSubmitted != null:
return observationSubmitted(_that.reportType,_that.targetLocation,_that.description,_that.isAnonymous);case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _ResetSafety() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class _LoadMyReports implements SafetyEvent {
  const _LoadMyReports();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMyReports);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SafetyEvent.loadMyReports()';
}


}




/// @nodoc


class _SosSubmitted implements SafetyEvent {
  const _SosSubmitted({required this.reportType, required this.note});
  

 final  String reportType;
 final  String note;

/// Create a copy of SafetyEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SosSubmittedCopyWith<_SosSubmitted> get copyWith => __$SosSubmittedCopyWithImpl<_SosSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SosSubmitted&&(identical(other.reportType, reportType) || other.reportType == reportType)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,reportType,note);

@override
String toString() {
  return 'SafetyEvent.sosSubmitted(reportType: $reportType, note: $note)';
}


}

/// @nodoc
abstract mixin class _$SosSubmittedCopyWith<$Res> implements $SafetyEventCopyWith<$Res> {
  factory _$SosSubmittedCopyWith(_SosSubmitted value, $Res Function(_SosSubmitted) _then) = __$SosSubmittedCopyWithImpl;
@useResult
$Res call({
 String reportType, String note
});




}
/// @nodoc
class __$SosSubmittedCopyWithImpl<$Res>
    implements _$SosSubmittedCopyWith<$Res> {
  __$SosSubmittedCopyWithImpl(this._self, this._then);

  final _SosSubmitted _self;
  final $Res Function(_SosSubmitted) _then;

/// Create a copy of SafetyEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reportType = null,Object? note = null,}) {
  return _then(_SosSubmitted(
reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ObservationSubmitted implements SafetyEvent {
  const _ObservationSubmitted({required this.reportType, required this.targetLocation, required this.description, required this.isAnonymous});
  

 final  String reportType;
 final  String targetLocation;
 final  String description;
 final  bool isAnonymous;

/// Create a copy of SafetyEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObservationSubmittedCopyWith<_ObservationSubmitted> get copyWith => __$ObservationSubmittedCopyWithImpl<_ObservationSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObservationSubmitted&&(identical(other.reportType, reportType) || other.reportType == reportType)&&(identical(other.targetLocation, targetLocation) || other.targetLocation == targetLocation)&&(identical(other.description, description) || other.description == description)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous));
}


@override
int get hashCode => Object.hash(runtimeType,reportType,targetLocation,description,isAnonymous);

@override
String toString() {
  return 'SafetyEvent.observationSubmitted(reportType: $reportType, targetLocation: $targetLocation, description: $description, isAnonymous: $isAnonymous)';
}


}

/// @nodoc
abstract mixin class _$ObservationSubmittedCopyWith<$Res> implements $SafetyEventCopyWith<$Res> {
  factory _$ObservationSubmittedCopyWith(_ObservationSubmitted value, $Res Function(_ObservationSubmitted) _then) = __$ObservationSubmittedCopyWithImpl;
@useResult
$Res call({
 String reportType, String targetLocation, String description, bool isAnonymous
});




}
/// @nodoc
class __$ObservationSubmittedCopyWithImpl<$Res>
    implements _$ObservationSubmittedCopyWith<$Res> {
  __$ObservationSubmittedCopyWithImpl(this._self, this._then);

  final _ObservationSubmitted _self;
  final $Res Function(_ObservationSubmitted) _then;

/// Create a copy of SafetyEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reportType = null,Object? targetLocation = null,Object? description = null,Object? isAnonymous = null,}) {
  return _then(_ObservationSubmitted(
reportType: null == reportType ? _self.reportType : reportType // ignore: cast_nullable_to_non_nullable
as String,targetLocation: null == targetLocation ? _self.targetLocation : targetLocation // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ClearFeedback implements SafetyEvent {
  const _ClearFeedback();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SafetyEvent.clearFeedback()';
}


}




/// @nodoc


class _ResetSafety implements SafetyEvent {
  const _ResetSafety();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetSafety);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SafetyEvent.reset()';
}


}




/// @nodoc
mixin _$SafetyState {

 bool get isLoading; bool get isSubmitting; List<SafetyReport> get myReports; SafetyReport? get lastCreatedReport; String? get errorMessage; String? get successMessage;
/// Create a copy of SafetyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SafetyStateCopyWith<SafetyState> get copyWith => _$SafetyStateCopyWithImpl<SafetyState>(this as SafetyState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SafetyState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&const DeepCollectionEquality().equals(other.myReports, myReports)&&(identical(other.lastCreatedReport, lastCreatedReport) || other.lastCreatedReport == lastCreatedReport)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSubmitting,const DeepCollectionEquality().hash(myReports),lastCreatedReport,errorMessage,successMessage);

@override
String toString() {
  return 'SafetyState(isLoading: $isLoading, isSubmitting: $isSubmitting, myReports: $myReports, lastCreatedReport: $lastCreatedReport, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $SafetyStateCopyWith<$Res>  {
  factory $SafetyStateCopyWith(SafetyState value, $Res Function(SafetyState) _then) = _$SafetyStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isSubmitting, List<SafetyReport> myReports, SafetyReport? lastCreatedReport, String? errorMessage, String? successMessage
});




}
/// @nodoc
class _$SafetyStateCopyWithImpl<$Res>
    implements $SafetyStateCopyWith<$Res> {
  _$SafetyStateCopyWithImpl(this._self, this._then);

  final SafetyState _self;
  final $Res Function(SafetyState) _then;

/// Create a copy of SafetyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isSubmitting = null,Object? myReports = null,Object? lastCreatedReport = freezed,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,myReports: null == myReports ? _self.myReports : myReports // ignore: cast_nullable_to_non_nullable
as List<SafetyReport>,lastCreatedReport: freezed == lastCreatedReport ? _self.lastCreatedReport : lastCreatedReport // ignore: cast_nullable_to_non_nullable
as SafetyReport?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SafetyState].
extension SafetyStatePatterns on SafetyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SafetyState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SafetyState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SafetyState value)  $default,){
final _that = this;
switch (_that) {
case _SafetyState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SafetyState value)?  $default,){
final _that = this;
switch (_that) {
case _SafetyState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isSubmitting,  List<SafetyReport> myReports,  SafetyReport? lastCreatedReport,  String? errorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SafetyState() when $default != null:
return $default(_that.isLoading,_that.isSubmitting,_that.myReports,_that.lastCreatedReport,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isSubmitting,  List<SafetyReport> myReports,  SafetyReport? lastCreatedReport,  String? errorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _SafetyState():
return $default(_that.isLoading,_that.isSubmitting,_that.myReports,_that.lastCreatedReport,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isSubmitting,  List<SafetyReport> myReports,  SafetyReport? lastCreatedReport,  String? errorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _SafetyState() when $default != null:
return $default(_that.isLoading,_that.isSubmitting,_that.myReports,_that.lastCreatedReport,_that.errorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SafetyState implements SafetyState {
  const _SafetyState({this.isLoading = false, this.isSubmitting = false, final  List<SafetyReport> myReports = const [], this.lastCreatedReport, this.errorMessage, this.successMessage}): _myReports = myReports;
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSubmitting;
 final  List<SafetyReport> _myReports;
@override@JsonKey() List<SafetyReport> get myReports {
  if (_myReports is EqualUnmodifiableListView) return _myReports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_myReports);
}

@override final  SafetyReport? lastCreatedReport;
@override final  String? errorMessage;
@override final  String? successMessage;

/// Create a copy of SafetyState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SafetyStateCopyWith<_SafetyState> get copyWith => __$SafetyStateCopyWithImpl<_SafetyState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SafetyState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&const DeepCollectionEquality().equals(other._myReports, _myReports)&&(identical(other.lastCreatedReport, lastCreatedReport) || other.lastCreatedReport == lastCreatedReport)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSubmitting,const DeepCollectionEquality().hash(_myReports),lastCreatedReport,errorMessage,successMessage);

@override
String toString() {
  return 'SafetyState(isLoading: $isLoading, isSubmitting: $isSubmitting, myReports: $myReports, lastCreatedReport: $lastCreatedReport, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$SafetyStateCopyWith<$Res> implements $SafetyStateCopyWith<$Res> {
  factory _$SafetyStateCopyWith(_SafetyState value, $Res Function(_SafetyState) _then) = __$SafetyStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isSubmitting, List<SafetyReport> myReports, SafetyReport? lastCreatedReport, String? errorMessage, String? successMessage
});




}
/// @nodoc
class __$SafetyStateCopyWithImpl<$Res>
    implements _$SafetyStateCopyWith<$Res> {
  __$SafetyStateCopyWithImpl(this._self, this._then);

  final _SafetyState _self;
  final $Res Function(_SafetyState) _then;

/// Create a copy of SafetyState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isSubmitting = null,Object? myReports = null,Object? lastCreatedReport = freezed,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_SafetyState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,myReports: null == myReports ? _self._myReports : myReports // ignore: cast_nullable_to_non_nullable
as List<SafetyReport>,lastCreatedReport: freezed == lastCreatedReport ? _self.lastCreatedReport : lastCreatedReport // ignore: cast_nullable_to_non_nullable
as SafetyReport?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
