import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../application/services/local_session_service.dart';
import '../../../application/services/sync/board_sync_service.dart';
import '../../../data/local/db/app_db.dart';
import '../boards/boards_page.dart';
import 'choose_user_page.dart';

class SessionGate extends StatefulWidget {
  final AppDb db;
  final LocalSessionService session;

  const SessionGate({super.key, required this.db, required this.session});

  @override
  State<SessionGate> createState() => _SessionGateState();
}

class _SessionGateState extends State<SessionGate> {
  late final Stream<AuthState> _authStream;

  Future<void>? _pullFuture;
  String? _pulledForUserId;

  @override
  void initState() {
    super.initState();
    _authStream = Supabase.instance.client.auth.onAuthStateChange;
  }

  Future<void> _ensurePulled() async {
    final boardSync = BoardSyncService(db: widget.db);
    await boardSync.pullMyBoards();

    // marks sincronizam quando abrir o board (BoardDetailPage) ou ao marcar/desfazer
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: _authStream,
      builder: (context, snap) {
        final user = Supabase.instance.client.auth.currentUser;

        if (snap.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Não logado -> escolher (que faz login)
        if (user == null) {
          _pullFuture = null;
          _pulledForUserId = null;
          return ChooseUserPage(session: widget.session);
        }

        // Logado -> puxa boards 1x por usuário
        if (_pulledForUserId != user.id) {
          _pulledForUserId = user.id;
          _pullFuture = _ensurePulled();
        }

        return FutureBuilder<void>(
          future: _pullFuture,
          builder: (context, f) {
            if (f.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            // Mesmo se falhar pull, entra no app (offline-first)
            return BoardsPage(
              db: widget.db,
              currentUserId: user.id,
              session: widget.session,
            );
          },
        );
      },
    );
  }
}
