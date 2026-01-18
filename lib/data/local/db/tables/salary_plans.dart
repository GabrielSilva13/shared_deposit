import 'package:drift/drift.dart';

class SalaryPlans extends Table {
  TextColumn get id => text()(); // uuid
  TextColumn get boardId => text()();
  TextColumn get userId => text()(); // 'me' / 'other' por enquanto

  // renda mensal em centavos
  IntColumn get monthlyIncomeCents => integer()();

  // modo: 'percent' ou 'fixed'
  TextColumn get type => text()();

  // se type='percent' (0..100)
  IntColumn get commitmentPercent => integer().nullable()();

  // se type='fixed'
  IntColumn get commitmentFixedCents => integer().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Index> get indexes => [
    Index(
      'salary_board_user',
      'CREATE INDEX IF NOT EXISTS salary_board_user ON salary_plans(board_id, user_id);',
    ),
  ];
}
