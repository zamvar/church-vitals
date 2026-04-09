// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_view_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportViewConfig {

 String get id; String get title; String get description;/// null = always use the current quarter at runtime.
 ReportPeriod? get period; List<ReportColumn> get columns;
/// Create a copy of ReportViewConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportViewConfigCopyWith<ReportViewConfig> get copyWith => _$ReportViewConfigCopyWithImpl<ReportViewConfig>(this as ReportViewConfig, _$identity);

  /// Serializes this ReportViewConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportViewConfig&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.period, period) || other.period == period)&&const DeepCollectionEquality().equals(other.columns, columns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,period,const DeepCollectionEquality().hash(columns));

@override
String toString() {
  return 'ReportViewConfig(id: $id, title: $title, description: $description, period: $period, columns: $columns)';
}


}

/// @nodoc
abstract mixin class $ReportViewConfigCopyWith<$Res>  {
  factory $ReportViewConfigCopyWith(ReportViewConfig value, $Res Function(ReportViewConfig) _then) = _$ReportViewConfigCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, ReportPeriod? period, List<ReportColumn> columns
});


$ReportPeriodCopyWith<$Res>? get period;

}
/// @nodoc
class _$ReportViewConfigCopyWithImpl<$Res>
    implements $ReportViewConfigCopyWith<$Res> {
  _$ReportViewConfigCopyWithImpl(this._self, this._then);

  final ReportViewConfig _self;
  final $Res Function(ReportViewConfig) _then;

/// Create a copy of ReportViewConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? period = freezed,Object? columns = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as ReportPeriod?,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<ReportColumn>,
  ));
}
/// Create a copy of ReportViewConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReportPeriodCopyWith<$Res>? get period {
    if (_self.period == null) {
    return null;
  }

  return $ReportPeriodCopyWith<$Res>(_self.period!, (value) {
    return _then(_self.copyWith(period: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReportViewConfig].
extension ReportViewConfigPatterns on ReportViewConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportViewConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportViewConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportViewConfig value)  $default,){
final _that = this;
switch (_that) {
case _ReportViewConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportViewConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ReportViewConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  ReportPeriod? period,  List<ReportColumn> columns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportViewConfig() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.period,_that.columns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  ReportPeriod? period,  List<ReportColumn> columns)  $default,) {final _that = this;
switch (_that) {
case _ReportViewConfig():
return $default(_that.id,_that.title,_that.description,_that.period,_that.columns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  ReportPeriod? period,  List<ReportColumn> columns)?  $default,) {final _that = this;
switch (_that) {
case _ReportViewConfig() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.period,_that.columns);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportViewConfig extends ReportViewConfig {
  const _ReportViewConfig({this.id = '', this.title = 'Untitled Report', this.description = '', this.period, final  List<ReportColumn> columns = const []}): _columns = columns,super._();
  factory _ReportViewConfig.fromJson(Map<String, dynamic> json) => _$ReportViewConfigFromJson(json);

@override@JsonKey() final  String id;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
/// null = always use the current quarter at runtime.
@override final  ReportPeriod? period;
 final  List<ReportColumn> _columns;
@override@JsonKey() List<ReportColumn> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}


/// Create a copy of ReportViewConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportViewConfigCopyWith<_ReportViewConfig> get copyWith => __$ReportViewConfigCopyWithImpl<_ReportViewConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportViewConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportViewConfig&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.period, period) || other.period == period)&&const DeepCollectionEquality().equals(other._columns, _columns));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,period,const DeepCollectionEquality().hash(_columns));

@override
String toString() {
  return 'ReportViewConfig(id: $id, title: $title, description: $description, period: $period, columns: $columns)';
}


}

/// @nodoc
abstract mixin class _$ReportViewConfigCopyWith<$Res> implements $ReportViewConfigCopyWith<$Res> {
  factory _$ReportViewConfigCopyWith(_ReportViewConfig value, $Res Function(_ReportViewConfig) _then) = __$ReportViewConfigCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, ReportPeriod? period, List<ReportColumn> columns
});


@override $ReportPeriodCopyWith<$Res>? get period;

}
/// @nodoc
class __$ReportViewConfigCopyWithImpl<$Res>
    implements _$ReportViewConfigCopyWith<$Res> {
  __$ReportViewConfigCopyWithImpl(this._self, this._then);

  final _ReportViewConfig _self;
  final $Res Function(_ReportViewConfig) _then;

/// Create a copy of ReportViewConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? period = freezed,Object? columns = null,}) {
  return _then(_ReportViewConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,period: freezed == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as ReportPeriod?,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<ReportColumn>,
  ));
}

/// Create a copy of ReportViewConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReportPeriodCopyWith<$Res>? get period {
    if (_self.period == null) {
    return null;
  }

  return $ReportPeriodCopyWith<$Res>(_self.period!, (value) {
    return _then(_self.copyWith(period: value));
  });
}
}


/// @nodoc
mixin _$ReportPeriod {

 int get year; int get quarter;
/// Create a copy of ReportPeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportPeriodCopyWith<ReportPeriod> get copyWith => _$ReportPeriodCopyWithImpl<ReportPeriod>(this as ReportPeriod, _$identity);

  /// Serializes this ReportPeriod to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportPeriod&&(identical(other.year, year) || other.year == year)&&(identical(other.quarter, quarter) || other.quarter == quarter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,quarter);

@override
String toString() {
  return 'ReportPeriod(year: $year, quarter: $quarter)';
}


}

/// @nodoc
abstract mixin class $ReportPeriodCopyWith<$Res>  {
  factory $ReportPeriodCopyWith(ReportPeriod value, $Res Function(ReportPeriod) _then) = _$ReportPeriodCopyWithImpl;
@useResult
$Res call({
 int year, int quarter
});




}
/// @nodoc
class _$ReportPeriodCopyWithImpl<$Res>
    implements $ReportPeriodCopyWith<$Res> {
  _$ReportPeriodCopyWithImpl(this._self, this._then);

  final ReportPeriod _self;
  final $Res Function(ReportPeriod) _then;

/// Create a copy of ReportPeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? quarter = null,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,quarter: null == quarter ? _self.quarter : quarter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportPeriod].
extension ReportPeriodPatterns on ReportPeriod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportPeriod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportPeriod() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportPeriod value)  $default,){
final _that = this;
switch (_that) {
case _ReportPeriod():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportPeriod value)?  $default,){
final _that = this;
switch (_that) {
case _ReportPeriod() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int quarter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportPeriod() when $default != null:
return $default(_that.year,_that.quarter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int quarter)  $default,) {final _that = this;
switch (_that) {
case _ReportPeriod():
return $default(_that.year,_that.quarter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int quarter)?  $default,) {final _that = this;
switch (_that) {
case _ReportPeriod() when $default != null:
return $default(_that.year,_that.quarter);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportPeriod extends ReportPeriod {
  const _ReportPeriod({required this.year, required this.quarter}): super._();
  factory _ReportPeriod.fromJson(Map<String, dynamic> json) => _$ReportPeriodFromJson(json);

@override final  int year;
@override final  int quarter;

/// Create a copy of ReportPeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportPeriodCopyWith<_ReportPeriod> get copyWith => __$ReportPeriodCopyWithImpl<_ReportPeriod>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportPeriodToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportPeriod&&(identical(other.year, year) || other.year == year)&&(identical(other.quarter, quarter) || other.quarter == quarter));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,year,quarter);

@override
String toString() {
  return 'ReportPeriod(year: $year, quarter: $quarter)';
}


}

/// @nodoc
abstract mixin class _$ReportPeriodCopyWith<$Res> implements $ReportPeriodCopyWith<$Res> {
  factory _$ReportPeriodCopyWith(_ReportPeriod value, $Res Function(_ReportPeriod) _then) = __$ReportPeriodCopyWithImpl;
@override @useResult
$Res call({
 int year, int quarter
});




}
/// @nodoc
class __$ReportPeriodCopyWithImpl<$Res>
    implements _$ReportPeriodCopyWith<$Res> {
  __$ReportPeriodCopyWithImpl(this._self, this._then);

  final _ReportPeriod _self;
  final $Res Function(_ReportPeriod) _then;

/// Create a copy of ReportPeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? quarter = null,}) {
  return _then(_ReportPeriod(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,quarter: null == quarter ? _self.quarter : quarter // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ReportColumn {

 String get sectionKey; String get sectionTitle; String get fieldKey; String get fieldLabel; String get fieldType;/// 'none' | 'sum' | 'avg' | 'count'
 String get aggregation;
/// Create a copy of ReportColumn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportColumnCopyWith<ReportColumn> get copyWith => _$ReportColumnCopyWithImpl<ReportColumn>(this as ReportColumn, _$identity);

  /// Serializes this ReportColumn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportColumn&&(identical(other.sectionKey, sectionKey) || other.sectionKey == sectionKey)&&(identical(other.sectionTitle, sectionTitle) || other.sectionTitle == sectionTitle)&&(identical(other.fieldKey, fieldKey) || other.fieldKey == fieldKey)&&(identical(other.fieldLabel, fieldLabel) || other.fieldLabel == fieldLabel)&&(identical(other.fieldType, fieldType) || other.fieldType == fieldType)&&(identical(other.aggregation, aggregation) || other.aggregation == aggregation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sectionKey,sectionTitle,fieldKey,fieldLabel,fieldType,aggregation);

@override
String toString() {
  return 'ReportColumn(sectionKey: $sectionKey, sectionTitle: $sectionTitle, fieldKey: $fieldKey, fieldLabel: $fieldLabel, fieldType: $fieldType, aggregation: $aggregation)';
}


}

/// @nodoc
abstract mixin class $ReportColumnCopyWith<$Res>  {
  factory $ReportColumnCopyWith(ReportColumn value, $Res Function(ReportColumn) _then) = _$ReportColumnCopyWithImpl;
@useResult
$Res call({
 String sectionKey, String sectionTitle, String fieldKey, String fieldLabel, String fieldType, String aggregation
});




}
/// @nodoc
class _$ReportColumnCopyWithImpl<$Res>
    implements $ReportColumnCopyWith<$Res> {
  _$ReportColumnCopyWithImpl(this._self, this._then);

  final ReportColumn _self;
  final $Res Function(ReportColumn) _then;

/// Create a copy of ReportColumn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sectionKey = null,Object? sectionTitle = null,Object? fieldKey = null,Object? fieldLabel = null,Object? fieldType = null,Object? aggregation = null,}) {
  return _then(_self.copyWith(
sectionKey: null == sectionKey ? _self.sectionKey : sectionKey // ignore: cast_nullable_to_non_nullable
as String,sectionTitle: null == sectionTitle ? _self.sectionTitle : sectionTitle // ignore: cast_nullable_to_non_nullable
as String,fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,fieldLabel: null == fieldLabel ? _self.fieldLabel : fieldLabel // ignore: cast_nullable_to_non_nullable
as String,fieldType: null == fieldType ? _self.fieldType : fieldType // ignore: cast_nullable_to_non_nullable
as String,aggregation: null == aggregation ? _self.aggregation : aggregation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportColumn].
extension ReportColumnPatterns on ReportColumn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportColumn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportColumn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportColumn value)  $default,){
final _that = this;
switch (_that) {
case _ReportColumn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportColumn value)?  $default,){
final _that = this;
switch (_that) {
case _ReportColumn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sectionKey,  String sectionTitle,  String fieldKey,  String fieldLabel,  String fieldType,  String aggregation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportColumn() when $default != null:
return $default(_that.sectionKey,_that.sectionTitle,_that.fieldKey,_that.fieldLabel,_that.fieldType,_that.aggregation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sectionKey,  String sectionTitle,  String fieldKey,  String fieldLabel,  String fieldType,  String aggregation)  $default,) {final _that = this;
switch (_that) {
case _ReportColumn():
return $default(_that.sectionKey,_that.sectionTitle,_that.fieldKey,_that.fieldLabel,_that.fieldType,_that.aggregation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sectionKey,  String sectionTitle,  String fieldKey,  String fieldLabel,  String fieldType,  String aggregation)?  $default,) {final _that = this;
switch (_that) {
case _ReportColumn() when $default != null:
return $default(_that.sectionKey,_that.sectionTitle,_that.fieldKey,_that.fieldLabel,_that.fieldType,_that.aggregation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportColumn extends ReportColumn {
  const _ReportColumn({required this.sectionKey, required this.sectionTitle, required this.fieldKey, required this.fieldLabel, required this.fieldType, this.aggregation = 'none'}): super._();
  factory _ReportColumn.fromJson(Map<String, dynamic> json) => _$ReportColumnFromJson(json);

@override final  String sectionKey;
@override final  String sectionTitle;
@override final  String fieldKey;
@override final  String fieldLabel;
@override final  String fieldType;
/// 'none' | 'sum' | 'avg' | 'count'
@override@JsonKey() final  String aggregation;

/// Create a copy of ReportColumn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportColumnCopyWith<_ReportColumn> get copyWith => __$ReportColumnCopyWithImpl<_ReportColumn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportColumnToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportColumn&&(identical(other.sectionKey, sectionKey) || other.sectionKey == sectionKey)&&(identical(other.sectionTitle, sectionTitle) || other.sectionTitle == sectionTitle)&&(identical(other.fieldKey, fieldKey) || other.fieldKey == fieldKey)&&(identical(other.fieldLabel, fieldLabel) || other.fieldLabel == fieldLabel)&&(identical(other.fieldType, fieldType) || other.fieldType == fieldType)&&(identical(other.aggregation, aggregation) || other.aggregation == aggregation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sectionKey,sectionTitle,fieldKey,fieldLabel,fieldType,aggregation);

@override
String toString() {
  return 'ReportColumn(sectionKey: $sectionKey, sectionTitle: $sectionTitle, fieldKey: $fieldKey, fieldLabel: $fieldLabel, fieldType: $fieldType, aggregation: $aggregation)';
}


}

/// @nodoc
abstract mixin class _$ReportColumnCopyWith<$Res> implements $ReportColumnCopyWith<$Res> {
  factory _$ReportColumnCopyWith(_ReportColumn value, $Res Function(_ReportColumn) _then) = __$ReportColumnCopyWithImpl;
@override @useResult
$Res call({
 String sectionKey, String sectionTitle, String fieldKey, String fieldLabel, String fieldType, String aggregation
});




}
/// @nodoc
class __$ReportColumnCopyWithImpl<$Res>
    implements _$ReportColumnCopyWith<$Res> {
  __$ReportColumnCopyWithImpl(this._self, this._then);

  final _ReportColumn _self;
  final $Res Function(_ReportColumn) _then;

/// Create a copy of ReportColumn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sectionKey = null,Object? sectionTitle = null,Object? fieldKey = null,Object? fieldLabel = null,Object? fieldType = null,Object? aggregation = null,}) {
  return _then(_ReportColumn(
sectionKey: null == sectionKey ? _self.sectionKey : sectionKey // ignore: cast_nullable_to_non_nullable
as String,sectionTitle: null == sectionTitle ? _self.sectionTitle : sectionTitle // ignore: cast_nullable_to_non_nullable
as String,fieldKey: null == fieldKey ? _self.fieldKey : fieldKey // ignore: cast_nullable_to_non_nullable
as String,fieldLabel: null == fieldLabel ? _self.fieldLabel : fieldLabel // ignore: cast_nullable_to_non_nullable
as String,fieldType: null == fieldType ? _self.fieldType : fieldType // ignore: cast_nullable_to_non_nullable
as String,aggregation: null == aggregation ? _self.aggregation : aggregation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
