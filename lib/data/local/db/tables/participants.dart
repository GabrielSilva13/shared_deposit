import 'package:drift/drift.dart';

class Participants extends Table {
  TextColumn get id => text()();        // uuid
  TextColumn get boardId => text()();
  TextColumn get userId => text()();

  TextColumn get displayName => text()(); // "Eu", "Esposa"
  BoolColumn get isAdmin => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Index> get indexes => [
    Index(
      'participants_board_user',
      'CREATE UNIQUE INDEX IF NOT EXISTS participants_board_user ON participants(board_id, user_id);',
    ),
  ];
}
