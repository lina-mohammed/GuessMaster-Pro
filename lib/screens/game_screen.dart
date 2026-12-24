import 'dart:math';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/app_localizations_x.dart';

import '../services/settings_service.dart';

import '../widgets/page_transitions.dart';

import '../models/game_level.dart';
import '../services/audio_manager.dart';
import '../theme/app_theme.dart';
import '../widgets/detective_mascot.dart';
import '../widgets/mute_button.dart';
import '../widgets/number_keypad.dart';
import '../widgets/responsive_container.dart';
import 'lose_screen.dart';
import 'win_screen.dart';

/// Core gameplay: guessing, hints, hearts, history, keypad.
class GameScreen extends StatefulWidget {
  final GameLevel level;
  const GameScreen({super.key, required this.level});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  late final int _targetNumber;
  int _currentAttempts = 0;
  String? _feedbackMessage;
  final List<int> _guessHistory = [];
  late final AnimationController _shakeController;

  GameLevel get level => widget.level;

  @override
  void initState() {
    super.initState();
    _targetNumber = Random().nextInt(level.maxRange) + 1;
    AudioManager.initMusic();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  void _checkGuess() {
    final userGuess = int.tryParse(_controller.text.trim());
    if (userGuess == null) {
      setState(() => _feedbackMessage = AppLocalizations.of(context)!.enterValidNumber);
      return;
    }
    // Enhancement (approved): out-of-range guesses show feedback and
    // do not consume an attempt.
    if (userGuess < 1 || userGuess > level.maxRange) {
      setState(() => _feedbackMessage =
          AppLocalizations.of(context)!.pickBetween(level.maxRange));
      return;
    }
    _guessHistory.add(userGuess);

    _controller.clear();
    setState(() => _currentAttempts++);

    if (userGuess == _targetNumber) {
      AudioManager.playSFX('correct-answer.wav');
      Navigator.pushReplacement(
        context,
        fadeSlideRoute(WinScreen(
            score: level.scoreForAttempts(_currentAttempts),
            attempts: _currentAttempts,
            level: level,
          ),
        ),
      );
    } else if (_currentAttempts >= level.maxAttempts) {
      AudioManager.playSFX('wrong-answer.wav');
      Navigator.pushReplacement(
        context,
        fadeSlideRoute(LoseScreen(correctNumber: _targetNumber, level: level),
        ),
      );
    } else {
      AudioManager.playSFX('wrong-answer.wav');
      if (!(MediaQuery.disableAnimationsOf(context) || !SettingsService.animationsEnabled)) {
        _shakeController.forward(from: 0);
      }
      // New: proximity ("hot/cold") feedback alongside direction hint.
      final distance = (userGuess - _targetNumber).abs();
      final ratio = distance / level.maxRange;
      final proximity = ratio <= 0.05
          ? AppLocalizations.of(context)!.hot
          : ratio <= 0.15
              ? AppLocalizations.of(context)!.warm
              : ratio <= 0.35
                  ? AppLocalizations.of(context)!.cold
                  : AppLocalizations.of(context)!.veryCold;
      setState(() {
        _feedbackMessage = userGuess < _targetNumber
            ? AppLocalizations.of(context)!.secretHigher(proximity)
            : AppLocalizations.of(context)!.secretLower(proximity);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: level.color.withValues(alpha: 0.05),
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.guessChallenge),
        centerTitle: true,
        backgroundColor: level.color,
        actions: const [MuteButton()],
      ),
      body: ResponsiveContainer(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const DetectiveMascot(mood: MascotMood.thinking, size: 90),
              _InfoCard(
                attempts: _currentAttempts,
                maxAttempts: level.maxAttempts,
                levelName: level.name,
              ),
              const SizedBox(height: 16),
              // Enhancement: remaining attempts indicator.
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < level.maxAttempts; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: AnimatedScale(
                        scale: i < level.maxAttempts - _currentAttempts ? 1.0 : 0.8,
                        duration: const Duration(milliseconds: 300),
                        child: Icon(
                        i < level.maxAttempts - _currentAttempts
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: level.color.darken(),
                        size: 20,
                        ),
                      ),
                    ),
                ],
              ),
              if (_guessHistory.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: [
                    for (final guess in _guessHistory)
                      Chip(
                        label: Text('$guess'),
                        avatar: Icon(
                          guess < _targetNumber
                              ? Icons.arrow_upward
                              : guess > _targetNumber
                                  ? Icons.arrow_downward
                                  : Icons.check,
                          size: 16,
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 24),
              Text(
                AppLocalizations.of(context)!.guessBetween(level.maxRange),
                textAlign: TextAlign.center,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                autofocus: true,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
                decoration: InputDecoration(
                  hintText: '?',
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: level.color, width: 2),
                  ),
                ),
                onSubmitted: (_) => _checkGuess(),
              ),
              const SizedBox(height: 30),
              AnimatedBuilder(
                animation: _shakeController,
                builder: (context, child) {
                  final t = _shakeController.value;
                  final offset = (t == 0 || t == 1)
                      ? 0.0
                      : (1 - t) * 12 * (t * 6 % 2 < 1 ? 1 : -1);
                  return Transform.translate(
                      offset: Offset(offset, 0), child: child);
                },
                child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  _feedbackMessage ?? AppLocalizations.of(context)!.guessSecret,
                  key: ValueKey(_feedbackMessage),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    color: level.color.darken(),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ),
              const SizedBox(height: 24),
              NumberKeypad(
                color: level.color,
                onDigit: (d) {
                  if (_controller.text.length < 3) {
                    setState(() => _controller.text += d);
                  }
                },
                onBackspace: () {
                  final text = _controller.text;
                  if (text.isNotEmpty) {
                    setState(() =>
                        _controller.text = text.substring(0, text.length - 1));
                  }
                },
                onSubmit: _checkGuess,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: level.color,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                ),
                onPressed: _checkGuess,
                child: Text(
                  AppLocalizations.of(context)!.check,
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.black87,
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

class _InfoCard extends StatelessWidget {
  final int attempts;
  final int maxAttempts;
  final String levelName;
  const _InfoCard({
    required this.attempts,
    required this.maxAttempts,
    required this.levelName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatColumn(label: AppLocalizations.of(context)!.attemptsLabel, value: '$attempts / $maxAttempts'),
          Container(width: 1, height: 40, color: Colors.grey[300]),
          _StatColumn(label: AppLocalizations.of(context)!.levelLabel, value: AppLocalizations.of(context)!.levelName(levelName)),
        ],
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;
  const _StatColumn({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        const SizedBox(height: 5),
        Text(value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }
}
