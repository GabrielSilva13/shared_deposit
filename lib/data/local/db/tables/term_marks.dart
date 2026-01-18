import 'package:drift/drift.dart';

class TermMarks extends Table {
  TextColumn get id => text()(); // uuid
  TextColumn get boardId => text()();
  IntColumn get termIndex => integer()(); // 1..n

  TextColumn get markedByUserId => text()();
  DateTimeColumn get markedAt => dateTime()();

  IntColumn get amountCents => integer()();

  DateTimeColumn get undoneAt => dateTime().nullable()();
  TextColumn get undoReason => text().nullable()();
  TextColumn get undoByUserId => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  BoolColumn get dirty => boolean().withDefault(const Constant(false))();
  TextColumn get syncError => text().nullable()();
  IntColumn get version => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Index> get indexes => [
    Index(
      'term_marks_board_term',
      'CREATE INDEX IF NOT EXISTS term_marks_board_term ON term_marks(board_id, term_index);',
    ),
    Index(
      'term_marks_board_updated',
      'CREATE INDEX IF NOT EXISTS term_marks_board_updated ON term_marks(board_id, updated_at);',
    ),
    Index(
      'term_marks_dirty',
      'CREATE INDEX IF NOT EXISTS term_marks_dirty ON term_marks(dirty) WHERE dirty = 1;',
    ),
  ];
}
