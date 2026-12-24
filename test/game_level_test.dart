import 'package:flutter_test/flutter_test.dart';
import 'package:game_of_guss/models/game_level.dart';

void main() {
  group('GameLevel', () {
    test('levels preserve original ranges, attempts, and base scores', () {
      expect(GameLevel.levels.length, 3);
      expect(GameLevel.levels[0].maxRange, 10);
      expect(GameLevel.levels[0].maxAttempts, 10);
      expect(GameLevel.levels[0].baseScore, 10);
      expect(GameLevel.levels[1].maxRange, 50);
      expect(GameLevel.levels[1].maxAttempts, 7);
      expect(GameLevel.levels[1].baseScore, 20);
      expect(GameLevel.levels[2].maxRange, 100);
      expect(GameLevel.levels[2].maxAttempts, 5);
      expect(GameLevel.levels[2].baseScore, 30);
    });

    test('scoring formula: base minus one per extra attempt, floor 0', () {
      final easy = GameLevel.levels[0];
      expect(easy.scoreForAttempts(1), 10);
      expect(easy.scoreForAttempts(3), 8);
      expect(easy.scoreForAttempts(10), 1);
      expect(easy.scoreForAttempts(99), 0);
    });
    test('star rating rewards fast wins', () {
      final easy = GameLevel.levels[0];
      expect(easy.starsForAttempts(1), 3);
      expect(easy.starsForAttempts(4), 3);
      expect(easy.starsForAttempts(7), 2);
      expect(easy.starsForAttempts(10), 1);
    });
  });
}
