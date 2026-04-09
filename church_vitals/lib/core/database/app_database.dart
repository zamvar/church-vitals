import 'package:church_vitals/core/database/connection/connection_shared.dart'
    as impl;
import 'package:church_vitals/core/database/tables/churches_table.dart';
import 'package:church_vitals/core/database/tables/reporting_periods_table.dart';
import 'package:church_vitals/core/database/tables/vitals_modules_table.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

part 'app_database.g.dart';

@singleton
@DriftDatabase(
  tables: [
    ChurchesTable,
    ReportingPeriodsTable,
    VitalsModulesTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(impl.connect());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      // Future migrations go here
    },
  );
}
