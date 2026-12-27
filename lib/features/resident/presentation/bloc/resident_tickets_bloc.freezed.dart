// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resident_tickets_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResidentTicketsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResidentTicketsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ResidentTicketsEvent()';
}


}

/// @nodoc
class $ResidentTicketsEventCopyWith<$Res>  {
$ResidentTicketsEventCopyWith(ResidentTicketsEvent _, $Res Function(ResidentTicketsEvent) __);
}


/// Adds pattern-matching-related methods to [ResidentTicketsEvent].
extension ResidentTicketsEventPatterns on ResidentTicketsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadRequested value)?  loadRequested,TResult Function( _FilterChanged value)?  filterChanged,TResult Function( _ConfirmRequested value)?  confirmRequested,TResult Function( _ReopenRequested value)?  reopenRequested,TResult Function( _TicketCreated value)?  ticketCreated,TResult Function( _ClearFeedback value)?  clearFeedback,TResult Function( _ResetTickets value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _FilterChanged() when filterChanged != null:
return filterChanged(_that);case _ConfirmRequested() when confirmRequested != null:
return confirmRequested(_that);case _ReopenRequested() when reopenRequested != null:
return reopenRequested(_that);case _TicketCreated() when ticketCreated != null:
return ticketCreated(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _ResetTickets() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadRequested value)  loadRequested,required TResult Function( _FilterChanged value)  filterChanged,required TResult Function( _ConfirmRequested value)  confirmRequested,required TResult Function( _ReopenRequested value)  reopenRequested,required TResult Function( _TicketCreated value)  ticketCreated,required TResult Function( _ClearFeedback value)  clearFeedback,required TResult Function( _ResetTickets value)  reset,}){
final _that = this;
switch (_that) {
case _LoadRequested():
return loadRequested(_that);case _FilterChanged():
return filterChanged(_that);case _ConfirmRequested():
return confirmRequested(_that);case _ReopenRequested():
return reopenRequested(_that);case _TicketCreated():
return ticketCreated(_that);case _ClearFeedback():
return clearFeedback(_that);case _ResetTickets():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadRequested value)?  loadRequested,TResult? Function( _FilterChanged value)?  filterChanged,TResult? Function( _ConfirmRequested value)?  confirmRequested,TResult? Function( _ReopenRequested value)?  reopenRequested,TResult? Function( _TicketCreated value)?  ticketCreated,TResult? Function( _ClearFeedback value)?  clearFeedback,TResult? Function( _ResetTickets value)?  reset,}){
final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested(_that);case _FilterChanged() when filterChanged != null:
return filterChanged(_that);case _ConfirmRequested() when confirmRequested != null:
return confirmRequested(_that);case _ReopenRequested() when reopenRequested != null:
return reopenRequested(_that);case _TicketCreated() when ticketCreated != null:
return ticketCreated(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _ResetTickets() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadRequested,TResult Function( String filter)?  filterChanged,TResult Function( String ticketId)?  confirmRequested,TResult Function( String ticketId)?  reopenRequested,TResult Function( Ticket ticket)?  ticketCreated,TResult Function()?  clearFeedback,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested();case _FilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case _ConfirmRequested() when confirmRequested != null:
return confirmRequested(_that.ticketId);case _ReopenRequested() when reopenRequested != null:
return reopenRequested(_that.ticketId);case _TicketCreated() when ticketCreated != null:
return ticketCreated(_that.ticket);case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _ResetTickets() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadRequested,required TResult Function( String filter)  filterChanged,required TResult Function( String ticketId)  confirmRequested,required TResult Function( String ticketId)  reopenRequested,required TResult Function( Ticket ticket)  ticketCreated,required TResult Function()  clearFeedback,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case _LoadRequested():
return loadRequested();case _FilterChanged():
return filterChanged(_that.filter);case _ConfirmRequested():
return confirmRequested(_that.ticketId);case _ReopenRequested():
return reopenRequested(_that.ticketId);case _TicketCreated():
return ticketCreated(_that.ticket);case _ClearFeedback():
return clearFeedback();case _ResetTickets():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadRequested,TResult? Function( String filter)?  filterChanged,TResult? Function( String ticketId)?  confirmRequested,TResult? Function( String ticketId)?  reopenRequested,TResult? Function( Ticket ticket)?  ticketCreated,TResult? Function()?  clearFeedback,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case _LoadRequested() when loadRequested != null:
return loadRequested();case _FilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case _ConfirmRequested() when confirmRequested != null:
return confirmRequested(_that.ticketId);case _ReopenRequested() when reopenRequested != null:
return reopenRequested(_that.ticketId);case _TicketCreated() when ticketCreated != null:
return ticketCreated(_that.ticket);case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _ResetTickets() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class _LoadRequested implements ResidentTicketsEvent {
  const _LoadRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ResidentTicketsEvent.loadRequested()';
}


}




/// @nodoc


class _FilterChanged implements ResidentTicketsEvent {
  const _FilterChanged(this.filter);
  

 final  String filter;

/// Create a copy of ResidentTicketsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilterChangedCopyWith<_FilterChanged> get copyWith => __$FilterChangedCopyWithImpl<_FilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilterChanged&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'ResidentTicketsEvent.filterChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$FilterChangedCopyWith<$Res> implements $ResidentTicketsEventCopyWith<$Res> {
  factory _$FilterChangedCopyWith(_FilterChanged value, $Res Function(_FilterChanged) _then) = __$FilterChangedCopyWithImpl;
@useResult
$Res call({
 String filter
});




}
/// @nodoc
class __$FilterChangedCopyWithImpl<$Res>
    implements _$FilterChangedCopyWith<$Res> {
  __$FilterChangedCopyWithImpl(this._self, this._then);

  final _FilterChanged _self;
  final $Res Function(_FilterChanged) _then;

/// Create a copy of ResidentTicketsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(_FilterChanged(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ConfirmRequested implements ResidentTicketsEvent {
  const _ConfirmRequested(this.ticketId);
  

 final  String ticketId;

/// Create a copy of ResidentTicketsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmRequestedCopyWith<_ConfirmRequested> get copyWith => __$ConfirmRequestedCopyWithImpl<_ConfirmRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmRequested&&(identical(other.ticketId, ticketId) || other.ticketId == ticketId));
}


@override
int get hashCode => Object.hash(runtimeType,ticketId);

@override
String toString() {
  return 'ResidentTicketsEvent.confirmRequested(ticketId: $ticketId)';
}


}

/// @nodoc
abstract mixin class _$ConfirmRequestedCopyWith<$Res> implements $ResidentTicketsEventCopyWith<$Res> {
  factory _$ConfirmRequestedCopyWith(_ConfirmRequested value, $Res Function(_ConfirmRequested) _then) = __$ConfirmRequestedCopyWithImpl;
@useResult
$Res call({
 String ticketId
});




}
/// @nodoc
class __$ConfirmRequestedCopyWithImpl<$Res>
    implements _$ConfirmRequestedCopyWith<$Res> {
  __$ConfirmRequestedCopyWithImpl(this._self, this._then);

  final _ConfirmRequested _self;
  final $Res Function(_ConfirmRequested) _then;

/// Create a copy of ResidentTicketsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ticketId = null,}) {
  return _then(_ConfirmRequested(
null == ticketId ? _self.ticketId : ticketId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ReopenRequested implements ResidentTicketsEvent {
  const _ReopenRequested(this.ticketId);
  

 final  String ticketId;

/// Create a copy of ResidentTicketsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReopenRequestedCopyWith<_ReopenRequested> get copyWith => __$ReopenRequestedCopyWithImpl<_ReopenRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReopenRequested&&(identical(other.ticketId, ticketId) || other.ticketId == ticketId));
}


@override
int get hashCode => Object.hash(runtimeType,ticketId);

@override
String toString() {
  return 'ResidentTicketsEvent.reopenRequested(ticketId: $ticketId)';
}


}

/// @nodoc
abstract mixin class _$ReopenRequestedCopyWith<$Res> implements $ResidentTicketsEventCopyWith<$Res> {
  factory _$ReopenRequestedCopyWith(_ReopenRequested value, $Res Function(_ReopenRequested) _then) = __$ReopenRequestedCopyWithImpl;
@useResult
$Res call({
 String ticketId
});




}
/// @nodoc
class __$ReopenRequestedCopyWithImpl<$Res>
    implements _$ReopenRequestedCopyWith<$Res> {
  __$ReopenRequestedCopyWithImpl(this._self, this._then);

  final _ReopenRequested _self;
  final $Res Function(_ReopenRequested) _then;

/// Create a copy of ResidentTicketsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ticketId = null,}) {
  return _then(_ReopenRequested(
null == ticketId ? _self.ticketId : ticketId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _TicketCreated implements ResidentTicketsEvent {
  const _TicketCreated(this.ticket);
  

 final  Ticket ticket;

/// Create a copy of ResidentTicketsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TicketCreatedCopyWith<_TicketCreated> get copyWith => __$TicketCreatedCopyWithImpl<_TicketCreated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TicketCreated&&(identical(other.ticket, ticket) || other.ticket == ticket));
}


@override
int get hashCode => Object.hash(runtimeType,ticket);

@override
String toString() {
  return 'ResidentTicketsEvent.ticketCreated(ticket: $ticket)';
}


}

/// @nodoc
abstract mixin class _$TicketCreatedCopyWith<$Res> implements $ResidentTicketsEventCopyWith<$Res> {
  factory _$TicketCreatedCopyWith(_TicketCreated value, $Res Function(_TicketCreated) _then) = __$TicketCreatedCopyWithImpl;
@useResult
$Res call({
 Ticket ticket
});




}
/// @nodoc
class __$TicketCreatedCopyWithImpl<$Res>
    implements _$TicketCreatedCopyWith<$Res> {
  __$TicketCreatedCopyWithImpl(this._self, this._then);

  final _TicketCreated _self;
  final $Res Function(_TicketCreated) _then;

/// Create a copy of ResidentTicketsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ticket = null,}) {
  return _then(_TicketCreated(
null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as Ticket,
  ));
}


}

/// @nodoc


class _ClearFeedback implements ResidentTicketsEvent {
  const _ClearFeedback();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ResidentTicketsEvent.clearFeedback()';
}


}




/// @nodoc


class _ResetTickets implements ResidentTicketsEvent {
  const _ResetTickets();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetTickets);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ResidentTicketsEvent.reset()';
}


}




/// @nodoc
mixin _$ResidentTicketsState {

 bool get isLoading; bool get isSubmitting; String get filter; List<Ticket> get tickets; String? get errorMessage; String? get successMessage;
/// Create a copy of ResidentTicketsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResidentTicketsStateCopyWith<ResidentTicketsState> get copyWith => _$ResidentTicketsStateCopyWithImpl<ResidentTicketsState>(this as ResidentTicketsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResidentTicketsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.tickets, tickets)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSubmitting,filter,const DeepCollectionEquality().hash(tickets),errorMessage,successMessage);

@override
String toString() {
  return 'ResidentTicketsState(isLoading: $isLoading, isSubmitting: $isSubmitting, filter: $filter, tickets: $tickets, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $ResidentTicketsStateCopyWith<$Res>  {
  factory $ResidentTicketsStateCopyWith(ResidentTicketsState value, $Res Function(ResidentTicketsState) _then) = _$ResidentTicketsStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isSubmitting, String filter, List<Ticket> tickets, String? errorMessage, String? successMessage
});




}
/// @nodoc
class _$ResidentTicketsStateCopyWithImpl<$Res>
    implements $ResidentTicketsStateCopyWith<$Res> {
  _$ResidentTicketsStateCopyWithImpl(this._self, this._then);

  final ResidentTicketsState _self;
  final $Res Function(ResidentTicketsState) _then;

/// Create a copy of ResidentTicketsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isSubmitting = null,Object? filter = null,Object? tickets = null,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,tickets: null == tickets ? _self.tickets : tickets // ignore: cast_nullable_to_non_nullable
as List<Ticket>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ResidentTicketsState].
extension ResidentTicketsStatePatterns on ResidentTicketsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResidentTicketsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResidentTicketsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResidentTicketsState value)  $default,){
final _that = this;
switch (_that) {
case _ResidentTicketsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResidentTicketsState value)?  $default,){
final _that = this;
switch (_that) {
case _ResidentTicketsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isSubmitting,  String filter,  List<Ticket> tickets,  String? errorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResidentTicketsState() when $default != null:
return $default(_that.isLoading,_that.isSubmitting,_that.filter,_that.tickets,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isSubmitting,  String filter,  List<Ticket> tickets,  String? errorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _ResidentTicketsState():
return $default(_that.isLoading,_that.isSubmitting,_that.filter,_that.tickets,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isSubmitting,  String filter,  List<Ticket> tickets,  String? errorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _ResidentTicketsState() when $default != null:
return $default(_that.isLoading,_that.isSubmitting,_that.filter,_that.tickets,_that.errorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ResidentTicketsState implements ResidentTicketsState {
  const _ResidentTicketsState({this.isLoading = false, this.isSubmitting = false, this.filter = 'Aktif', final  List<Ticket> tickets = const [], this.errorMessage, this.successMessage}): _tickets = tickets;
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  String filter;
 final  List<Ticket> _tickets;
@override@JsonKey() List<Ticket> get tickets {
  if (_tickets is EqualUnmodifiableListView) return _tickets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tickets);
}

@override final  String? errorMessage;
@override final  String? successMessage;

/// Create a copy of ResidentTicketsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResidentTicketsStateCopyWith<_ResidentTicketsState> get copyWith => __$ResidentTicketsStateCopyWithImpl<_ResidentTicketsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResidentTicketsState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other._tickets, _tickets)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSubmitting,filter,const DeepCollectionEquality().hash(_tickets),errorMessage,successMessage);

@override
String toString() {
  return 'ResidentTicketsState(isLoading: $isLoading, isSubmitting: $isSubmitting, filter: $filter, tickets: $tickets, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$ResidentTicketsStateCopyWith<$Res> implements $ResidentTicketsStateCopyWith<$Res> {
  factory _$ResidentTicketsStateCopyWith(_ResidentTicketsState value, $Res Function(_ResidentTicketsState) _then) = __$ResidentTicketsStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isSubmitting, String filter, List<Ticket> tickets, String? errorMessage, String? successMessage
});




}
/// @nodoc
class __$ResidentTicketsStateCopyWithImpl<$Res>
    implements _$ResidentTicketsStateCopyWith<$Res> {
  __$ResidentTicketsStateCopyWithImpl(this._self, this._then);

  final _ResidentTicketsState _self;
  final $Res Function(_ResidentTicketsState) _then;

/// Create a copy of ResidentTicketsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isSubmitting = null,Object? filter = null,Object? tickets = null,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_ResidentTicketsState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,tickets: null == tickets ? _self._tickets : tickets // ignore: cast_nullable_to_non_nullable
as List<Ticket>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
