import 'package:flutter_dotenv/flutter_dotenv.dart';

class AuthConfig {
  static String get password => _required('AUTH_PASSWORD');

  static String get meEmail => _required('AUTH_ME_EMAIL');
  static String get otherEmail => _required('AUTH_OTHER_EMAIL');

  static String _required(String key) {
    final value = dotenv.env[key];
    if (value == null || value.isEmpty) {
      throw StateError(
        'Variável de ambiente ausente: $key. '
        'Crie um arquivo .env na raiz baseado no .env.example.',
      );
    }
    return value;
  }
}

class AuthConfigKeys {
  // Mantém se você usa em SharedPreferences/Storage
  static const String password = 'password';
  static const String meEmail = 'meEmail';
  static const String otherEmail = 'otherEmail';
}
