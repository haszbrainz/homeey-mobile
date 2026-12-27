// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resident_dashboard_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResidentDashboardState {

 bool get isLoading; ResidentDashboardData? get data; String? get errorMessage;
/// Create a copy of ResidentDashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResidentDashboardStateCopyWith<ResidentDashboardState> get copyWith => _$ResidentDashboardStateCopyWithImpl<ResidentDashboardState>(this as ResidentDashboardState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResidentDashboardState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.data, data) || other.data == data)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,data,errorMessage);

@override
String toString() {
  return 'ResidentDashboardState(isLoading: $isLoading, data: $data, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ResidentDashboardStateCopyWith<$Res>  {
  factory $ResidentDashboardStateCopyWith(ResidentDashboardState value, $Res Function(ResidentDashboardState) _then) = _$ResidentDashboardStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, ResidentDashboardData? data, String? errorMessage
});




}
/// @nodoc
class _$ResidentDashboardStateCopyWithImpl<$Res>
    implements $ResidentDashboardStateCopyWith<$Res> {
  _$ResidentDashboardStateCopyWithImpl(this._self, this._then);

  final ResidentDashboardState _self;
  final $Res Function(ResidentDashboardState) _then;

/// Create a copy of ResidentDashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? data = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ResidentDashboardData?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ResidentDashboardState].
extension ResidentDashboardStatePatterns on ResidentDashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResidentDashboardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResidentDashboardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResidentDashboardState value)  $default,){
final _that = this;
switch (_that) {
case _ResidentDashboardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResidentDashboardState value)?  $default,){
final _that = this;
switch (_that) {
case _ResidentDashboardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  ResidentDashboardData? data,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResidentDashboardState() when $default != null:
return $default(_that.isLoading,_that.data,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  ResidentDashboardData? data,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ResidentDashboardState():
return $default(_that.isLoading,_that.data,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  ResidentDashboardData? data,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ResidentDashboardState() when $default != null:
return $default(_that.isLoading,_that.data,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ResidentDashboardState implements ResidentDashboardState {
  const _ResidentDashboardState({this.isLoading = false, this.data, this.errorMessage});
  

@override@JsonKey() final  bool isLoading;
@override final  ResidentDashboardData? data;
@override final  String? errorMessage;

/// Create a copy of ResidentDashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResidentDashboardStateCopyWith<_ResidentDashboardState> get copyWith => __$ResidentDashboardStateCopyWithImpl<_ResidentDashboardState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResidentDashboardState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.data, data) || other.data == data)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,data,errorMessage);

@override
String toString() {
  return 'ResidentDashboardState(isLoading: $isLoading, data: $data, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ResidentDashboardStateCopyWith<$Res> implements $ResidentDashboardStateCopyWith<$Res> {
  factory _$ResidentDashboardStateCopyWith(_ResidentDashboardState value, $Res Function(_ResidentDashboardState) _then) = __$ResidentDashboardStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, ResidentDashboardData? data, String? errorMessage
});




}
/// @nodoc
class __$ResidentDashboardStateCopyWithImpl<$Res>
    implements _$ResidentDashboardStateCopyWith<$Res> {
  __$ResidentDashboardStateCopyWithImpl(this._self, this._then);

  final _ResidentDashboardState _self;
  final $Res Function(_ResidentDashboardState) _then;

/// Create a copy of ResidentDashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? data = freezed,Object? errorMessage = freezed,}) {
  return _then(_ResidentDashboardState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ResidentDashboardData?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
