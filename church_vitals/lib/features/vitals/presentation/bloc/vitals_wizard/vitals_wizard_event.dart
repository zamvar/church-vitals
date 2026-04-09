import 'package:freezed_annotation/freezed_annotation.dart';

part 'vitals_wizard_event.freezed.dart';

@freezed
class VitalsWizardEvent with _$VitalsWizardEvent {
  const factory VitalsWizardEvent.started() = Started;
  
  const factory VitalsWizardEvent.fieldChanged({
    required String moduleKey,
    required String fieldKey,
    required dynamic value,
  }) = FieldChanged;
  
  const factory VitalsWizardEvent.draftSaved() = DraftSaved;
  
  const factory VitalsWizardEvent.reportSubmitted() = ReportSubmitted;
}
