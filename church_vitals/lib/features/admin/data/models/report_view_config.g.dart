// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_view_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReportViewConfig _$ReportViewConfigFromJson(Map<String, dynamic> json) =>
    _ReportViewConfig(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Untitled Report',
      description: json['description'] as String? ?? '',
      period: json['period'] == null
          ? null
          : ReportPeriod.fromJson(json['period'] as Map<String, dynamic>),
      columns:
          (json['columns'] as List<dynamic>?)
              ?.map((e) => ReportColumn.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ReportViewConfigToJson(_ReportViewConfig instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'period': instance.period?.toJson(),
      'columns': instance.columns.map((e) => e.toJson()).toList(),
    };

_ReportPeriod _$ReportPeriodFromJson(Map<String, dynamic> json) =>
    _ReportPeriod(
      year: (json['year'] as num).toInt(),
      quarter: (json['quarter'] as num).toInt(),
    );

Map<String, dynamic> _$ReportPeriodToJson(_ReportPeriod instance) =>
    <String, dynamic>{'year': instance.year, 'quarter': instance.quarter};

_ReportColumn _$ReportColumnFromJson(Map<String, dynamic> json) =>
    _ReportColumn(
      sectionKey: json['sectionKey'] as String,
      sectionTitle: json['sectionTitle'] as String,
      fieldKey: json['fieldKey'] as String,
      fieldLabel: json['fieldLabel'] as String,
      fieldType: json['fieldType'] as String,
      aggregation: json['aggregation'] as String? ?? 'none',
    );

Map<String, dynamic> _$ReportColumnToJson(_ReportColumn instance) =>
    <String, dynamic>{
      'sectionKey': instance.sectionKey,
      'sectionTitle': instance.sectionTitle,
      'fieldKey': instance.fieldKey,
      'fieldLabel': instance.fieldLabel,
      'fieldType': instance.fieldType,
      'aggregation': instance.aggregation,
    };
