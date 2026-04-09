import 'package:church_vitals/features/vitals/data/models/cms/cms_form_schema.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cms_form_template.freezed.dart';
part 'cms_form_template.g.dart';

@freezed
abstract class CmsFormTemplate with _$CmsFormTemplate {
  const factory CmsFormTemplate({
    required String id,
    required String title,
    required int version,
    @Default([]) List<CmsFormSchema> sections,
  }) = _CmsFormTemplate;
  const CmsFormTemplate._();

  factory CmsFormTemplate.fromJson(Map<String, dynamic> json) =>
      _$CmsFormTemplateFromJson(json);
}
