import 'dart:math';

import 'package:flutter/material.dart';

import '../services/settings_service.dart';

enum MascotMood { idle, happy, sad, celebrate, thinking }

/// Original detective mascot drawn entirely with vector shapes
/// (CustomPainter) — no external or copyrighted artwork.
/// Idle bobbing + blinking; celebrate jumps; sad droops.
class DetectiveMascot extends StatefulWidget {
  final MascotMood mood;
  final double size;
  const DetectiveMascot({
    super.key,
    this.mood = MascotMood.idle,
    this.size = 140,
  });

  @override
  State<DetectiveMascot> createState() => _DetectiveMascotState();
}

class _DetectiveMascotState extends State<DetectiveMascot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = (MediaQuery.disableAnimationsOf(context) || !SettingsService.animationsEnabled);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = reduceMotion ? 0.5 : _controller.value;
        final jump = widget.mood == MascotMood.celebrate
            ? -18 * sin(t * pi)
            : widget.mood == MascotMood.sad
                ? 4.0
                : -6 * sin(t * pi);
        final blink = !reduceMotion && t > 0.92;
        return Transform.translate(
          offset: Offset(0, jump),
          child: CustomPaint(
            size: Size(widget.size, widget.size),
            painter: _MascotPainter(mood: widget.mood, blink: blink, wave: t),
          ),
        );
      },
    );
  }
}

class _MascotPainter extends CustomPainter {
  final MascotMood mood;
  final bool blink;
  final double wave;
  _MascotPainter({required this.mood, required this.blink, required this.wave});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final face = Paint()..color = const Color(0xFFFFE0B2);
    final purple = Paint()..color = Colors.purple;
    final dark = Paint()..color = Colors.black87;
    final cheek = Paint()..color = const Color(0xFFFFAB91);

    // Body / coat
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.25, h * 0.68, w * 0.5, h * 0.3),
        Radius.circular(w * 0.12),
      ),
      purple,
    );
    // Face
    canvas.drawCircle(Offset(w / 2, h * 0.45), w * 0.3, face);
    // Cheeks
    canvas.drawCircle(Offset(w * 0.32, h * 0.55), w * 0.06, cheek);
    canvas.drawCircle(Offset(w * 0.68, h * 0.55), w * 0.06, cheek);
    // Detective hat
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.2, w * 0.64, h * 0.09),
        Radius.circular(w * 0.05),
      ),
      Paint()..color = const Color(0xFF6A1B9A),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.3, h * 0.05, w * 0.4, h * 0.18),
        Radius.circular(w * 0.08),
      ),
      Paint()..color = const Color(0xFF8E24AA),
    );
    // Eyes (blink = lines)
    final eyeY = h * 0.45;
    if (blink || mood == MascotMood.celebrate) {
      final p = Paint()
        ..color = Colors.black87
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke;
      canvas.drawArc(Rect.fromLTWH(w * 0.34, eyeY - 6, w * 0.12, 12), 0, pi, false, p);
      canvas.drawArc(Rect.fromLTWH(w * 0.54, eyeY - 6, w * 0.12, 12), 0, pi, false, p);
    } else {
      canvas.drawCircle(Offset(w * 0.4, eyeY), w * 0.035, dark);
      canvas.drawCircle(Offset(w * 0.6, eyeY), w * 0.035, dark);
    }
    // Mouth by mood
    final mouth = Paint()
      ..color = Colors.black87
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final mouthRect = Rect.fromLTWH(w * 0.4, h * 0.52, w * 0.2, h * 0.14);
    switch (mood) {
      case MascotMood.happy:
      case MascotMood.celebrate:
        canvas.drawArc(mouthRect, 0.15 * pi, 0.7 * pi, false, mouth);
        break;
      case MascotMood.sad:
        canvas.drawArc(
          Rect.fromLTWH(w * 0.4, h * 0.6, w * 0.2, h * 0.14),
          1.15 * pi,
          0.7 * pi,
          false,
          mouth,
        );
        break;
      case MascotMood.thinking:
        canvas.drawCircle(Offset(w / 2, h * 0.6), w * 0.03, mouth);
        break;
      case MascotMood.idle:
        canvas.drawArc(mouthRect, 0.25 * pi, 0.5 * pi, false, mouth);
        break;
    }
    // Magnifying glass (waving arm angle varies with wave)
    final angle = -0.4 + wave * 0.3;
    final hand = Offset(w * 0.78, h * 0.72);
    final glassCenter = hand + Offset(cos(angle) * w * 0.16, sin(angle) * w * 0.16 - w * 0.08);
    canvas.drawLine(
      hand,
      glassCenter,
      Paint()
        ..color = const Color(0xFF6D4C41)
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
      glassCenter,
      w * 0.13,
      Paint()
        ..color = const Color(0xFFB3E5FC).withValues(alpha: 0.55),
    );
    canvas.drawCircle(
      glassCenter,
      w * 0.13,
      Paint()
        ..color = Colors.purple
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );
    // Question mark inside glass
    final tp = TextPainter(
      text: const TextSpan(
        text: '?',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.purple,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, glassCenter - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_MascotPainter old) =>
      old.mood != mood || old.blink != blink || old.wave != wave;
}
