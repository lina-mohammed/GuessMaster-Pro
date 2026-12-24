import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/app_localizations_x.dart';

import '../widgets/page_transitions.dart';

import '../models/game_level.dart';
import '../services/audio_manager.dart';
import '../widgets/mute_button.dart';
import 'game_screen.dart';

/// Difficulty selection; each level shows range and attempt count.
class LevelScreen extends StatelessWidget {
  const LevelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: Colors.purple[50],
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.chooseLevel),
        centerTitle: true,
        actions: const [
          MuteButton(color: Colors.purple),
          SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.1,
              vertical: 24,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.layers_outlined,
                    size: 80, color: Colors.purple),
                const SizedBox(height: 30),
                for (final level in GameLevel.levels) ...[
                  _LevelButton(level: level),
                  const SizedBox(height: 20),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LevelButton extends StatelessWidget {
  final GameLevel level;
  const _LevelButton({required this.level});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 65,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: level.color,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: () {
          AudioManager.playSFX('click_sound.wav');
          Navigator.push(
            context,
            fadeSlideRoute(GameScreen(level: level)),
          );
        },
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
          '${AppLocalizations.of(context)!.levelName(level.name)}  •  1-${level.maxRange}  •  ${AppLocalizations.of(context)!.attempts(level.maxAttempts)}',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          ),
        ),
      ),
    );
  }
}
