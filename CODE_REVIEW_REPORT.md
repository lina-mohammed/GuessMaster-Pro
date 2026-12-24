# GuessMaster-Pro — professional refactor report (2026-12-24)

Work done on the rebuilt copy only. GitHub repository untouched.
Original recovered code backed up before refactoring.

## Essential bug fixes
- TextEditingController now disposed (was leaking).
- Sound effects wrapped in try/catch and players disposed after
  completion (missing audio files no longer throw / leak).
- toggleMusic before first playback now starts music instead of
  calling resume() on a never-started player.
- Deprecated withOpacity replaced with withValues(alpha:).
- Invalid/empty guess now shows Arabic feedback instead of silence
  (still does not consume an attempt — gameplay unchanged).
- mounted check before setState after async high-score load.

## Architecture / code quality
- lib/main.dart (entry) + lib/app.dart (MaterialApp, RTL, theme)
- lib/models/game_level.dart — levels + scoring formula in one place,
  unit-tested (test/game_level_test.dart)
- lib/services/ — AudioManager, ScoreService (private constructors)
- lib/screens/ — Home, Level, Game, Win, Lose (renamed from *Page)
- lib/widgets/ — MuteButton (was duplicated x3), ResponsiveContainer
  (was duplicated x2, 500px cap preserved)
- lib/theme/app_theme.dart — purple identity, Color.darken extension
- const constructors, MediaQuery.sizeOf, final fields where possible

## Optional enhancements (labeled, not original features)
- High score now displayed on Home screen (was saved, never shown),
  refreshed when returning from a game.

## Preserved exactly
Game concept, Arabic UI text, levels (10/50/100, attempts 10/7/5,
base scores 10/20/30), hints, scoring formula, navigation flow,
music/SFX behavior, confetti win screen, responsive 500px cap, RTL.

## Gameplay-affecting change NOT made (needs approval)
Out-of-range guesses (e.g. 999 on Easy) still consume an attempt,
as in the original. Say the word and I'll validate range instead.

## Incomplete / needs testing on developer's computer
1. Audio files missing (5 mp3s, see assets/sounds/README.md).
2. Platform folders: run
   flutter create --project-name game_of_guss --platforms=android,web .
3. flutter pub get, flutter analyze, flutter test, flutter run —
   play to win and to lose, test mute, restart, RTL layout, and
   small/large screen sizes. No Flutter runtime was available here,
   so compile/run verification is pending.
4. Screenshots for README once running.
5. GitHub upload + artifact cleanup only after explicit approval.

## Feature enhancements (approved 2026-12-24, labeled as new)
- Out-of-range guesses: feedback shown, attempt not consumed.
- Guess history chips with up/down arrows.
- Remaining-attempts hearts indicator.
- Play again restarts the same level directly; Home button added.
- Per-level high scores saved (overall high score preserved).
- Level buttons show range and attempts.

## Creative redesign (approved 2026-12-24)
New: hot/cold proximity hints, guess history chips, hearts indicator,
on-screen number keypad, 1-3 star rating, win streaks + stats service,
per-level high scores, level buttons show range/attempts, play-again
same level. Original concept, Arabic identity, levels and scoring kept.
External assets: none included; 5 audio files still need licensed
replacements. Not tested on a real device (no Flutter runtime here);
Windows testing instructions in README.

## Motion design (approved 2026-12-24)
No new dependencies — Flutter built-in animation only.
- Animated splash screen (elastic logo, fade title) -> Home.
- Fade+slide page transitions everywhere (350ms easeOutCubic).
- Animated gradient backgrounds (8s, subtle); static if reduced motion.
- Wrong guess: shake animation on feedback + hot/cold message switch.
- Hearts animate scale when attempts are spent.
- Win stars pop in staggered with elastic curve; confetti retained.
- Pressable scale-feedback widget available for buttons/cards.
- Accessibility: MediaQuery.disableAnimations respected in splash,
  transitions, background, shake, and press feedback.
- Performance: single controllers, disposed properly, no particles
  running continuously except the lightweight gradient.
Settings/Achievements screens do not exist yet; transitions apply
automatically when they are added via fadeSlideRoute.

## Characters & sound (approved 2026-12-24)
- Original detective mascot: 100% vector CustomPainter artwork
  (no external/copyrighted art, no Lottie dependency). Moods:
  idle (bob+blink+wave magnifier), thinking (game), celebrate
  (jumping, win), sad (lose), happy. Used on Home/Game/Win/Lose.
- Sound: original synthesized .wav tones included in assets
  (click, correct, wrong, fanfare, lose, star, background loop).
  No third-party audio, no license risk. Missing-file safe.
- Settings screen: music / sound effects / animations toggles,
  persisted with shared_preferences, loaded at startup.
- No new dependencies added.
