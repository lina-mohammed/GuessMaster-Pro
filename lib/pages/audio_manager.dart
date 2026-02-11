import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart'; // للتحقق من الويب

class AudioManager {
  static final AudioPlayer _bgPlayer = AudioPlayer();
  static bool isMuted = false;
  static bool _isPlaying = false;

  static Future<void> initMusic() async {
    if (_isPlaying) return;
    try {
      await _bgPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgPlayer.setVolume(0.5); // موسيقى هادئة في الخلفية
      await _bgPlayer.play(AssetSource('sounds/background_music.mp3'));
      _isPlaying = true;
    } catch (e) {
      debugPrint("خطأ في تشغيل الصوت: $e");
    }
  }

  static void toggleMusic() {
    isMuted = !isMuted;
    isMuted ? _bgPlayer.pause() : _bgPlayer.resume();
  }

  static Future<void> playSFX(String fileName) async {
    if (isMuted) return;
    final player = AudioPlayer();
    await player.play(AssetSource('sounds/$fileName'));
  }
}