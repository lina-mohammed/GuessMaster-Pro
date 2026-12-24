import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

import '../widgets/page_transitions.dart';

import '../models/game_level.dart';
import '../services/audio_manager.dart';
import '../services/score_service.dart';
import '../services/stats_service.dart';
import '../widgets/detective_mascot.dart';
import 'game_screen.dart';
import 'home_screen.dart';

/// Victory celebration: stars, confetti, score, streak.
class WinScreen extends StatefulWidget {
  final int score;
  final int attempts;
  final GameLevel level;
  const WinScreen({super.key, required this.score, required this.attempts, required this.level});

  @override
  State<WinScreen> createState() => _WinScreenState();
}

class _WinScreenState extends State<WinScreen> {
  late final ConfettiController _confettiController;
  int _streak = 0;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
    _confettiController.play();
    AudioManager.playSFX('fanfare.wav');
    Future.delayed(const Duration(milliseconds: 600),
        () => AudioManager.playSFX('star.wav'));
    ScoreService.saveHighScore(widget.score);
ScoreService.saveLevelHighScore(widget.level.name, widget.score);
    StatsService.recordWin().then((streak) {
      if (mounted) setState(() => _streak = streak);
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.white, Color(0xFFE1F5FE)],
                begin: Alignment.topCenter,
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const DetectiveMascot(mood: MascotMood.celebrate, size: 150),
              Text(
                AppLocalizations.of(context)!.youWon,
                style: const TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 10),
              Text(AppLocalizations.of(context)!.yourScore(widget.score),
                  style: const TextStyle(fontSize: 24)),
              Text(
                AppLocalizations.of(context)!.attemptsCount(widget.attempts),
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < 3; i++)
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: Duration(milliseconds: 500 + i * 250),
                      curve: Curves.elasticOut,
                      builder: (context, value, child) =>
                          Transform.scale(scale: value, child: child),
                      child: Icon(
                        i < widget.level.starsForAttempts(widget.attempts)
                            ? Icons.star
                            : Icons.star_border,
                        color: Colors.amber,
                        size: 44,
                      ),
                    ),
                ],
              ),
              if (_streak > 1)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(AppLocalizations.of(context)!.winStreak(_streak),
                      style: const TextStyle(fontSize: 18)),
                ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.replay),
                label: Text(AppLocalizations.of(context)!.playAgain),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                onPressed: () => Navigator.pushReplacement(
                  context,
                  fadeSlideRoute(GameScreen(level: widget.level)),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  fadeSlideRoute(const HomeScreen()),
                ),
                child: Text(AppLocalizations.of(context)!.backHome),
              ),
            ],
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            colors: const [Colors.grey, Colors.blue, Colors.pink, Colors.green],
          ),
        ],
      ),
    );
  }
}
