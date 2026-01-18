import 'package:drift/drift.dart';

class Boards extends Table {
  TextColumn get id => text()(); // uuid
  TextColumn get title => text().withLength(min: 1, max: 80)();

  // sequência aritmética
  IntColumn get a1 => integer().withDefault(const Constant(1))();
  IntColumn get d => integer().withDefault(const Constant(1))();
  IntColumn get n => integer().withDefault(const Constant(250))();

  // multiplicador em centavos (ex.: 100 => R$1,00 por unidade)
  IntColumn get baseCents => integer().withDefault(const Constant(100))();

  TextColumn get currency => text().withDefault(const Constant('BRL'))();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  DateTimeColumn get archivedAt => dateTime().nullable()();

  BoolColumn get dirty => boolean().withDefault(const Constant(true))();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};
}
