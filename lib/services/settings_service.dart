import 'package:shared_preferences/shared_preferences.dart';

/// User settings: music, sound effects, animations (persisted).
class SettingsService {
  SettingsService._();

  static bool musicEnabled = true;
  static bool soundEnabled = true;
  static bool animationsEnabled = true;
  static String languageCode = 'ar';

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    musicEnabled = prefs.getBool('music_enabled') ?? true;
    soundEnabled = prefs.getBool('sound_enabled') ?? true;
    animationsEnabled = prefs.getBool('animations_enabled') ?? true;
    languageCode = prefs.getString('language_code') ?? 'ar';
  }

  static Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('music_enabled', musicEnabled);
    await prefs.setBool('sound_enabled', soundEnabled);
    await prefs.setBool('animations_enabled', animationsEnabled);
    await prefs.setString('language_code', languageCode);
  }
}
