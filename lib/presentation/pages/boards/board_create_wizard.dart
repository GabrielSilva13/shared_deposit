import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:shared_deposit/application/services/sync/board_sync_service.dart';
import 'package:shared_deposit/presentation/shared/formatters/currency_input_formatter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../application/services/board_wizard_service.dart';
import '../../../data/local/db/app_db.dart';

enum _ArithmeticInputMode { byCount, byTarget }

class BoardCreateWizard extends StatefulWidget {
  final AppDb db;

  const BoardCreateWizard({super.key, required this.db});

  @override
  State<BoardCreateWizard> createState() => _BoardCreateWizardState();
}

class _BoardCreateWizardState extends State<BoardCreateWizard> {
  final _wizard = BoardWizardService();
  final _uuid = const Uuid();

  int _step = 0;

  // inputs comuns
  final _titleCtrl = TextEditingController();

  // modo do board
  BoardPlanMode _planMode = BoardPlanMode.arithmetic;

  // ===== modo mensal =====
  final _monthlyTargetCtrl = TextEditingController(text: '12000'); // R$
  final _monthsCtrl = TextEditingController(text: '12');

  // ===== modo aritmético (1..N) =====
  final _baseCtrl = TextEditingController(text: '1'); // R$ base
  _ArithmeticInputMode _arithMode = _ArithmeticInputMode.byCount;
  final _nCtrl = TextEditingController(text: '250');
  final _arithTargetCtrl = TextEditingController(
    text: '',
  ); // R$ (se quiser por meta)

  @override
  void dispose() {
    _titleCtrl.dispose();
    _monthlyTargetCtrl.dispose();
    _monthsCtrl.dispose();
    _baseCtrl.dispose();
    _nCtrl.dispose();
    _arithTargetCtrl.dispose();
    super.dispose();
  }

  // -------- parsers --------
  int _parseReaisToCents(String s) {
    final cleaned = s.trim().replaceAll('.', '').replaceAll(',', '.');
    final v = double.tryParse(cleaned);
    if (v == null) return 0;
    return (v * 100).round();
  }

  int _parseInt(String s, {int fallback = 0}) {
    return int.tryParse(s.trim()) ?? fallback;
  }

  int _baseCents() {
    final baseCents = _parseReaisToCents(_baseCtrl.text);
    // arredonda para R$ 1 no mínimo
    return baseCents <= 0 ? 100 : baseCents;
  }

  // -------- preview --------
  _Preview? _computePreview() {
    final title = _titleCtrl.text.trim().isEmpty
        ? 'Novo board'
        : _titleCtrl.text.trim();

    if (_planMode == BoardPlanMode.monthly) {
      final targetCents = _parseReaisToCents(_monthlyTargetCtrl.text);
      final months = _parseInt(_monthsCtrl.text);

      if (targetCents <= 0 || months <= 0) return null;

      final r = _wizard.buildMonthlyPlan(
        months: months,
        totalTargetCents: targetCents,
      );

      final first = r.a1 * r.baseCents;
      final last = (r.a1 + r.d * (r.n - 1)) * r.baseCents;
      final total = _sumPaCents(
        a1: r.a1,
        d: r.d,
        n: r.n,
        baseCents: r.baseCents,
      );

      return _Preview(
        title: title,
        result: r,
        totalCents: total,
        firstCents: first,
        lastCents: last,
        maxDepositCents: last,
        modeLabel: 'Mensal',
        termsLabel: '${r.n} meses',
      );
    }

    // modo aritmético 1..N
    final baseCents = _baseCents();

    BoardWizardResult r;
    int? computedN;

    if (_arithMode == _ArithmeticInputMode.byCount) {
      final n = _parseInt(_nCtrl.text);
      if (n <= 0) return null;
      r = _wizard.buildArithmeticByCount(
        numberOfDeposits: n,
        baseCents: baseCents,
      );
      computedN = n;
    } else {
      final targetCents = _parseReaisToCents(_arithTargetCtrl.text);
      if (targetCents <= 0) return null;
      r = _wizard.buildArithmeticByTarget(
        targetCents: targetCents,
        baseCents: baseCents,
      );
      computedN = r.n;
    }

    final totalTerms = _wizard.sumArithmeticTerms(computedN); // em "unidades"
    final totalCents = totalTerms * baseCents;

    final firstCents = 1 * baseCents;
    final lastCents = computedN * baseCents;

    return _Preview(
      title: title,
      result: r,
      totalCents: totalCents,
      firstCents: firstCents,
      lastCents: lastCents,
      maxDepositCents: lastCents,
      modeLabel: 'Sequência 1..N',
      termsLabel: '1..${r.n} depósitos',
    );
  }

  int _sumPaCents({
    required int a1,
    required int d,
    required int n,
    required int baseCents,
  }) {
    // S = n/2 * (2a1 + (n-1)d)
    final numerator = n * (2 * a1 + (n - 1) * d);
    final sumUnits = numerator ~/ 2;
    return sumUnits * baseCents;
  }

  bool _canGoNext() {
    if (_step == 0) return _titleCtrl.text.trim().isNotEmpty;

    if (_step == 1) return true; // modo

    // step 2 depende do modo
    if (_step == 2) {
      if (_planMode == BoardPlanMode.monthly) {
        return _parseReaisToCents(_monthlyTargetCtrl.text) > 0 &&
            _parseInt(_monthsCtrl.text) > 0;
      } else {
        // arithmetic
        if (_baseCents() <= 0) return false;
        if (_arithMode == _ArithmeticInputMode.byCount) {
          return _parseInt(_nCtrl.text) > 0;
        } else {
          return _parseReaisToCents(_arithTargetCtrl.text) > 0;
        }
      }
    }

    // step 3 (preview) sempre ok se preview existe
    return _computePreview() != null;
  }

  Future<void> _createBoard() async {
    final p = _computePreview();
    if (p == null) return;

    final id = _uuid.v4();
    final supaUser = Supabase.instance.client.auth.currentUser;
    if (supaUser == null) return;

    const wifeUserId = 'a4bca041-20bb-4af3-9a37-5900e4ad2a87';

    try {
      print('🚀 Iniciando criação do board...');

      // 1) Cria remoto
      await BoardSyncService(db: widget.db).createSharedBoardRemote(
        boardId: id,
        title: p.title,
        a1: p.result.a1,
        d: p.result.d,
        n: p.result.n,
        baseCents: p.result.baseCents,
        wifeUserId: wifeUserId,
        wifeName: 'Esposa',
        myName: 'Você',
      );

      print('✅ Board criado no Supabase');

      // 2) Cria local
      await widget.db.insertBoard(
        id: id,
        title: p.title,
        ownerUserId: supaUser.id,
        wifeUserId: wifeUserId,
        a1: p.result.a1,
        d: p.result.d,
        n: p.result.n,
        baseCents: p.result.baseCents,
      );

      print('✅ Board criado localmente');

      // 3) Aguarda um pouco e força refresh
      await Future.delayed(const Duration(milliseconds: 500));

      // 4) Verifica quantos boards tem localmente
      final localBoards = await widget.db.getBoardsOnce();
      print('📊 Total de boards locais após criação: ${localBoards.length}');

      if (!mounted) return;

      // 5) Fecha o wizard
      Navigator.pop(context, true);

      // 6) Mostra snackbar de confirmação
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Board "${p.title}" criado com sucesso!'),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      print('❌ Erro ao criar board: $e');

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Erro'),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final preview = _computePreview();

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          16 + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Criar board',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Stepper(
              currentStep: _step,
              type: StepperType.vertical,
              onStepTapped: (i) => setState(() => _step = i),
              controlsBuilder: (context, details) {
                final canNext = _canGoNext();
                final isLast = _step == 3;

                return Row(
                  children: [
                    Expanded(
                      child: FilledButton(
                        onPressed: (!isLast && canNext)
                            ? () => setState(() => _step += 1)
                            : (isLast ? () async => _createBoard() : null),
                        child: Text(isLast ? 'Criar' : 'Continuar'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    if (_step > 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => setState(() => _step -= 1),
                          child: const Text('Voltar'),
                        ),
                      ),
                  ],
                );
              },
              steps: [
                Step(
                  title: const Text('Nome do objetivo'),
                  subtitle: const Text('Ex.: Viagem, Reserva, Casa'),
                  isActive: _step >= 0,
                  content: TextField(
                    controller: _titleCtrl,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Título do board',
                      hintText: 'Ex.: Viagem 2026',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),

                Step(
                  title: const Text('Modelo do board'),
                  subtitle: const Text('Escolha o jeito de depositar'),
                  isActive: _step >= 1,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SegmentedButton<BoardPlanMode>(
                        segments: const [
                          ButtonSegment(
                            value: BoardPlanMode.arithmetic,
                            label: Text('Sequência 1..N'),
                            icon: Icon(Icons.grid_4x4),
                          ),
                          ButtonSegment(
                            value: BoardPlanMode.monthly,
                            label: Text('Mensal'),
                            icon: Icon(Icons.calendar_month),
                          ),
                        ],
                        selected: {_planMode},
                        onSelectionChanged: (s) {
                          setState(() => _planMode = s.first);
                        },
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _planMode == BoardPlanMode.arithmetic
                            ? 'Você marca termos 1, 2, 3... conforme consegue.'
                            : 'Cada termo representa um mês. O plano distribui a meta no tempo.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),

                Step(
                  title: Text(
                    _planMode == BoardPlanMode.arithmetic
                        ? 'Configurar sequência'
                        : 'Configurar plano mensal',
                  ),
                  subtitle: const Text(
                    'Defina valores simples — o app calcula o resto',
                  ),
                  isActive: _step >= 2,
                  content: _planMode == BoardPlanMode.monthly
                      ? _MonthlyForm(
                          targetCtrl: _monthlyTargetCtrl,
                          monthsCtrl: _monthsCtrl,
                          onChanged: () => setState(() {}),
                        )
                      : _ArithmeticForm(
                          baseCtrl: _baseCtrl,
                          mode: _arithMode,
                          onModeChanged: (m) => setState(() => _arithMode = m),
                          nCtrl: _nCtrl,
                          targetCtrl: _arithTargetCtrl,
                          onChanged: () => setState(() {}),
                        ),
                ),

                Step(
                  title: const Text('Preview'),
                  subtitle: const Text('Veja o que será criado'),
                  isActive: _step >= 3,
                  content: _PreviewCard(money: money, preview: preview),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _MonthlyForm extends StatelessWidget {
  final TextEditingController targetCtrl;
  final TextEditingController monthsCtrl;
  final VoidCallback onChanged;

  const _MonthlyForm({
    required this.targetCtrl,
    required this.monthsCtrl,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: targetCtrl,
          keyboardType: TextInputType.number,
          inputFormatters: [CurrencyInputFormatter()],
          decoration: const InputDecoration(
            labelText: 'Meta total (R\$)',
            hintText: 'Ex.: 12000',
          ),
          onChanged: (_) => onChanged(),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: monthsCtrl,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: const InputDecoration(
            labelText: 'Meses',
            hintText: 'Ex.: 12',
          ),
          onChanged: (_) => onChanged(),
        ),
      ],
    );
  }
}

class _ArithmeticForm extends StatelessWidget {
  final TextEditingController baseCtrl;
  final _ArithmeticInputMode mode;
  final ValueChanged<_ArithmeticInputMode> onModeChanged;
  final TextEditingController nCtrl;
  final TextEditingController targetCtrl;
  final VoidCallback onChanged;

  const _ArithmeticForm({
    required this.baseCtrl,
    required this.mode,
    required this.onModeChanged,
    required this.nCtrl,
    required this.targetCtrl,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: baseCtrl,
          keyboardType: TextInputType.number,
          inputFormatters: [CurrencyInputFormatter()],
          decoration: const InputDecoration(
            labelText: 'Valor base (R\$)',
            hintText: 'Ex.: 10',
          ),
          onChanged: (_) => onChanged(),
        ),
        const SizedBox(height: 12),

        SegmentedButton<_ArithmeticInputMode>(
          segments: const [
            ButtonSegment(
              value: _ArithmeticInputMode.byCount,
              label: Text('Escolher N'),
              icon: Icon(Icons.format_list_numbered),
            ),
            ButtonSegment(
              value: _ArithmeticInputMode.byTarget,
              label: Text('Meta total'),
              icon: Icon(Icons.flag),
            ),
          ],
          selected: {mode},
          onSelectionChanged: (s) => onModeChanged(s.first),
        ),

        const SizedBox(height: 12),

        if (mode == _ArithmeticInputMode.byCount)
          TextField(
            controller: nCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelText: 'Quantidade de depósitos (N)',
              hintText: 'Ex.: 250',
            ),
            onChanged: (_) => onChanged(),
          )
        else
          TextField(
            controller: targetCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [CurrencyInputFormatter()],
            decoration: const InputDecoration(
              labelText: 'Meta total (R\$)',
              hintText: 'Ex.: 12000',
            ),
            onChanged: (_) => onChanged(),
          ),

        const SizedBox(height: 8),
        Text(
          'No modo 1..N, o termo 37 vale 37 × valor base.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _Preview {
  final String title;
  final BoardWizardResult result;
  final int totalCents;
  final int firstCents;
  final int lastCents;
  final int maxDepositCents;
  final String modeLabel;
  final String termsLabel;

  const _Preview({
    required this.title,
    required this.result,
    required this.totalCents,
    required this.firstCents,
    required this.lastCents,
    required this.maxDepositCents,
    required this.modeLabel,
    required this.termsLabel,
  });
}

class _PreviewCard extends StatelessWidget {
  final NumberFormat money;
  final _Preview? preview;

  const _PreviewCard({required this.money, required this.preview});

  @override
  Widget build(BuildContext context) {
    if (preview == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Text(
            'Preencha os campos para ver o preview do plano.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Preview do plano',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: [
                Text('Modelo: ${preview!.modeLabel}'),
                Text('Termos: ${preview!.termsLabel}'),
                Text('Total: ${money.format(preview!.totalCents / 100)}'),
                Text('Primeiro: ${money.format(preview!.firstCents / 100)}'),
                Text('Último: ${money.format(preview!.lastCents / 100)}'),
                Text(
                  'Maior depósito: ${money.format(preview!.maxDepositCents / 100)}',
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Interno: a1=${preview!.result.a1}, d=${preview!.result.d}, n=${preview!.result.n}, base=${preview!.result.baseCents}c',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
