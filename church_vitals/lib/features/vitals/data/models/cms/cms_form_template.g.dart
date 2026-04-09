// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cms_form_template.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CmsFormTemplate _$CmsFormTemplateFromJson(Map<String, dynamic> json) =>
    _CmsFormTemplate(
      id: json['id'] as String,
      title: json['title'] as String,
      version: (json['version'] as num).toInt(),
      sections:
          (json['sections'] as List<dynamic>?)
              ?.map((e) => CmsFormSchema.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$CmsFormTemplateToJson(_CmsFormTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'version': instance.version,
      'sections': instance.sections.map((e) => e.toJson()).toList(),
    };
