import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;

import 'tables/boards.dart';
import 'tables/term_marks.dart';
import 'tables/participants.dart';
import 'tables/salary_plans.dart';
import 'package:uuid/uuid.dart';
part 'app_db.g.dart';

@DriftDatabase(tables: [Boards, TermMarks, Participants, SalaryPlans])
class AppDb extends _$AppDb {
  AppDb() : super(_openConnection());

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();

      // UNIQUE(board_id, term_index) onde undone_at IS NULL
      await customStatement('''
            CREATE UNIQUE INDEX IF NOT EXISTS uq_active_term
            ON term_marks(board_id, term_index)
            WHERE undone_at IS NULL;
          ''');
    },
    onUpgrade: (m, from, to) async {
      if (from < 3) {
        await m.createTable(participants);
      }

      if (from < 4) {
        await m.createTable(salaryPlans);
      }

      if (from < 5) {
        // Se a versão for menor que 5, vamos criar o índice de unicidade
        await customStatement('''
          CREATE UNIQUE INDEX IF NOT EXISTS uq_active_term
          ON term_marks(board_id, term_index)
          WHERE undone_at IS NULL;
        ''');
      }

      await customStatement('''
        CREATE UNIQUE INDEX IF NOT EXISTS uq_active_term
        ON term_marks(board_id, term_index)
        WHERE undone_at IS NULL;
      ''');
    },
  );

  // ===== Boards =====
  Stream<List<Board>> watchBoards() {
    return (select(boards)..where((t) => t.archivedAt.isNull())).watch();
  }

  Future<void> insertBoard({
    required String id,
    required String title,
    required String ownerUserId,
    required String wifeUserId,
    int a1 = 1,
    int d = 1,
    int n = 250,
    int baseCents = 100,
  }) async {
    final now = DateTime.now();


    try {
      // 1. Insere o board
      await into(boards).insert(
        BoardsCompanion.insert(
          id: id,
          title: title,
          a1: Value(a1),
          d: Value(d),
          n: Value(n),
          baseCents: Value(baseCents),
          createdAt: now,
          updatedAt: now,
        ),
      );
      print('✅ Board inserido no SQLite');

      // 2. Insere participantes
      await upsertParticipant(
        id: const Uuid().v4(),
        boardId: id,
        userId: ownerUserId,
        displayName: 'Você',
        isAdmin: true,
      );

      await upsertParticipant(
        id: const Uuid().v4(),
        boardId: id,
        userId: wifeUserId,
        displayName: 'Esposa',
        isAdmin: false,
      );

      print('✅ Participants inseridos');

      // 3. Verifica se realmente foi salvo
      final savedBoard = await (select(
        boards,
      )..where((t) => t.id.equals(id))).getSingle();
      print('✅ Verificação: Board salvo com título "${savedBoard.title}"');
    } catch (e) {
      print('❌ Erro ao inserir board localmente: $e');
      rethrow;
    }
  }

  // ===== Term marks =====
  Stream<List<TermMark>> watchActiveMarks(String boardId) {
    return (select(termMarks)
          ..where((t) => t.boardId.equals(boardId) & t.undoneAt.isNull())
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.markedAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  Stream<List<TermMark>> watchHistoryMarks(
    String boardId, {
    String? userId, // null = todos
    bool includeUndone = false,
    int? termIndex, // null = todos
  }) {
    final q = select(termMarks)..where((t) => t.boardId.equals(boardId));

    if (!includeUndone) {
      q.where((t) => t.undoneAt.isNull());
    }
    if (userId != null) {
      q.where((t) => t.markedByUserId.equals(userId));
    }
    if (termIndex != null) {
      q.where((t) => t.termIndex.equals(termIndex));
    }

    q.orderBy([
      (t) => OrderingTerm(expression: t.markedAt, mode: OrderingMode.desc),
    ]);

    return q.watch();
  }

  Future<List<TermMark>> getAllMarksForBoard(String boardId) {
    final q = (select(termMarks)..where((t) => t.boardId.equals(boardId)))
      ..orderBy([
        (t) => OrderingTerm(expression: t.markedAt, mode: OrderingMode.asc),
      ]);
    return q.get();
  }

  Future<void> markTerm({
    required String id,
    required String boardId,
    required int termIndex,
    required String userId,
    required int amountCents,
  }) async {
    final now = DateTime.now();
    await into(termMarks).insert(
      TermMarksCompanion.insert(
        id: id,
        boardId: boardId,
        termIndex: termIndex,
        markedByUserId: userId,
        markedAt: now,
        amountCents: amountCents,
        createdAt: now,
        updatedAt: now,
        dirty: const Value(true),
      ),
    );
  }

  Future<void> undoMark({
    required String markId,
    required String undoByUserId,
    String? reason,
  }) async {
    final now = DateTime.now().toUtc();
    await (update(termMarks)..where((t) => t.id.equals(markId))).write(
      TermMarksCompanion(
        undoneAt: Value(now),
        undoReason: Value(reason),
        undoByUserId: Value(undoByUserId),
        updatedAt: Value(now),
        dirty: const Value(true),
      ),
    );
  }

  bool canUndo({
    required TermMark mark,
    required bool isAdmin,
    required String currentUserId,
  }) {
    final diff = DateTime.now().difference(mark.markedAt);

    if (diff.inHours <= 24) {
      return mark.markedByUserId == currentUserId;
    }

    return isAdmin;
  }

  Stream<List<Participant>> watchParticipants(String boardId) {
    return (select(
      participants,
    )..where((p) => p.boardId.equals(boardId))).watch();
  }

  Future<Map<String, Participant>> participantsMap(String boardId) async {
    final rows = await (select(
      participants,
    )..where((p) => p.boardId.equals(boardId))).get();
    return {for (final p in rows) p.userId: p};
  }

  Stream<Map<String, Participant>> watchParticipantsMap(String boardId) {
    return watchParticipants(
      boardId,
    ).map((rows) => {for (final p in rows) p.userId: p});
  }

  Future<void> upsertParticipant({
    required String id,
    required String boardId,
    required String userId,
    required String displayName,
    required bool isAdmin,
  }) async {
    final now = DateTime.now();
    await into(participants).insertOnConflictUpdate(
      ParticipantsCompanion.insert(
        id: id,
        boardId: boardId,
        userId: userId,
        displayName: displayName,
        isAdmin: Value(isAdmin),
        createdAt: now,
      ),
    );
  }

  Future<bool> isAdminOfBoard({
    required String boardId,
    required String userId,
  }) async {
    final rows = await (select(
      participants,
    )..where((p) => p.boardId.equals(boardId) & p.userId.equals(userId))).get();

    return rows.any((r) => r.isAdmin);
  }

  Future<Participant?> getParticipant({
    required String boardId,
    required String userId,
  }) {
    return (select(participants)
          ..where((p) => p.boardId.equals(boardId) & p.userId.equals(userId)))
        .getSingleOrNull();
  }

  Stream<List<SalaryPlan>> watchSalaryPlans(String boardId) {
    return (select(
      salaryPlans,
    )..where((t) => t.boardId.equals(boardId))).watch();
  }

  Future<void> upsertSalaryPlan({
    required String id,
    required String boardId,
    required String userId,
    required int monthlyIncomeCents,
    required String type, // 'percent' | 'fixed'
    int? commitmentPercent,
    int? commitmentFixedCents,
  }) async {
    final now = DateTime.now();
    await into(salaryPlans).insertOnConflictUpdate(
      SalaryPlansCompanion.insert(
        id: id,
        boardId: boardId,
        userId: userId,
        monthlyIncomeCents: monthlyIncomeCents,
        type: type,
        commitmentPercent: Value(commitmentPercent),
        commitmentFixedCents: Value(commitmentFixedCents),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<void> deleteSalaryPlan(String id) async {
    await (delete(salaryPlans)..where((t) => t.id.equals(id))).go();
  }

  Future<String> databaseFilePath() async {
    final dir = await getApplicationDocumentsDirectory();
    return p.join(dir.path, 'shared_deposit_boards.sqlite');
  }

  // ===== Sync helpers (TermMarks) =====

  Future<List<TermMark>> getDirtyTermMarks(String boardId) {
    return (select(termMarks)
          ..where((t) => t.boardId.equals(boardId) & t.dirty.equals(true))
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.updatedAt, mode: OrderingMode.asc),
          ]))
        .get();
  }

  Future<void> markTermDirtyFalse(String id) async {
    await (update(termMarks)..where((t) => t.id.equals(id))).write(
      const TermMarksCompanion(dirty: Value(false), syncError: Value(null)),
    );
  }

  Future<void> setTermMarkSyncError(String id, String error) async {
    await (update(termMarks)..where((t) => t.id.equals(id))).write(
      TermMarksCompanion(
        syncError: Value(error),
        // continua dirty=true pra tentar de novo depois
        dirty: const Value(true),
      ),
    );
  }

  /// Upsert local a partir de rows do Supabase (pull)
  /// Espera keys: id, board_id, term_index, marked_by_user_id, marked_at,
  /// amount_cents, undone_at, undo_reason, undo_by_user_id, created_at, updated_at
  Future<void> upsertRemoteTermMarks(List<Map<String, dynamic>> rows) async {
    if (rows.isEmpty) return;

    DateTime? parseDt(dynamic v) {
      if (v == null) return null;
      if (v is DateTime) return v.toUtc();
      return DateTime.parse(v.toString()).toUtc();
    }

    await batch((b) {
      b.insertAllOnConflictUpdate(
        termMarks,
        rows.map((r) {
          final markedAt = parseDt(r['marked_at']);
          if (markedAt == null) {
            throw Exception(
              'marked_at veio null do Supabase para id=${r['id']}',
            );
          }

          return TermMarksCompanion(
            id: Value(r['id'] as String),
            boardId: Value(r['board_id'] as String),
            termIndex: Value((r['term_index'] as num).toInt()),
            markedByUserId: Value(r['marked_by_user_id'] as String),
            markedAt: Value(markedAt),
            amountCents: Value((r['amount_cents'] as num).toInt()),
            undoneAt: Value(parseDt(r['undone_at'])),
            undoReason: Value(r['undo_reason'] as String?),
            undoByUserId: Value(r['undo_by_user_id'] as String?),
            createdAt: Value(
              parseDt(r['created_at']) ?? DateTime.now().toUtc(),
            ),
            updatedAt: Value(
              parseDt(r['updated_at']) ?? DateTime.now().toUtc(),
            ),
            dirty: const Value(false), // veio do servidor
            syncError: const Value(null),
          );
        }).toList(),
      );
    });
  }

  Future<void> upsertRemoteBoard(Map<String, dynamic> b) async {
    final id = b['id'] as String;
    final now = DateTime.now();

    await into(boards).insertOnConflictUpdate(
      BoardsCompanion(
        id: Value(id),
        title: Value(b['title'] as String? ?? 'Board'),
        a1: Value((b['a1'] as num?)?.toInt() ?? 1),
        d: Value((b['d'] as num?)?.toInt() ?? 1),
        n: Value((b['n'] as num?)?.toInt() ?? 250),
        baseCents: Value((b['base_cents'] as num?)?.toInt() ?? 100),
        archivedAt: Value(
          b['archived_at'] == null ? null : DateTime.parse(b['archived_at']),
        ),
        createdAt: Value(
          b['created_at'] == null ? now : DateTime.parse(b['created_at']),
        ),
        updatedAt: Value(
          b['updated_at'] == null ? now : DateTime.parse(b['updated_at']),
        ),
      ),
    );
  }

  Future<void> upsertRemoteParticipants(List<Map<String, dynamic>> rows) async {
    if (rows.isEmpty) return;

    await batch((batch) {
      batch.insertAllOnConflictUpdate(
        participants,
        rows.map((p) {
          final now = DateTime.now();
          return ParticipantsCompanion(
            id: Value(p['id'] as String),
            boardId: Value(p['board_id'] as String),
            userId: Value(p['user_id'] as String),
            displayName: Value(p['display_name'] as String? ?? ''),
            isAdmin: Value((p['is_admin'] as bool?) ?? false),
            createdAt: Value(
              p['created_at'] == null ? now : DateTime.parse(p['created_at']),
            ),
          );
        }).toList(),
      );
    });
  }

  Future<void> deleteLocalDatabaseFile() async {
    // fecha conexões antes
    await close();

    // caminho do arquivo
    final path = await databaseFilePath();
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<List<Board>> getBoardsOnce() {
    return (select(boards)..where((t) => t.archivedAt.isNull())).get();
  }

  Future<void> resetLocalDatabase() async {
    await customStatement('PRAGMA foreign_keys = OFF;');
    await transaction(() async {
      await customStatement('DROP TABLE IF EXISTS term_marks;');
      await customStatement('DROP TABLE IF EXISTS salary_plans;');
      await customStatement('DROP TABLE IF EXISTS participants;');
      await customStatement('DROP TABLE IF EXISTS boards;');
    });
    await customStatement('PRAGMA foreign_keys = ON;');

    // recria tudo
    await migration.onCreate(this as Migrator);
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'shared_deposit_boards.sqlite'));
    return NativeDatabase(file);
  });
}
