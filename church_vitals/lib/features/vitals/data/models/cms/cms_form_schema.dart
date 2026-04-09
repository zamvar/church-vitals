import 'package:freezed_annotation/freezed_annotation.dart';

part 'cms_form_schema.freezed.dart';
part 'cms_form_schema.g.dart';

@freezed
abstract class CmsFormSchema with _$CmsFormSchema {
  const factory CmsFormSchema({
    required String moduleKey,
    required String title,
    required int version,
    @Default([]) List<CmsFormField> fields,
  }) = _CmsFormSchema;
  const CmsFormSchema._();

  factory CmsFormSchema.fromJson(Map<String, dynamic> json) =>
      _$CmsFormSchemaFromJson(json);
}

@freezed
abstract class CmsFormField with _$CmsFormField {
  const factory CmsFormField({
    required String key,
    required String label,
    required String
    type, // e.g., 'number', 'text', 'boolean', 'dropdown', 'group'
    @Default(true) bool isRequired,
    List<String>? options, // For dropdowns
    @Default([]) List<CmsFormField> subFields, // For groups or repeatable items
    /// For boolean fields only: keys of sibling fields (same section) that
    /// should be shown AND counted only when this boolean value is `true`.
    @Default([]) List<String> showWhenTrue,
  }) = _CmsFormField;
  const CmsFormField._();

  factory CmsFormField.fromJson(Map<String, dynamic> json) =>
      _$CmsFormFieldFromJson(json);
}
