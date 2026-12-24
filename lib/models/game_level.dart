import 'package:flutter/material.dart';

/// A difficulty level. Values preserved from the original level_page.dart.
class GameLevel {
  final String name;
  final int maxRange;
  final int maxAttempts;
  final int baseScore;
  final Color color;

  const GameLevel({
    required this.name,
    required this.maxRange,
    required this.maxAttempts,
    required this.baseScore,
    required this.color,
  });

  static const List<GameLevel> levels = [
    GameLevel(
      name: 'easy',
      maxRange: 10,
      maxAttempts: 10,
      baseScore: 10,
      color: Colors.greenAccent,
    ),
    GameLevel(
      name: 'medium',
      maxRange: 50,
      maxAttempts: 7,
      baseScore: 20,
      color: Colors.yellowAccent,
    ),
    GameLevel(
      name: 'hard',
      maxRange: 100,
      maxAttempts: 5,
      baseScore: 30,
      color: Colors.redAccent,
    ),
  ];

  /// Star rating (new): 3 stars for a fast win, 1 for a last-attempt win.
  int starsForAttempts(int attempts) {
    if (attempts <= (maxAttempts / 3).ceil()) return 3;
    if (attempts <= (maxAttempts * 2 / 3).ceil()) return 2;
    return 1;
  }

  /// Original scoring formula: baseScore minus one point per extra attempt.
  int scoreForAttempts(int attempts) {
    final score = baseScore - (attempts - 1);
    return score < 0 ? 0 : score;
  }
}
