import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../application/services/local_session_service.dart';
import '../../../data/local/db/app_db.dart';
import '../session/choose_user_page.dart';

class SettingsPage extends StatelessWidget {
  final AppDb db;
  final LocalSessionService session;

  const SettingsPage({super.key, required this.db, required this.session});

  @override
  Widget build(BuildContext context) {
    final persona = session.persona; // 'me' | 'other'
    final who = persona == 'me' ? 'Você' : 'Esposa';

    final uid = Supabase.instance.client.auth.currentUser?.id;

    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Usuário atual'),
              subtitle: Text('$who${uid == null ? '' : '\nuid: $uid'}'),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            child: ListTile(
              leading: const Icon(Icons.swap_horiz),
              title: const Text('Trocar usuário'),
              subtitle: const Text('Escolher “Eu” ou “Esposa” novamente'),
              onTap: () async {
                // 1) desloga do supabase
                await Supabase.instance.client.auth.signOut();

                // 2) limpa persona local
                await session.setPersona('me');

                if (!context.mounted) return;

                final ok = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChooseUserPage(session: session),
                  ),
                );

                if (!context.mounted) return;
                if (ok == true) {
                  // volta pra tela anterior (geralmente Boards/SessionGate refazem)
                  Navigator.pop(context, true);
                }
              },
            ),
          ),

          const SizedBox(height: 10),

          Card(
            child: ListTile(
              leading: const Icon(Icons.delete_forever),
              title: const Text('Reset banco local (DEV)'),
              subtitle: const Text('Apaga tudo no SQLite para testes'),
              onTap: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Resetar banco local?'),
                    content: const Text(
                      'Isso vai apagar TODOS os boards, depósitos e salários deste aparelho.\n\nUse só em desenvolvimento.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('Cancelar'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Resetar'),
                      ),
                    ],
                  ),
                );

                if (confirm != true) return;

                await db.deleteLocalDatabaseFile();

                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Banco resetado. Reinicie o app.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
