import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_schema.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_template.dart';
import 'package:church_vitals/features/vitals/data/repositories/vitals_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import 'vitals_wizard_event.dart';
import 'vitals_wizard_state.dart';

@injectable
class VitalsWizardBloc extends Bloc<VitalsWizardEvent, VitalsWizardState> {
  VitalsWizardBloc(this._firestore, this._vitalsRepo)
      : super(const VitalsWizardState.initial()) {
    on<Started>(_onStarted);
    on<FieldChanged>(_onFieldChanged);
    on<DraftSaved>(_onDraftSaved);
    on<ReportSubmitted>(_onReportSubmitted);
  }

  final FirebaseFirestore _firestore;
  final VitalsRepository _vitalsRepo;

  CmsFormTemplate _parseTemplate(Map<String, dynamic> data) {
    return CmsFormTemplate.fromJson(data);
  }

  Future<void> _onStarted(
    Started event,
    Emitter<VitalsWizardState> emit,
  ) async {
    emit(const VitalsWizardState.loading());
    try {
      final auth = FirebaseAuth.instance;
      String? churchId;
      if (auth.currentUser != null) {
        final userDoc =
            await _firestore.collection('users').doc(auth.currentUser!.uid).get();
        churchId = userDoc.data()?['assignedChurchId'] as String?;
      }

      int? periodId;
      if (churchId != null) {
        final now = DateTime.now();
        final quarter = ((now.month - 1) ~/ 3) + 1;
        periodId = await _vitalsRepo.getOrInsertPeriodId(
          churchId,
          now.year,
          quarter,
        );
      }

      final doc = await _firestore
          .collection('templates')
          .doc('standard_report_v1')
          .get();
      if (doc.exists && doc.data() != null) {
        final template = await compute(_parseTemplate, doc.data()!);

        final initialData = <String, Map<String, dynamic>>{};
        for (final section in template.sections) {
          if (periodId != null) {
            final savedPayloadStr = await _vitalsRepo.getModulePayloadStr(
                periodId, section.moduleKey);
            if (savedPayloadStr != null && savedPayloadStr.isNotEmpty) {
              try {
                final decoded = jsonDecode(savedPayloadStr);
                initialData[section.moduleKey] =
                    Map<String, dynamic>.from(decoded as Map);
              } catch (e) {
                initialData[section.moduleKey] = {};
              }
            } else {
              initialData[section.moduleKey] = {};
            }
          } else {
            initialData[section.moduleKey] = {};
          }
        }

        // Normalize Loaded Drafts
        for (final section in template.sections) {
          final sectionData = initialData[section.moduleKey] ?? {};
          _normalizeBooleanGates(section.fields, sectionData);
          initialData[section.moduleKey] = sectionData;
        }

        final mathResult = _calculateAllMath(template, initialData);

        emit(VitalsWizardState.loaded(
          template: template,
          formData: initialData,
          overallProgress: mathResult.overallProgress,
          sectionProgress: mathResult.sectionProgress,
          totalFieldsOverall: mathResult.totalFieldsOverall,
          filledFieldsOverall: mathResult.filledFieldsOverall,
          requiresRebuild: true,
        ));
      } else {
        emit(const VitalsWizardState.error('Template not found.'));
      }
    } catch (e) {
      emit(VitalsWizardState.error('Failed to load template: $e'));
    }
  }

  void _onFieldChanged(
    FieldChanged event,
    Emitter<VitalsWizardState> emit,
  ) {
    if (state is! Loaded) return;
    final currentState = state as Loaded;

    var requiresRebuild = true;

    // Optimization: avoid math rebuilds if the field hasn't fundamentally changed from Empty <-> Filled
    if (event.value is String) {
      final before = currentState.formData[event.moduleKey]?[event.fieldKey];
      final wasEmpty = before == null || before.toString().trim().isEmpty;
      final isNowEmpty = event.value.trim().isEmpty;
      if (wasEmpty == isNowEmpty) requiresRebuild = false;
    }

    // Always ensure deep copy of map for state management integrity
    final newFormData = Map<String, Map<String, dynamic>>.from(currentState.formData);
    final moduleData = Map<String, dynamic>.from(newFormData[event.moduleKey] ?? {});
    moduleData[event.fieldKey] = event.value;
    newFormData[event.moduleKey] = moduleData;

    if (!requiresRebuild) {
      // Just emit the mutation silently
      // In BLoC, if equatable compares the map, we might trigger, but passing requiresRebuild=false helps UI Builders
      emit(currentState.copyWith(
        formData: newFormData,
        requiresRebuild: false,
      ));
      return;
    }

    final mathResult = _calculateAllMath(currentState.template, newFormData);

    emit(currentState.copyWith(
      formData: newFormData,
      overallProgress: mathResult.overallProgress,
      sectionProgress: mathResult.sectionProgress,
      totalFieldsOverall: mathResult.totalFieldsOverall,
      filledFieldsOverall: mathResult.filledFieldsOverall,
      requiresRebuild: true,
    ));
  }

  Future<void> _onDraftSaved(
    DraftSaved event,
    Emitter<VitalsWizardState> emit,
  ) async {
    if (state is! Loaded) return;
    final currentState = state as Loaded;
    
    emit(currentState.copyWith(isSaving: true, requiresRebuild: true));
    try {
      final auth = FirebaseAuth.instance;
      if (auth.currentUser == null) throw Exception('Wait, user not logged in');

      final userDoc =
          await _firestore.collection('users').doc(auth.currentUser!.uid).get();
      final churchId = userDoc.data()?['assignedChurchId'] as String?;
      if (churchId == null) throw Exception('No assigned church');

      final now = DateTime.now();
      final quarter = ((now.month - 1) ~/ 3) + 1;

      final periodId = await _vitalsRepo.getOrInsertPeriodId(
        churchId,
        now.year,
        quarter,
      );

      for (final section in currentState.template.sections) {
        final payload = currentState.formData[section.moduleKey];
        if (payload != null && payload.isNotEmpty) {
          await _vitalsRepo.upsertModulePayload(
            periodId,
            section.moduleKey,
            jsonEncode(payload),
          );
        }
      }
      emit(currentState.copyWith(isSaving: false, requiresRebuild: true));
    } catch (e) {
      emit(currentState.copyWith(isSaving: false, requiresRebuild: true));
      emit(VitalsWizardState.error('Failed to save draft: $e'));
      // Revert back directly to ensure loaded holds
      emit(currentState);
    }
  }

  Future<void> _onReportSubmitted(
    ReportSubmitted event,
    Emitter<VitalsWizardState> emit,
  ) async {
    if (state is! Loaded) return;
    final currentState = state as Loaded;
    
    // Auto-save draft before submitting
    add(const VitalsWizardEvent.draftSaved());
    
    emit(currentState.copyWith(isSubmitting: true, requiresRebuild: true));

    try {
      final auth = FirebaseAuth.instance;
      if (auth.currentUser == null) {
        throw Exception('No authenticated user found.');
      }

      final userDoc = await _firestore
          .collection('users')
          .doc(auth.currentUser!.uid)
          .get();
      if (!userDoc.exists) {
        throw Exception('User profile missing. Re-login required.');
      }

      final assignedChurchId = userDoc.data()?['assignedChurchId'];
      if (assignedChurchId == null || assignedChurchId.toString().isEmpty) {
        throw Exception(
          'You are not assigned to a church. Please contact the Conference admin.',
        );
      }

      final now = DateTime.now();
      final year = now.year;
      final quarter = ((now.month - 1) ~/ 3) + 1;

      final finalReport = <String, dynamic>{
        'churchId': assignedChurchId,
        'year': year,
        'quarter': quarter,
        'status': 'submitted',
        'submittedAt': FieldValue.serverTimestamp(),
      };

      for (final section in currentState.template.sections) {
        final cleanPayload = _stripHiddenPayload(
          section,
          currentState.formData[section.moduleKey] ?? {},
        );
        finalReport[section.moduleKey] = cleanPayload;
      }

      await _firestore.collection('reports').add(finalReport);

      emit(const VitalsWizardState.submissionSuccess());
    } catch (e) {
      emit(VitalsWizardState.error('Failed to submit: $e'));
      emit(currentState.copyWith(isSubmitting: false, requiresRebuild: true));
    }
  }

  // ─── Gamification Math & Data Logic ─────────────────────────────────────────

  _MathResult _calculateAllMath(
      CmsFormTemplate template, Map<String, Map<String, dynamic>> formData) {
    var totalFieldsOverall = 0;
    var filledFieldsOverall = 0;
    final sectionProgress = <String, double>{};

    for (final schema in template.sections) {
      final sectionTotal = _calculateTotalFields(schema, formData);
      final sectionFilled = _calculateFilledFields(schema, formData);
      
      totalFieldsOverall += sectionTotal;
      filledFieldsOverall += sectionFilled;
      
      sectionProgress[schema.moduleKey] = sectionTotal > 0 
          ? (sectionFilled / sectionTotal).clamp(0.0, 1.0)
          : 0.0;
    }

    final overallProgress = totalFieldsOverall > 0
        ? (filledFieldsOverall / totalFieldsOverall).clamp(0.0, 1.0)
        : 0.0;

    return _MathResult(
      totalFieldsOverall: totalFieldsOverall,
      filledFieldsOverall: filledFieldsOverall,
      overallProgress: overallProgress,
      sectionProgress: sectionProgress,
    );
  }

  int _calculateTotalFields(
      CmsFormSchema schema, Map<String, Map<String, dynamic>> formData) {
    final data = formData[schema.moduleKey] ?? {};
    var total = 0;
    for (final f in schema.fields) {
      if (f.type == 'group') {
        total += f.subFields.length;
      } else if (f.type == 'boolean' && f.subFields.isNotEmpty) {
        total += 1;
        final isOpen = data[f.key] as bool? ?? false;
        if (isOpen) total += f.subFields.length;
      } else {
        total += 1;
      }
    }
    return total == 0 ? 1 : total;
  }

  int _calculateFilledFields(
      CmsFormSchema schema, Map<String, Map<String, dynamic>> formData) {
    final data = formData[schema.moduleKey] ?? {};
    var filled = 0;
    for (final f in schema.fields) {
      if (f.type == 'group') {
        for (final sub in f.subFields) {
          final v = data[sub.key];
          if (v != null && v.toString().isNotEmpty) filled++;
        }
      } else if (f.type == 'boolean' && f.subFields.isNotEmpty) {
        final boolVal = data[f.key] as bool? ?? false;
        if (boolVal) filled++;
        if (boolVal) {
          for (final sub in f.subFields) {
            final v = data[sub.key];
            if (v != null && v.toString().isNotEmpty) filled++;
          }
        }
      } else {
        final v = data[f.key];
        if (v != null && v.toString().isNotEmpty) filled++;
      }
    }
    return filled;
  }

  static void _normalizeBooleanGates(
    List<CmsFormField> fields,
    Map<String, dynamic> data,
  ) {
    for (final f in fields) {
      if (f.type == 'boolean' && f.subFields.isNotEmpty) {
        final currentVal = data[f.key];
        if (currentVal == null) {
          final hasSubData = f.subFields.any((sub) {
            final v = data[sub.key];
            return v != null && v.toString().isNotEmpty;
          });
          if (hasSubData) {
            data[f.key] = true;
          }
        }
      }
    }
  }

  static Map<String, dynamic> _stripHiddenPayload(
    CmsFormSchema schema,
    Map<String, dynamic> data,
  ) {
    final result = Map<String, dynamic>.from(data);
    for (final f in schema.fields) {
      if (f.type == 'boolean' && f.subFields.isNotEmpty) {
        final isOpen = data[f.key] as bool? ?? false;
        if (!isOpen) {
          for (final sub in f.subFields) {
            result.remove(sub.key);
          }
        }
      }
    }
    return result;
  }
}

class _MathResult {
  final int totalFieldsOverall;
  final int filledFieldsOverall;
  final double overallProgress;
  final Map<String, double> sectionProgress;

  _MathResult({
    required this.totalFieldsOverall,
    required this.filledFieldsOverall,
    required this.overallProgress,
    required this.sectionProgress,
  });
}
