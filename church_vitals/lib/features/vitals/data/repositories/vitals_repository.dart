import 'dart:convert';
import 'dart:developer';

import 'package:church_vitals/core/database/app_database.dart';
import 'package:church_vitals/features/vitals/data/models/cms/cms_form_template.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class VitalsRepository {
  VitalsRepository(this._db, this._firestore);
  final AppDatabase _db;
  final FirebaseFirestore _firestore;

  /// Fetch everything for a district or church and store it in Drift
  Future<void> syncReportsForChurch(String churchId) async {
    try {
      final snap = await _firestore
          .collection('reports')
          .where('churchId', isEqualTo: churchId)
          .get();

      await _db.transaction(() async {
        for (final doc in snap.docs) {
          final data = doc.data();
          final year = data['year'] as int;
          final quarter = data['quarter'] as int;
          final status = data['status'] as String;

          // 1. Ensure Reporting Period Exists
          final periodId = await _upsertReportingPeriod(
            churchId,
            year,
            quarter,
            status == 'submitted',
          );

          // 2. Loop through 7 module keys and insert them as dynamic JSON
          final moduleKeys = [
            'infrastructure',
            'leadership',
            'secretariat',
            'ministries',
            'sabbathSchool',
            'outreach',
            'education',
          ];

          for (final key in moduleKeys) {
            if (data.containsKey(key) && data[key] != null) {
              await upsertModulePayload(
                periodId,
                key,
                jsonEncode(data[key]),
                isSynced: true, // Synced because it came from Firestore
              );
            }
          }
        }
      });
    } catch (e, stack) {
      log('Error syncing reports: $e', stackTrace: stack);
      rethrow;
    }
  }

  Future<CmsFormTemplate?> getMasterTemplate() async {
    try {
      final doc = await _firestore
          .collection('templates')
          .doc('standard_report_v1')
          .get();
      if (doc.exists && doc.data() != null) {
        return CmsFormTemplate.fromJson(doc.data()!);
      }
    } catch (e, stack) {
      log('Error fetching template: $e', stackTrace: stack);
    }
    return null;
  }

  Future<int> getOrInsertPeriodId(
    String churchId,
    int year,
    int quarter,
  ) async {
    return _upsertReportingPeriod(churchId, year, quarter, false);
  }

  Future<String?> getModulePayloadStr(int periodId, String moduleKey) async {
    final existing =
        await (_db.select(_db.vitalsModulesTable)
              ..where((t) => t.reportingPeriodId.equals(periodId))
              ..where((t) => t.moduleKey.equals(moduleKey)))
            .getSingleOrNull();
    return existing?.payloadJson;
  }

  Future<int> _upsertReportingPeriod(
    String churchId,
    int year,
    int quarter,
    bool isSubmitted,
  ) async {
    final existing =
        await (_db.select(_db.reportingPeriodsTable)
              ..where((t) => t.churchId.equals(churchId))
              ..where((t) => t.year.equals(year))
              ..where((t) => t.quarter.equals(quarter)))
            .getSingleOrNull();

    if (existing != null) {
      await (_db.update(
        _db.reportingPeriodsTable,
      )..where((t) => t.id.equals(existing.id))).write(
        ReportingPeriodsTableCompanion(
          isSubmitted: Value(isSubmitted),
          updatedAt: Value(DateTime.now()),
        ),
      );
      return existing.id;
    }

    return _db
        .into(_db.reportingPeriodsTable)
        .insert(
          ReportingPeriodsTableCompanion.insert(
            churchId: churchId,
            year: year,
            quarter: quarter,
            isSubmitted: Value(isSubmitted),
          ),
        );
  }

  Future<void> upsertModulePayload(
    int periodId,
    String moduleKey,
    String payloadJson, {
    bool isSynced = false,
  }) async {
    final existing =
        await (_db.select(_db.vitalsModulesTable)
              ..where((t) => t.reportingPeriodId.equals(periodId))
              ..where((t) => t.moduleKey.equals(moduleKey)))
            .getSingleOrNull();

    if (existing != null) {
      await (_db.update(
        _db.vitalsModulesTable,
      )..where((t) => t.id.equals(existing.id))).write(
        VitalsModulesTableCompanion(
          payloadJson: Value(payloadJson),
          isSynced: Value(isSynced),
          updatedAt: Value(DateTime.now()),
        ),
      );
    } else {
      await _db
          .into(_db.vitalsModulesTable)
          .insert(
            VitalsModulesTableCompanion.insert(
              reportingPeriodId: periodId,
              moduleKey: moduleKey,
              payloadJson: payloadJson,
              isSynced: Value(isSynced),
            ),
          );
    }
  }

  /// Watch local modules to drive the UI reactively
  Stream<List<VitalsModulesTableData>> watchModulesForPeriod(int periodId) {
    return (_db.select(
      _db.vitalsModulesTable,
    )..where((t) => t.reportingPeriodId.equals(periodId))).watch();
  }
}
