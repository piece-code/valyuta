import 'package:shared_preferences/shared_preferences.dart';
import 'package:valyuta/data/model/app_language.dart';

class AppPref {
  AppPref._(this._prefs);

  static AppPref? _instance;
  final SharedPreferences _prefs;

  static Future<void> init() async {
    _instance ??= AppPref._(await SharedPreferences.getInstance());
  }

  static AppPref getInstance() {
    return _instance!;
  }

  // language
  AppLanguage get currentLanguage {
    return switch(_prefs.getString(_language)){
      'uzbek' => AppLanguage.uzbek,
      'russian' => AppLanguage.russian,
      'english' => AppLanguage.english,
      'uzbekCyrillic' => AppLanguage.uzbekCyrillic,
      _ => AppLanguage.uzbek
    };
  }

  Future<void> setLanguage(AppLanguage language) async {
    await _prefs.setString(_language, language.name);
  }

  static const _language = 'language';
}
