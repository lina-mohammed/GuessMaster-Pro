import 'package:shared_preferences/shared_preferences.dart';

/// Persists high scores locally. Original overall high score preserved;
/// per-level high scores are an enhancement.
class ScoreService {
  ScoreService._();

  static const String _key = 'high_score';
  static String _levelKey(String levelName) => 'high_score_$levelName';

  static Future<void> saveHighScore(int newScore) async {
    final prefs = await SharedPreferences.getInstance();
    final currentHighScore = prefs.getInt(_key) ?? 0;
    if (newScore > currentHighScore) {
      await prefs.setInt(_key, newScore);
    }
  }

  static Future<int> getHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_key) ?? 0;
  }

  static Future<void> saveLevelHighScore(String levelName, int score) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _levelKey(levelName);
    if (score > (prefs.getInt(key) ?? 0)) {
      await prefs.setInt(key, score);
    }
  }

  static Future<int> getLevelHighScore(String levelName) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_levelKey(levelName)) ?? 0;
  }
}
