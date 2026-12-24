import 'package:shared_preferences/shared_preferences.dart';

/// Win streak and games-played statistics (new progression feature).
class StatsService {
  StatsService._();

  static const String _streakKey = 'win_streak';
  static const String _bestStreakKey = 'best_win_streak';
  static const String _gamesKey = 'games_played';
  static const String _winsKey = 'games_won';

  static Future<int> recordWin() async {
    final prefs = await SharedPreferences.getInstance();
    final streak = (prefs.getInt(_streakKey) ?? 0) + 1;
    await prefs.setInt(_streakKey, streak);
    if (streak > (prefs.getInt(_bestStreakKey) ?? 0)) {
      await prefs.setInt(_bestStreakKey, streak);
    }
    await prefs.setInt(_gamesKey, (prefs.getInt(_gamesKey) ?? 0) + 1);
    await prefs.setInt(_winsKey, (prefs.getInt(_winsKey) ?? 0) + 1);
    return streak;
  }

  static Future<void> recordLoss() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_streakKey, 0);
    await prefs.setInt(_gamesKey, (prefs.getInt(_gamesKey) ?? 0) + 1);
  }

  static Future<int> getStreak() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_streakKey) ?? 0;
  }
}
