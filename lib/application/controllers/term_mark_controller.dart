import 'package:uuid/uuid.dart';
import '../../data/local/db/app_db.dart';

enum MarkOutcome {
  success,
  alreadyMarked,
  failure,
}

class MarkResult {
  final MarkOutcome outcome;
  final String? markId;
  final int amountCents;
  final Object? error;

  const MarkResult({
    required this.outcome,
    required this.markId,
    required this.amountCents,
    this.error,
  });
}

class TermMarkController {
  final AppDb db;
  final Uuid _uuid;

  TermMarkController({
    required this.db,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  int amountCentsForTerm({
    required Board board,
    required int termIndex,
  }) {
    final termValue = board.a1 + board.d * (termIndex - 1);
    return termValue * board.baseCents;
  }

  Future<MarkResult> mark({
    required Board board,
    required int termIndex,
    required String userId,
  }) async {
    final amountCents = amountCentsForTerm(board: board, termIndex: termIndex);
    final markId = _uuid.v4();

    try {
      await db.markTerm(
        id: markId,
        boardId: board.id,
        termIndex: termIndex,
        userId: userId,
        amountCents: amountCents,
      );

      return MarkResult(
        outcome: MarkOutcome.success,
        markId: markId,
        amountCents: amountCents,
      );
    } catch (e) {
      // Em SQLite/Drift, violação de UNIQUE parcial vai cair aqui.
      // A gente trata como "já marcado" pra UX.
      return MarkResult(
        outcome: MarkOutcome.alreadyMarked,
        markId: null,
        amountCents: amountCents,
        error: e,
      );
    }
  }

  Future<void> undoQuick({
    required String markId,
    required String undoByUserId,
  }) async {
    await db.undoMark(
      markId: markId,
      undoByUserId: undoByUserId,
      reason: 'Undo rápido',
    );
  }
}
