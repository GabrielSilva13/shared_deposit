import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../data/local/db/app_db.dart';
import 'widgets/term_bottom_sheet.dart';
import '../../../application/services/export_service.dart';

class HistoryPage extends StatefulWidget {
  final AppDb db;
  final Board board;
  final String currentUserId;

  const HistoryPage({
    super.key,
    required this.db,
    required this.board,
    required this.currentUserId,
  });

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  String filterUser = 'all'; // all | <userId>
  bool includeUndone = false;
  final termSearchCtrl = TextEditingController();

  @override
  void dispose() {
    termSearchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final dt = DateFormat("dd/MM/yyyy 'às' HH:mm");
    final pMap = <String, Participant>{};
    final termIndex = int.tryParse(termSearchCtrl.text.trim());
    final userId = filterUser == 'all' ? null : filterUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Histórico'),
        actions: [
          IconButton(
            tooltip: 'Exportar CSV',
            icon: const Icon(Icons.ios_share),
            onPressed: () async {
              final exporter = ExportService();
              try {
                await exporter.exportBoardHistoryCsv(
                  db: widget.db,
                  board: widget.board,
                  participantsMap: pMap,
                );
              } catch (e) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Falha ao exportar: $e'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: StreamBuilder<Map<String, Participant>>(
        stream: widget.db.watchParticipantsMap(widget.board.id),
        builder: (context, partSnap) {
          String nameOf(String uid) {
            if (uid == widget.currentUserId) return 'Você';
            return pMap[uid]?.displayName ?? uid;
          }

          // Monta dropdown com “Todos” + participantes reais
          final participantItems = <DropdownMenuItem<String>>[
            const DropdownMenuItem(value: 'all', child: Text('Todos')),
            ...pMap.values.map(
              (p) => DropdownMenuItem(
                value: p.userId,
                child: Text(
                  p.userId == widget.currentUserId ? 'Você' : p.displayName,
                ),
              ),
            ),
          ];

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: filterUser,
                            items: participantItems,
                            onChanged: (v) =>
                                setState(() => filterUser = v ?? 'all'),
                            decoration: const InputDecoration(
                              labelText: 'Participante',
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: termSearchCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Termo',
                              hintText: 'Ex.: 250',
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: includeUndone,
                      onChanged: (v) => setState(() => includeUndone = v),
                      title: const Text('Incluir desfeitos'),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),

              Expanded(
                child: StreamBuilder<List<TermMark>>(
                  stream: widget.db.watchHistoryMarks(
                    widget.board.id,
                    userId: userId,
                    includeUndone: includeUndone,
                    termIndex: termIndex,
                  ),
                  builder: (context, snap) {
                    if (snap.hasError) {
                      return Center(child: Text('Erro: ${snap.error}'));
                    }

                    final items = snap.data ?? const <TermMark>[];
                    if (items.isEmpty) {
                      return const Center(child: Text('Nada por aqui ainda.'));
                    }

                    return ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, i) {
                        final m = items[i];

                        final who = nameOf(m.markedByUserId);
                        final when = dt.format(m.markedAt);
                        final amount = money.format(m.amountCents / 100);

                        final undone = m.undoneAt != null;
                        final undoneAt = undone ? dt.format(m.undoneAt!) : null;
                        final undoneBy = (undone && m.undoByUserId != null)
                            ? nameOf(m.undoByUserId!)
                            : null;

                        return ListTile(
                          leading: Icon(undone ? Icons.undo : Icons.payments),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text('Termo #${m.termIndex} • $amount'),
                              ),
                              if (undone)
                                _Badge(text: 'DESFEITO', icon: Icons.undo),
                            ],
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('$who • $when'),
                              if (undone) ...[
                                const SizedBox(height: 2),
                                Text(
                                  'Desfeito por ${undoneBy ?? "—"} • $undoneAt',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                if ((m.undoReason ?? '').trim().isNotEmpty)
                                  Text(
                                    'Motivo: ${m.undoReason}',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                              ],
                            ],
                          ),
                          onTap: () async {
                            await showTermBottomSheet(
                              context: context,
                              db: widget.db,
                              board: widget.board,
                              termIndex: m.termIndex,
                              mark: m,
                              amountCents: m.amountCents,
                              currentUserId: widget.currentUserId,
                              money: money,
                              markedByLabel: nameOf(m.markedByUserId),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final IconData icon;

  const _Badge({required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.errorContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: scheme.onErrorContainer),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: scheme.onErrorContainer,
            ),
          ),
        ],
      ),
    );
  }
}
