import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/model/app_language.dart';

class LanguageController extends ChangeNotifier {
  final SharedPreferences _prefs;
  static LanguageController? _instance;
  static LanguageController get instance => _instance!;

  static void init(SharedPreferences prefs) {
    _instance = LanguageController._(prefs);
  }

  LanguageController._(this._prefs);

  static const String _languageKey = 'language';

  AppLanguage _currentLanguage = AppLanguage.uzbek;

  AppLanguage get currentLanguage => _currentLanguage;

  Future<void> loadLanguage() async {
    final savedLanguage = _prefs.getString(_languageKey);

    _currentLanguage = AppLanguage.values.firstWhere(
          (language) => language.name == savedLanguage,
      orElse: () => AppLanguage.uzbek,
    );

    notifyListeners();
  }

  Future<void> changeLanguage(AppLanguage language) async {
    _currentLanguage = language;

    await _prefs.setString(_languageKey, language.name);

    notifyListeners();
  }
}