# GuessMaster-Pro recovery notes (2026-12-24)

Original project was permanently deleted from the developer's Windows
computer. This folder rebuilds it from the GitHub repository.

## Recovered original code (unchanged)
- lib/pages/home_page.dart
- lib/pages/level_page.dart
- lib/pages/game_page.dart
- lib/pages/win_page.dart
- lib/pages/audio_manager.dart
- lib/pages/score_service.dart
- README.md, LICENSE

## Reconstructed files (marked in-file)
- pubspec.yaml — dependencies from imports: audioplayers, confetti,
  shared_preferences; assets: assets/sounds/
- lib/main.dart — MaterialApp, purple Material 3 theme, RTL Arabic UI,
  home = HomePage
- lib/pages/lose_page.dart — matches LosePage(correctNumber:) call site,
  styled like win_page.dart
- .gitignore — standard Flutter app ignore (excludes build/, .cxx/, .idea/)
- analysis_options.yaml — flutter_lints

## Still missing / needs developer action
1. Audio files (see assets/sounds/README.md) — replace with free sounds.
2. Platform folders (android/, web/, ios/): generate with
   `flutter create --project-name game_of_guss --platforms=android,web .`
   in this folder, which will not overwrite lib/ or pubspec.yaml
   (verify before accepting any overwrite prompt).
3. Verify: `flutter pub get` then `flutter run`.
4. GitHub cleanup after verification (needs approval): remove
   android/app/.cxx/, .idea/, *.iml from the repository.
