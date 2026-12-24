# QA report — mascot edition (2026-12-24)

## Verified here (static/file checks)
1. All 7 WAV files exist, valid RIFF WAVE PCM 16-bit mono 44100Hz:
   background_music, click_sound, correct-answer, wrong-answer,
   fanfare, lose, star. pubspec declares assets/sounds/.
   All referenced in code (star.wav was unreferenced — now plays
   on Win screen; fixed during QA).
2. flutter pub get / analyze / test: NOT PERFORMED — no Flutter/Dart
   runtime in this environment. Must run on developer's Windows PC.
3. Mascot animations: code-traced on Home (idle), Game (thinking),
   Win (celebrate), Lose (sad). NOT visually verified on device.
4. Settings persistence: code-traced — saved to shared_preferences
   on toggle, loaded in main() before runApp. NOT restart-tested.
5. Disable animations: QA found the setting was not wired into
   mascot/background/transitions/splash/shake — FIXED during QA.
   Confetti and star pop still animate (essential celebration);
   hearts scale still animates. System reduced-motion also honored.
6. Audio overlap: QA found a new player per SFX — FIXED to a single
   shared SFX player that stops before playing. Background music
   intentionally continues across screens (original behavior) and
   stops via Settings/mute. NOT playback-tested on device.
7. Leaks/navigation: all AnimationControllers and text controller
   disposed; confetti disposed; navigation traced Home/Level/Game/
   Win/Lose/Settings/Splash. No crash testing performed.

## Remaining bugs / risks
- Compile errors possible until flutter analyze runs (hand-written
  refactor, no compiler check here). Highest risk areas: recent
  animation edits in game_screen.dart.
- Background music is a short synthesized loop (276KB), quality basic.
- Mascot art is simple vector shapes; visual polish unverified.

## Files added/modified in mascot edition
Added: lib/widgets/detective_mascot.dart, lib/screens/settings_screen.dart,
lib/services/settings_service.dart, assets/sounds/*.wav (7),
lib/screens/splash_screen.dart, lib/widgets/animated_background.dart,
lib/widgets/pressable.dart, lib/widgets/page_transitions.dart,
lib/widgets/number_keypad.dart, lib/services/stats_service.dart,
test/game_level_test.dart, QA_REPORT.md, CODE_REVIEW_REPORT.md,
RECOVERY_NOTES.md.
Modified: all screens, audio_manager, score_service, main, app,
pubspec.yaml, README.md. GitHub untouched; backups retained.
