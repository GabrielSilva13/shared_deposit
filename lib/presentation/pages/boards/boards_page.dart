import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_deposit/application/services/local_session_service.dart';
import 'package:shared_deposit/application/services/sync/board_sync_service.dart';
import 'package:shared_deposit/presentation/pages/session/session_gate.dart';
import 'package:shared_deposit/presentation/pages/settings/settings_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../data/local/db/app_db.dart';
import '../board_detail/board_detail_page.dart';
import 'board_create_wizard.dart';

class BoardsPage extends StatelessWidget {
  final AppDb db;
  final String currentUserId;
  final LocalSessionService session;

  const BoardsPage({
    super.key,
    required this.db,
    required this.currentUserId,
    required this.session,
  });

  int _goalSumTerms(int a1, int d, int n) {
    // S = n/2 * (2a1 + (n-1)d)
    final numerator = n * (2 * a1 + (n - 1) * d);
    return numerator ~/ 2;
  }

  String _personaLabel(String persona) {
    switch (persona) {
      case 'me':
        return 'Você';
      case 'other':
        return 'Esposa';
      default:
        return persona;
    }
  }

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    final user = Supabase.instance.client.auth.currentUser;
    final email = user?.email ?? '—';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Boards'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () async {
              final changed = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsPage(db: db, session: session),
                ),
              );

              if (!context.mounted) return;

              if (changed == true) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => SessionGate(db: db, session: session),
                  ),
                  (route) => false,
                );
              }
            },
          ),
          // No AppBar actions, adicione:
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () async {
              print('🔄 FORÇANDO SYNC COMPLETA');

              final sync = BoardSyncService(db: db);

              // 1. Puxa do Supabase
              print('📥 Puxando boards do Supabase...');
              await sync.pullMyBoards();

              // 2. Verifica SQLite local
              print('📊 Verificando SQLite local...');
              final localBoards = await db.getBoardsOnce();
              print('   Total de boards locais: ${localBoards.length}');

              for (final board in localBoards) {
                print(
                  '   - ${board.id}: ${board.title} (criado: ${board.createdAt})',
                );
              }

              // 3. Verifica Supabase
              print('☁️ Verificando Supabase...');
              final user = Supabase.instance.client.auth.currentUser;
              if (user != null) {
                try {
                  final supabaseBoards =
                      await Supabase.instance.client
                              .from('boards')
                              .select()
                              .eq('owner_id', user.id)
                          as List<dynamic>;

                  print(
                    '   Total de boards no Supabase: ${supabaseBoards.length}',
                  );
                  for (final b in supabaseBoards.cast<Map<String, dynamic>>()) {
                    print('   - ${b['id']}: ${b['title']}');
                  }

                  // 4. Compara
                  if (localBoards.length != supabaseBoards.length) {
                    print(
                      '⚠️ DESINCRONIZADO: SQLite tem ${localBoards.length}, Supabase tem ${supabaseBoards.length}',
                    );
                  }
                } catch (e) {
                  print('❌ Erro ao buscar Supabase: $e');
                }
              }

              // 5. Mostra alerta
              if (!context.mounted) return;

              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Debug Completo'),
                  content: Text(
                    'SQLite: ${localBoards.length} boards\n'
                    'Supabase: ${user != null ? "verificado" : "não logado"}',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(28),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Logado como: ${_personaLabel(session.persona)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            showDragHandle: true,
            builder: (_) => BoardCreateWizard(db: db),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<Board>>(
        stream: db.watchBoards(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Erro: ${snapshot.error}'),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snapshot.data ?? const <Board>[];

          print('BoardsPage: ${items.length} boards loaded');
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.grid_view_rounded, size: 44),
                    const SizedBox(height: 12),
                    Text(
                      'Nenhum board ainda.',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    const Text('Toque no + para criar o primeiro.'),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final b = items[i];

              return StreamBuilder<List<TermMark>>(
                stream: db.watchActiveMarks(b.id),
                builder: (context, marksSnap) {
                  final marks = marksSnap.data ?? const <TermMark>[];

                  final depositedCents = marks.fold<int>(
                    0,
                    (acc, m) => acc + m.amountCents,
                  );

                  final goalTerms = _goalSumTerms(b.a1, b.d, b.n);
                  final goalCents = goalTerms * b.baseCents;

                  final progress = goalCents == 0
                      ? 0.0
                      : (depositedCents / goalCents).clamp(0.0, 1.0);

                  final subtitle =
                      '${marks.length}/${b.n} termos • '
                      '${money.format(depositedCents / 100)} de ${money.format(goalCents / 100)}';

                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BoardDetailPage(
                            db: db,
                            board: b,
                            currentUserId: currentUserId,
                          ),
                        ),
                      );
                    },
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    b.title,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                ),
                                const Icon(Icons.chevron_right),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              subtitle,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(value: progress),
                            ),
                            const SizedBox(height: 10),
                            Wrap(spacing: 10, runSpacing: 6),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;

  const _Chip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      child: Text(label, style: Theme.of(context).textTheme.bodySmall),
    );
  }
}
