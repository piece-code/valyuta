import 'dart:ui';

enum AppLanguage {
  english(Locale('en'), 'English'),
  uzbek(Locale('uz'), "O'zbekcha"),
  uzbekCyrillic(Locale.fromSubtags(
    languageCode: 'uz',
    scriptCode: 'Cyrl',
  ), 'Ўзбекча'),
  russian(Locale('ru'), 'Русский');

  final Locale locale;
  final String title;

  const AppLanguage(this.locale, this.title);
}
