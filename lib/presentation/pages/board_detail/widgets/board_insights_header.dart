import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../application/services/board_planner_service.dart';

class BoardInsightsHeader extends StatelessWidget {
  final NumberFormat money;

  final int goalCents;
  final int depositedCents;
  final int budgetCents;
  final int? monthsEstimate;
  final VoidCallback onHighlightHighTerms;
  final int remainingTerms;
  final int? maxRemainingTermIndex;
  final int? maxRemainingTermCents;

  final int riskTopKCents;
  final List<int> suggestedHighTerms;

  final List<PerUserPlan> perUser;

  final VoidCallback onAddSalary;

  const BoardInsightsHeader({
    super.key,
    required this.money,
    required this.goalCents,
    required this.depositedCents,
    required this.budgetCents,
    required this.monthsEstimate,
    required this.remainingTerms,
    required this.maxRemainingTermIndex,
    required this.maxRemainingTermCents,
    required this.riskTopKCents,
    required this.suggestedHighTerms,
    required this.perUser,
    required this.onAddSalary,
    required this.onHighlightHighTerms,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final progress = goalCents == 0
        ? 0.0
        : (depositedCents / goalCents).clamp(0.0, 1.0);

    final budgetLabel = budgetCents > 0 ? money.format(budgetCents / 100) : '—';
    final monthsLabel = monthsEstimate == null
        ? '—'
        : '~$monthsEstimate mês(es)';

    final risk = budgetCents > 0 && riskTopKCents > budgetCents;
    final riskLabel = money.format(riskTopKCents / 100);

    final maxTermLabel =
        (maxRemainingTermIndex == null || maxRemainingTermCents == null)
        ? '—'
        : '#$maxRemainingTermIndex • ${money.format(maxRemainingTermCents! / 100)}';

    final suggestion = suggestedHighTerms.isEmpty
        ? '—'
        : suggestedHighTerms.map((e) => '#$e').join(', ');

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: Card(
        elevation: 0,
        color: scheme.surfaceContainerHighest,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // header
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Planejamento',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  if (suggestedHighTerms.isNotEmpty)
                    TextButton.icon(
                      onPressed: onHighlightHighTerms,
                      icon: const Icon(Icons.local_fire_department, size: 18),
                      label: const Text('Termos altos'),
                    ),
                  TextButton.icon(
                    onPressed: onAddSalary,
                    icon: const Icon(Icons.tune, size: 18),
                    label: const Text('Salários'),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(value: progress, minHeight: 8),
              ),
              const SizedBox(height: 12),

              // métricas (sem overflow)
              Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _MetricTile(
                          icon: Icons.flag,
                          title: 'Meta',
                          value: money.format(goalCents / 100),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _MetricTile(
                          icon: Icons.check_circle,
                          title: 'Feito',
                          value: money.format(depositedCents / 100),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _MetricTile(
                          icon: Icons.payments_outlined,
                          title: 'Orçamento/mês',
                          value: budgetLabel,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _MetricTile(
                          icon: Icons.calendar_month,
                          title: 'Previsão',
                          value: monthsEstimate == null
                              ? 'Defina salários'
                              : monthsLabel,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 14),

              Text(
                'Participação',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),

              // cards por pessoa (sem id gigante)
              Column(
                children: perUser.map((p) {
                  final b = money.format(p.budgetCents / 100);
                  final d = money.format(p.depositedCents / 100);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: scheme.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: scheme.outlineVariant),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: scheme.primaryContainer,
                          foregroundColor: scheme.onPrimaryContainer,
                          child: const Icon(Icons.person, size: 18),
                        ),
                        title: Text(
                          p.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _Pill(label: 'Orç: $b'),
                            _Pill(label: 'Feito: $d'),
                          ],
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        minVerticalPadding: 12,
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 6),

              Text('Insights', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _Pill(label: 'Restam: $remainingTerms termos'),
                  _Pill(label: 'Maior termo: $maxTermLabel'),
                  _Pill(label: 'Sugestão: $suggestion'),
                ],
              ),

              const SizedBox(height: 12),

              if (budgetCents == 0)
                const Text(
                  'Adicione salários para calcular orçamento e previsão.',
                )
              else if (risk)
                Text(
                  'Risco: a soma dos $riskLabel (top 8 termos restantes) pode estourar um mês. '
                  'Sugestão: consuma alguns termos altos agora ($suggestion).',
                )
              else
                Text('Ok: os 8 maiores termos restantes somam $riskLabel.'),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _MetricTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: scheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: 4),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;

  const _Pill({required this.label});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.labelMedium,
      ),
    );
  }
}
