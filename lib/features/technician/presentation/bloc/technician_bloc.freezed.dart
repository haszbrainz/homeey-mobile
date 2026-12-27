// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'technician_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TechnicianEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TechnicianEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TechnicianEvent()';
}


}

/// @nodoc
class $TechnicianEventCopyWith<$Res>  {
$TechnicianEventCopyWith(TechnicianEvent _, $Res Function(TechnicianEvent) __);
}


/// Adds pattern-matching-related methods to [TechnicianEvent].
extension TechnicianEventPatterns on TechnicianEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadTasks value)?  loadTasks,TResult Function( _OfflineModeToggled value)?  offlineModeToggled,TResult Function( _SyncRequested value)?  syncRequested,TResult Function( _PhotoCaptured value)?  photoCaptured,TResult Function( _ChecklistChanged value)?  checklistChanged,TResult Function( _MaterialAdded value)?  materialAdded,TResult Function( _StartWorkPressed value)?  startWorkPressed,TResult Function( _FinishWorkPressed value)?  finishWorkPressed,TResult Function( _ClearFeedback value)?  clearFeedback,TResult Function( _ResetTechnician value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadTasks() when loadTasks != null:
return loadTasks(_that);case _OfflineModeToggled() when offlineModeToggled != null:
return offlineModeToggled(_that);case _SyncRequested() when syncRequested != null:
return syncRequested(_that);case _PhotoCaptured() when photoCaptured != null:
return photoCaptured(_that);case _ChecklistChanged() when checklistChanged != null:
return checklistChanged(_that);case _MaterialAdded() when materialAdded != null:
return materialAdded(_that);case _StartWorkPressed() when startWorkPressed != null:
return startWorkPressed(_that);case _FinishWorkPressed() when finishWorkPressed != null:
return finishWorkPressed(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _ResetTechnician() when reset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadTasks value)  loadTasks,required TResult Function( _OfflineModeToggled value)  offlineModeToggled,required TResult Function( _SyncRequested value)  syncRequested,required TResult Function( _PhotoCaptured value)  photoCaptured,required TResult Function( _ChecklistChanged value)  checklistChanged,required TResult Function( _MaterialAdded value)  materialAdded,required TResult Function( _StartWorkPressed value)  startWorkPressed,required TResult Function( _FinishWorkPressed value)  finishWorkPressed,required TResult Function( _ClearFeedback value)  clearFeedback,required TResult Function( _ResetTechnician value)  reset,}){
final _that = this;
switch (_that) {
case _LoadTasks():
return loadTasks(_that);case _OfflineModeToggled():
return offlineModeToggled(_that);case _SyncRequested():
return syncRequested(_that);case _PhotoCaptured():
return photoCaptured(_that);case _ChecklistChanged():
return checklistChanged(_that);case _MaterialAdded():
return materialAdded(_that);case _StartWorkPressed():
return startWorkPressed(_that);case _FinishWorkPressed():
return finishWorkPressed(_that);case _ClearFeedback():
return clearFeedback(_that);case _ResetTechnician():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadTasks value)?  loadTasks,TResult? Function( _OfflineModeToggled value)?  offlineModeToggled,TResult? Function( _SyncRequested value)?  syncRequested,TResult? Function( _PhotoCaptured value)?  photoCaptured,TResult? Function( _ChecklistChanged value)?  checklistChanged,TResult? Function( _MaterialAdded value)?  materialAdded,TResult? Function( _StartWorkPressed value)?  startWorkPressed,TResult? Function( _FinishWorkPressed value)?  finishWorkPressed,TResult? Function( _ClearFeedback value)?  clearFeedback,TResult? Function( _ResetTechnician value)?  reset,}){
final _that = this;
switch (_that) {
case _LoadTasks() when loadTasks != null:
return loadTasks(_that);case _OfflineModeToggled() when offlineModeToggled != null:
return offlineModeToggled(_that);case _SyncRequested() when syncRequested != null:
return syncRequested(_that);case _PhotoCaptured() when photoCaptured != null:
return photoCaptured(_that);case _ChecklistChanged() when checklistChanged != null:
return checklistChanged(_that);case _MaterialAdded() when materialAdded != null:
return materialAdded(_that);case _StartWorkPressed() when startWorkPressed != null:
return startWorkPressed(_that);case _FinishWorkPressed() when finishWorkPressed != null:
return finishWorkPressed(_that);case _ClearFeedback() when clearFeedback != null:
return clearFeedback(_that);case _ResetTechnician() when reset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadTasks,TResult Function( bool isOffline)?  offlineModeToggled,TResult Function()?  syncRequested,TResult Function( Ticket ticket,  bool isBefore,  Uint8List bytes)?  photoCaptured,TResult Function( Ticket ticket,  bool atap,  bool air,  bool listrik)?  checklistChanged,TResult Function( Ticket ticket,  String itemName,  int amount)?  materialAdded,TResult Function( Ticket ticket)?  startWorkPressed,TResult Function( Ticket ticket)?  finishWorkPressed,TResult Function()?  clearFeedback,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadTasks() when loadTasks != null:
return loadTasks();case _OfflineModeToggled() when offlineModeToggled != null:
return offlineModeToggled(_that.isOffline);case _SyncRequested() when syncRequested != null:
return syncRequested();case _PhotoCaptured() when photoCaptured != null:
return photoCaptured(_that.ticket,_that.isBefore,_that.bytes);case _ChecklistChanged() when checklistChanged != null:
return checklistChanged(_that.ticket,_that.atap,_that.air,_that.listrik);case _MaterialAdded() when materialAdded != null:
return materialAdded(_that.ticket,_that.itemName,_that.amount);case _StartWorkPressed() when startWorkPressed != null:
return startWorkPressed(_that.ticket);case _FinishWorkPressed() when finishWorkPressed != null:
return finishWorkPressed(_that.ticket);case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _ResetTechnician() when reset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadTasks,required TResult Function( bool isOffline)  offlineModeToggled,required TResult Function()  syncRequested,required TResult Function( Ticket ticket,  bool isBefore,  Uint8List bytes)  photoCaptured,required TResult Function( Ticket ticket,  bool atap,  bool air,  bool listrik)  checklistChanged,required TResult Function( Ticket ticket,  String itemName,  int amount)  materialAdded,required TResult Function( Ticket ticket)  startWorkPressed,required TResult Function( Ticket ticket)  finishWorkPressed,required TResult Function()  clearFeedback,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case _LoadTasks():
return loadTasks();case _OfflineModeToggled():
return offlineModeToggled(_that.isOffline);case _SyncRequested():
return syncRequested();case _PhotoCaptured():
return photoCaptured(_that.ticket,_that.isBefore,_that.bytes);case _ChecklistChanged():
return checklistChanged(_that.ticket,_that.atap,_that.air,_that.listrik);case _MaterialAdded():
return materialAdded(_that.ticket,_that.itemName,_that.amount);case _StartWorkPressed():
return startWorkPressed(_that.ticket);case _FinishWorkPressed():
return finishWorkPressed(_that.ticket);case _ClearFeedback():
return clearFeedback();case _ResetTechnician():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadTasks,TResult? Function( bool isOffline)?  offlineModeToggled,TResult? Function()?  syncRequested,TResult? Function( Ticket ticket,  bool isBefore,  Uint8List bytes)?  photoCaptured,TResult? Function( Ticket ticket,  bool atap,  bool air,  bool listrik)?  checklistChanged,TResult? Function( Ticket ticket,  String itemName,  int amount)?  materialAdded,TResult? Function( Ticket ticket)?  startWorkPressed,TResult? Function( Ticket ticket)?  finishWorkPressed,TResult? Function()?  clearFeedback,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case _LoadTasks() when loadTasks != null:
return loadTasks();case _OfflineModeToggled() when offlineModeToggled != null:
return offlineModeToggled(_that.isOffline);case _SyncRequested() when syncRequested != null:
return syncRequested();case _PhotoCaptured() when photoCaptured != null:
return photoCaptured(_that.ticket,_that.isBefore,_that.bytes);case _ChecklistChanged() when checklistChanged != null:
return checklistChanged(_that.ticket,_that.atap,_that.air,_that.listrik);case _MaterialAdded() when materialAdded != null:
return materialAdded(_that.ticket,_that.itemName,_that.amount);case _StartWorkPressed() when startWorkPressed != null:
return startWorkPressed(_that.ticket);case _FinishWorkPressed() when finishWorkPressed != null:
return finishWorkPressed(_that.ticket);case _ClearFeedback() when clearFeedback != null:
return clearFeedback();case _ResetTechnician() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class _LoadTasks implements TechnicianEvent {
  const _LoadTasks();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadTasks);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TechnicianEvent.loadTasks()';
}


}




/// @nodoc


class _OfflineModeToggled implements TechnicianEvent {
  const _OfflineModeToggled(this.isOffline);
  

 final  bool isOffline;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfflineModeToggledCopyWith<_OfflineModeToggled> get copyWith => __$OfflineModeToggledCopyWithImpl<_OfflineModeToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfflineModeToggled&&(identical(other.isOffline, isOffline) || other.isOffline == isOffline));
}


@override
int get hashCode => Object.hash(runtimeType,isOffline);

@override
String toString() {
  return 'TechnicianEvent.offlineModeToggled(isOffline: $isOffline)';
}


}

/// @nodoc
abstract mixin class _$OfflineModeToggledCopyWith<$Res> implements $TechnicianEventCopyWith<$Res> {
  factory _$OfflineModeToggledCopyWith(_OfflineModeToggled value, $Res Function(_OfflineModeToggled) _then) = __$OfflineModeToggledCopyWithImpl;
@useResult
$Res call({
 bool isOffline
});




}
/// @nodoc
class __$OfflineModeToggledCopyWithImpl<$Res>
    implements _$OfflineModeToggledCopyWith<$Res> {
  __$OfflineModeToggledCopyWithImpl(this._self, this._then);

  final _OfflineModeToggled _self;
  final $Res Function(_OfflineModeToggled) _then;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isOffline = null,}) {
  return _then(_OfflineModeToggled(
null == isOffline ? _self.isOffline : isOffline // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SyncRequested implements TechnicianEvent {
  const _SyncRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TechnicianEvent.syncRequested()';
}


}




/// @nodoc


class _PhotoCaptured implements TechnicianEvent {
  const _PhotoCaptured({required this.ticket, required this.isBefore, required this.bytes});
  

 final  Ticket ticket;
 final  bool isBefore;
 final  Uint8List bytes;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoCapturedCopyWith<_PhotoCaptured> get copyWith => __$PhotoCapturedCopyWithImpl<_PhotoCaptured>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoCaptured&&(identical(other.ticket, ticket) || other.ticket == ticket)&&(identical(other.isBefore, isBefore) || other.isBefore == isBefore)&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,ticket,isBefore,const DeepCollectionEquality().hash(bytes));

@override
String toString() {
  return 'TechnicianEvent.photoCaptured(ticket: $ticket, isBefore: $isBefore, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$PhotoCapturedCopyWith<$Res> implements $TechnicianEventCopyWith<$Res> {
  factory _$PhotoCapturedCopyWith(_PhotoCaptured value, $Res Function(_PhotoCaptured) _then) = __$PhotoCapturedCopyWithImpl;
@useResult
$Res call({
 Ticket ticket, bool isBefore, Uint8List bytes
});




}
/// @nodoc
class __$PhotoCapturedCopyWithImpl<$Res>
    implements _$PhotoCapturedCopyWith<$Res> {
  __$PhotoCapturedCopyWithImpl(this._self, this._then);

  final _PhotoCaptured _self;
  final $Res Function(_PhotoCaptured) _then;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ticket = null,Object? isBefore = null,Object? bytes = null,}) {
  return _then(_PhotoCaptured(
ticket: null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as Ticket,isBefore: null == isBefore ? _self.isBefore : isBefore // ignore: cast_nullable_to_non_nullable
as bool,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class _ChecklistChanged implements TechnicianEvent {
  const _ChecklistChanged({required this.ticket, required this.atap, required this.air, required this.listrik});
  

 final  Ticket ticket;
 final  bool atap;
 final  bool air;
 final  bool listrik;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChecklistChangedCopyWith<_ChecklistChanged> get copyWith => __$ChecklistChangedCopyWithImpl<_ChecklistChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChecklistChanged&&(identical(other.ticket, ticket) || other.ticket == ticket)&&(identical(other.atap, atap) || other.atap == atap)&&(identical(other.air, air) || other.air == air)&&(identical(other.listrik, listrik) || other.listrik == listrik));
}


@override
int get hashCode => Object.hash(runtimeType,ticket,atap,air,listrik);

@override
String toString() {
  return 'TechnicianEvent.checklistChanged(ticket: $ticket, atap: $atap, air: $air, listrik: $listrik)';
}


}

/// @nodoc
abstract mixin class _$ChecklistChangedCopyWith<$Res> implements $TechnicianEventCopyWith<$Res> {
  factory _$ChecklistChangedCopyWith(_ChecklistChanged value, $Res Function(_ChecklistChanged) _then) = __$ChecklistChangedCopyWithImpl;
@useResult
$Res call({
 Ticket ticket, bool atap, bool air, bool listrik
});




}
/// @nodoc
class __$ChecklistChangedCopyWithImpl<$Res>
    implements _$ChecklistChangedCopyWith<$Res> {
  __$ChecklistChangedCopyWithImpl(this._self, this._then);

  final _ChecklistChanged _self;
  final $Res Function(_ChecklistChanged) _then;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ticket = null,Object? atap = null,Object? air = null,Object? listrik = null,}) {
  return _then(_ChecklistChanged(
ticket: null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as Ticket,atap: null == atap ? _self.atap : atap // ignore: cast_nullable_to_non_nullable
as bool,air: null == air ? _self.air : air // ignore: cast_nullable_to_non_nullable
as bool,listrik: null == listrik ? _self.listrik : listrik // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _MaterialAdded implements TechnicianEvent {
  const _MaterialAdded({required this.ticket, required this.itemName, required this.amount});
  

 final  Ticket ticket;
 final  String itemName;
 final  int amount;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaterialAddedCopyWith<_MaterialAdded> get copyWith => __$MaterialAddedCopyWithImpl<_MaterialAdded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaterialAdded&&(identical(other.ticket, ticket) || other.ticket == ticket)&&(identical(other.itemName, itemName) || other.itemName == itemName)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,ticket,itemName,amount);

@override
String toString() {
  return 'TechnicianEvent.materialAdded(ticket: $ticket, itemName: $itemName, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$MaterialAddedCopyWith<$Res> implements $TechnicianEventCopyWith<$Res> {
  factory _$MaterialAddedCopyWith(_MaterialAdded value, $Res Function(_MaterialAdded) _then) = __$MaterialAddedCopyWithImpl;
@useResult
$Res call({
 Ticket ticket, String itemName, int amount
});




}
/// @nodoc
class __$MaterialAddedCopyWithImpl<$Res>
    implements _$MaterialAddedCopyWith<$Res> {
  __$MaterialAddedCopyWithImpl(this._self, this._then);

  final _MaterialAdded _self;
  final $Res Function(_MaterialAdded) _then;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ticket = null,Object? itemName = null,Object? amount = null,}) {
  return _then(_MaterialAdded(
ticket: null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as Ticket,itemName: null == itemName ? _self.itemName : itemName // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _StartWorkPressed implements TechnicianEvent {
  const _StartWorkPressed(this.ticket);
  

 final  Ticket ticket;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartWorkPressedCopyWith<_StartWorkPressed> get copyWith => __$StartWorkPressedCopyWithImpl<_StartWorkPressed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartWorkPressed&&(identical(other.ticket, ticket) || other.ticket == ticket));
}


@override
int get hashCode => Object.hash(runtimeType,ticket);

@override
String toString() {
  return 'TechnicianEvent.startWorkPressed(ticket: $ticket)';
}


}

/// @nodoc
abstract mixin class _$StartWorkPressedCopyWith<$Res> implements $TechnicianEventCopyWith<$Res> {
  factory _$StartWorkPressedCopyWith(_StartWorkPressed value, $Res Function(_StartWorkPressed) _then) = __$StartWorkPressedCopyWithImpl;
@useResult
$Res call({
 Ticket ticket
});




}
/// @nodoc
class __$StartWorkPressedCopyWithImpl<$Res>
    implements _$StartWorkPressedCopyWith<$Res> {
  __$StartWorkPressedCopyWithImpl(this._self, this._then);

  final _StartWorkPressed _self;
  final $Res Function(_StartWorkPressed) _then;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ticket = null,}) {
  return _then(_StartWorkPressed(
null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as Ticket,
  ));
}


}

/// @nodoc


class _FinishWorkPressed implements TechnicianEvent {
  const _FinishWorkPressed(this.ticket);
  

 final  Ticket ticket;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinishWorkPressedCopyWith<_FinishWorkPressed> get copyWith => __$FinishWorkPressedCopyWithImpl<_FinishWorkPressed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinishWorkPressed&&(identical(other.ticket, ticket) || other.ticket == ticket));
}


@override
int get hashCode => Object.hash(runtimeType,ticket);

@override
String toString() {
  return 'TechnicianEvent.finishWorkPressed(ticket: $ticket)';
}


}

/// @nodoc
abstract mixin class _$FinishWorkPressedCopyWith<$Res> implements $TechnicianEventCopyWith<$Res> {
  factory _$FinishWorkPressedCopyWith(_FinishWorkPressed value, $Res Function(_FinishWorkPressed) _then) = __$FinishWorkPressedCopyWithImpl;
@useResult
$Res call({
 Ticket ticket
});




}
/// @nodoc
class __$FinishWorkPressedCopyWithImpl<$Res>
    implements _$FinishWorkPressedCopyWith<$Res> {
  __$FinishWorkPressedCopyWithImpl(this._self, this._then);

  final _FinishWorkPressed _self;
  final $Res Function(_FinishWorkPressed) _then;

/// Create a copy of TechnicianEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ticket = null,}) {
  return _then(_FinishWorkPressed(
null == ticket ? _self.ticket : ticket // ignore: cast_nullable_to_non_nullable
as Ticket,
  ));
}


}

/// @nodoc


class _ClearFeedback implements TechnicianEvent {
  const _ClearFeedback();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TechnicianEvent.clearFeedback()';
}


}




/// @nodoc


class _ResetTechnician implements TechnicianEvent {
  const _ResetTechnician();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetTechnician);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TechnicianEvent.reset()';
}


}




/// @nodoc
mixin _$TechnicianState {

 bool get isLoading; bool get isSubmitting; bool get isOfflineMode; List<Ticket> get tasks; List<OfflineQueueItem> get pendingQueue; String? get errorMessage; String? get successMessage;
/// Create a copy of TechnicianState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TechnicianStateCopyWith<TechnicianState> get copyWith => _$TechnicianStateCopyWithImpl<TechnicianState>(this as TechnicianState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TechnicianState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isOfflineMode, isOfflineMode) || other.isOfflineMode == isOfflineMode)&&const DeepCollectionEquality().equals(other.tasks, tasks)&&const DeepCollectionEquality().equals(other.pendingQueue, pendingQueue)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSubmitting,isOfflineMode,const DeepCollectionEquality().hash(tasks),const DeepCollectionEquality().hash(pendingQueue),errorMessage,successMessage);

@override
String toString() {
  return 'TechnicianState(isLoading: $isLoading, isSubmitting: $isSubmitting, isOfflineMode: $isOfflineMode, tasks: $tasks, pendingQueue: $pendingQueue, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $TechnicianStateCopyWith<$Res>  {
  factory $TechnicianStateCopyWith(TechnicianState value, $Res Function(TechnicianState) _then) = _$TechnicianStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isSubmitting, bool isOfflineMode, List<Ticket> tasks, List<OfflineQueueItem> pendingQueue, String? errorMessage, String? successMessage
});




}
/// @nodoc
class _$TechnicianStateCopyWithImpl<$Res>
    implements $TechnicianStateCopyWith<$Res> {
  _$TechnicianStateCopyWithImpl(this._self, this._then);

  final TechnicianState _self;
  final $Res Function(TechnicianState) _then;

/// Create a copy of TechnicianState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isSubmitting = null,Object? isOfflineMode = null,Object? tasks = null,Object? pendingQueue = null,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isOfflineMode: null == isOfflineMode ? _self.isOfflineMode : isOfflineMode // ignore: cast_nullable_to_non_nullable
as bool,tasks: null == tasks ? _self.tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<Ticket>,pendingQueue: null == pendingQueue ? _self.pendingQueue : pendingQueue // ignore: cast_nullable_to_non_nullable
as List<OfflineQueueItem>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TechnicianState].
extension TechnicianStatePatterns on TechnicianState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TechnicianState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TechnicianState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TechnicianState value)  $default,){
final _that = this;
switch (_that) {
case _TechnicianState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TechnicianState value)?  $default,){
final _that = this;
switch (_that) {
case _TechnicianState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isSubmitting,  bool isOfflineMode,  List<Ticket> tasks,  List<OfflineQueueItem> pendingQueue,  String? errorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TechnicianState() when $default != null:
return $default(_that.isLoading,_that.isSubmitting,_that.isOfflineMode,_that.tasks,_that.pendingQueue,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isSubmitting,  bool isOfflineMode,  List<Ticket> tasks,  List<OfflineQueueItem> pendingQueue,  String? errorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _TechnicianState():
return $default(_that.isLoading,_that.isSubmitting,_that.isOfflineMode,_that.tasks,_that.pendingQueue,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isSubmitting,  bool isOfflineMode,  List<Ticket> tasks,  List<OfflineQueueItem> pendingQueue,  String? errorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _TechnicianState() when $default != null:
return $default(_that.isLoading,_that.isSubmitting,_that.isOfflineMode,_that.tasks,_that.pendingQueue,_that.errorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _TechnicianState extends TechnicianState {
  const _TechnicianState({this.isLoading = false, this.isSubmitting = false, this.isOfflineMode = false, final  List<Ticket> tasks = const [], final  List<OfflineQueueItem> pendingQueue = const [], this.errorMessage, this.successMessage}): _tasks = tasks,_pendingQueue = pendingQueue,super._();
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSubmitting;
@override@JsonKey() final  bool isOfflineMode;
 final  List<Ticket> _tasks;
@override@JsonKey() List<Ticket> get tasks {
  if (_tasks is EqualUnmodifiableListView) return _tasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tasks);
}

 final  List<OfflineQueueItem> _pendingQueue;
@override@JsonKey() List<OfflineQueueItem> get pendingQueue {
  if (_pendingQueue is EqualUnmodifiableListView) return _pendingQueue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pendingQueue);
}

@override final  String? errorMessage;
@override final  String? successMessage;

/// Create a copy of TechnicianState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TechnicianStateCopyWith<_TechnicianState> get copyWith => __$TechnicianStateCopyWithImpl<_TechnicianState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TechnicianState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.isOfflineMode, isOfflineMode) || other.isOfflineMode == isOfflineMode)&&const DeepCollectionEquality().equals(other._tasks, _tasks)&&const DeepCollectionEquality().equals(other._pendingQueue, _pendingQueue)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSubmitting,isOfflineMode,const DeepCollectionEquality().hash(_tasks),const DeepCollectionEquality().hash(_pendingQueue),errorMessage,successMessage);

@override
String toString() {
  return 'TechnicianState(isLoading: $isLoading, isSubmitting: $isSubmitting, isOfflineMode: $isOfflineMode, tasks: $tasks, pendingQueue: $pendingQueue, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$TechnicianStateCopyWith<$Res> implements $TechnicianStateCopyWith<$Res> {
  factory _$TechnicianStateCopyWith(_TechnicianState value, $Res Function(_TechnicianState) _then) = __$TechnicianStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isSubmitting, bool isOfflineMode, List<Ticket> tasks, List<OfflineQueueItem> pendingQueue, String? errorMessage, String? successMessage
});




}
/// @nodoc
class __$TechnicianStateCopyWithImpl<$Res>
    implements _$TechnicianStateCopyWith<$Res> {
  __$TechnicianStateCopyWithImpl(this._self, this._then);

  final _TechnicianState _self;
  final $Res Function(_TechnicianState) _then;

/// Create a copy of TechnicianState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isSubmitting = null,Object? isOfflineMode = null,Object? tasks = null,Object? pendingQueue = null,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_TechnicianState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,isOfflineMode: null == isOfflineMode ? _self.isOfflineMode : isOfflineMode // ignore: cast_nullable_to_non_nullable
as bool,tasks: null == tasks ? _self._tasks : tasks // ignore: cast_nullable_to_non_nullable
as List<Ticket>,pendingQueue: null == pendingQueue ? _self._pendingQueue : pendingQueue // ignore: cast_nullable_to_non_nullable
as List<OfflineQueueItem>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
