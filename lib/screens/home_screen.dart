import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/locale_controller.dart';

import '../widgets/page_transitions.dart';

import '../services/audio_manager.dart';
import '../services/score_service.dart';
import '../theme/app_theme.dart';
import '../services/settings_service.dart';
import '../widgets/detective_mascot.dart';
import '../widgets/mute_button.dart';
import '../widgets/page_transitions.dart';
import '../widgets/responsive_container.dart';
import 'level_screen.dart';
import 'settings_screen.dart';

/// Landing screen: mascot, best score, language toggle, start button.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _highScore = 0;

  @override
  void initState() {
    super.initState();
    AudioManager.initMusic();
    _loadHighScore();
  }

  Future<void> _loadHighScore() async {
    final score = await ScoreService.getHighScore();
    if (mounted) setState(() => _highScore = score);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: AppTheme.homeBackground,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          TextButton(
            onPressed: () async {
              final next = LocaleController.locale.value.languageCode == 'ar'
                  ? 'en'
                  : 'ar';
              LocaleController.locale.value = Locale(next);
              SettingsService.languageCode = next;
              await SettingsService.save();
            },
            child: Text(
              LocaleController.locale.value.languageCode == 'ar'
                  ? '🌐 EN'
                  : '🌐 AR',
              style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.purple),
            onPressed: () => Navigator.push(
                context, fadeSlideRoute(const SettingsScreen())),
          ),
          const MuteButton(color: Colors.purple),
        ],
      ),
      body: ResponsiveContainer(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const DetectiveMascot(mood: MascotMood.idle, size: 160),
              const SizedBox(height: 20),
              Text(
                AppLocalizations.of(context)!.appTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: screenWidth > 600 ? 40 : screenWidth * 0.08,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                AppLocalizations.of(context)!.homeSubtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
              // Enhancement: high score was saved but never displayed.
              if (_highScore > 0) ...[
                const SizedBox(height: 16),
                Chip(
                  avatar: const Icon(Icons.emoji_events, color: Colors.amber),
                  label: Text(AppLocalizations.of(context)!.bestScore(_highScore)),
                ),
              ],
              const SizedBox(height: 60),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  minimumSize: const Size(double.infinity, 65),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 8,
                ),
                onPressed: () {
                  AudioManager.initMusic();
                  Navigator.push(
                    context,
                    fadeSlideRoute(const LevelScreen()),
                  ).then((_) => _loadHighScore());
                },
                child: Text(
                  AppLocalizations.of(context)!.startChallenge,
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
