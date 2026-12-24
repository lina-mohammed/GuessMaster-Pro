import 'package:flutter/material.dart';

import '../services/audio_manager.dart';

/// Music mute toggle shared by Home, Level, and Game screens
/// (previously duplicated in each screen).
class MuteButton extends StatefulWidget {
  final Color? color;
  const MuteButton({super.key, this.color});

  @override
  State<MuteButton> createState() => _MuteButtonState();
}

class _MuteButtonState extends State<MuteButton> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        AudioManager.isMuted ? Icons.volume_off : Icons.volume_up,
        color: widget.color,
      ),
      onPressed: () => setState(AudioManager.toggleMusic),
    );
  }
}
