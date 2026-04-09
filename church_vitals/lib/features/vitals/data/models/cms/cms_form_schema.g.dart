// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cms_form_schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CmsFormSchema _$CmsFormSchemaFromJson(Map<String, dynamic> json) =>
    _CmsFormSchema(
      moduleKey: json['moduleKey'] as String,
      title: json['title'] as String,
      version: (json['version'] as num).toInt(),
      fields:
          (json['fields'] as List<dynamic>?)
              ?.map((e) => CmsFormField.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$CmsFormSchemaToJson(_CmsFormSchema instance) =>
    <String, dynamic>{
      'moduleKey': instance.moduleKey,
      'title': instance.title,
      'version': instance.version,
      'fields': instance.fields.map((e) => e.toJson()).toList(),
    };

_CmsFormField _$CmsFormFieldFromJson(Map<String, dynamic> json) =>
    _CmsFormField(
      key: json['key'] as String,
      label: json['label'] as String,
      type: json['type'] as String,
      isRequired: json['isRequired'] as bool? ?? true,
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      subFields:
          (json['subFields'] as List<dynamic>?)
              ?.map((e) => CmsFormField.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      showWhenTrue:
          (json['showWhenTrue'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$CmsFormFieldToJson(_CmsFormField instance) =>
    <String, dynamic>{
      'key': instance.key,
      'label': instance.label,
      'type': instance.type,
      'isRequired': instance.isRequired,
      'options': instance.options,
      'subFields': instance.subFields.map((e) => e.toJson()).toList(),
      'showWhenTrue': instance.showWhenTrue,
    };
