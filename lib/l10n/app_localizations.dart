import 'package:flutter/material.dart';

/// Generated-style localization classes produced from the ARB files
/// (lib/l10n/app_ar.arb, app_en.arb), the single source of truth.
/// Regenerate with `flutter gen-l10n` when Flutter SDK is available;
/// do not edit translation values here by hand.

abstract class AppLocalizations {
  const AppLocalizations(this.localeName);
  final String localeName;
  static AppLocalizations? of(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);
  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();
  static const List<Locale> supportedLocales = [Locale('ar'), Locale('en')];
  String get appTitle;
  String get homeSubtitle;
  String bestScore(Object score);
  String get startChallenge;
  String get chooseLevel;
  String attempts(Object n);
  String get guessChallenge;
  String get guessSecret;
  String get enterValidNumber;
  String pickBetween(Object max);
  String get hot;
  String get warm;
  String get cold;
  String get veryCold;
  String secretHigher(Object proximity);
  String secretLower(Object proximity);
  String guessBetween(Object max);
  String get check;
  String get attemptsLabel;
  String get levelLabel;
  String get outOfAttempts;
  String correctWas(Object n);
  String get tryAgainEncouragement;
  String get playAgain;
  String get backHome;
  String get settings;
  String get backgroundMusic;
  String get soundEffects;
  String get motionEffects;
  String get motionSubtitle;
  String get youWon;
  String yourScore(Object score);
  String attemptsCount(Object n);
  String winStreak(Object n);
  String get levelEasy;
  String get levelMedium;
  String get levelHard;
  String get language;
}

class AppLocalizationsAr extends AppLocalizations {
  const AppLocalizationsAr() : super('ar');
  @override String get appTitle => 'لعبة تخمين الرقم';
  @override String get homeSubtitle => 'اختبر ذكاءك وخمّن الرقم السري';
  @override String bestScore(Object score) => 'أفضل نتيجة: $score';
  @override String get startChallenge => 'ابدأ التحدي 🎮';
  @override String get chooseLevel => 'اختر المستوى 🎮';
  @override String attempts(Object n) => '$n محاولات';
  @override String get guessChallenge => 'تحدي التخمين';
  @override String get guessSecret => 'خمّن الرقم السري! 🤔';
  @override String get enterValidNumber => 'يرجى إدخال رقم صحيح 🔢';
  @override String pickBetween(Object max) => 'اختر رقماً بين 1 و$max ⚠️';
  @override String get hot => '🔥 ساخن جداً! اقتربت كثيراً';
  @override String get warm => '🌡️ دافئ، اقتربت';
  @override String get cold => '❄️ بارد، ابتعدت';
  @override String get veryCold => '🧊 بارد جداً، بعيد عن الرقم';
  @override String secretHigher(Object proximity) => 'الرقم السري أكبر 📈 $proximity';
  @override String secretLower(Object proximity) => 'الرقم السري أصغر 📉 $proximity';
  @override String guessBetween(Object max) => 'خمّن رقماً بين 1 و$max';
  @override String get check => 'تحقّق 🎯';
  @override String get attemptsLabel => 'المحاولات';
  @override String get levelLabel => 'المستوى';
  @override String get outOfAttempts => 'نفدت محاولاتك!';
  @override String correctWas(Object n) => 'كان الرقم الصحيح $n';
  @override String get tryAgainEncouragement => 'لا بأس! حاول مجدداً وستفوز 💪';
  @override String get playAgain => 'العب مرة أخرى';
  @override String get backHome => 'العودة إلى القائمة الرئيسية';
  @override String get settings => 'الإعدادات ⚙️';
  @override String get backgroundMusic => 'الموسيقى الخلفية 🎵';
  @override String get soundEffects => 'المؤثرات الصوتية 🔊';
  @override String get motionEffects => 'المؤثرات الحركية ✨';
  @override String get motionSubtitle => 'تعطيل الحركات غير الضرورية';
  @override String get youWon => 'أحسنت! لقد فزت 🎉';
  @override String yourScore(Object score) => 'نتيجتك: $score نقطة';
  @override String attemptsCount(Object n) => 'عدد المحاولات: $n';
  @override String winStreak(Object n) => '🔥 سلسلة الانتصارات: $n';
  @override String get levelEasy => 'سهل';
  @override String get levelMedium => 'متوسط';
  @override String get levelHard => 'صعب';
  @override String get language => 'اللغة 🌐';
}

class AppLocalizationsEn extends AppLocalizations {
  const AppLocalizationsEn() : super('en');
  @override String get appTitle => 'Guess the Number';
  @override String get homeSubtitle => 'Test your mind and guess the secret number';
  @override String bestScore(Object score) => 'Best score: $score';
  @override String get startChallenge => 'Start Challenge 🎮';
  @override String get chooseLevel => 'Choose Level 🎮';
  @override String attempts(Object n) => '$n attempts';
  @override String get guessChallenge => 'Guessing Challenge';
  @override String get guessSecret => 'Guess the secret number! 🤔';
  @override String get enterValidNumber => 'Please enter a valid number 🔢';
  @override String pickBetween(Object max) => 'Pick a number between 1 and $max ⚠️';
  @override String get hot => '🔥 Very hot! So close';
  @override String get warm => '🌡️ Warm, getting closer';
  @override String get cold => '❄️ Cold, moving away';
  @override String get veryCold => '🧊 Very cold, far from the number';
  @override String secretHigher(Object proximity) => 'The secret number is higher 📈 $proximity';
  @override String secretLower(Object proximity) => 'The secret number is lower 📉 $proximity';
  @override String guessBetween(Object max) => 'Guess a number between 1 and $max';
  @override String get check => 'Check 🎯';
  @override String get attemptsLabel => 'Attempts';
  @override String get levelLabel => 'Level';
  @override String get outOfAttempts => 'Out of attempts!';
  @override String correctWas(Object n) => 'The correct number was $n';
  @override String get tryAgainEncouragement => 'Don\'t give up! Try again and you\'ll win 💪';
  @override String get playAgain => 'Play Again';
  @override String get backHome => 'Back to Main Menu';
  @override String get settings => 'Settings ⚙️';
  @override String get backgroundMusic => 'Background Music 🎵';
  @override String get soundEffects => 'Sound Effects 🔊';
  @override String get motionEffects => 'Motion Effects ✨';
  @override String get motionSubtitle => 'Turn off non-essential animations';
  @override String get youWon => 'Well done! You won 🎉';
  @override String yourScore(Object score) => 'Your score: $score points';
  @override String attemptsCount(Object n) => 'Attempts used: $n';
  @override String winStreak(Object n) => '🔥 Win streak: $n';
  @override String get levelEasy => 'Easy';
  @override String get levelMedium => 'Medium';
  @override String get levelHard => 'Hard';
  @override String get language => 'Language 🌐';
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();
  @override bool isSupported(Locale locale) => ['ar','en'].contains(locale.languageCode);
  @override Future<AppLocalizations> load(Locale locale) async =>
      locale.languageCode == 'ar' ? const AppLocalizationsAr() : const AppLocalizationsEn();
  @override bool shouldReload(_AppLocalizationsDelegate old) => false;
}
