import 'app_localizations.dart';

/// Convenience helpers over generated AppLocalizations.
/// Contains no translation strings; values come from ARB keys.
extension AppLocalizationsX on AppLocalizations {
  bool get isArabic => localeName == 'ar';

  String levelName(String key) {
    switch (key) {
      case 'easy':
        return levelEasy;
      case 'medium':
        return levelMedium;
      case 'hard':
        return levelHard;
      default:
        return key;
    }
  }
}
