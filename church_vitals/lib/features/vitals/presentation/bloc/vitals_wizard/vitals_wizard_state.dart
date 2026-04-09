import 'package:church_vitals/features/vitals/data/models/cms/cms_form_template.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'vitals_wizard_state.freezed.dart';

@freezed
class VitalsWizardState with _$VitalsWizardState {
  const factory VitalsWizardState.initial() = Initial;
  const factory VitalsWizardState.loading() = Loading;
  
  const factory VitalsWizardState.loaded({
    required CmsFormTemplate template,
    required Map<String, Map<String, dynamic>> formData,
    required double overallProgress,
    required Map<String, double> sectionProgress,
    required int totalFieldsOverall,
    required int filledFieldsOverall,
    /// Helps prevent expensive rebuilds while typing
    @Default(true) bool requiresRebuild,
    @Default(false) bool isSaving,
    @Default(false) bool isSubmitting,
  }) = Loaded;
  
  const factory VitalsWizardState.error(String message) = Error;
  const factory VitalsWizardState.submissionSuccess() = SubmissionSuccess;
}
