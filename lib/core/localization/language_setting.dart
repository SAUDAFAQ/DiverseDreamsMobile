enum SupportedLanguage { english, turkish, german }

class LanguageSettings {
  static final LanguageSettings _instance = LanguageSettings._internal();

  factory LanguageSettings() => _instance;

  LanguageSettings._internal();

  SupportedLanguage currentLanguage = SupportedLanguage.english;
}
