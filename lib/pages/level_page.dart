import 'package:flutter/material.dart';
import 'game_page.dart';
import 'audio_manager.dart'; // تأكد من استيراد مدير الصوت

class LevelPage extends StatefulWidget {
  const LevelPage({super.key});

  @override
  State<LevelPage> createState() => _LevelPageState();
}

class _LevelPageState extends State<LevelPage> {
  @override
  Widget build(BuildContext context) {
    // جلب أبعاد الشاشة لجعل التصميم مرناً
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.purple[50],
      appBar: AppBar(
        title: const Text('اختر المستوى 🎮'),
        centerTitle: true,
        actions: [
          // زر التحكم في الموسيقى يظهر في كل الصفحات لراحة المستخدم
          IconButton(
            icon: Icon(
              AudioManager.isMuted ? Icons.volume_off : Icons.volume_up,
              color: Colors.purple,
            ),
            onPressed: () {
              setState(() {
                AudioManager.toggleMusic();
              });
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          // استخدام SingleChildScrollView لمنع مشاكل العرض في الشاشات الصغيرة جداً
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.1, // هوامش جانبية نسبية (10%)
              vertical: 24,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.layers_outlined, size: 80, color: Colors.purple),
                const SizedBox(height: 30),
                LevelButton(
                  level: 'سهل',
                  maxRange: 10,
                  maxAttempts: 10,
                  baseScore: 10,
                  color: Colors.greenAccent,
                ),
                const SizedBox(height: 20),
                LevelButton(
                  level: 'متوسط',
                  maxRange: 50,
                  maxAttempts: 7,
                  baseScore: 20,
                  color: Colors.yellowAccent,
                ),
                const SizedBox(height: 20),
                LevelButton(
                  level: 'صعب',
                  maxRange: 100,
                  maxAttempts: 5,
                  baseScore: 30,
                  color: Colors.redAccent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LevelButton extends StatelessWidget {
  final String level;
  final int maxRange;
  final int maxAttempts;
  final int baseScore;
  final Color color;

  const LevelButton({
    super.key,
    required this.level,
    required this.maxRange,
    required this.maxAttempts,
    required this.baseScore,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // يأخذ العرض المتاح بناءً على الـ Padding في الأب
      height: 65, // زيادة الارتفاع قليلاً لشكل أكثر فخامة
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          elevation: 4, // إضافة ظل بسيط للزر
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: () {
          // تشغيل صوت نقرة زر بسيط عند الاختيار (احترافي)
          AudioManager.playSFX('click_sound.mp3'); 
          
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => GamePage(
                maxRange: maxRange,
                maxAttempts: maxAttempts,
                baseScore: baseScore,
                levelColor: color,
              ),
            ),
          );
        },
        child: Text(
          level,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}