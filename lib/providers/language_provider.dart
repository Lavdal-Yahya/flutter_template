import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'shared_preferences_provider.dart';

// Language notifier to manage current language
class LanguageNotifier extends StateNotifier<Locale> {
  final SharedPreferences _prefs;
  static const String _languageKey = 'selected_language';

  LanguageNotifier(this._prefs) : super(const Locale('en')) {
    _loadLanguage();
  }

  void _loadLanguage() {
    final languageCode = _prefs.getString(_languageKey) ?? 'en';
    state = Locale(languageCode);
  }

  Future<void> setLanguage(String languageCode) async {
    await _prefs.setString(_languageKey, languageCode);
    state = Locale(languageCode);
  }

  String get currentLanguageCode => state.languageCode;
}

// Provider for language notifier
final languageNotifierProvider = StateNotifierProvider<LanguageNotifier, Locale>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LanguageNotifier(prefs);
});
