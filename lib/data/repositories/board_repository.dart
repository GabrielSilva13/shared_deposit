import '../../data/local/db/app_db.dart';

class BoardRepository {
  final AppDb db;
  BoardRepository(this.db);

  Stream<List<TermMark>> watchActiveMarks(String boardId) => db.watchActiveMarks(boardId);
  Stream<List<SalaryPlan>> watchSalaryPlans(String boardId) => db.watchSalaryPlans(boardId);

  Future<void> markTerm({
    required String id,
    required String boardId,
    required int termIndex,
    required String userId,
    required int amountCents,
  }) =>
      db.markTerm(
        id: id,
        boardId: boardId,
        termIndex: termIndex,
        userId: userId,
        amountCents: amountCents,
      );

  Future<void> undoMark({
    required String markId,
    required String undoByUserId,
    String? reason,
  }) =>
      db.undoMark(markId: markId, undoByUserId: undoByUserId, reason: reason);

  Future<bool> isAdminOfBoard({required String boardId, required String userId}) =>
      db.isAdminOfBoard(boardId: boardId, userId: userId);

  Future<void> upsertSalaryPlan({
    required String id,
    required String boardId,
    required String userId,
    required int monthlyIncomeCents,
    required String type,
    int? commitmentPercent,
    int? commitmentFixedCents,
  }) =>
      db.upsertSalaryPlan(
        id: id,
        boardId: boardId,
        userId: userId,
        monthlyIncomeCents: monthlyIncomeCents,
        type: type,
        commitmentPercent: commitmentPercent,
        commitmentFixedCents: commitmentFixedCents,
      );
}
