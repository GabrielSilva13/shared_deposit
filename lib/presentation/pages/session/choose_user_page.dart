import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../application/services/local_session_service.dart';
import '../../../core/config/auth_config.dart';

class ChooseUserPage extends StatefulWidget {
  final LocalSessionService session;

  const ChooseUserPage({super.key, required this.session});

  @override
  State<ChooseUserPage> createState() => _ChooseUserPageState();
}

class _ChooseUserPageState extends State<ChooseUserPage> {
  String? _loadingPersona; // 'me' | 'other' | null

  Future<void> _loginPersona(String persona) async {
    setState(() => _loadingPersona = persona);
    try {
      final email = persona == 'me'
          ? AuthConfig.meEmail
          : AuthConfig.otherEmail;

      await Supabase.instance.client.auth.signInWithPassword(
        email: email,
        password: AuthConfig.password,
      );

      await widget.session.setPersona(persona);

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      // mensagem mais amigável (sem despejar stack inteiro)
      final msg =
          e.toString().contains('SocketException') ||
              e.toString().contains('Failed host lookup')
          ? 'Sem internet no momento. Você pode tentar novamente quando voltar.'
          : 'Falha no login. Verifique e tente de novo.';

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } finally {
      if (mounted) setState(() => _loadingPersona = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final scheme = t.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Quem está usando?')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text(
                'Para registrar corretamente “quem fez o quê”.',
                style: t.textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                'Depois dá pra trocar em Configurações.',
                style: t.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),

              _PersonaCard(
                title: 'Sou eu',
                subtitle: 'Registrar depósitos como você',
                icon: Icons.person,
                color: scheme.primaryContainer,
                foreground: scheme.onPrimaryContainer,
                loading: _loadingPersona == 'me',
                enabled: _loadingPersona == null,
                onTap: () => _loginPersona('me'),
              ),
              const SizedBox(height: 12),
              _PersonaCard(
                title: 'Sou a esposa',
                subtitle: 'Registrar depósitos como ela',
                icon: Icons.favorite,
                color: scheme.secondaryContainer,
                foreground: scheme.onSecondaryContainer,
                loading: _loadingPersona == 'other',
                enabled: _loadingPersona == null,
                onTap: () => _loginPersona('other'),
              ),

              const Spacer(),

              Text(
                'Dica: cada pessoa usa no próprio celular pra ficar certinho no histórico.',
                style: t.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PersonaCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color foreground;
  final bool loading;
  final bool enabled;
  final VoidCallback onTap;

  const _PersonaCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.foreground,
    required this.loading,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);

    return Opacity(
      opacity: enabled ? 1 : 0.65,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: enabled && !loading ? onTap : null,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: foreground.withOpacity(0.12),
                  child: Icon(icon, color: foreground),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: t.textTheme.titleMedium?.copyWith(
                          color: foreground,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: t.textTheme.bodyMedium?.copyWith(
                          color: foreground.withOpacity(0.85),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                if (loading)
                  SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: foreground,
                    ),
                  )
                else
                  Icon(Icons.chevron_right, color: foreground),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
