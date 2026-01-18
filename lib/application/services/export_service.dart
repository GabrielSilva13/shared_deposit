import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../data/local/db/app_db.dart';

class ExportService {
  Future<void> exportBoardHistoryCsv({
    required AppDb db,
    required Board board,
    required Map<String, Participant> participantsMap,
  }) async {
    final marks = await db.getAllMarksForBoard(board.id);

    String nameOf(String uid) => participantsMap[uid]?.displayName ?? uid;

    final csv = StringBuffer();

    csv.writeln('# Board: ${board.title}');
    csv.writeln('# Gerado em: ${DateTime.now().toIso8601String()}');
    csv.writeln('#');

    final totalCents = marks
        .where((m) => m.undoneAt == null)
        .fold<int>(0, (a, b) => a + b.amountCents);
    csv.writeln(
      '# Total depositado (R\$): ${(totalCents / 100).toStringAsFixed(2)}',
    );
    csv.writeln('# Total depósitos: ${marks.length}');
    csv.writeln(
      '# Total desfeitos: ${marks.where((m) => m.undoneAt != null).length}',
    );

    csv.writeln('# Totais por participante:');

    final byUser = <String, int>{};

    csv.writeln('#');

    // Cabeçalho
    csv.writeln(
      [
        'board_id',
        'board_title',
        'term_index',
        'amount_cents',
        'amount_brl',
        'marked_at',
        'marked_by_user_id',
        'marked_by_name',
        'undone_at',
        'undo_by_user_id',
        'undo_by_name',
        'undo_reason',
      ].join(','),
    );

    for (final m in marks) {
      byUser[m.markedByUserId] =
          (byUser[m.markedByUserId] ?? 0) + m.amountCents;
    }

    for (final e in byUser.entries) {
      final name = nameOf(e.key);
      String brl(int cents) =>
          (cents / 100).toStringAsFixed(2).replaceAll('.', ',');
      csv.writeln('# $name: R\$ $brl');
    }

    csv.writeln('#');

    for (final m in marks) {
      final amountBrl = (m.amountCents / 100)
          .toStringAsFixed(2)
          .replaceAll('.', ',');

      csv.writeln(
        [
          _q(board.id),
          _q(board.title),
          m.termIndex,
          m.amountCents,
          _q(amountBrl),
          _q(m.markedAt.toIso8601String()),
          _q(m.markedByUserId),
          _q(nameOf(m.markedByUserId)),
          _q(m.undoneAt?.toIso8601String() ?? ''),
          _q(m.undoByUserId ?? ''),
          _q(m.undoByUserId == null ? '' : nameOf(m.undoByUserId!)),
          _q((m.undoReason ?? '').replaceAll('\n', ' ')),
        ].join(','),
      );
    }

    final dir = await getTemporaryDirectory();
    final safeTitle = board.title
        .replaceAll(RegExp(r'[^\w\s-]'), '')
        .trim()
        .replaceAll(' ', '_');

    final file = File('${dir.path}/history_${safeTitle}_${board.id}.csv');
    await file.writeAsBytes([
      0xEF,
      0xBB,
      0xBF,
      ...utf8.encode(csv.toString()),
    ], flush: true);

    await Share.shareXFiles([
      XFile(file.path),
    ], text: 'Histórico do board: ${board.title}');
  }

  static String _q(String v) {
    // CSV safe (aspas duplas escapadas)
    final escaped = v.replaceAll('"', '""');
    return '"$escaped"';
  }
}
