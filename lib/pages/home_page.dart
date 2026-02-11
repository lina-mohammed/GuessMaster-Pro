import 'package:flutter/material.dart';
import 'audio_manager.dart';
import 'level_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // تشغيل الموسيقى (في الويب قد تنتظر أول ضغطة زر)
    AudioManager.initMusic();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // إذا كان ويب أو تابلت، نحدد العرض الأقصى بـ 500 بكسل
    double contentWidth = screenWidth > 600 ? 500 : screenWidth;

    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: Icon(AudioManager.isMuted ? Icons.volume_off : Icons.volume_up, color: Colors.purple),
            onPressed: () => setState(() => AudioManager.toggleMusic()),
          ),
        ],
      ),
      body: Center(
        child: SizedBox(
          width: contentWidth, // التحكم في عرض المحتوى للويب
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('🎯', style: TextStyle(fontSize: 80)),
                const SizedBox(height: 20),
                Text(
                  'لعبة تخمين الرقم',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: screenWidth > 600 ? 40 : screenWidth * 0.08, // حجم خط ذكي
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
                const SizedBox(height: 10),
                const Text('اختبر ذكاءك وتوقع الرقم الصحيح', 
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16)),
                const SizedBox(height: 60),
                _buildActionButton(context, 'ابدأ التحدي 🎮', () {
                  AudioManager.initMusic(); // تفعيل الصوت عند الضغط (لحل مشكلة الويب)
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const LevelPage()));
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, String title, VoidCallback onTap) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.purple,
        minimumSize: const Size(double.infinity, 65),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 8,
      ),
      onPressed: onTap,
      child: Text(title, style: const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }
}