import 'dart:math' as Math;



enum BoardPlanMode {
  monthly,      // por tempo (meses)
  arithmetic,   // sequência 1..N
}

class BoardWizardResult {
  final int a1;
  final int d;
  final int n;
  final int baseCents;

  const BoardWizardResult({
    required this.a1,
    required this.d,
    required this.n,
    required this.baseCents,
  });
}

class BoardWizardService {
  /// ===============================
  /// MODO 1 — Planejamento mensal
  /// ===============================
  BoardWizardResult buildMonthlyPlan({
    required int months,
    required int totalTargetCents,
  }) {
    if (months <= 0) {
      throw ArgumentError('Months must be > 0');
    }

    // PA simples: valores iguais por mês
    final perMonth = (totalTargetCents / months).ceil();

    return BoardWizardResult(
      a1: perMonth,
      d: 0,
      n: months,
      baseCents: 1,
    );
  }

  /// =========================================
  /// MODO 2 — Sequência clássica 1..N
  /// =========================================

  /// Caso o usuário escolha diretamente o N
  BoardWizardResult buildArithmeticByCount({
    required int numberOfDeposits,
    required int baseCents,
  }) {
    if (numberOfDeposits <= 0) {
      throw ArgumentError('numberOfDeposits must be > 0');
    }

    return BoardWizardResult(
      a1: 1,
      d: 1,
      n: numberOfDeposits,
      baseCents: baseCents,
    );
  }

  /// Caso o usuário informe uma meta total
  BoardWizardResult buildArithmeticByTarget({
    required int targetCents,
    required int baseCents,
  }) {
    if (targetCents <= 0 || baseCents <= 0) {
      throw ArgumentError('Invalid target or base value');
    }

    final n = _calculateNFromTarget(
      targetCents: targetCents,
      baseCents: baseCents,
    );

    return BoardWizardResult(
      a1: 1,
      d: 1,
      n: n,
      baseCents: baseCents,
    );
  }

  /// =========================================
  /// Helpers matemáticos (isolados)
  /// =========================================

  /// Soma da PA 1..N = N(N+1)/2
  int sumArithmeticTerms(int n) {
    return (n * (n + 1)) ~/ 2;
  }

  /// Descobre o menor N tal que:
  /// (N(N+1)/2) * baseCents >= targetCents
  int _calculateNFromTarget({
    required int targetCents,
    required int baseCents,
  }) {
    final targetUnits = (targetCents / baseCents).ceil();

    // aproximação pela fórmula quadrática
    int n = ((-1 + _sqrt(1 + 8 * targetUnits)) / 2).floor();

    // ajusta para garantir que bateu a meta
    while (sumArithmeticTerms(n) < targetUnits) {
      n++;
    }

    return n;
  }

  double _sqrt(num v) {
    return v.toDouble().sqrt();
  }
}

extension _DoubleSqrt on double {
  double sqrt() => Math.sqrt(this);
}
