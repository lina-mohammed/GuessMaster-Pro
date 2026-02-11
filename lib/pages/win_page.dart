import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'audio_manager.dart';
import 'score_service.dart';
import 'home_page.dart';

class WinPage extends StatefulWidget {
  final int score, attempts;
  const WinPage({super.key, required this.score, required this.attempts});

  @override
  State<WinPage> createState() => _WinPageState();
}

class _WinPageState extends State<WinPage> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _confettiController.play();
    
    // تشغيل موسيقى الفوز الاحتفالية
    AudioManager.playSFX('fanfare.mp3');
    
    // حفظ النتيجة في الذاكرة الدائمة
    ScoreService.saveHighScore(widget.score);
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
              gradient: LinearGradient(colors: [Colors.white, Color(0xFFE1F5FE)], begin: Alignment.topCenter),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, size: 100, color: Colors.amber),
              const Text('إنجاز عظيم!', style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
              const SizedBox(height: 10),
              Text('لقد فزت بـ ${widget.score} نقطة', style: const TextStyle(fontSize: 24)),
              Text('خلال ${widget.attempts} محاولات', style: const TextStyle(fontSize: 18, color: Colors.grey)),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.replay),
                label: const Text('لعب مرة أخرى'),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage())),
              ),
            ],
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            colors:  [Colors.grey , Colors.blue, Colors.pink, Colors.green],
          ),
        ],
      ),
    );
  }
}