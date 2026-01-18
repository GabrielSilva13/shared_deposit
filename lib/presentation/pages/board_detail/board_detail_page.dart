import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:shared_deposit/application/services/sync/connectivy_sync.dart';
import 'package:shared_deposit/application/services/sync/sync_service.dart';

import 'package:shared_deposit/presentation/pages/board_detail/history_page.dart';

import '../../../data/local/db/app_db.dart';
import '../../../application/services/board_planner_service.dart';

import 'widgets/board_insights_header.dart';
import 'widgets/salary_plan_sheet.dart';
import 'widgets/term_cell.dart';
import 'widgets/recent_marks.dart';
import 'widgets/term_bottom_sheet.dart';

class BoardDetailPage extends StatefulWidget {
  final AppDb db;
  final Board board;
  final String currentUserId;

  const BoardDetailPage({
    super.key,
    required this.db,
    required this.board,
    required this.currentUserId,
  });

  @override
  State<BoardDetailPage> createState() => _BoardDetailPageState();
}

class _BoardDetailPageState extends State<BoardDetailPage> {
  static final BoardPlannerService _planner = BoardPlannerService();

  late final ConnectivityService _conn;
  late final SyncService _sync;

  final Set<int> highlightedTerms = {};

  int _amountCentsForTerm(int termIndex) {
    final termValue = widget.board.a1 + widget.board.d * (termIndex - 1);
    return termValue * widget.board.baseCents;
  }

  @override
  void initState() {
    super.initState();

    _sync = SyncService(db: widget.db);
    _conn = ConnectivityService();

    // sync inicial (não espera reconnect)
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _sync.syncBoard(widget.board.id);
    });

    // sync quando reconectar
    _conn.listen(
      onReconnect: () async {
        await _sync.syncBoard(widget.board.id);
      },
    );
  }

  @override
  void dispose() {
    _conn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final db = widget.db;
    final board = widget.board;
    final currentUserId = widget.currentUserId;

    final money = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return Scaffold(
      appBar: AppBar(title: Text(board.title)),
      body: StreamBuilder<List<TermMark>>(
        stream: db.watchActiveMarks(board.id),
        builder: (context, snapshot) {
          final marks = snapshot.data ?? const <TermMark>[];
          final markByIndex = <int, TermMark>{
            for (final m in marks) m.termIndex: m,
          };

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Erro no DB: ${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return LayoutBuilder(
            builder: (context, c) {
              final width = c.maxWidth;
              final crossAxisCount = width >= 900
                  ? 10
                  : width >= 600
                  ? 8
                  : 5;

              return StreamBuilder<Map<String, Participant>>(
                stream: db.watchParticipantsMap(board.id),
                builder: (context, partSnap) {
                  final pMap = partSnap.data ?? const <String, Participant>{};
                  String nameOf(String uid) => pMap[uid]?.displayName ?? uid;

                  return StreamBuilder<List<SalaryPlan>>(
                    stream: db.watchSalaryPlans(board.id),
                    builder: (context, salSnap) {
                      final plans = salSnap.data ?? const <SalaryPlan>[];

                      final summary = _planner.buildSummary(
                        board: board,
                        activeMarks: marks,
                        salaryPlans: plans,
                        participants: pMap.values.toList(),
                      );

                      return CustomScrollView(
                        slivers: [
                          SliverToBoxAdapter(
                            child: BoardInsightsHeader(
                              money: money,
                              goalCents: summary.goalCents,
                              depositedCents: summary.depositedCents,
                              budgetCents: summary.budgetCents,
                              monthsEstimate: summary.monthsEstimate,
                              remainingTerms: summary.remainingTerms,
                              maxRemainingTermIndex:
                                  summary.maxRemainingTermIndex,
                              maxRemainingTermCents:
                                  summary.maxRemainingTermCents,
                              riskTopKCents: summary.riskTopKCents,
                              suggestedHighTerms: summary.suggestedHighTerms,
                              perUser: summary.perUser,
                              onHighlightHighTerms: () {
                                setState(() {
                                  highlightedTerms
                                    ..clear()
                                    ..addAll(summary.suggestedHighTerms);
                                });
                                HapticFeedback.selectionClick();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Termos altos destacados no grid.',
                                    ),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              },
                              onAddSalary: () async {
                                await showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  showDragHandle: true,
                                  builder: (_) => SalaryPlanSheet(
                                    boardId: board.id,
                                    db: db,
                                  ),
                                );
                              },
                            ),
                          ),

                          SliverToBoxAdapter(
                            child: RecentMarks(
                              stream: db.watchActiveMarks(
                                board.id,
                              ), // o widget pode limitar internamente
                              money: money,
                              currentUserId: currentUserId,
                              nameOfUserId: nameOf,
                              onOpenMark: (m) async {
                                await showTermBottomSheet(
                                  context: context,
                                  db: db,
                                  board: board,
                                  termIndex: m.termIndex,
                                  mark: m,
                                  amountCents: m.amountCents,
                                  currentUserId: currentUserId,
                                  money: money,
                                  markedByLabel: nameOf(m.markedByUserId),
                                );
                              },
                              onViewAll: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => HistoryPage(
                                      db: db,
                                      board: board,
                                      currentUserId: currentUserId,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          const SliverToBoxAdapter(child: SizedBox(height: 8)),

                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                            sliver: SliverGrid(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: crossAxisCount,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                    childAspectRatio: 1,
                                  ),
                              delegate: SliverChildBuilderDelegate((
                                context,
                                i,
                              ) {
                                final termIndex = i + 1;
                                final mark = markByIndex[termIndex];
                                final isMarked = mark != null;
                                final isMine =
                                    isMarked &&
                                    mark.markedByUserId == currentUserId;
                                final isHighlighted = highlightedTerms.contains(
                                  termIndex,
                                );

                                return TermCell(
                                  index: termIndex,
                                  isMarked: isMarked,
                                  isMine: isMine,
                                  isHighlighted: isHighlighted,
                                  onTap: () async {
                                    if (isHighlighted) {
                                      setState(
                                        () =>
                                            highlightedTerms.remove(termIndex),
                                      );
                                    }
                                    final amount = _amountCentsForTerm(
                                      termIndex,
                                    );
                                    await showTermBottomSheet(
                                      context: context,
                                      db: db,
                                      board: board,
                                      termIndex: termIndex,
                                      mark: mark,
                                      amountCents: amount,
                                      currentUserId: currentUserId,
                                      money: money,
                                      markedByLabel: mark == null
                                          ? null
                                          : nameOf(mark.markedByUserId),
                                    );
                                  },
                                  onLongPress: () async {
                                    if (isHighlighted) {
                                      setState(
                                        () =>
                                            highlightedTerms.remove(termIndex),
                                      );
                                    }
                                    final amount = _amountCentsForTerm(
                                      termIndex,
                                    );
                                    await showTermBottomSheet(
                                      context: context,
                                      db: db,
                                      board: board,
                                      termIndex: termIndex,
                                      mark: mark,
                                      amountCents: amount,
                                      currentUserId: currentUserId,
                                      money: money,
                                      markedByLabel: mark == null
                                          ? null
                                          : nameOf(mark.markedByUserId),
                                    );
                                  },
                                );
                              }, childCount: board.n),
                            ),
                          ),
                        ],
                      );
                    },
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
