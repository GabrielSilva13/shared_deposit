import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalSessionService {
  LocalSessionService(this.prefs) {
    _persona.value = prefs.getString(_kPersona) ?? 'me';
  }

  final SharedPreferences prefs;

  static const _kPersona = 'persona';

  // reativo
  final ValueNotifier<String> _persona = ValueNotifier<String>('me');
  ValueListenable<String> get personaListenable => _persona;

  String get persona => _persona.value;

  Future<void> setPersona(String value) async {
    _persona.value = value;
    await prefs.setString(_kPersona, value);
  }
}
