# GuessMaster Pro 🎯

A polished bilingual number-guessing game built with Flutter. Guess the secret number before your attempts run out — with hot/cold proximity hints, an animated detective mascot, star ratings, win streaks, and persistent high scores. Fully localized in **Arabic (RTL, default)** and **English (LTR)** with instant language switching.

## ✨ Key Features

- 3 difficulty levels: Easy (1–10), Medium (1–50), Hard (1–100)
- Direction hints (higher/lower) plus hot/cold proximity feedback
- Guess history chips, remaining-attempts hearts, on-screen number keypad
- Original animated detective mascot with mood reactions (idle, thinking, celebrating, sad)
- Star rating (1–3), win streaks, per-level and overall high scores
- Background music and sound effects, with music / sound / motion settings
- Confetti win celebration, splash screen, smooth page transitions
- Arabic/English localization with saved language preference
- Responsive layout, reduced-motion support

## 🛠️ Technologies & Packages

- **Flutter / Dart**, Material 3
- `flutter_localizations` + ARB files (`flutter gen-l10n`)
- `audioplayers` — music and sound effects
- `confetti` — win celebration
- `shared_preferences` — scores, streaks, settings, language

## 📂 Project Structure

```
lib/
  main.dart            App entry point; loads saved settings/language
  app.dart             MaterialApp, locale + localization delegates
  l10n/                ARB translation files + generated AppLocalizations
  models/              Game level definitions, scoring and star rules
  screens/             Splash, Home, Levels, Game, Win, Lose, Settings
  services/            Audio, scores, statistics, settings persistence
  theme/               App theme
  widgets/             Mascot, keypad, background, transitions, buttons
test/                  Unit and widget tests (game logic, localization)
assets/sounds/         Original synthesized sound effects and music
```

## 🚀 Getting Started

```bash
flutter pub get
flutter gen-l10n
flutter run            # or: flutter run -d chrome
```

## 🧪 Running Tests

```bash
flutter analyze
flutter test
```

## 🌐 Localization

Arabic is the default language on first launch. Switch between العربية and English instantly from the Home screen toggle or Settings; the choice is saved with SharedPreferences and restored on restart. Layout direction switches automatically (Arabic RTL / English LTR). Translations live in `lib/l10n/app_ar.arb` and `lib/l10n/app_en.arb` — the single source of truth.

## 📸 Screenshots

<!-- TODO: add real screenshots — screenshots/home.png, screenshots/levels.png,
     screenshots/gameplay.png, screenshots/win.png, screenshots/settings.png -->

| Home | Gameplay | Win |
|---|---|---|
| _screenshot placeholder_ | _screenshot placeholder_ | _screenshot placeholder_ |

## 🗺️ Roadmap / Future Improvements

- Achievements screen with unlock animations
- Daily challenge mode
- Higher-quality licensed music and sound pack
- Published store release with real screenshots

## 👩‍💻 Author

**Lina Mohamed Ahmed** — Flutter & Mobile App Developer

- GitHub: https://github.com/lina-mohammed
- LinkedIn: https://www.linkedin.com/in/tix-code

## 📄 License

MIT. Mascot artwork is original vector art drawn in code; sound effects are original synthesized tones — no third-party copyrighted assets.

## 📱 Multi-Platform Setup (Android / iOS / Web)

Platform folders are generated with Flutter tooling (not hand-written):

```bash
flutter create --project-name game_of_guss --platforms=android,ios,web .
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build apk --release     # Android
flutter build web --release     # Web
flutter build ios --release     # iOS (requires macOS + Xcode)
```

- Package identifier: set in `android/app/build.gradle` (`applicationId`)
  and Xcode (`PRODUCT_BUNDLE_IDENTIFIER`) after generation — use a
  reverse-domain ID you own, e.g. `com.lina.guessmaster`.
- App icons: replace generated launcher icons / `Assets.xcassets`
  with the detective mascot artwork before store release.
- Permissions: the game needs no special Android/iOS permissions
  (no camera, location, or network features); audio playback and
  local storage work without runtime permission prompts.
- Plugin compatibility: `audioplayers` and `shared_preferences`
  both support Android, iOS, and Web.
- iOS build verification requires macOS/Xcode and remains pending
  until run on a Mac.
