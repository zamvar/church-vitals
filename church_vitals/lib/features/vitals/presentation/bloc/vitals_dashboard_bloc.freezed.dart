// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vitals_dashboard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VitalsDashboardEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VitalsDashboardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsDashboardEvent()';
}


}

/// @nodoc
class $VitalsDashboardEventCopyWith<$Res>  {
$VitalsDashboardEventCopyWith(VitalsDashboardEvent _, $Res Function(VitalsDashboardEvent) __);
}


/// Adds pattern-matching-related methods to [VitalsDashboardEvent].
extension VitalsDashboardEventPatterns on VitalsDashboardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadChurchData value)?  loadChurchData,TResult Function( _ModulesUpdated value)?  modulesUpdated,TResult Function( _ChangeLeaderboardScope value)?  changeLeaderboardScope,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadChurchData() when loadChurchData != null:
return loadChurchData(_that);case _ModulesUpdated() when modulesUpdated != null:
return modulesUpdated(_that);case _ChangeLeaderboardScope() when changeLeaderboardScope != null:
return changeLeaderboardScope(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadChurchData value)  loadChurchData,required TResult Function( _ModulesUpdated value)  modulesUpdated,required TResult Function( _ChangeLeaderboardScope value)  changeLeaderboardScope,}){
final _that = this;
switch (_that) {
case _LoadChurchData():
return loadChurchData(_that);case _ModulesUpdated():
return modulesUpdated(_that);case _ChangeLeaderboardScope():
return changeLeaderboardScope(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadChurchData value)?  loadChurchData,TResult? Function( _ModulesUpdated value)?  modulesUpdated,TResult? Function( _ChangeLeaderboardScope value)?  changeLeaderboardScope,}){
final _that = this;
switch (_that) {
case _LoadChurchData() when loadChurchData != null:
return loadChurchData(_that);case _ModulesUpdated() when modulesUpdated != null:
return modulesUpdated(_that);case _ChangeLeaderboardScope() when changeLeaderboardScope != null:
return changeLeaderboardScope(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String churchId)?  loadChurchData,TResult Function( List<VitalsModulesTableData> modules)?  modulesUpdated,TResult Function( LeaderboardScope scope)?  changeLeaderboardScope,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadChurchData() when loadChurchData != null:
return loadChurchData(_that.churchId);case _ModulesUpdated() when modulesUpdated != null:
return modulesUpdated(_that.modules);case _ChangeLeaderboardScope() when changeLeaderboardScope != null:
return changeLeaderboardScope(_that.scope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String churchId)  loadChurchData,required TResult Function( List<VitalsModulesTableData> modules)  modulesUpdated,required TResult Function( LeaderboardScope scope)  changeLeaderboardScope,}) {final _that = this;
switch (_that) {
case _LoadChurchData():
return loadChurchData(_that.churchId);case _ModulesUpdated():
return modulesUpdated(_that.modules);case _ChangeLeaderboardScope():
return changeLeaderboardScope(_that.scope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String churchId)?  loadChurchData,TResult? Function( List<VitalsModulesTableData> modules)?  modulesUpdated,TResult? Function( LeaderboardScope scope)?  changeLeaderboardScope,}) {final _that = this;
switch (_that) {
case _LoadChurchData() when loadChurchData != null:
return loadChurchData(_that.churchId);case _ModulesUpdated() when modulesUpdated != null:
return modulesUpdated(_that.modules);case _ChangeLeaderboardScope() when changeLeaderboardScope != null:
return changeLeaderboardScope(_that.scope);case _:
  return null;

}
}

}

/// @nodoc


class _LoadChurchData implements VitalsDashboardEvent {
  const _LoadChurchData(this.churchId);
  

 final  String churchId;

/// Create a copy of VitalsDashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadChurchDataCopyWith<_LoadChurchData> get copyWith => __$LoadChurchDataCopyWithImpl<_LoadChurchData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadChurchData&&(identical(other.churchId, churchId) || other.churchId == churchId));
}


@override
int get hashCode => Object.hash(runtimeType,churchId);

@override
String toString() {
  return 'VitalsDashboardEvent.loadChurchData(churchId: $churchId)';
}


}

/// @nodoc
abstract mixin class _$LoadChurchDataCopyWith<$Res> implements $VitalsDashboardEventCopyWith<$Res> {
  factory _$LoadChurchDataCopyWith(_LoadChurchData value, $Res Function(_LoadChurchData) _then) = __$LoadChurchDataCopyWithImpl;
@useResult
$Res call({
 String churchId
});




}
/// @nodoc
class __$LoadChurchDataCopyWithImpl<$Res>
    implements _$LoadChurchDataCopyWith<$Res> {
  __$LoadChurchDataCopyWithImpl(this._self, this._then);

  final _LoadChurchData _self;
  final $Res Function(_LoadChurchData) _then;

/// Create a copy of VitalsDashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? churchId = null,}) {
  return _then(_LoadChurchData(
null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ModulesUpdated implements VitalsDashboardEvent {
  const _ModulesUpdated(final  List<VitalsModulesTableData> modules): _modules = modules;
  

 final  List<VitalsModulesTableData> _modules;
 List<VitalsModulesTableData> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}


/// Create a copy of VitalsDashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModulesUpdatedCopyWith<_ModulesUpdated> get copyWith => __$ModulesUpdatedCopyWithImpl<_ModulesUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModulesUpdated&&const DeepCollectionEquality().equals(other._modules, _modules));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_modules));

@override
String toString() {
  return 'VitalsDashboardEvent.modulesUpdated(modules: $modules)';
}


}

/// @nodoc
abstract mixin class _$ModulesUpdatedCopyWith<$Res> implements $VitalsDashboardEventCopyWith<$Res> {
  factory _$ModulesUpdatedCopyWith(_ModulesUpdated value, $Res Function(_ModulesUpdated) _then) = __$ModulesUpdatedCopyWithImpl;
@useResult
$Res call({
 List<VitalsModulesTableData> modules
});




}
/// @nodoc
class __$ModulesUpdatedCopyWithImpl<$Res>
    implements _$ModulesUpdatedCopyWith<$Res> {
  __$ModulesUpdatedCopyWithImpl(this._self, this._then);

  final _ModulesUpdated _self;
  final $Res Function(_ModulesUpdated) _then;

/// Create a copy of VitalsDashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? modules = null,}) {
  return _then(_ModulesUpdated(
null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<VitalsModulesTableData>,
  ));
}


}

/// @nodoc


class _ChangeLeaderboardScope implements VitalsDashboardEvent {
  const _ChangeLeaderboardScope(this.scope);
  

 final  LeaderboardScope scope;

/// Create a copy of VitalsDashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeLeaderboardScopeCopyWith<_ChangeLeaderboardScope> get copyWith => __$ChangeLeaderboardScopeCopyWithImpl<_ChangeLeaderboardScope>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeLeaderboardScope&&(identical(other.scope, scope) || other.scope == scope));
}


@override
int get hashCode => Object.hash(runtimeType,scope);

@override
String toString() {
  return 'VitalsDashboardEvent.changeLeaderboardScope(scope: $scope)';
}


}

/// @nodoc
abstract mixin class _$ChangeLeaderboardScopeCopyWith<$Res> implements $VitalsDashboardEventCopyWith<$Res> {
  factory _$ChangeLeaderboardScopeCopyWith(_ChangeLeaderboardScope value, $Res Function(_ChangeLeaderboardScope) _then) = __$ChangeLeaderboardScopeCopyWithImpl;
@useResult
$Res call({
 LeaderboardScope scope
});




}
/// @nodoc
class __$ChangeLeaderboardScopeCopyWithImpl<$Res>
    implements _$ChangeLeaderboardScopeCopyWith<$Res> {
  __$ChangeLeaderboardScopeCopyWithImpl(this._self, this._then);

  final _ChangeLeaderboardScope _self;
  final $Res Function(_ChangeLeaderboardScope) _then;

/// Create a copy of VitalsDashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scope = null,}) {
  return _then(_ChangeLeaderboardScope(
null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as LeaderboardScope,
  ));
}


}

/// @nodoc
mixin _$VitalsDashboardState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VitalsDashboardState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsDashboardState()';
}


}

/// @nodoc
class $VitalsDashboardStateCopyWith<$Res>  {
$VitalsDashboardStateCopyWith(VitalsDashboardState _, $Res Function(VitalsDashboardState) __);
}


/// Adds pattern-matching-related methods to [VitalsDashboardState].
extension VitalsDashboardStatePatterns on VitalsDashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Error():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String churchId,  String periodName,  List<VitalsModulesTableData> modules,  int completedModules,  int totalModules,  int districtRank,  int districtTotalChurches,  LeaderboardScope currentScope,  Map<String, double> moduleProgress,  Map<String, String> moduleFractions)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.churchId,_that.periodName,_that.modules,_that.completedModules,_that.totalModules,_that.districtRank,_that.districtTotalChurches,_that.currentScope,_that.moduleProgress,_that.moduleFractions);case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String churchId,  String periodName,  List<VitalsModulesTableData> modules,  int completedModules,  int totalModules,  int districtRank,  int districtTotalChurches,  LeaderboardScope currentScope,  Map<String, double> moduleProgress,  Map<String, String> moduleFractions)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.churchId,_that.periodName,_that.modules,_that.completedModules,_that.totalModules,_that.districtRank,_that.districtTotalChurches,_that.currentScope,_that.moduleProgress,_that.moduleFractions);case _Error():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String churchId,  String periodName,  List<VitalsModulesTableData> modules,  int completedModules,  int totalModules,  int districtRank,  int districtTotalChurches,  LeaderboardScope currentScope,  Map<String, double> moduleProgress,  Map<String, String> moduleFractions)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.churchId,_that.periodName,_that.modules,_that.completedModules,_that.totalModules,_that.districtRank,_that.districtTotalChurches,_that.currentScope,_that.moduleProgress,_that.moduleFractions);case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements VitalsDashboardState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsDashboardState.initial()';
}


}




/// @nodoc


class _Loading implements VitalsDashboardState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsDashboardState.loading()';
}


}




/// @nodoc


class _Loaded implements VitalsDashboardState {
  const _Loaded({required this.churchId, required this.periodName, required final  List<VitalsModulesTableData> modules, required this.completedModules, required this.totalModules, required this.districtRank, required this.districtTotalChurches, required this.currentScope, required final  Map<String, double> moduleProgress, required final  Map<String, String> moduleFractions}): _modules = modules,_moduleProgress = moduleProgress,_moduleFractions = moduleFractions;
  

 final  String churchId;
 final  String periodName;
 final  List<VitalsModulesTableData> _modules;
 List<VitalsModulesTableData> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}

 final  int completedModules;
 final  int totalModules;
 final  int districtRank;
 final  int districtTotalChurches;
// New fields
 final  LeaderboardScope currentScope;
 final  Map<String, double> _moduleProgress;
 Map<String, double> get moduleProgress {
  if (_moduleProgress is EqualUnmodifiableMapView) return _moduleProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_moduleProgress);
}

 final  Map<String, String> _moduleFractions;
 Map<String, String> get moduleFractions {
  if (_moduleFractions is EqualUnmodifiableMapView) return _moduleFractions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_moduleFractions);
}


/// Create a copy of VitalsDashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&(identical(other.churchId, churchId) || other.churchId == churchId)&&(identical(other.periodName, periodName) || other.periodName == periodName)&&const DeepCollectionEquality().equals(other._modules, _modules)&&(identical(other.completedModules, completedModules) || other.completedModules == completedModules)&&(identical(other.totalModules, totalModules) || other.totalModules == totalModules)&&(identical(other.districtRank, districtRank) || other.districtRank == districtRank)&&(identical(other.districtTotalChurches, districtTotalChurches) || other.districtTotalChurches == districtTotalChurches)&&(identical(other.currentScope, currentScope) || other.currentScope == currentScope)&&const DeepCollectionEquality().equals(other._moduleProgress, _moduleProgress)&&const DeepCollectionEquality().equals(other._moduleFractions, _moduleFractions));
}


@override
int get hashCode => Object.hash(runtimeType,churchId,periodName,const DeepCollectionEquality().hash(_modules),completedModules,totalModules,districtRank,districtTotalChurches,currentScope,const DeepCollectionEquality().hash(_moduleProgress),const DeepCollectionEquality().hash(_moduleFractions));

@override
String toString() {
  return 'VitalsDashboardState.loaded(churchId: $churchId, periodName: $periodName, modules: $modules, completedModules: $completedModules, totalModules: $totalModules, districtRank: $districtRank, districtTotalChurches: $districtTotalChurches, currentScope: $currentScope, moduleProgress: $moduleProgress, moduleFractions: $moduleFractions)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $VitalsDashboardStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 String churchId, String periodName, List<VitalsModulesTableData> modules, int completedModules, int totalModules, int districtRank, int districtTotalChurches, LeaderboardScope currentScope, Map<String, double> moduleProgress, Map<String, String> moduleFractions
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of VitalsDashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? churchId = null,Object? periodName = null,Object? modules = null,Object? completedModules = null,Object? totalModules = null,Object? districtRank = null,Object? districtTotalChurches = null,Object? currentScope = null,Object? moduleProgress = null,Object? moduleFractions = null,}) {
  return _then(_Loaded(
churchId: null == churchId ? _self.churchId : churchId // ignore: cast_nullable_to_non_nullable
as String,periodName: null == periodName ? _self.periodName : periodName // ignore: cast_nullable_to_non_nullable
as String,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<VitalsModulesTableData>,completedModules: null == completedModules ? _self.completedModules : completedModules // ignore: cast_nullable_to_non_nullable
as int,totalModules: null == totalModules ? _self.totalModules : totalModules // ignore: cast_nullable_to_non_nullable
as int,districtRank: null == districtRank ? _self.districtRank : districtRank // ignore: cast_nullable_to_non_nullable
as int,districtTotalChurches: null == districtTotalChurches ? _self.districtTotalChurches : districtTotalChurches // ignore: cast_nullable_to_non_nullable
as int,currentScope: null == currentScope ? _self.currentScope : currentScope // ignore: cast_nullable_to_non_nullable
as LeaderboardScope,moduleProgress: null == moduleProgress ? _self._moduleProgress : moduleProgress // ignore: cast_nullable_to_non_nullable
as Map<String, double>,moduleFractions: null == moduleFractions ? _self._moduleFractions : moduleFractions // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc


class _Error implements VitalsDashboardState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of VitalsDashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'VitalsDashboardState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $VitalsDashboardStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of VitalsDashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
