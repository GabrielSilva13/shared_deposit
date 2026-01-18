import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../data/local/db/app_db.dart';

class RecentMarks extends StatelessWidget {
  final Stream<List<TermMark>> stream;

  /// Opcional: stream mais leve só para “últimos”
  final Stream<List<TermMark>>? recentStream;

  final NumberFormat money;
  final String currentUserId;
  final String Function(String userId) nameOfUserId;

  /// Abre o detalhe de um mark (seu bottom sheet do termo)
  final Future<void> Function(TermMark mark) onOpenMark;

  /// “Ver tudo” (você decide: abrir sheet ou navegar pra HistoryPage)
  final VoidCallback onViewAll;

  const RecentMarks({
    super.key,
    required this.stream,
    this.recentStream,
    required this.money,
    required this.currentUserId,
    required this.onOpenMark,
    required this.onViewAll,
    required this.nameOfUserId,
  });

  @override
  Widget build(BuildContext context) {
    final headerStream = recentStream ?? stream;

    return StreamBuilder<List<TermMark>>(
      stream: headerStream,
      builder: (context, snap) {
        if (snap.hasError) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Text('Erro histórico: ${snap.error}'),
          );
        }

        final recentItems = snap.data ?? const <TermMark>[];
        if (recentItems.isEmpty) return const SizedBox.shrink();

        // pega o mais recente (ajusta se seu stream já vier ordenado desc)
        final last = recentItems.last;

        final dt = DateFormat("dd/MM HH:mm");
        final who = _whoLabel(last.markedByUserId);
        final when = dt.format(last.markedAt);
        final amount = money.format(last.amountCents / 100);

        return Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Histórico',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      TextButton(
                        onPressed: onViewAll,
                        child: const Text('Ver tudo'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.history),
                    title: Text('Último: Termo #${last.termIndex} • $amount'),
                    subtitle: Text('$who • $when'),
                    trailing: const Icon(Icons.expand_more),
                    onTap: () => _openHistorySheet(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _whoLabel(String uid) {
    if (uid == currentUserId) return 'Você';
    final name = nameOfUserId(uid);
    return name.isEmpty ? uid : name;
  }

  Future<void> _openHistorySheet(BuildContext context) async {
    final dt = DateFormat("dd/MM HH:mm");

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) {
        final height = MediaQuery.of(context).size.height * 0.78;

        return SizedBox(
          height: height,
          child: StreamBuilder<List<TermMark>>(
            stream: stream,
            builder: (context, snap) {
              if (snap.hasError) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Erro histórico: ${snap.error}'),
                );
              }

              final items = snap.data ?? const <TermMark>[];
              if (items.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Ainda não há depósitos.'),
                );
              }

              // mais recente primeiro
              final sorted = [...items]
                ..sort((a, b) => b.markedAt.compareTo(a.markedAt));

              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: sorted.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final m = sorted[i];
                  final who = _whoLabel(m.markedByUserId);
                  final when = dt.format(m.markedAt);
                  final amount = money.format(m.amountCents / 100);

                  return ListTile(
                    leading: const Icon(Icons.attach_money),
                    title: Text('Termo #${m.termIndex} • $amount'),
                    subtitle: Text('$who • $when'),
                    onTap: () async {
                      Navigator.pop(context);
                      await onOpenMark(m);
                    },
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
