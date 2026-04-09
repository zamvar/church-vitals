import 'package:church_vitals/core/database/tables/churches_table.dart';
import 'package:drift/drift.dart';

/// Tracks which year and quarter a report belongs to
class ReportingPeriodsTable extends Table {
  @override
  String get tableName => 'reporting_periods';

  IntColumn get id => integer().autoIncrement()();

  TextColumn get churchId => text().references(ChurchesTable, #id)();

  /// Calendar year e.g. 2025
  IntColumn get year => integer()();

  /// 1–4
  IntColumn get quarter =>
      integer().customConstraint('NOT NULL CHECK (quarter BETWEEN 1 AND 4)')();

  /// Whether the pastor has locked/submitted this quarter
  BoolColumn get isSubmitted => boolean().withDefault(const Constant(false))();

  DateTimeColumn get submittedAt => dateTime().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
