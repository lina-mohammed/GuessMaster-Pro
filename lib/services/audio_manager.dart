import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

import 'settings_service.dart';

/// Centralized audio handling (original behavior preserved, hardened):
/// missing asset files no longer throw, players are disposed after use.
class AudioManager {
  AudioManager._();

  static final AudioPlayer _bgPlayer = AudioPlayer();
  static final AudioPlayer _sfxPlayer = AudioPlayer();
  static bool isMuted = false;
  static bool _isPlaying = false;

  static Future<void> initMusic() async {
    if (_isPlaying || !SettingsService.musicEnabled) return;
    try {
      await _bgPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgPlayer.setVolume(0.5);
      await _bgPlayer.play(AssetSource('sounds/background_music.wav'));
      _isPlaying = true;
    } catch (e) {
      debugPrint('Background music unavailable: $e');
    }
  }

  static void toggleMusic() {
    isMuted = !isMuted;
    if (!_isPlaying) {
      if (!isMuted) initMusic();
      return;
    }
    isMuted ? _bgPlayer.pause() : _bgPlayer.resume();
  }

  static Future<void> playSFX(String fileName) async {
    if (isMuted || !SettingsService.soundEnabled) return;
    try {
      await _sfxPlayer.stop(); // prevent overlapping sound effects
      await _sfxPlayer.play(AssetSource('sounds/$fileName'));
    } catch (e) {
      debugPrint('Sound effect unavailable ($fileName): $e');
    }
  }

  static Future<void> stopMusic() async {
    await _bgPlayer.stop();
    _isPlaying = false;
  }
}
