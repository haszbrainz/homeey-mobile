// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_ticket_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateTicketState {

 int get step; String? get category; String get location; String get description; Uint8List? get photoBytes; String? get photoExtension; bool get isSubmitting; Ticket? get createdTicket; String? get errorMessage;
/// Create a copy of CreateTicketState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateTicketStateCopyWith<CreateTicketState> get copyWith => _$CreateTicketStateCopyWithImpl<CreateTicketState>(this as CreateTicketState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateTicketState&&(identical(other.step, step) || other.step == step)&&(identical(other.category, category) || other.category == category)&&(identical(other.location, location) || other.location == location)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.photoBytes, photoBytes)&&(identical(other.photoExtension, photoExtension) || other.photoExtension == photoExtension)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.createdTicket, createdTicket) || other.createdTicket == createdTicket)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,step,category,location,description,const DeepCollectionEquality().hash(photoBytes),photoExtension,isSubmitting,createdTicket,errorMessage);

@override
String toString() {
  return 'CreateTicketState(step: $step, category: $category, location: $location, description: $description, photoBytes: $photoBytes, photoExtension: $photoExtension, isSubmitting: $isSubmitting, createdTicket: $createdTicket, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CreateTicketStateCopyWith<$Res>  {
  factory $CreateTicketStateCopyWith(CreateTicketState value, $Res Function(CreateTicketState) _then) = _$CreateTicketStateCopyWithImpl;
@useResult
$Res call({
 int step, String? category, String location, String description, Uint8List? photoBytes, String? photoExtension, bool isSubmitting, Ticket? createdTicket, String? errorMessage
});




}
/// @nodoc
class _$CreateTicketStateCopyWithImpl<$Res>
    implements $CreateTicketStateCopyWith<$Res> {
  _$CreateTicketStateCopyWithImpl(this._self, this._then);

  final CreateTicketState _self;
  final $Res Function(CreateTicketState) _then;

/// Create a copy of CreateTicketState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? category = freezed,Object? location = null,Object? description = null,Object? photoBytes = freezed,Object? photoExtension = freezed,Object? isSubmitting = null,Object? createdTicket = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,photoBytes: freezed == photoBytes ? _self.photoBytes : photoBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,photoExtension: freezed == photoExtension ? _self.photoExtension : photoExtension // ignore: cast_nullable_to_non_nullable
as String?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,createdTicket: freezed == createdTicket ? _self.createdTicket : createdTicket // ignore: cast_nullable_to_non_nullable
as Ticket?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateTicketState].
extension CreateTicketStatePatterns on CreateTicketState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateTicketState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateTicketState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateTicketState value)  $default,){
final _that = this;
switch (_that) {
case _CreateTicketState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateTicketState value)?  $default,){
final _that = this;
switch (_that) {
case _CreateTicketState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int step,  String? category,  String location,  String description,  Uint8List? photoBytes,  String? photoExtension,  bool isSubmitting,  Ticket? createdTicket,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateTicketState() when $default != null:
return $default(_that.step,_that.category,_that.location,_that.description,_that.photoBytes,_that.photoExtension,_that.isSubmitting,_that.createdTicket,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int step,  String? category,  String location,  String description,  Uint8List? photoBytes,  String? photoExtension,  bool isSubmitting,  Ticket? createdTicket,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CreateTicketState():
return $default(_that.step,_that.category,_that.location,_that.description,_that.photoBytes,_that.photoExtension,_that.isSubmitting,_that.createdTicket,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int step,  String? category,  String location,  String description,  Uint8List? photoBytes,  String? photoExtension,  bool isSubmitting,  Ticket? createdTicket,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CreateTicketState() when $default != null:
return $default(_that.step,_that.category,_that.location,_that.description,_that.photoBytes,_that.photoExtension,_that.isSubmitting,_that.createdTicket,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CreateTicketState extends CreateTicketState {
  const _CreateTicketState({this.step = 1, this.category, this.location = 'Ruang Tamu', this.description = '', this.photoBytes, this.photoExtension, this.isSubmitting = false, this.createdTicket, this.errorMessage}): super._();
  

@override@JsonKey() final  int step;
@override final  String? category;
@override@JsonKey() final  String location;
@override@JsonKey() final  String description;
@override final  Uint8List? photoBytes;
@override final  String? photoExtension;
@override@JsonKey() final  bool isSubmitting;
@override final  Ticket? createdTicket;
@override final  String? errorMessage;

/// Create a copy of CreateTicketState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateTicketStateCopyWith<_CreateTicketState> get copyWith => __$CreateTicketStateCopyWithImpl<_CreateTicketState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateTicketState&&(identical(other.step, step) || other.step == step)&&(identical(other.category, category) || other.category == category)&&(identical(other.location, location) || other.location == location)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.photoBytes, photoBytes)&&(identical(other.photoExtension, photoExtension) || other.photoExtension == photoExtension)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.createdTicket, createdTicket) || other.createdTicket == createdTicket)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,step,category,location,description,const DeepCollectionEquality().hash(photoBytes),photoExtension,isSubmitting,createdTicket,errorMessage);

@override
String toString() {
  return 'CreateTicketState(step: $step, category: $category, location: $location, description: $description, photoBytes: $photoBytes, photoExtension: $photoExtension, isSubmitting: $isSubmitting, createdTicket: $createdTicket, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CreateTicketStateCopyWith<$Res> implements $CreateTicketStateCopyWith<$Res> {
  factory _$CreateTicketStateCopyWith(_CreateTicketState value, $Res Function(_CreateTicketState) _then) = __$CreateTicketStateCopyWithImpl;
@override @useResult
$Res call({
 int step, String? category, String location, String description, Uint8List? photoBytes, String? photoExtension, bool isSubmitting, Ticket? createdTicket, String? errorMessage
});




}
/// @nodoc
class __$CreateTicketStateCopyWithImpl<$Res>
    implements _$CreateTicketStateCopyWith<$Res> {
  __$CreateTicketStateCopyWithImpl(this._self, this._then);

  final _CreateTicketState _self;
  final $Res Function(_CreateTicketState) _then;

/// Create a copy of CreateTicketState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? category = freezed,Object? location = null,Object? description = null,Object? photoBytes = freezed,Object? photoExtension = freezed,Object? isSubmitting = null,Object? createdTicket = freezed,Object? errorMessage = freezed,}) {
  return _then(_CreateTicketState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,photoBytes: freezed == photoBytes ? _self.photoBytes : photoBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,photoExtension: freezed == photoExtension ? _self.photoExtension : photoExtension // ignore: cast_nullable_to_non_nullable
as String?,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,createdTicket: freezed == createdTicket ? _self.createdTicket : createdTicket // ignore: cast_nullable_to_non_nullable
as Ticket?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
