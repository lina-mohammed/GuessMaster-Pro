import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

import '../services/settings_service.dart';

import '../widgets/animated_background.dart';
import '../widgets/page_transitions.dart';
import 'home_screen.dart';

/// Animated splash: logo scales/fades in, then transitions to Home.
/// Skips quickly when reduced motion is enabled.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 1600), _goHome);
  }

  void _goHome() {
    if (!mounted) return;
    Navigator.pushReplacement(context, fadeSlideRoute(const HomeScreen()));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = (MediaQuery.disableAnimationsOf(context) || !SettingsService.animationsEnabled);
    return Scaffold(
      body: AnimatedBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: reduceMotion
                    ? const AlwaysStoppedAnimation(1)
                    : _scale,
                child: const Text('🎯', style: TextStyle(fontSize: 100)),
              ),
              const SizedBox(height: 20),
              FadeTransition(
                opacity: reduceMotion
                    ? const AlwaysStoppedAnimation(1)
                    : _fade,
                child: Text(
                  AppLocalizations.of(context)!.appTitle,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(color: Colors.purple),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
