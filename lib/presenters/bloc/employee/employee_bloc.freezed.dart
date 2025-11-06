// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EmployeeEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EmployeeEvent()';
}


}

/// @nodoc
class $EmployeeEventCopyWith<$Res>  {
$EmployeeEventCopyWith(EmployeeEvent _, $Res Function(EmployeeEvent) __);
}


/// Adds pattern-matching-related methods to [EmployeeEvent].
extension EmployeeEventPatterns on EmployeeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Refresh value)?  refresh,TResult Function( _TaskAccpted value)?  taskAccpted,TResult Function( _TaskDone value)?  taskDone,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Refresh() when refresh != null:
return refresh(_that);case _TaskAccpted() when taskAccpted != null:
return taskAccpted(_that);case _TaskDone() when taskDone != null:
return taskDone(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Refresh value)  refresh,required TResult Function( _TaskAccpted value)  taskAccpted,required TResult Function( _TaskDone value)  taskDone,}){
final _that = this;
switch (_that) {
case _Refresh():
return refresh(_that);case _TaskAccpted():
return taskAccpted(_that);case _TaskDone():
return taskDone(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Refresh value)?  refresh,TResult? Function( _TaskAccpted value)?  taskAccpted,TResult? Function( _TaskDone value)?  taskDone,}){
final _that = this;
switch (_that) {
case _Refresh() when refresh != null:
return refresh(_that);case _TaskAccpted() when taskAccpted != null:
return taskAccpted(_that);case _TaskDone() when taskDone != null:
return taskDone(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( MainUser mainUser)?  refresh,TResult Function( TasksModel task)?  taskAccpted,TResult Function( TasksModel task)?  taskDone,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Refresh() when refresh != null:
return refresh(_that.mainUser);case _TaskAccpted() when taskAccpted != null:
return taskAccpted(_that.task);case _TaskDone() when taskDone != null:
return taskDone(_that.task);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( MainUser mainUser)  refresh,required TResult Function( TasksModel task)  taskAccpted,required TResult Function( TasksModel task)  taskDone,}) {final _that = this;
switch (_that) {
case _Refresh():
return refresh(_that.mainUser);case _TaskAccpted():
return taskAccpted(_that.task);case _TaskDone():
return taskDone(_that.task);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( MainUser mainUser)?  refresh,TResult? Function( TasksModel task)?  taskAccpted,TResult? Function( TasksModel task)?  taskDone,}) {final _that = this;
switch (_that) {
case _Refresh() when refresh != null:
return refresh(_that.mainUser);case _TaskAccpted() when taskAccpted != null:
return taskAccpted(_that.task);case _TaskDone() when taskDone != null:
return taskDone(_that.task);case _:
  return null;

}
}

}

/// @nodoc


class _Refresh implements EmployeeEvent {
  const _Refresh(this.mainUser);
  

 final  MainUser mainUser;

/// Create a copy of EmployeeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefreshCopyWith<_Refresh> get copyWith => __$RefreshCopyWithImpl<_Refresh>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refresh&&(identical(other.mainUser, mainUser) || other.mainUser == mainUser));
}


@override
int get hashCode => Object.hash(runtimeType,mainUser);

@override
String toString() {
  return 'EmployeeEvent.refresh(mainUser: $mainUser)';
}


}

/// @nodoc
abstract mixin class _$RefreshCopyWith<$Res> implements $EmployeeEventCopyWith<$Res> {
  factory _$RefreshCopyWith(_Refresh value, $Res Function(_Refresh) _then) = __$RefreshCopyWithImpl;
@useResult
$Res call({
 MainUser mainUser
});


$MainUserCopyWith<$Res> get mainUser;

}
/// @nodoc
class __$RefreshCopyWithImpl<$Res>
    implements _$RefreshCopyWith<$Res> {
  __$RefreshCopyWithImpl(this._self, this._then);

  final _Refresh _self;
  final $Res Function(_Refresh) _then;

/// Create a copy of EmployeeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mainUser = null,}) {
  return _then(_Refresh(
null == mainUser ? _self.mainUser : mainUser // ignore: cast_nullable_to_non_nullable
as MainUser,
  ));
}

/// Create a copy of EmployeeEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MainUserCopyWith<$Res> get mainUser {
  
  return $MainUserCopyWith<$Res>(_self.mainUser, (value) {
    return _then(_self.copyWith(mainUser: value));
  });
}
}

/// @nodoc


class _TaskAccpted implements EmployeeEvent {
  const _TaskAccpted(this.task);
  

 final  TasksModel task;

/// Create a copy of EmployeeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskAccptedCopyWith<_TaskAccpted> get copyWith => __$TaskAccptedCopyWithImpl<_TaskAccpted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskAccpted&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'EmployeeEvent.taskAccpted(task: $task)';
}


}

/// @nodoc
abstract mixin class _$TaskAccptedCopyWith<$Res> implements $EmployeeEventCopyWith<$Res> {
  factory _$TaskAccptedCopyWith(_TaskAccpted value, $Res Function(_TaskAccpted) _then) = __$TaskAccptedCopyWithImpl;
@useResult
$Res call({
 TasksModel task
});


$TasksModelCopyWith<$Res> get task;

}
/// @nodoc
class __$TaskAccptedCopyWithImpl<$Res>
    implements _$TaskAccptedCopyWith<$Res> {
  __$TaskAccptedCopyWithImpl(this._self, this._then);

  final _TaskAccpted _self;
  final $Res Function(_TaskAccpted) _then;

/// Create a copy of EmployeeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(_TaskAccpted(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TasksModel,
  ));
}

/// Create a copy of EmployeeEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TasksModelCopyWith<$Res> get task {
  
  return $TasksModelCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

/// @nodoc


class _TaskDone implements EmployeeEvent {
  const _TaskDone(this.task);
  

 final  TasksModel task;

/// Create a copy of EmployeeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskDoneCopyWith<_TaskDone> get copyWith => __$TaskDoneCopyWithImpl<_TaskDone>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskDone&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'EmployeeEvent.taskDone(task: $task)';
}


}

/// @nodoc
abstract mixin class _$TaskDoneCopyWith<$Res> implements $EmployeeEventCopyWith<$Res> {
  factory _$TaskDoneCopyWith(_TaskDone value, $Res Function(_TaskDone) _then) = __$TaskDoneCopyWithImpl;
@useResult
$Res call({
 TasksModel task
});


$TasksModelCopyWith<$Res> get task;

}
/// @nodoc
class __$TaskDoneCopyWithImpl<$Res>
    implements _$TaskDoneCopyWith<$Res> {
  __$TaskDoneCopyWithImpl(this._self, this._then);

  final _TaskDone _self;
  final $Res Function(_TaskDone) _then;

/// Create a copy of EmployeeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(_TaskDone(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TasksModel,
  ));
}

/// Create a copy of EmployeeEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TasksModelCopyWith<$Res> get task {
  
  return $TasksModelCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

/// @nodoc
mixin _$EmployeeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployeeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EmployeeState()';
}


}

/// @nodoc
class $EmployeeStateCopyWith<$Res>  {
$EmployeeStateCopyWith(EmployeeState _, $Res Function(EmployeeState) __);
}


/// Adds pattern-matching-related methods to [EmployeeState].
extension EmployeeStatePatterns on EmployeeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loaded value)?  loaded,TResult Function( _ErrorState value)?  error,TResult Function( _AccptedTask value)?  acceptedTask,TResult Function( _FinishedTask value)?  finishedTask,TResult Function( _Loading value)?  loading,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loaded() when loaded != null:
return loaded(_that);case _ErrorState() when error != null:
return error(_that);case _AccptedTask() when acceptedTask != null:
return acceptedTask(_that);case _FinishedTask() when finishedTask != null:
return finishedTask(_that);case _Loading() when loading != null:
return loading(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loaded value)  loaded,required TResult Function( _ErrorState value)  error,required TResult Function( _AccptedTask value)  acceptedTask,required TResult Function( _FinishedTask value)  finishedTask,required TResult Function( _Loading value)  loading,}){
final _that = this;
switch (_that) {
case _Loaded():
return loaded(_that);case _ErrorState():
return error(_that);case _AccptedTask():
return acceptedTask(_that);case _FinishedTask():
return finishedTask(_that);case _Loading():
return loading(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loaded value)?  loaded,TResult? Function( _ErrorState value)?  error,TResult? Function( _AccptedTask value)?  acceptedTask,TResult? Function( _FinishedTask value)?  finishedTask,TResult? Function( _Loading value)?  loading,}){
final _that = this;
switch (_that) {
case _Loaded() when loaded != null:
return loaded(_that);case _ErrorState() when error != null:
return error(_that);case _AccptedTask() when acceptedTask != null:
return acceptedTask(_that);case _FinishedTask() when finishedTask != null:
return finishedTask(_that);case _Loading() when loading != null:
return loading(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( MainUser mainUser)?  loaded,TResult Function( String msg)?  error,TResult Function( TasksModel task)?  acceptedTask,TResult Function( TasksModel task)?  finishedTask,TResult Function()?  loading,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loaded() when loaded != null:
return loaded(_that.mainUser);case _ErrorState() when error != null:
return error(_that.msg);case _AccptedTask() when acceptedTask != null:
return acceptedTask(_that.task);case _FinishedTask() when finishedTask != null:
return finishedTask(_that.task);case _Loading() when loading != null:
return loading();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( MainUser mainUser)  loaded,required TResult Function( String msg)  error,required TResult Function( TasksModel task)  acceptedTask,required TResult Function( TasksModel task)  finishedTask,required TResult Function()  loading,}) {final _that = this;
switch (_that) {
case _Loaded():
return loaded(_that.mainUser);case _ErrorState():
return error(_that.msg);case _AccptedTask():
return acceptedTask(_that.task);case _FinishedTask():
return finishedTask(_that.task);case _Loading():
return loading();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( MainUser mainUser)?  loaded,TResult? Function( String msg)?  error,TResult? Function( TasksModel task)?  acceptedTask,TResult? Function( TasksModel task)?  finishedTask,TResult? Function()?  loading,}) {final _that = this;
switch (_that) {
case _Loaded() when loaded != null:
return loaded(_that.mainUser);case _ErrorState() when error != null:
return error(_that.msg);case _AccptedTask() when acceptedTask != null:
return acceptedTask(_that.task);case _FinishedTask() when finishedTask != null:
return finishedTask(_that.task);case _Loading() when loading != null:
return loading();case _:
  return null;

}
}

}

/// @nodoc


class _Loaded implements EmployeeState {
  const _Loaded(this.mainUser);
  

 final  MainUser mainUser;

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&(identical(other.mainUser, mainUser) || other.mainUser == mainUser));
}


@override
int get hashCode => Object.hash(runtimeType,mainUser);

@override
String toString() {
  return 'EmployeeState.loaded(mainUser: $mainUser)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $EmployeeStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 MainUser mainUser
});


$MainUserCopyWith<$Res> get mainUser;

}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mainUser = null,}) {
  return _then(_Loaded(
null == mainUser ? _self.mainUser : mainUser // ignore: cast_nullable_to_non_nullable
as MainUser,
  ));
}

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MainUserCopyWith<$Res> get mainUser {
  
  return $MainUserCopyWith<$Res>(_self.mainUser, (value) {
    return _then(_self.copyWith(mainUser: value));
  });
}
}

/// @nodoc


class _ErrorState implements EmployeeState {
  const _ErrorState(this.msg);
  

 final  String msg;

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorStateCopyWith<_ErrorState> get copyWith => __$ErrorStateCopyWithImpl<_ErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorState&&(identical(other.msg, msg) || other.msg == msg));
}


@override
int get hashCode => Object.hash(runtimeType,msg);

@override
String toString() {
  return 'EmployeeState.error(msg: $msg)';
}


}

/// @nodoc
abstract mixin class _$ErrorStateCopyWith<$Res> implements $EmployeeStateCopyWith<$Res> {
  factory _$ErrorStateCopyWith(_ErrorState value, $Res Function(_ErrorState) _then) = __$ErrorStateCopyWithImpl;
@useResult
$Res call({
 String msg
});




}
/// @nodoc
class __$ErrorStateCopyWithImpl<$Res>
    implements _$ErrorStateCopyWith<$Res> {
  __$ErrorStateCopyWithImpl(this._self, this._then);

  final _ErrorState _self;
  final $Res Function(_ErrorState) _then;

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? msg = null,}) {
  return _then(_ErrorState(
null == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AccptedTask implements EmployeeState {
  const _AccptedTask(this.task);
  

 final  TasksModel task;

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccptedTaskCopyWith<_AccptedTask> get copyWith => __$AccptedTaskCopyWithImpl<_AccptedTask>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccptedTask&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'EmployeeState.acceptedTask(task: $task)';
}


}

/// @nodoc
abstract mixin class _$AccptedTaskCopyWith<$Res> implements $EmployeeStateCopyWith<$Res> {
  factory _$AccptedTaskCopyWith(_AccptedTask value, $Res Function(_AccptedTask) _then) = __$AccptedTaskCopyWithImpl;
@useResult
$Res call({
 TasksModel task
});


$TasksModelCopyWith<$Res> get task;

}
/// @nodoc
class __$AccptedTaskCopyWithImpl<$Res>
    implements _$AccptedTaskCopyWith<$Res> {
  __$AccptedTaskCopyWithImpl(this._self, this._then);

  final _AccptedTask _self;
  final $Res Function(_AccptedTask) _then;

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(_AccptedTask(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TasksModel,
  ));
}

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TasksModelCopyWith<$Res> get task {
  
  return $TasksModelCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

/// @nodoc


class _FinishedTask implements EmployeeState {
  const _FinishedTask(this.task);
  

 final  TasksModel task;

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinishedTaskCopyWith<_FinishedTask> get copyWith => __$FinishedTaskCopyWithImpl<_FinishedTask>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinishedTask&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode => Object.hash(runtimeType,task);

@override
String toString() {
  return 'EmployeeState.finishedTask(task: $task)';
}


}

/// @nodoc
abstract mixin class _$FinishedTaskCopyWith<$Res> implements $EmployeeStateCopyWith<$Res> {
  factory _$FinishedTaskCopyWith(_FinishedTask value, $Res Function(_FinishedTask) _then) = __$FinishedTaskCopyWithImpl;
@useResult
$Res call({
 TasksModel task
});


$TasksModelCopyWith<$Res> get task;

}
/// @nodoc
class __$FinishedTaskCopyWithImpl<$Res>
    implements _$FinishedTaskCopyWith<$Res> {
  __$FinishedTaskCopyWithImpl(this._self, this._then);

  final _FinishedTask _self;
  final $Res Function(_FinishedTask) _then;

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(_FinishedTask(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TasksModel,
  ));
}

/// Create a copy of EmployeeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TasksModelCopyWith<$Res> get task {
  
  return $TasksModelCopyWith<$Res>(_self.task, (value) {
    return _then(_self.copyWith(task: value));
  });
}
}

/// @nodoc


class _Loading implements EmployeeState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EmployeeState.loading()';
}


}




// dart format on
