// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cms_form_template.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CmsFormTemplate {

 String get id; String get title; int get version; List<CmsFormSchema> get sections;
/// Create a copy of CmsFormTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmsFormTemplateCopyWith<CmsFormTemplate> get copyWith => _$CmsFormTemplateCopyWithImpl<CmsFormTemplate>(this as CmsFormTemplate, _$identity);

  /// Serializes this CmsFormTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmsFormTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.sections, sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,version,const DeepCollectionEquality().hash(sections));

@override
String toString() {
  return 'CmsFormTemplate(id: $id, title: $title, version: $version, sections: $sections)';
}


}

/// @nodoc
abstract mixin class $CmsFormTemplateCopyWith<$Res>  {
  factory $CmsFormTemplateCopyWith(CmsFormTemplate value, $Res Function(CmsFormTemplate) _then) = _$CmsFormTemplateCopyWithImpl;
@useResult
$Res call({
 String id, String title, int version, List<CmsFormSchema> sections
});




}
/// @nodoc
class _$CmsFormTemplateCopyWithImpl<$Res>
    implements $CmsFormTemplateCopyWith<$Res> {
  _$CmsFormTemplateCopyWithImpl(this._self, this._then);

  final CmsFormTemplate _self;
  final $Res Function(CmsFormTemplate) _then;

/// Create a copy of CmsFormTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? version = null,Object? sections = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<CmsFormSchema>,
  ));
}

}


/// Adds pattern-matching-related methods to [CmsFormTemplate].
extension CmsFormTemplatePatterns on CmsFormTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmsFormTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmsFormTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmsFormTemplate value)  $default,){
final _that = this;
switch (_that) {
case _CmsFormTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmsFormTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _CmsFormTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  int version,  List<CmsFormSchema> sections)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmsFormTemplate() when $default != null:
return $default(_that.id,_that.title,_that.version,_that.sections);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  int version,  List<CmsFormSchema> sections)  $default,) {final _that = this;
switch (_that) {
case _CmsFormTemplate():
return $default(_that.id,_that.title,_that.version,_that.sections);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  int version,  List<CmsFormSchema> sections)?  $default,) {final _that = this;
switch (_that) {
case _CmsFormTemplate() when $default != null:
return $default(_that.id,_that.title,_that.version,_that.sections);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CmsFormTemplate extends CmsFormTemplate {
  const _CmsFormTemplate({required this.id, required this.title, required this.version, final  List<CmsFormSchema> sections = const []}): _sections = sections,super._();
  factory _CmsFormTemplate.fromJson(Map<String, dynamic> json) => _$CmsFormTemplateFromJson(json);

@override final  String id;
@override final  String title;
@override final  int version;
 final  List<CmsFormSchema> _sections;
@override@JsonKey() List<CmsFormSchema> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}


/// Create a copy of CmsFormTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmsFormTemplateCopyWith<_CmsFormTemplate> get copyWith => __$CmsFormTemplateCopyWithImpl<_CmsFormTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CmsFormTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmsFormTemplate&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other._sections, _sections));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,version,const DeepCollectionEquality().hash(_sections));

@override
String toString() {
  return 'CmsFormTemplate(id: $id, title: $title, version: $version, sections: $sections)';
}


}

/// @nodoc
abstract mixin class _$CmsFormTemplateCopyWith<$Res> implements $CmsFormTemplateCopyWith<$Res> {
  factory _$CmsFormTemplateCopyWith(_CmsFormTemplate value, $Res Function(_CmsFormTemplate) _then) = __$CmsFormTemplateCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, int version, List<CmsFormSchema> sections
});




}
/// @nodoc
class __$CmsFormTemplateCopyWithImpl<$Res>
    implements _$CmsFormTemplateCopyWith<$Res> {
  __$CmsFormTemplateCopyWithImpl(this._self, this._then);

  final _CmsFormTemplate _self;
  final $Res Function(_CmsFormTemplate) _then;

/// Create a copy of CmsFormTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? version = null,Object? sections = null,}) {
  return _then(_CmsFormTemplate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<CmsFormSchema>,
  ));
}


}

// dart format on
