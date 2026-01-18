import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../data/local/db/app_db.dart';

class BoardSyncService {
  final AppDb db;
  final SupabaseClient supa;

  BoardSyncService({required this.db}) : supa = Supabase.instance.client;

  /// Puxa todos os boards em que o usuário logado é participante,
  /// salva no SQLite (boards + participants).
  Future<void> pullMyBoards() async {
    final user = supa.auth.currentUser;
    if (user == null) {
      print('⚠️ Nenhum usuário logado para pullMyBoards');
      return;
    }

    try {
      // ✅ 1) Buscar board_ids via participants
      final partResult = await supa
          .from('participants')
          .select('board_id')
          .eq('user_id', user.id);

      final boardIds = (partResult as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .map((e) => e['board_id'] as String?)
          .whereType<String>()
          .toSet()
          .toList();

      if (boardIds.isEmpty) {
        print('ℹ️ Nenhum board encontrado para o usuário');
        return;
      }

      // ✅ 2) Buscar boards
      List<Map<String, dynamic>> allBoards = [];

      for (final boardId in boardIds) {
        try {
          final boardData =
              await supa.from('boards').select().eq('id', boardId).single()
                  as Map<String, dynamic>?;

          if (boardData != null) {
            allBoards.add(boardData);
          }
        } catch (e) {
          print('⚠️ Erro ao buscar board $boardId: $e');
        }
      }

      // Salva localmente
      for (final b in allBoards) {
        await db.upsertRemoteBoard(b);
      }

      // ✅ 3) Buscar participants de todos esses boards
      final participantsResult = await supa
          .from('participants')
          .select()
          .inFilter('board_id', boardIds);

      final participantsRows = (participantsResult as List<dynamic>)
          .cast<Map<String, dynamic>>();

      await db.upsertRemoteParticipants(participantsRows);

      print('✅ Pull concluído: ${allBoards.length} boards');
    } catch (e) {
      print('💥 Erro em pullMyBoards: $e');
    }
  }

  /// Cria o board no Supabase e adiciona 2 participants (você + esposa).
  /// (MVP: wifeUserId fixo; depois vira convite)
  Future<void> createSharedBoardRemote({
    required String boardId,
    required String title,
    required int a1,
    required int d,
    required int n,
    required int baseCents,
    required String wifeUserId,
    required String myName,
    required String wifeName,
  }) async {
    try {
      final user = supa.auth.currentUser;
      if (user == null) {
        throw Exception('Faça login antes de criar um board');
      }

      final now = DateTime.now().toUtc().toIso8601String();

      // ✅ 1. Criar board COM owner_id
      await supa.from('boards').insert({
        'id': boardId,
        'title': title,
        'owner_id': user.id, // ← CRUCIAL! Adicione esta linha
        'a1': a1,
        'd': d,
        'n': n,
        'base_cents': baseCents,
        'created_at': now,
        'updated_at': now,
      });

      print('✅ Board criado no Supabase');

      // ✅ 2. Adicionar participantes - IDs mais simples
      await supa.from('participants').upsert([
        {
          'board_id': boardId,
          'user_id': user.id,
          'display_name': myName,
          'is_admin': true,
          'created_at': now,
          'updated_at': now,
        },
        {
          'board_id': boardId,
          'user_id': wifeUserId,
          'display_name': wifeName,
          'is_admin': false,
          'created_at': now,
          'updated_at': now,
        },
      ], onConflict: 'board_id,user_id');

      print('✅ Participants criados');

      // ✅ 3. Verificação imediata
      await _verifyBoardCreation(boardId, user.id, wifeUserId);

      print('🎉 Board criado com sucesso! ID: $boardId');
    } catch (e) {
      print('💥 Erro ao criar board: $e');
      rethrow;
    }
  }

  Future<void> _verifyBoardCreation(
    String boardId,
    String ownerId,
    String wifeId,
  ) async {
    print('🔍 Verificando criação do board...');

    // 1. Verifica se board foi criado
    final board =
        await supa.from('boards').select().eq('id', boardId).single()
            as Map<String, dynamic>?;

    print('📊 Board no Supabase: ${board != null ? "✅" : "❌"}');

    // 2. Verifica participants
    final participants =
        await supa.from('participants').select().eq('board_id', boardId)
            as List<dynamic>;

    print('👥 Participants: ${participants.length}');
    for (final p in participants.cast<Map<String, dynamic>>()) {
      print(
        '   - ${p['user_id']}: ${p['display_name']} (admin: ${p['is_admin']})',
      );
    }

    // 3. Testa a função is_board_participant
    final result =
        await supa.rpc(
              'is_board_participant',
              params: {'p_board_id': boardId, 'p_user_id': ownerId},
            )
            as bool?;

    print('🧪 is_board_participant($ownerId): $result');
  }
}
