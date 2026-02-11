import 'package:flutter/material.dart';
import 'dart:math';
import 'audio_manager.dart';
import 'win_page.dart';
import 'lose_page.dart';

class GamePage extends StatefulWidget {
  final int maxRange;
  final int maxAttempts;
  final int baseScore;
  final Color levelColor;

  const GamePage({
    super.key,
    required this.maxRange,
    required this.maxAttempts,
    required this.baseScore,
    required this.levelColor,
  });

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final TextEditingController _controller = TextEditingController();
  late int _targetNumber;
  int _currentAttempts = 0;
  String _feedbackMessage = 'أدخل رقمك وتوقع النتيجة! 🤔';

  @override
  void initState() {
    super.initState();
    _targetNumber = Random().nextInt(widget.maxRange) + 1;
    // التأكد من استمرار الموسيقى (مفيد عند إعادة تشغيل اللعبة)
    AudioManager.initMusic(); 
  }

  void _checkGuess() {
    int? userGuess = int.tryParse(_controller.text);
    if (userGuess == null) return;

    _controller.clear();
    setState(() => _currentAttempts++);

    if (userGuess == _targetNumber) {
      AudioManager.playSFX('correct-answer.mp3');
      int finalScore = max(0, widget.baseScore - (_currentAttempts - 1));
      Navigator.pushReplacement(context, MaterialPageRoute(
          builder: (_) => WinPage(score: finalScore, attempts: _currentAttempts)));
    } else if (_currentAttempts >= widget.maxAttempts) {
      AudioManager.playSFX('wrong-answer.mp3');
      Navigator.pushReplacement(context, MaterialPageRoute(
          builder: (_) => LosePage(correctNumber: _targetNumber)));
    } else {
      AudioManager.playSFX('wrong-answer.mp3');
      setState(() {
        _feedbackMessage = userGuess < _targetNumber ? "الرقم أكبر! 📈" : "الرقم أصغر! 📉";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // إعدادات التجاوب (Responsive Settings)
    double screenWidth = MediaQuery.of(context).size.width;
    // تحديد عرض المحتوى: إذا كانت الشاشة كبيرة (ويب) لا يتجاوز 500 بكسل
    double contentWidth = screenWidth > 600 ? 500 : screenWidth;

    return Scaffold(
      backgroundColor: widget.levelColor.withOpacity(0.05),
      appBar: AppBar(
        title: const Text('تحدي التخمين'),
        centerTitle: true,
        backgroundColor: widget.levelColor,
        actions: [
          IconButton(
            icon: Icon(AudioManager.isMuted ? Icons.volume_off : Icons.volume_up),
            onPressed: () => setState(() => AudioManager.toggleMusic()),
          )
        ],
      ),
      body: Center(
        child: SizedBox(
          width: contentWidth, // التحكم في عرض الواجهة للويب
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // بطاقة المعلومات العلوية
                _buildInfoCard(),
                const SizedBox(height: 40),
                
                // منطقة الإدخال
                Text(
                  'أدخل رقمك المختار (1 - ${widget.maxRange})',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  autofocus: true,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold, letterSpacing: 2),
                  decoration: InputDecoration(
                    hintText: '؟',
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: widget.levelColor, width: 2),
                    ),
                  ),
                  onSubmitted: (_) => _checkGuess(),
                ),
                const SizedBox(height: 30),
                
                // رسالة التلميح
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(
                    _feedbackMessage,
                    key: ValueKey(_feedbackMessage),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24, 
                      color: widget.levelColor.darken(), // دالة تخيلية أو لون أغمق
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                
                // زر التحقق
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.levelColor,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                  ),
                  onPressed: _checkGuess,
                  child: const Text('تحقق الآن 🎯', 
                    style: TextStyle(fontSize: 22, color: Colors.black87, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatColumn('المحاولات', '$_currentAttempts / ${widget.maxAttempts}'),
          Container(width: 1, height: 40, color: Colors.grey[300]),
          _buildStatColumn('المستوى', widget.maxRange == 10 ? 'سهل' : widget.maxRange == 50 ? 'متوسط' : 'صعب'),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }
}

// إضافة بسيطة لتغميق اللون برمجياً (لأغراض جمالية)
extension ColorExtension on Color {
  Color darken([double amount = .1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }
}