// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vitals_wizard_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VitalsWizardEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VitalsWizardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsWizardEvent()';
}


}

/// @nodoc
class $VitalsWizardEventCopyWith<$Res>  {
$VitalsWizardEventCopyWith(VitalsWizardEvent _, $Res Function(VitalsWizardEvent) __);
}


/// Adds pattern-matching-related methods to [VitalsWizardEvent].
extension VitalsWizardEventPatterns on VitalsWizardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Started value)?  started,TResult Function( FieldChanged value)?  fieldChanged,TResult Function( DraftSaved value)?  draftSaved,TResult Function( ReportSubmitted value)?  reportSubmitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case FieldChanged() when fieldChanged != null:
return fieldChanged(_that);case DraftSaved() when draftSaved != null:
return draftSaved(_that);case ReportSubmitted() when reportSubmitted != null:
return reportSubmitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Started value)  started,required TResult Function( FieldChanged value)  fieldChanged,required TResult Function( DraftSaved value)  draftSaved,required TResult Function( ReportSubmitted value)  reportSubmitted,}){
final _that = this;
switch (_that) {
case Started():
return started(_that);case FieldChanged():
return fieldChanged(_that);case DraftSaved():
return draftSaved(_that);case ReportSubmitted():
return reportSubmitted(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Started value)?  started,TResult? Function( FieldChanged value)?  fieldChanged,TResult? Function( DraftSaved value)?  draftSaved,TResult? Function( ReportSubmitted value)?  reportSubmitted,}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case FieldChanged() when fieldChanged != null:
return fieldChanged(_that);case DraftSaved() when draftSaved != null:
return draftSaved(_that);case ReportSubmitted() when reportSubmitted != null:
return reportSubmitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String moduleKey,  String fieldKey,  dynamic value)?  fieldChanged,TResult Function()?  draftSaved,TResult Function()?  reportSubmitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case FieldChanged() when fieldChanged != null:
return fieldChanged(_that.moduleKey,_that.fieldKey,_that.value);case DraftSaved() when draftSaved != null:
return draftSaved();case ReportSubmitted() when reportSubmitted != null:
return reportSubmitted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String moduleKey,  String fieldKey,  dynamic value)  fieldChanged,required TResult Function()  draftSaved,required TResult Function()  reportSubmitted,}) {final _that = this;
switch (_that) {
case Started():
return started();case FieldChanged():
return fieldChanged(_that.moduleKey,_that.fieldKey,_that.value);case DraftSaved():
return draftSaved();case ReportSubmitted():
return reportSubmitted();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String moduleKey,  String fieldKey,  dynamic value)?  fieldChanged,TResult? Function()?  draftSaved,TResult? Function()?  reportSubmitted,}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case FieldChanged() when fieldChanged != null:
return fieldChanged(_that.moduleKey,_that.fieldKey,_that.value);case DraftSaved() when draftSaved != null:
return draftSaved();case ReportSubmitted() when reportSubmitted != null:
return reportSubmitted();case _:
  return null;

}
}

}

/// @nodoc


class Started implements VitalsWizardEvent {
  const Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsWizardEvent.started()';
}


}




/// @nodoc


class FieldChanged implements VitalsWizardEvent {
  const FieldChanged({required this.moduleKey, required this.fieldKey, required this.value});
  

 final  String moduleKey;
 final  String fieldKey;
 final  dynamic value;

/// Create a copy of VitalsWizardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldChangedCopyWith<FieldChanged> get copyWith => _$FieldChangedCopyWithImpl<FieldChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldChanged&&(identical(other.moduleKey, moduleKey) || other.moduleKey == moduleKey)&&(identical(other.fieldKey, fieldKey) || other.fieldKey == fieldKey)&&const DeepCollectionEquality().equals(other.value, value));
}


@override
int get hashCode => Object.hash(runtimeType,moduleKey,fieldKey,const DeepCollectionEquality().hash(value));

@override
String toString() {
  return 'VitalsWizardEvent.fieldChanged(moduleKey: $moduleKey, fieldKey: $fieldKey, value: $value)';
}


}

/// @nodoc
abstract mixin class $FieldChangedCopyWith<$Res> implements $VitalsWizardEventCopyWith<$Res> {
  factory $FieldChangedCopyWith(FieldChanged value, $Res Function(FieldChanged) _then) = _$FieldChangedCopyWithImpl;
@useResult
$Res call({
 String moduleKey, String fieldKey, dynamic value
});




}
/// @nodoc
class _$FieldChangedCopyWithImpl<$Res>
    implements $FieldChangedCopyWith<$Res> {
  _$FieldChangedCopyWithImpl(this._self, this._then);

  final FieldChanged _self;
  final $Res Function(FieldChanged) _then;

/// Create a copy of VitalsWizardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? moduleKey = null,Object? fieldKey = null,Object? value = freezed,}) {
  return _then(FieldChanged(
moduleKey: null == moduleKey ? _self.moduleKey : moduleKey // ignore: cast_nullable_to_non_nullable
as String,fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc


class DraftSaved implements VitalsWizardEvent {
  const DraftSaved();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftSaved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsWizardEvent.draftSaved()';
}


}




/// @nodoc


class ReportSubmitted implements VitalsWizardEvent {
  const ReportSubmitted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportSubmitted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VitalsWizardEvent.reportSubmitted()';
}


}




// dart format on
