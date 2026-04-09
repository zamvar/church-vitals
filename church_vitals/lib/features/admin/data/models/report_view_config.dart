import 'package:freezed_annotation/freezed_annotation.dart';

part 'report_view_config.freezed.dart';
part 'report_view_config.g.dart';

/// A saved admin report view definition — defines which CMS fields to query,
/// how to aggregate them, and which period to filter by.
@freezed
abstract class ReportViewConfig with _$ReportViewConfig {
  const factory ReportViewConfig({
    @Default('') String id,
    @Default('Untitled Report') String title,
    @Default('') String description,
    /// null = always use the current quarter at runtime.
    ReportPeriod? period,
    @Default([]) List<ReportColumn> columns,
  }) = _ReportViewConfig;
  const ReportViewConfig._();

  factory ReportViewConfig.fromJson(Map<String, dynamic> json) =>
      _$ReportViewConfigFromJson(json);
}

/// A specific year+quarter reporting period.
@freezed
abstract class ReportPeriod with _$ReportPeriod {
  const factory ReportPeriod({
    required int year,
    required int quarter,
  }) = _ReportPeriod;
  const ReportPeriod._();

  factory ReportPeriod.fromJson(Map<String, dynamic> json) =>
      _$ReportPeriodFromJson(json);

  String get label => '$year Q$quarter';
}

/// A single column in a report view — maps to one CMS field.
@freezed
abstract class ReportColumn with _$ReportColumn {
  const factory ReportColumn({
    required String sectionKey,
    required String sectionTitle,
    required String fieldKey,
    required String fieldLabel,
    required String fieldType,
    /// 'none' | 'sum' | 'avg' | 'count'
    @Default('none') String aggregation,
  }) = _ReportColumn;
  const ReportColumn._();

  factory ReportColumn.fromJson(Map<String, dynamic> json) =>
      _$ReportColumnFromJson(json);

  String get columnId => '$sectionKey.$fieldKey';

  /// Valid aggregation options for this field type.
  List<String> get validAggregations {
    switch (fieldType) {
      case 'number':
        return ['none', 'sum', 'avg'];
      case 'boolean':
        return ['count'];
      default:
        return ['none', 'count'];
    }
  }
}
