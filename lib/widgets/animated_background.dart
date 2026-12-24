import 'package:flutter/material.dart';

import '../services/settings_service.dart';

/// Subtle animated gradient background. Respects reduced-motion:
/// when animations are disabled it renders a static gradient.
class AnimatedBackground extends StatefulWidget {
  final Widget child;
  final List<Color> colors;
  const AnimatedBackground({
    super.key,
    required this.child,
    this.colors = const [Color(0xFFF3E5F5), Color(0xFFE1F5FE)],
  });

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if ((MediaQuery.disableAnimationsOf(context) || !SettingsService.animationsEnabled)) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: widget.colors,
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: widget.child,
      );
    }
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.colors,
              begin: Alignment(-1 + t, -1),
              end: Alignment(1 - t, 1),
            ),
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
