// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vitals_wizard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VitalsWizardState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VitalsWizardState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsWizardState()';
}


}

/// @nodoc
class $VitalsWizardStateCopyWith<$Res>  {
$VitalsWizardStateCopyWith(VitalsWizardState _, $Res Function(VitalsWizardState) __);
}


/// Adds pattern-matching-related methods to [VitalsWizardState].
extension VitalsWizardStatePatterns on VitalsWizardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( Loaded value)?  loaded,TResult Function( Error value)?  error,TResult Function( SubmissionSuccess value)?  submissionSuccess,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Error() when error != null:
return error(_that);case SubmissionSuccess() when submissionSuccess != null:
return submissionSuccess(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( Loaded value)  loaded,required TResult Function( Error value)  error,required TResult Function( SubmissionSuccess value)  submissionSuccess,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case Error():
return error(_that);case SubmissionSuccess():
return submissionSuccess(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( Loaded value)?  loaded,TResult? Function( Error value)?  error,TResult? Function( SubmissionSuccess value)?  submissionSuccess,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Error() when error != null:
return error(_that);case SubmissionSuccess() when submissionSuccess != null:
return submissionSuccess(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( CmsFormTemplate template,  Map<String, Map<String, dynamic>> formData,  double overallProgress,  Map<String, double> sectionProgress,  int totalFieldsOverall,  int filledFieldsOverall,  bool requiresRebuild,  bool isSaving,  bool isSubmitting)?  loaded,TResult Function( String message)?  error,TResult Function()?  submissionSuccess,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded(_that.template,_that.formData,_that.overallProgress,_that.sectionProgress,_that.totalFieldsOverall,_that.filledFieldsOverall,_that.requiresRebuild,_that.isSaving,_that.isSubmitting);case Error() when error != null:
return error(_that.message);case SubmissionSuccess() when submissionSuccess != null:
return submissionSuccess();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( CmsFormTemplate template,  Map<String, Map<String, dynamic>> formData,  double overallProgress,  Map<String, double> sectionProgress,  int totalFieldsOverall,  int filledFieldsOverall,  bool requiresRebuild,  bool isSaving,  bool isSubmitting)  loaded,required TResult Function( String message)  error,required TResult Function()  submissionSuccess,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case Loading():
return loading();case Loaded():
return loaded(_that.template,_that.formData,_that.overallProgress,_that.sectionProgress,_that.totalFieldsOverall,_that.filledFieldsOverall,_that.requiresRebuild,_that.isSaving,_that.isSubmitting);case Error():
return error(_that.message);case SubmissionSuccess():
return submissionSuccess();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( CmsFormTemplate template,  Map<String, Map<String, dynamic>> formData,  double overallProgress,  Map<String, double> sectionProgress,  int totalFieldsOverall,  int filledFieldsOverall,  bool requiresRebuild,  bool isSaving,  bool isSubmitting)?  loaded,TResult? Function( String message)?  error,TResult? Function()?  submissionSuccess,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded(_that.template,_that.formData,_that.overallProgress,_that.sectionProgress,_that.totalFieldsOverall,_that.filledFieldsOverall,_that.requiresRebuild,_that.isSaving,_that.isSubmitting);case Error() when error != null:
return error(_that.message);case SubmissionSuccess() when submissionSuccess != null:
return submissionSuccess();case _:
  return null;

}
}

}

/// @nodoc


class Initial implements VitalsWizardState {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsWizardState.initial()';
}


}




/// @nodoc


class Loading implements VitalsWizardState {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsWizardState.loading()';
}


}




/// @nodoc


class Loaded implements VitalsWizardState {
  const Loaded({required this.template, required final  Map<String, Map<String, dynamic>> formData, required this.overallProgress, required final  Map<String, double> sectionProgress, required this.totalFieldsOverall, required this.filledFieldsOverall, this.requiresRebuild = true, this.isSaving = false, this.isSubmitting = false}): _formData = formData,_sectionProgress = sectionProgress;
  

 final  CmsFormTemplate template;
 final  Map<String, Map<String, dynamic>> _formData;
 Map<String, Map<String, dynamic>> get formData {
  if (_formData is EqualUnmodifiableMapView) return _formData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_formData);
}

 final  double overallProgress;
 final  Map<String, double> _sectionProgress;
 Map<String, double> get sectionProgress {
  if (_sectionProgress is EqualUnmodifiableMapView) return _sectionProgress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sectionProgress);
}

 final  int totalFieldsOverall;
 final  int filledFieldsOverall;
/// Helps prevent expensive rebuilds while typing
@JsonKey() final  bool requiresRebuild;
@JsonKey() final  bool isSaving;
@JsonKey() final  bool isSubmitting;

/// Create a copy of VitalsWizardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&(identical(other.template, template) || other.template == template)&&const DeepCollectionEquality().equals(other._formData, _formData)&&(identical(other.overallProgress, overallProgress) || other.overallProgress == overallProgress)&&const DeepCollectionEquality().equals(other._sectionProgress, _sectionProgress)&&(identical(other.totalFieldsOverall, totalFieldsOverall) || other.totalFieldsOverall == totalFieldsOverall)&&(identical(other.filledFieldsOverall, filledFieldsOverall) || other.filledFieldsOverall == filledFieldsOverall)&&(identical(other.requiresRebuild, requiresRebuild) || other.requiresRebuild == requiresRebuild)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting));
}


@override
int get hashCode => Object.hash(runtimeType,template,const DeepCollectionEquality().hash(_formData),overallProgress,const DeepCollectionEquality().hash(_sectionProgress),totalFieldsOverall,filledFieldsOverall,requiresRebuild,isSaving,isSubmitting);

@override
String toString() {
  return 'VitalsWizardState.loaded(template: $template, formData: $formData, overallProgress: $overallProgress, sectionProgress: $sectionProgress, totalFieldsOverall: $totalFieldsOverall, filledFieldsOverall: $filledFieldsOverall, requiresRebuild: $requiresRebuild, isSaving: $isSaving, isSubmitting: $isSubmitting)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $VitalsWizardStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@useResult
$Res call({
 CmsFormTemplate template, Map<String, Map<String, dynamic>> formData, double overallProgress, Map<String, double> sectionProgress, int totalFieldsOverall, int filledFieldsOverall, bool requiresRebuild, bool isSaving, bool isSubmitting
});


$CmsFormTemplateCopyWith<$Res> get template;

}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of VitalsWizardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? template = null,Object? formData = null,Object? overallProgress = null,Object? sectionProgress = null,Object? totalFieldsOverall = null,Object? filledFieldsOverall = null,Object? requiresRebuild = null,Object? isSaving = null,Object? isSubmitting = null,}) {
  return _then(Loaded(
template: null == template ? _self.template : template // ignore: cast_nullable_to_non_nullable
as CmsFormTemplate,formData: null == formData ? _self._formData : formData // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, dynamic>>,overallProgress: null == overallProgress ? _self.overallProgress : overallProgress // ignore: cast_nullable_to_non_nullable
as double,sectionProgress: null == sectionProgress ? _self._sectionProgress : sectionProgress // ignore: cast_nullable_to_non_nullable
as Map<String, double>,totalFieldsOverall: null == totalFieldsOverall ? _self.totalFieldsOverall : totalFieldsOverall // ignore: cast_nullable_to_non_nullable
as int,filledFieldsOverall: null == filledFieldsOverall ? _self.filledFieldsOverall : filledFieldsOverall // ignore: cast_nullable_to_non_nullable
as int,requiresRebuild: null == requiresRebuild ? _self.requiresRebuild : requiresRebuild // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of VitalsWizardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CmsFormTemplateCopyWith<$Res> get template {
  
  return $CmsFormTemplateCopyWith<$Res>(_self.template, (value) {
    return _then(_self.copyWith(template: value));
  });
}
}

/// @nodoc


class Error implements VitalsWizardState {
  const Error(this.message);
  

 final  String message;

/// Create a copy of VitalsWizardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<Error> get copyWith => _$ErrorCopyWithImpl<Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'VitalsWizardState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res> implements $VitalsWizardStateCopyWith<$Res> {
  factory $ErrorCopyWith(Error value, $Res Function(Error) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<$Res>
    implements $ErrorCopyWith<$Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error _self;
  final $Res Function(Error) _then;

/// Create a copy of VitalsWizardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SubmissionSuccess implements VitalsWizardState {
  const SubmissionSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmissionSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsWizardState.submissionSuccess()';
}


}




// dart format on
