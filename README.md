# GuessMaster-Pro 🎯

A polished Arabic RTL number-guessing game built with Flutter for Android and web. Guess the secret number before your attempts run out — with hot/cold proximity hints, guess history, star ratings, win streaks, and persistent high scores.

## ✨ Features
- 3 difficulty levels: Easy (1–10), Medium (1–50), Hard (1–100)
- Direction hints (bigger/smaller) + hot/cold proximity feedback
- Guess history chips with direction arrows
- Remaining-attempts hearts indicator
- On-screen number keypad
- Star rating (1–3), win streaks, per-level + overall high scores
- Background music and sound effects with mute toggle
- Confetti win celebration, full Arabic RTL, responsive layout

## 🛠️ Tech Stack
Flutter • Dart • Material 3 • audioplayers • confetti • shared_preferences

## 📂 Project Structure
lib/main.dart, app.dart, models/, services/, screens/, widgets/, theme/
test/ — unit tests for levels, scoring, stars
assets/sounds/ — audio files (see README inside)

## 🚀 Getting Started (Windows)
```powershell
flutter create --project-name game_of_guss --platforms=android,web .
flutter pub get
flutter test
flutter run
```

## 📸 Screenshots
<!-- Add real screenshots after running: Home, Levels, Gameplay, Win -->

## 👩‍💻 Author
Lina Mohammed — Flutter Developer
LinkedIn: https://www.linkedin.com/in/tix-code

## 📄 License
MIT. No third-party audio included; replace sounds with licensed files.
