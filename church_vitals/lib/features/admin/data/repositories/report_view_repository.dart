import 'dart:developer';

import 'package:church_vitals/features/admin/data/models/report_view_config.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ReportViewRepository {
  ReportViewRepository(this._firestore);
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _col =>
      _firestore.collection('reportViews');

  Future<List<ReportViewConfig>> getAll() async {
    try {
      final snap = await _col.orderBy('createdAt', descending: true).get();
      return snap.docs
          .map((d) => ReportViewConfig.fromJson({...d.data(), 'id': d.id}))
          .toList();
    } catch (e, stack) {
      log('Error fetching report views: $e', stackTrace: stack);
      return [];
    }
  }

  /// Saves or updates a report view. Returns the (possibly new) document ID.
  Future<String> save(ReportViewConfig config) async {
    final data = config.toJson()..remove('id');
    if (config.id.isEmpty) {
      data['createdAt'] = FieldValue.serverTimestamp();
      final ref = await _col.add(data);
      return ref.id;
    } else {
      data['updatedAt'] = FieldValue.serverTimestamp();
      await _col.doc(config.id).set(data, SetOptions(merge: true));
      return config.id;
    }
  }

  Future<void> delete(String id) => _col.doc(id).delete();

  /// Returns the current calendar quarter.
  ReportPeriod currentPeriod() {
    final now = DateTime.now();
    return ReportPeriod(
      year: now.year,
      quarter: ((now.month - 1) ~/ 3) + 1,
    );
  }

  /// Queries the `reports` collection for the resolved period and returns
  /// raw Firestore document maps. Each map is one church's submitted report.
  Future<List<Map<String, dynamic>>> runReport(ReportViewConfig config) async {
    try {
      final period = config.period ?? currentPeriod();
      final snap = await _firestore
          .collection('reports')
          .where('year', isEqualTo: period.year)
          .where('quarter', isEqualTo: period.quarter)
          .get();
      return snap.docs.map((d) => d.data()).toList();
    } catch (e, stack) {
      log('Error running report: $e', stackTrace: stack);
      rethrow;
    }
  }
}
