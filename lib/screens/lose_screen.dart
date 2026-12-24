import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

import '../widgets/page_transitions.dart';

import '../models/game_level.dart';
import '../services/audio_manager.dart';
import '../services/stats_service.dart';
import '../widgets/detective_mascot.dart';
import 'game_screen.dart';
import 'home_screen.dart';

/// Reconstructed screen (original lose_page.dart was lost), styled
/// consistently with WinScreen.
class LoseScreen extends StatefulWidget {
  final int correctNumber;
  final GameLevel level;
  const LoseScreen({super.key, required this.correctNumber, required this.level});

  @override
  State<LoseScreen> createState() => _LoseScreenState();
}

class _LoseScreenState extends State<LoseScreen> {
  @override
  void initState() {
    super.initState();
    StatsService.recordLoss();
    AudioManager.playSFX('lose.wav');
  }

  @override
  Widget build(BuildContext context) {
    final correctNumber = widget.correctNumber;
    final level = widget.level;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFFFEBEE)],
            begin: Alignment.topCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const DetectiveMascot(mood: MascotMood.sad, size: 150),
              Text(
                AppLocalizations.of(context)!.outOfAttempts,
                style: const TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.redAccent,
                ),
              ),
              const SizedBox(height: 10),
              Text(AppLocalizations.of(context)!.correctWas(correctNumber),
                  style: const TextStyle(fontSize: 24)),
              Text(
                AppLocalizations.of(context)!.tryAgainEncouragement,
                style: const TextStyle(fontSize: 18, color: Colors.grey),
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
                  fadeSlideRoute(GameScreen(level: level)),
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
        ),
      ),
    );
  }
}
