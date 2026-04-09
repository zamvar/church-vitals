import 'package:church_vitals/core/database/tables/reporting_periods_table.dart';
import 'package:drift/drift.dart';

/// Generic CMS-driven storage for the 7 vitals modules
class VitalsModulesTable extends Table {
  @override
  String get tableName => 'vitals_modules';

  IntColumn get id => integer().autoIncrement()();

  IntColumn get reportingPeriodId =>
      integer().references(ReportingPeriodsTable, #id)();

  /// e.g., 'infrastructure', 'secretariat', 'leadership'
  TextColumn get moduleKey => text()();

  /// The raw JSON key-value store containing the answers mapping to the CMS schema
  TextColumn get payloadJson => text()();

  /// Marks if the payload has been synchronized with Firestore
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
