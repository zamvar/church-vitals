// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cms_form_schema.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CmsFormSchema {

 String get moduleKey; String get title; int get version; List<CmsFormField> get fields;
/// Create a copy of CmsFormSchema
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmsFormSchemaCopyWith<CmsFormSchema> get copyWith => _$CmsFormSchemaCopyWithImpl<CmsFormSchema>(this as CmsFormSchema, _$identity);

  /// Serializes this CmsFormSchema to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmsFormSchema&&(identical(other.moduleKey, moduleKey) || other.moduleKey == moduleKey)&&(identical(other.title, title) || other.title == title)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.fields, fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,moduleKey,title,version,const DeepCollectionEquality().hash(fields));

@override
String toString() {
  return 'CmsFormSchema(moduleKey: $moduleKey, title: $title, version: $version, fields: $fields)';
}


}

/// @nodoc
abstract mixin class $CmsFormSchemaCopyWith<$Res>  {
  factory $CmsFormSchemaCopyWith(CmsFormSchema value, $Res Function(CmsFormSchema) _then) = _$CmsFormSchemaCopyWithImpl;
@useResult
$Res call({
 String moduleKey, String title, int version, List<CmsFormField> fields
});




}
/// @nodoc
class _$CmsFormSchemaCopyWithImpl<$Res>
    implements $CmsFormSchemaCopyWith<$Res> {
  _$CmsFormSchemaCopyWithImpl(this._self, this._then);

  final CmsFormSchema _self;
  final $Res Function(CmsFormSchema) _then;

/// Create a copy of CmsFormSchema
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? moduleKey = null,Object? title = null,Object? version = null,Object? fields = null,}) {
  return _then(_self.copyWith(
moduleKey: null == moduleKey ? _self.moduleKey : moduleKey // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<CmsFormField>,
  ));
}

}


/// Adds pattern-matching-related methods to [CmsFormSchema].
extension CmsFormSchemaPatterns on CmsFormSchema {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmsFormSchema value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmsFormSchema() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmsFormSchema value)  $default,){
final _that = this;
switch (_that) {
case _CmsFormSchema():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmsFormSchema value)?  $default,){
final _that = this;
switch (_that) {
case _CmsFormSchema() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String moduleKey,  String title,  int version,  List<CmsFormField> fields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmsFormSchema() when $default != null:
return $default(_that.moduleKey,_that.title,_that.version,_that.fields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String moduleKey,  String title,  int version,  List<CmsFormField> fields)  $default,) {final _that = this;
switch (_that) {
case _CmsFormSchema():
return $default(_that.moduleKey,_that.title,_that.version,_that.fields);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String moduleKey,  String title,  int version,  List<CmsFormField> fields)?  $default,) {final _that = this;
switch (_that) {
case _CmsFormSchema() when $default != null:
return $default(_that.moduleKey,_that.title,_that.version,_that.fields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CmsFormSchema extends CmsFormSchema {
  const _CmsFormSchema({required this.moduleKey, required this.title, required this.version, final  List<CmsFormField> fields = const []}): _fields = fields,super._();
  factory _CmsFormSchema.fromJson(Map<String, dynamic> json) => _$CmsFormSchemaFromJson(json);

@override final  String moduleKey;
@override final  String title;
@override final  int version;
 final  List<CmsFormField> _fields;
@override@JsonKey() List<CmsFormField> get fields {
  if (_fields is EqualUnmodifiableListView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fields);
}


/// Create a copy of CmsFormSchema
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmsFormSchemaCopyWith<_CmsFormSchema> get copyWith => __$CmsFormSchemaCopyWithImpl<_CmsFormSchema>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CmsFormSchemaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmsFormSchema&&(identical(other.moduleKey, moduleKey) || other.moduleKey == moduleKey)&&(identical(other.title, title) || other.title == title)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other._fields, _fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,moduleKey,title,version,const DeepCollectionEquality().hash(_fields));

@override
String toString() {
  return 'CmsFormSchema(moduleKey: $moduleKey, title: $title, version: $version, fields: $fields)';
}


}

/// @nodoc
abstract mixin class _$CmsFormSchemaCopyWith<$Res> implements $CmsFormSchemaCopyWith<$Res> {
  factory _$CmsFormSchemaCopyWith(_CmsFormSchema value, $Res Function(_CmsFormSchema) _then) = __$CmsFormSchemaCopyWithImpl;
@override @useResult
$Res call({
 String moduleKey, String title, int version, List<CmsFormField> fields
});




}
/// @nodoc
class __$CmsFormSchemaCopyWithImpl<$Res>
    implements _$CmsFormSchemaCopyWith<$Res> {
  __$CmsFormSchemaCopyWithImpl(this._self, this._then);

  final _CmsFormSchema _self;
  final $Res Function(_CmsFormSchema) _then;

/// Create a copy of CmsFormSchema
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? moduleKey = null,Object? title = null,Object? version = null,Object? fields = null,}) {
  return _then(_CmsFormSchema(
moduleKey: null == moduleKey ? _self.moduleKey : moduleKey // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as List<CmsFormField>,
  ));
}


}


/// @nodoc
mixin _$CmsFormField {

 String get key; String get label; String get type;// e.g., 'number', 'text', 'boolean', 'dropdown', 'group'
 bool get isRequired; List<String>? get options;// For dropdowns
 List<CmsFormField> get subFields;// For groups or repeatable items
/// For boolean fields only: keys of sibling fields (same section) that
/// should be shown AND counted only when this boolean value is `true`.
 List<String> get showWhenTrue;
/// Create a copy of CmsFormField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmsFormFieldCopyWith<CmsFormField> get copyWith => _$CmsFormFieldCopyWithImpl<CmsFormField>(this as CmsFormField, _$identity);

  /// Serializes this CmsFormField to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmsFormField&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&const DeepCollectionEquality().equals(other.options, options)&&const DeepCollectionEquality().equals(other.subFields, subFields)&&const DeepCollectionEquality().equals(other.showWhenTrue, showWhenTrue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,label,type,isRequired,const DeepCollectionEquality().hash(options),const DeepCollectionEquality().hash(subFields),const DeepCollectionEquality().hash(showWhenTrue));

@override
String toString() {
  return 'CmsFormField(key: $key, label: $label, type: $type, isRequired: $isRequired, options: $options, subFields: $subFields, showWhenTrue: $showWhenTrue)';
}


}

/// @nodoc
abstract mixin class $CmsFormFieldCopyWith<$Res>  {
  factory $CmsFormFieldCopyWith(CmsFormField value, $Res Function(CmsFormField) _then) = _$CmsFormFieldCopyWithImpl;
@useResult
$Res call({
 String key, String label, String type, bool isRequired, List<String>? options, List<CmsFormField> subFields, List<String> showWhenTrue
});




}
/// @nodoc
class _$CmsFormFieldCopyWithImpl<$Res>
    implements $CmsFormFieldCopyWith<$Res> {
  _$CmsFormFieldCopyWithImpl(this._self, this._then);

  final CmsFormField _self;
  final $Res Function(CmsFormField) _then;

/// Create a copy of CmsFormField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? type = null,Object? isRequired = null,Object? options = freezed,Object? subFields = null,Object? showWhenTrue = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<String>?,subFields: null == subFields ? _self.subFields : subFields // ignore: cast_nullable_to_non_nullable
as List<CmsFormField>,showWhenTrue: null == showWhenTrue ? _self.showWhenTrue : showWhenTrue // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CmsFormField].
extension CmsFormFieldPatterns on CmsFormField {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmsFormField value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmsFormField() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmsFormField value)  $default,){
final _that = this;
switch (_that) {
case _CmsFormField():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmsFormField value)?  $default,){
final _that = this;
switch (_that) {
case _CmsFormField() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label,  String type,  bool isRequired,  List<String>? options,  List<CmsFormField> subFields,  List<String> showWhenTrue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmsFormField() when $default != null:
return $default(_that.key,_that.label,_that.type,_that.isRequired,_that.options,_that.subFields,_that.showWhenTrue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label,  String type,  bool isRequired,  List<String>? options,  List<CmsFormField> subFields,  List<String> showWhenTrue)  $default,) {final _that = this;
switch (_that) {
case _CmsFormField():
return $default(_that.key,_that.label,_that.type,_that.isRequired,_that.options,_that.subFields,_that.showWhenTrue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label,  String type,  bool isRequired,  List<String>? options,  List<CmsFormField> subFields,  List<String> showWhenTrue)?  $default,) {final _that = this;
switch (_that) {
case _CmsFormField() when $default != null:
return $default(_that.key,_that.label,_that.type,_that.isRequired,_that.options,_that.subFields,_that.showWhenTrue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CmsFormField extends CmsFormField {
  const _CmsFormField({required this.key, required this.label, required this.type, this.isRequired = true, final  List<String>? options, final  List<CmsFormField> subFields = const [], final  List<String> showWhenTrue = const []}): _options = options,_subFields = subFields,_showWhenTrue = showWhenTrue,super._();
  factory _CmsFormField.fromJson(Map<String, dynamic> json) => _$CmsFormFieldFromJson(json);

@override final  String key;
@override final  String label;
@override final  String type;
// e.g., 'number', 'text', 'boolean', 'dropdown', 'group'
@override@JsonKey() final  bool isRequired;
 final  List<String>? _options;
@override List<String>? get options {
  final value = _options;
  if (value == null) return null;
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

// For dropdowns
 final  List<CmsFormField> _subFields;
// For dropdowns
@override@JsonKey() List<CmsFormField> get subFields {
  if (_subFields is EqualUnmodifiableListView) return _subFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subFields);
}

// For groups or repeatable items
/// For boolean fields only: keys of sibling fields (same section) that
/// should be shown AND counted only when this boolean value is `true`.
 final  List<String> _showWhenTrue;
// For groups or repeatable items
/// For boolean fields only: keys of sibling fields (same section) that
/// should be shown AND counted only when this boolean value is `true`.
@override@JsonKey() List<String> get showWhenTrue {
  if (_showWhenTrue is EqualUnmodifiableListView) return _showWhenTrue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_showWhenTrue);
}


/// Create a copy of CmsFormField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmsFormFieldCopyWith<_CmsFormField> get copyWith => __$CmsFormFieldCopyWithImpl<_CmsFormField>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CmsFormFieldToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmsFormField&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired)&&const DeepCollectionEquality().equals(other._options, _options)&&const DeepCollectionEquality().equals(other._subFields, _subFields)&&const DeepCollectionEquality().equals(other._showWhenTrue, _showWhenTrue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,label,type,isRequired,const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(_subFields),const DeepCollectionEquality().hash(_showWhenTrue));

@override
String toString() {
  return 'CmsFormField(key: $key, label: $label, type: $type, isRequired: $isRequired, options: $options, subFields: $subFields, showWhenTrue: $showWhenTrue)';
}


}

/// @nodoc
abstract mixin class _$CmsFormFieldCopyWith<$Res> implements $CmsFormFieldCopyWith<$Res> {
  factory _$CmsFormFieldCopyWith(_CmsFormField value, $Res Function(_CmsFormField) _then) = __$CmsFormFieldCopyWithImpl;
@override @useResult
$Res call({
 String key, String label, String type, bool isRequired, List<String>? options, List<CmsFormField> subFields, List<String> showWhenTrue
});




}
/// @nodoc
class __$CmsFormFieldCopyWithImpl<$Res>
    implements _$CmsFormFieldCopyWith<$Res> {
  __$CmsFormFieldCopyWithImpl(this._self, this._then);

  final _CmsFormField _self;
  final $Res Function(_CmsFormField) _then;

/// Create a copy of CmsFormField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? type = null,Object? isRequired = null,Object? options = freezed,Object? subFields = null,Object? showWhenTrue = null,}) {
  return _then(_CmsFormField(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,options: freezed == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>?,subFields: null == subFields ? _self._subFields : subFields // ignore: cast_nullable_to_non_nullable
as List<CmsFormField>,showWhenTrue: null == showWhenTrue ? _self._showWhenTrue : showWhenTrue // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
