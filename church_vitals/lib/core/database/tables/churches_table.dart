import 'package:drift/drift.dart';

/// Represents a local church unit
class ChurchesTable extends Table {
  @override
  String get tableName => 'churches';

  /// e.g. "BAESA", "MANILA-CENTRAL"
  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get district => text()();

  TextColumn get conference => text()();

  /// Assigned pastor/user email
  TextColumn get assignedEmail => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
