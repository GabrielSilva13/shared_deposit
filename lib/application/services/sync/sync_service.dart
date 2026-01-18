import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../data/local/db/app_db.dart';

class SyncService {
  static const _kLastSyncPrefix = 'last_sync_'; // last_sync_<boardId>

  final AppDb db;
  final SupabaseClient supa;

  SyncService({required this.db}) : supa = Supabase.instance.client;

  // ---- LOCKS ----
  static final Map<String, Future<void>> _inFlight = {};

  Future<void> syncBoard(String boardId) {
    // se já existe sync rodando pra esse board, reaproveita o mesmo Future
    final existing = _inFlight[boardId];
    if (existing != null) return existing;

    late final Future<void> f;
    f = _syncBoardImpl(boardId).whenComplete(() {
      // remove lock quando terminar (sucesso ou erro)
      if (identical(_inFlight[boardId], f)) {
        _inFlight.remove(boardId);
      }
    });

    _inFlight[boardId] = f;
    return f;
  }

  Future<void> _syncBoardImpl(String boardId) async {
    final prefs = await SharedPreferences.getInstance();
    final lastSyncIso = prefs.getString('$_kLastSyncPrefix$boardId');
    final lastSync = lastSyncIso == null
        ? null
        : DateTime.tryParse(lastSyncIso);

    await _pushDirtyTermMarks(boardId);
    await _pullTermMarks(boardId, lastSync);

    await prefs.setString(
      '$_kLastSyncPrefix$boardId',
      DateTime.now().toUtc().toIso8601String(),
    );
  }

  Future<void> _pushDirtyTermMarks(String boardId) async {
    // Obtenha os dados "sujo" do SQLite para sincronizar com o Supabase
    final dirty = await db.getDirtyTermMarks(boardId);

    // Verifique se há dados para sincronizar
    if (dirty.isEmpty) return;

    String? formatDateTime(DateTime? dateTime) {
      if (dateTime == null) return null;
      return dateTime.toUtc().toIso8601String(); // Formato ISO 8601
    }

    final rows = dirty.map((r) {
      return {
        'id': r.id,
        'board_id': r.boardId,
        'term_index': r.termIndex,
        'marked_by_user_id': r.markedByUserId,
        'marked_at': formatDateTime(
          r.markedAt,
        ), // Convertido para string ISO 8601
        'amount_cents': r.amountCents,
        'undone_at': formatDateTime(
          r.undoneAt,
        ), // Pode ser nulo, então também será tratado
        'undo_reason': r.undoReason,
        'undo_by_user_id': r.undoByUserId,
        'created_at': formatDateTime(
          r.createdAt,
        ), // Convertido para string ISO 8601
        'updated_at': formatDateTime(
          r.updatedAt,
        ), // Convertido para string ISO 8601
      };
    }).toList(); // Convertendo para uma lista de mapas

    final uniqueRows = [
      ...{
        for (var row in rows) '${row['board_id']}-${row['term_index']}': row,
      }.values,
    ];

    try {
      await supa
          .from('term_marks')
          .upsert(uniqueRows, onConflict: 'board_id,term_index');
      for (final m in dirty) {
        await db.markTermDirtyFalse(m.id);
      }
    } on PostgrestException catch (e) {
      for (final m in dirty) {
        await db.setTermMarkSyncError(m.id, e.message);
      }
      rethrow;
    }
  }

  Future<void> _pullTermMarks(String boardId, DateTime? lastSync) async {
    var q = supa.from('term_marks').select().eq('board_id', boardId);

    if (lastSync != null) {
      // Garantir que estamos pegando apenas os registros atualizados após o último sync
      q = q.gt('updated_at', lastSync.toUtc().toIso8601String());
    }

    // Fazendo a consulta e aguardando o resultado
    final response = await q;

    // A resposta é uma lista de Map<String, dynamic> diretamente
    final rows = response;

    if (rows.isEmpty) {
      print('Nenhum dado encontrado para este board.');
      return;
    }

    // Sincroniza os dados com o SQLite
    await db.upsertRemoteTermMarks(rows);
  }
}
