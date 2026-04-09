import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:church_vitals/core/database/app_database.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_schema.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_template.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_schema_mock.dart';
import 'package:church_vitals/features/vitals/data/repositories/vitals_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'vitals_dashboard_bloc.freezed.dart';

enum LeaderboardScope { district, area, overall }

@freezed
class VitalsDashboardEvent with _$VitalsDashboardEvent {
  const factory VitalsDashboardEvent.loadChurchData(String churchId) =
      _LoadChurchData;
  const factory VitalsDashboardEvent.modulesUpdated(
    List<VitalsModulesTableData> modules,
  ) = _ModulesUpdated;
  const factory VitalsDashboardEvent.changeLeaderboardScope(
    LeaderboardScope scope,
  ) = _ChangeLeaderboardScope;
}

@freezed
class VitalsDashboardState with _$VitalsDashboardState {
  const factory VitalsDashboardState.initial() = _Initial;
  const factory VitalsDashboardState.loading() = _Loading;
  const factory VitalsDashboardState.loaded({
    required String churchId,
    required String periodName,
    required List<VitalsModulesTableData> modules,
    required int completedModules,
    required int totalModules,
    required int districtRank,
    required int districtTotalChurches,
    // New fields
    required LeaderboardScope currentScope,
    required Map<String, double> moduleProgress,
    required Map<String, String> moduleFractions,
  }) = _Loaded;
  const factory VitalsDashboardState.error(String message) = _Error;
}

@injectable
class VitalsDashboardBloc
    extends Bloc<VitalsDashboardEvent, VitalsDashboardState> {
  VitalsDashboardBloc(this._repository)
    : super(const VitalsDashboardState.initial()) {
    on<_LoadChurchData>(_onLoadChurchData);
    on<_ModulesUpdated>(_onModulesUpdated);
    on<_ChangeLeaderboardScope>(_onChangeLeaderboardScope);
  }
  final VitalsRepository _repository;
  StreamSubscription<List<VitalsModulesTableData>>? _modulesSub;
  CmsFormTemplate? _currentTemplate;

  Future<void> _onLoadChurchData(
    _LoadChurchData event,
    Emitter<VitalsDashboardState> emit,
  ) async {
    emit(const VitalsDashboardState.loading());
    try {
      _currentTemplate = await _repository.getMasterTemplate();

      // 1. Force a sync of remote reports
      await _repository.syncReportsForChurch(event.churchId);

      // 2. We'll listen to periodId 1 for now until we build the dropdown selector logic
      await _modulesSub?.cancel();
      _modulesSub = _repository.watchModulesForPeriod(1).listen(
        (modules) {
          add(VitalsDashboardEvent.modulesUpdated(modules));
        },
      );
    } catch (e) {
      emit(VitalsDashboardState.error(e.toString()));
    }
  }

  void _onModulesUpdated(
    _ModulesUpdated event,
    Emitter<VitalsDashboardState> emit,
  ) {
    // Scaffold out ALL expected modules from the template
    final allModules = <VitalsModulesTableData>[];
    if (_currentTemplate != null) {
      final existingModulesMap = {
        for (final m in event.modules) m.moduleKey: m,
      };
      for (final section in _currentTemplate!.sections) {
        if (existingModulesMap.containsKey(section.moduleKey)) {
          allModules.add(existingModulesMap[section.moduleKey]!);
        } else {
          allModules.add(
            VitalsModulesTableData(
              id: 0,
              reportingPeriodId: 1,
              moduleKey: section.moduleKey,
              payloadJson: '',
              isSynced: false,
              updatedAt: DateTime.now(),
            ),
          );
        }
      }
    } else {
      allModules.addAll(event.modules);
    }

    // Basic calculation for UI tracking based on the full expected suite
    final completed = allModules.where((m) => m.payloadJson.isNotEmpty).length;
    final total = _currentTemplate?.sections.length ?? 8;

    // Calculate progress per module
    final progressMap = <String, double>{};
    final fractionsMap = <String, String>{};

    int countLeafFields(List<CmsFormField> fields) {
      var count = 0;
      for (final f in fields) {
        if (f.type == 'group') {
          count += countLeafFields(f.subFields);
        } else {
          // We count anything that's not a group container as an expected answer field
          count++;
        }
      }
      return count;
    }

    for (final m in allModules) {
      var filledFields = 0;

      // Dynamically fetch the real schema to determine the true denominator
      var schema = _currentTemplate?.sections
          .where((s) => s.moduleKey == m.moduleKey)
          .firstOrNull;
      schema ??= CmsSchemaMock.getSchema(m.moduleKey);

      final expected = schema != null ? countLeafFields(schema.fields) : 10;

      try {
        if (m.payloadJson.isNotEmpty) {
          final decoded = jsonDecode(m.payloadJson) as Map<String, dynamic>;
          for (final value in decoded.values) {
            if (value != null && value.toString().isNotEmpty) {
              filledFields++;
            }
          }
        }
      } catch (_) {}

      final count = filledFields > expected ? expected : filledFields;
      progressMap[m.moduleKey] = expected > 0 ? (count / expected) : 0.0;
      fractionsMap[m.moduleKey] = '$count / $expected';
    }

    // Preserve scope and ranks if already loaded
    var currentScope = LeaderboardScope.district;
    var rank = 3;
    var scopeTotal = 12;

    state.mapOrNull(
      loaded: (st) {
        currentScope = st.currentScope;
        rank = st.districtRank;
        scopeTotal = st.districtTotalChurches;
      },
    );

    emit(
      VitalsDashboardState.loaded(
        churchId: 'TODO_church',
        periodName: 'Q1 2025',
        modules: allModules,
        completedModules: completed,
        totalModules: total,
        districtRank: rank,
        districtTotalChurches: scopeTotal,
        currentScope: currentScope,
        moduleProgress: progressMap,
        moduleFractions: fractionsMap,
      ),
    );
  }

  void _onChangeLeaderboardScope(
    _ChangeLeaderboardScope event,
    Emitter<VitalsDashboardState> emit,
  ) {
    state.mapOrNull(
      loaded: (st) {
        // Mock rank updates based on scope
        int rank;
        int total;
        switch (event.scope) {
          case LeaderboardScope.district:
            rank = 3;
            total = 12;
          case LeaderboardScope.area:
            rank = 14;
            total = 45;
          case LeaderboardScope.overall:
            rank = 89;
            total = 400;
        }

        emit(
          st.copyWith(
            currentScope: event.scope,
            districtRank: rank,
            districtTotalChurches: total,
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    _modulesSub?.cancel();
    return super.close();
  }
}
