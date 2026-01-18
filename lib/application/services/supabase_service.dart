import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _client;

  SupabaseService() : _client = Supabase.instance.client;

  // Verifica se está autenticado
  bool get isAuthenticated => _client.auth.currentSession != null;

  // Obtém o ID do usuário atual
  String? get currentUserId => _client.auth.currentUser?.id;

  // Insere um board com autenticação
  Future<void> insertBoard(Map<String, dynamic> data) async {
    if (!isAuthenticated) {
      throw Exception('Usuário não autenticado');
    }

    await _client.from('boards').insert(data);
  }

  // Método de login
  Future<void> signInWithEmail(String email, String password) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw Exception('Falha no login');
    }
  }

  // Método de logout
  Future<void> signOut() async {
    await _client.auth.signOut();
  }
}
