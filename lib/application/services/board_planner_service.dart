import '../../data/local/db/app_db.dart';

class PerUserPlan {
  final String userId; // UUID real
  final String displayName;
  final int budgetCents;
  final int depositedCents;

  const PerUserPlan({
    required this.userId,
    required this.displayName,
    required this.budgetCents,
    required this.depositedCents,
  });
}

class BoardPlanSummary {
  final int goalCents;
  final int depositedCents;
  final int remainingCents;

  final int budgetCents;
  final int? monthsEstimate;

  final int remainingTerms;
  final int? maxRemainingTermIndex;
  final int? maxRemainingTermCents;

  final int riskTopKCents;
  final List<int> suggestedHighTerms;

  final List<PerUserPlan> perUser;

  const BoardPlanSummary({
    required this.goalCents,
    required this.depositedCents,
    required this.remainingCents,
    required this.budgetCents,
    required this.monthsEstimate,
    required this.remainingTerms,
    required this.maxRemainingTermIndex,
    required this.maxRemainingTermCents,
    required this.riskTopKCents,
    required this.suggestedHighTerms,
    required this.perUser,
  });
}

class BoardPlannerService {
  int _ceilDiv(int a, int b) => (a + b - 1) ~/ b;

  int _goalSumTerms(int a1, int d, int n) {
    final numerator = n * (2 * a1 + (n - 1) * d);
    return numerator ~/ 2;
  }

  int _termCents(Board board, int termIndex) {
    final termValue = board.a1 + board.d * (termIndex - 1);
    return termValue * board.baseCents;
  }

  Map<String, int> _budgetByUser(List<SalaryPlan> plans) {
    final out = <String, int>{}; // userId(UUID) -> budget cents
    for (final p in plans) {
      final prev = out[p.userId] ?? 0;

      if (p.type == 'percent') {
        final pct = p.commitmentPercent ?? 0;
        out[p.userId] = prev + (p.monthlyIncomeCents * pct) ~/ 100;
      } else {
        out[p.userId] = prev + (p.commitmentFixedCents ?? 0);
      }
    }
    return out;
  }

  Map<String, int> _depositedByUser(List<TermMark> marks) {
    final out = <String, int>{}; // userId(UUID) -> deposited cents
    for (final m in marks) {
      out[m.markedByUserId] = (out[m.markedByUserId] ?? 0) + m.amountCents;
    }
    return out;
  }

  int _riskTopKRemainingCents({
    required Board board,
    required Set<int> markedIndices,
    int k = 8,
  }) {
    final remaining = <int>[];
    for (int i = 1; i <= board.n; i++) {
      if (!markedIndices.contains(i)) remaining.add(i);
    }
    if (remaining.isEmpty) return 0;

    remaining.sort();
    final top = remaining.reversed.take(k);

    int sum = 0;
    for (final idx in top) {
      sum += _termCents(board, idx);
    }
    return sum;
  }

  List<int> _suggestedHighTerms({
    required Board board,
    required Set<int> markedIndices,
    int take = 3,
  }) {
    final remaining = <int>[];
    for (int i = 1; i <= board.n; i++) {
      if (!markedIndices.contains(i)) remaining.add(i);
    }
    if (remaining.isEmpty) return const [];
    remaining.sort();
    return remaining.reversed.take(take).toList();
  }

  BoardPlanSummary buildSummary({
    required Board board,
    required List<TermMark> activeMarks,
    required List<SalaryPlan> salaryPlans,
    required List<Participant> participants,
    int riskK = 8,
  }) {
    final depositedCents = activeMarks.fold<int>(
      0,
      (acc, m) => acc + m.amountCents,
    );

    final markedSet = activeMarks.map((m) => m.termIndex).toSet();

    final goalTerms = _goalSumTerms(board.a1, board.d, board.n);
    final goalCents = goalTerms * board.baseCents;

    final remainingCents = (goalCents - depositedCents).clamp(0, goalCents);

    final budgetByUser = _budgetByUser(salaryPlans);
    final depositedByUser = _depositedByUser(activeMarks);

    final budgetCents = budgetByUser.values.fold<int>(0, (a, b) => a + b);
    final monthsEstimate = budgetCents > 0
        ? _ceilDiv(remainingCents, budgetCents)
        : null;

    final remainingTerms = board.n - markedSet.length;

    int? maxRemainingTermIndex;
    int? maxRemainingTermCents;
    for (int i = board.n; i >= 1; i--) {
      if (!markedSet.contains(i)) {
        maxRemainingTermIndex = i;
        maxRemainingTermCents = _termCents(board, i);
        break;
      }
    }

    final riskTopKCents = _riskTopKRemainingCents(
      board: board,
      markedIndices: markedSet,
      k: riskK,
    );

    final suggestedHighTerms = _suggestedHighTerms(
      board: board,
      markedIndices: markedSet,
      take: 3,
    );

    // users = participantes do board + qualquer user que tenha dado real
    final users = <String>{
      ...participants.map((p) => p.userId),
      ...budgetByUser.keys,
      ...depositedByUser.keys,
    };

    final nameOf = <String, String>{
      for (final p in participants) p.userId: p.displayName,
    };

    final perUser = users.map((uid) {
      return PerUserPlan(
        userId: uid,
        displayName: nameOf[uid] ?? 'Usuário',
        budgetCents: budgetByUser[uid] ?? 0,
        depositedCents: depositedByUser[uid] ?? 0,
      );
    }).toList();

    // ordena: admin primeiro? (opcional). aqui: por displayName
    perUser.sort((a, b) => a.displayName.compareTo(b.displayName));

    return BoardPlanSummary(
      goalCents: goalCents,
      depositedCents: depositedCents,
      remainingCents: remainingCents,
      budgetCents: budgetCents,
      monthsEstimate: monthsEstimate,
      remainingTerms: remainingTerms,
      maxRemainingTermIndex: maxRemainingTermIndex,
      maxRemainingTermCents: maxRemainingTermCents,
      riskTopKCents: riskTopKCents,
      suggestedHighTerms: suggestedHighTerms,
      perUser: perUser,
    );
  }
}
