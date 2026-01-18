import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:shared_deposit/application/services/sync/sync_service.dart';

import '../../../../data/local/db/app_db.dart';
import '../../../../application/controllers/term_mark_controller.dart';
import 'package:shared_deposit/presentation/shared/app_messenger.dart';

Future<void> showTermBottomSheet({
  required BuildContext context,
  required AppDb db,
  required Board board,
  required int termIndex,
  required TermMark? mark,
  required int amountCents,
  required String currentUserId,
  required NumberFormat money,
  String? markedByLabel,
}) async {
  final ctrl = TermMarkController(db: db);

  final isMarked = mark != null;
  final isAdmin = await db.isAdminOfBoard(
    boardId: board.id,
    userId: currentUserId,
  );

  final dt = DateFormat("dd/MM/yyyy 'às' HH:mm");

  String? markedAtLabel;
  String? markedByLabelLocal = markedByLabel;

  if (mark != null) {
    markedAtLabel = dt.format(mark.markedAt);
    markedByLabelLocal ??= (mark.markedByUserId == currentUserId)
        ? 'Você'
        : 'Outro';
  }

  bool canUndo = false;
  bool needsReason = false;

  if (isMarked) {
    final age = DateTime.now().difference(mark.markedAt);
    final within24h = age.inHours <= 24;

    if (within24h) {
      canUndo = mark.markedByUserId == currentUserId;
      needsReason = false;
    } else {
      canUndo = isAdmin;
      needsReason = true;
    }
  }

  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _TermBottomSheet(
      termIndex: termIndex,
      amountLabel: money.format(amountCents / 100),
      isMarked: isMarked,
      mark: mark,
      canUndo: canUndo,
      needsReason: needsReason,
      isAdmin: isAdmin,
      markedAtLabel: markedAtLabel,
      markedByLabel: markedByLabel,
      onUndo: (reason) async {
        if (mark == null) return;

        await db.undoMark(
          markId: mark.id,
          undoByUserId: currentUserId,
          reason: reason,
        );

        await SyncService(db: db).syncBoard(board.id);
      },
      onMark: () async {
        HapticFeedback.selectionClick();

        final res = await ctrl.mark(
          board: board,
          termIndex: termIndex,
          userId: currentUserId,
        );

        if (!context.mounted) return;

        if (res.outcome == MarkOutcome.success) {
          try {
            await SyncService(db: db).syncBoard(board.id);
          } catch (e) {
            print('⚠️ Falha ao sync após marcar: $e');
          }

          Navigator.pop(context);

          showAutoSnackBar(
            SnackBar(
              // estilo padrão (igual aos outros)
              content: Text(
                'Depositado • ${money.format(res.amountCents / 100)}',
              ),
              duration: const Duration(seconds: 4),
              action: SnackBarAction(
                label: 'Desfazer',
                onPressed: () async {
                  try {
                    if (res.markId == null) return;

                    await ctrl.undoQuick(
                      markId: res.markId!,
                      undoByUserId: currentUserId,
                    );
                    await SyncService(db: db).syncBoard(board.id);

                    showAutoSnackBar(
                      const SnackBar(
                        content: Text('Desfeito.'),
                        duration: Duration(seconds: 2),
                      ),
                      forceCloseAfter: const Duration(seconds: 2),
                    );
                  } catch (_) {}
                },
              ),
            ),
            forceCloseAfter: const Duration(seconds: 4),
          );

          return;
        }

        if (res.outcome == MarkOutcome.alreadyMarked) {
          HapticFeedback.lightImpact();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Esse termo já foi marcado.'),
              duration: Duration(seconds: 2),
            ),
          );
          return;
        }

        HapticFeedback.heavyImpact();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao marcar: ${res.error}'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
    ),
  );
}

class _TermBottomSheet extends StatefulWidget {
  final int termIndex;
  final String amountLabel;

  final bool isMarked;
  final TermMark? mark;

  final String? markedAtLabel;
  final String? markedByLabel;

  final bool canUndo;
  final bool needsReason;
  final bool isAdmin;

  final Future<void> Function(String? reason) onUndo;
  final Future<void> Function() onMark;

  const _TermBottomSheet({
    required this.termIndex,
    required this.amountLabel,
    required this.isMarked,
    required this.mark,
    required this.canUndo,
    required this.needsReason,
    required this.isAdmin,
    required this.markedAtLabel,
    required this.markedByLabel,
    required this.onUndo,
    required this.onMark,
  });

  @override
  State<_TermBottomSheet> createState() => _TermBottomSheetState();
}

class _TermBottomSheetState extends State<_TermBottomSheet> {
  final _reason = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    String? restriction;
    if (widget.isMarked && !widget.canUndo && widget.mark != null) {
      final age = DateTime.now().difference(widget.mark!.markedAt);
      final within24h = age.inHours <= 24;
      restriction = within24h
          ? 'Só quem marcou pode desfazer nas primeiras 24h.'
          : 'Após 24h, apenas o admin do board pode desfazer.';
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Termo ${widget.termIndex}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text('Valor: ${widget.amountLabel}'),
          const SizedBox(height: 12),

          // ===== Caso 1: Disponível =====
          if (!widget.isMarked) ...[
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _loading
                    ? null
                    : () async {
                        setState(() => _loading = true);
                        try {
                          await widget.onMark();
                        } finally {
                          if (mounted) setState(() => _loading = false);
                        }
                      },
                child: _loading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Marcar depósito'),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Dica: marque alguns termos altos no início pra reduzir o risco do último mês.',
            ),
          ],

          // ===== Caso 2: Marcado =====
          if (widget.isMarked) ...[
            if (widget.markedByLabel != null)
              Text('Marcado por: ${widget.markedByLabel}'),
            if (widget.markedAtLabel != null)
              Text('Quando: ${widget.markedAtLabel}'),
            if (widget.isAdmin) ...[
              const SizedBox(height: 6),
              const Text('Você é admin deste board'),
            ],
            const SizedBox(height: 12),

            if (widget.canUndo) ...[
              if (widget.needsReason) ...[
                TextField(
                  controller: _reason,
                  decoration: const InputDecoration(
                    labelText: 'Motivo (obrigatório)',
                    hintText:
                        'Ex.: ajuste, erro de toque, transferência duplicada...',
                  ),
                  minLines: 1,
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
              ],
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonal(
                  onPressed: _loading
                      ? null
                      : () async {
                          if (widget.needsReason &&
                              _reason.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Informe um motivo para desfazer após 24h.',
                                ),
                                duration: Duration(seconds: 2),
                              ),
                            );
                            return;
                          }

                          setState(() => _loading = true);
                          try {
                            await widget.onUndo(
                              widget.needsReason ? _reason.text.trim() : null,
                            );
                            if (!mounted) return;
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Depósito desfeito.'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          } catch (e) {
                            if (!mounted) return;
                            String errorMessage = e.toString();

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Falha ao desfazer: $errorMessage',
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          } finally {
                            if (mounted) setState(() => _loading = false);
                          }
                        },
                  child: _loading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Desfazer depósito'),
                ),
              ),
            ],

            if (restriction != null) ...[
              const SizedBox(height: 8),
              Text(restriction),
            ],
          ],
        ],
      ),
    );
  }
}
