import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:shared_deposit/presentation/shared/formatters/currency_input_formatter.dart';
import 'package:uuid/uuid.dart';

import '../../../../data/local/db/app_db.dart';

class SalaryPlanSheet extends StatelessWidget {
  final String boardId;
  final AppDb db;

  const SalaryPlanSheet({super.key, required this.boardId, required this.db});

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return StreamBuilder<List<Participant>>(
      stream: db.watchParticipants(boardId),
      builder: (context, partSnap) {
        final participants = partSnap.data ?? const <Participant>[];

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Salários do board',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () async {
                      await showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        showDragHandle: true,
                        builder: (_) => SalaryPlanFormSheet(
                          db: db,
                          boardId: boardId,
                          initial: null,
                          participants: participants,
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Adicionar'),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Flexible(
                child: StreamBuilder<List<SalaryPlan>>(
                  stream: db.watchSalaryPlans(boardId),
                  builder: (context, snap) {
                    if (snap.hasError) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text('Erro: ${snap.error}'),
                      );
                    }

                    final plans = snap.data ?? const <SalaryPlan>[];
                    if (plans.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('Nenhum salário cadastrado ainda.'),
                      );
                    }

                    final nameOf = <String, String>{
                      for (final p in participants) p.userId: p.displayName,
                    };

                    return ListView.separated(
                      shrinkWrap: true,
                      itemCount: plans.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, i) {
                        final p = plans[i];
                        final who = nameOf[p.userId] ?? 'Usuário';

                        String rule;
                        if (p.type == 'percent') {
                          rule = '${p.commitmentPercent ?? 0}% do salário';
                        } else {
                          rule =
                              '${money.format((p.commitmentFixedCents ?? 0) / 100)} / mês';
                        }

                        return ListTile(
                          title: Text(
                            '$who • ${money.format(p.monthlyIncomeCents / 100)}',
                          ),
                          subtitle: Text(rule),
                          leading: const Icon(Icons.payments),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () async {
                              final ok = await showDialog<bool>(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text('Remover salário?'),
                                  content: const Text(
                                    'Isso só remove a configuração de orçamento. Não apaga depósitos.',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: const Text('Cancelar'),
                                    ),
                                    FilledButton.tonal(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child: const Text('Remover'),
                                    ),
                                  ],
                                ),
                              );

                              if (ok == true) {
                                await db.deleteSalaryPlan(p.id);
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Salário removido.'),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              }
                            },
                          ),
                          onTap: () async {
                            await showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              showDragHandle: true,
                              builder: (_) => SalaryPlanFormSheet(
                                db: db,
                                boardId: boardId,
                                initial: p,
                                participants: participants,
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class SalaryPlanFormSheet extends StatefulWidget {
  final AppDb db;
  final String boardId;
  final SalaryPlan? initial;
  final List<Participant> participants;

  const SalaryPlanFormSheet({
    super.key,
    required this.db,
    required this.boardId,
    required this.initial,
    required this.participants,
  });

  @override
  State<SalaryPlanFormSheet> createState() => _SalaryPlanFormSheetState();
}

class _SalaryPlanFormSheetState extends State<SalaryPlanFormSheet> {
  late String _userId; // UUID real
  late String _type; // percent | fixed

  final _incomeCtrl = TextEditingController();
  final _percentCtrl = TextEditingController();
  final _fixedCtrl = TextEditingController();

  final _money = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

  bool _formattingIncome = false;
  bool _formattingFixed = false;

  @override
  void initState() {
    super.initState();

    final p = widget.initial;

    // default: primeiro participante (ou vazio)
    _userId =
        p?.userId ??
        (widget.participants.isNotEmpty
            ? widget.participants.first.userId
            : '');

    _type = p?.type ?? 'percent';

    final incomeCents = p?.monthlyIncomeCents ?? 0;
    _incomeCtrl.text = _money.format(incomeCents / 100);

    _percentCtrl.text = (p?.commitmentPercent ?? 10).toString();

    final fixedCents = p?.commitmentFixedCents ?? 30000;
    _fixedCtrl.text = _money.format(fixedCents / 100);

    _incomeCtrl.addListener(_formatIncome);
    _fixedCtrl.addListener(_formatFixed);
  }

  @override
  void dispose() {
    _incomeCtrl.removeListener(_formatIncome);
    _fixedCtrl.removeListener(_formatFixed);

    _incomeCtrl.dispose();
    _percentCtrl.dispose();
    _fixedCtrl.dispose();
    super.dispose();
  }

  int _parseMoneyToCents(String text) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return 0;
    return int.parse(digits);
  }

  void _formatIncome() {
    if (_formattingIncome) return;
    _formattingIncome = true;

    final cents = _parseMoneyToCents(_incomeCtrl.text);
    final formatted = _money.format(cents / 100);

    _incomeCtrl.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );

    _formattingIncome = false;
  }

  void _formatFixed() {
    if (_formattingFixed) return;
    _formattingFixed = true;

    final cents = _parseMoneyToCents(_fixedCtrl.text);
    final formatted = _money.format(cents / 100);

    _fixedCtrl.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );

    _formattingFixed = false;
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    final editing = widget.initial != null;

    final items = widget.participants
        .map(
          (p) => DropdownMenuItem(value: p.userId, child: Text(p.displayName)),
        )
        .toList();

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 16 + bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            editing ? 'Editar salário' : 'Adicionar salário',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            initialValue: _userId.isEmpty ? null : _userId,
            items: items,
            onChanged: (v) => setState(() => _userId = v ?? ''),
            decoration: const InputDecoration(labelText: 'Participante'),
          ),
          const SizedBox(height: 10),

          TextField(
            controller: _incomeCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [CurrencyInputFormatter()],
            decoration: const InputDecoration(
              labelText: 'Renda mensal',
              hintText: 'Digite só números (formata em R\$ automaticamente)',
            ),
          ),
          const SizedBox(height: 10),

          DropdownButtonFormField<String>(
            initialValue: _type,
            items: const [
              DropdownMenuItem(value: 'percent', child: Text('% comprometido')),
              DropdownMenuItem(value: 'fixed', child: Text('Valor fixo/mês')),
            ],
            onChanged: (v) => setState(() => _type = v ?? 'percent'),
            decoration: const InputDecoration(labelText: 'Tipo'),
          ),
          const SizedBox(height: 10),

          if (_type == 'percent')
            TextField(
              controller: _percentCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Percentual (0..100)',
              ),
            )
          else
            TextField(
              controller: _fixedCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [CurrencyInputFormatter()],
              decoration: const InputDecoration(
                labelText: 'Valor fixo/mês',
                hintText: 'Digite só números (formata em R\$ automaticamente)',
              ),
            ),

          const SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _userId.isEmpty
                  ? null
                  : () async {
                      final id = widget.initial?.id ?? const Uuid().v4();

                      final incomeCents = _parseMoneyToCents(_incomeCtrl.text);

                      final pctRaw =
                          int.tryParse(_percentCtrl.text.trim()) ?? 0;
                      final pct = pctRaw.clamp(0, 100);

                      final fixedCents = _parseMoneyToCents(_fixedCtrl.text);

                      await widget.db.upsertSalaryPlan(
                        id: id,
                        boardId: widget.boardId,
                        userId: _userId, // ✅ UUID real
                        monthlyIncomeCents: incomeCents,
                        type: _type,
                        commitmentPercent: _type == 'percent' ? pct : null,
                        commitmentFixedCents: _type == 'fixed'
                            ? fixedCents
                            : null,
                      );

                      if (!mounted) return;
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            editing
                                ? 'Salário atualizado.'
                                : 'Salário adicionado.',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
              child: Text(editing ? 'Salvar alterações' : 'Salvar'),
            ),
          ),
        ],
      ),
    );
  }
}
