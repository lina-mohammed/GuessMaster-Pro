import 'package:shared_preferences/shared_preferences.dart';

class ScoreService {
  static const String _key = 'high_score';

  // حفظ أعلى نتيجة محلياً
  static Future<void> saveHighScore(int newScore) async {
    final prefs = await SharedPreferences.getInstance();
    int currentHighScore = prefs.getInt(_key) ?? 0;
    if (newScore > currentHighScore) {
      await prefs.setInt(_key, newScore);
    }
  }

  // استرجاع أعلى نتيجة
  static Future<int> getHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_key) ?? 0;
  }
}