# Arabic Localization & Language Quality Review — GuessMaster-Pro

Reviewed every Arabic string in lib/ (menu, gameplay, hints, feedback,
win/lose, settings, splash, keypad). RTL is forced app-wide in app.dart
(Directionality.rtl); Western numerals (1-100) used consistently, which
is standard in Saudi gaming UI and matches the number keypad.

## Corrections made (meaning/context, not just spelling)
| Before | After | Reason |
|---|---|---|
| أدخل رقمك وتوقع النتيجة! | خمّن الرقم السري! | "توقع النتيجة" unnatural; game is guessing a secret number |
| من فضلك أدخل رقماً صحيحاً! | يرجى إدخال رقم صحيح | More natural polite form, no redundant tanwin |
| أدخل رقماً بين 1 و X! | اختر رقماً بين 1 وX | Spacing around و; clearer verb |
| الرقم أكبر / أصغر | الرقم السري أكبر / أصغر | Removes ambiguity: which number? |
| قريب جداً / دافئ / بارد / بعيد جداً | ساخن جداً! اقتربت كثيراً / دافئ، اقتربت / بارد، ابتعدت / بارد جداً، بعيد عن الرقم | Consistent hot-cold metaphor with direction |
| أدخل رقمك المختار (1 - X) | خمّن رقماً بين 1 وX | "رقمك المختار" literal/awkward |
| تحقق الآن | تحقّق | Shadda for correct pronunciation; "الآن" unnecessary |
| اختبر ذكاءك وتوقع الرقم الصحيح | اختبر ذكاءك وخمّن الرقم السري | Consistent terminology: الرقم السري |
| أعلى نتيجة | أفضل نتيجة | More natural collocation |
| انتهت المحاولات! | نفدت محاولاتك! | Personal, natural game phrasing |
| الرقم الصحيح كان X | كان الرقم الصحيح X | Natural word order |
| حاول مرة أخرى، يمكنك الفوز! | لا بأس! حاول مجدداً وستفوز 💪 | Encouraging, natural |
| لعب مرة أخرى | العب مرة أخرى | Imperative form for a button |
| العودة للرئيسية | العودة إلى القائمة الرئيسية | Complete, clear |
| الحركات والأنيميشن | المؤثرات الحركية | Avoids transliterated "أنيميشن" |
| إيقافها يقلل الحركة في اللعبة | تعطيل الحركات غير الضرورية | Clearer accessibility wording |
| إنجاز عظيم! | أحسنت! لقد فزت 🎉 | Direct, celebratory |
| لقد فزت بـ X نقطة | نتيجتك: X نقطة | Avoids نقطة/نقاط plural grammar trap |
| خلال X محاولات | عدد المحاولات: X | Avoids محاولة/محاولات count grammar trap |
| سلسلة فوز | سلسلة الانتصارات | Correct idafa construction |

## Verified correct, unchanged
Level names (سهل/متوسط/صعب), اختر المستوى, تحدي التخمين,
لعبة تخمين الرقم, ابدأ التحدي, المحاولات, المستوى, الإعدادات,
الموسيقى الخلفية, المؤثرات الصوتية, level button counts
(5/7/10 محاولات — grammatically correct plurals).

## Terminology consistency
الرقم السري (secret number) everywhere; تخمين/خمّن (guess);
محاولات (attempts); نتيجة (score); مستوى (level).

## Remaining — requires device testing
- Text overflow/cut-off on small screens, especially level buttons
  and feedback line with emoji.
- Emoji rendering and bidi ordering of mixed Arabic + numbers + emoji
  on real Android devices.
- Disconnected-letter check with the device's Arabic font
  (no custom font bundled; system font is used).
- Keypad digits are Western numerals by design; confirm preference.
- No confirmation dialogs/tooltips/mascot dialogue exist yet —
  nothing to review there; add Arabic strings if features are added.

## Final Arabic UI Visual QA (static inspection only — app NOT run)
No visual verification was performed: no Flutter runtime/device here.
Findings are from code inspection; every visual item below is
UNVERIFIED until run on a real Android device/emulator.

### Fixes applied in this pass
- System font scaling clamped (0.9–1.3) in app.dart so large
  accessibility fonts do not overflow Arabic button labels.
- Level buttons wrapped in FittedBox(scaleDown) — the long label
  "متوسط • 1-50 • 7 محاولات" shrinks instead of clipping on
  narrow screens.

### Static findings by area
- Small screens: Home/Game/Level scroll (SingleChildScrollView) and
  cap width at 500px on large screens. Win/Lose are centered columns
  without scrolling — RISK of vertical overflow on short landscape
  screens (unverified).
- Font/connected letters: no custom font bundled; system Arabic font
  renders connected script normally in Flutter. UNVERIFIED visually.
- RTL consistency: Directionality.rtl forced app-wide; AppBar actions,
  rows, and keypad mirror automatically. Keypad digit order will
  mirror in RTL (1 on the right) — confirm this feels natural.
- Emoji + mixed text: emoji at string ends render at the visual edge
  in RTL; numbers inside Arabic sentences use bidi algorithm.
  UNVERIFIED — check feedback line and level buttons on device.
- Overflow/clipping: feedback text (24sp) can wrap to 2 lines;
  hearts row on Hard/Easy fits width; guess-history chips wrap.
  Splash title 36sp may overflow very narrow screens (unverified).
- Spacing/typography: consistent 8/12/16/20/24/30/40 spacing scale;
  Arabic has no letter-spacing applied except the numeric input
  (letterSpacing 2 on digits only — safe, digits do not connect).

### English version
There is NO English localization in the project (no intl/l10n, all
strings Arabic, RTL forced). Arabic changes therefore could not
break an English version. Adding English later requires extracting
strings to ARB files and making Directionality locale-aware —
recommended before any English release.

### Device testing checklist (Windows + Android)
flutter run on a small device/emulator (e.g. 360x640), large font
accessibility setting, landscape, check every screen for overflow
(yellow/black stripes), emoji position, keypad mirroring, and
connected Arabic letters in the system font.

## Arabic/English language switching (added 2026-12-24)
- 🌐 EN / 🌐 AR toggle on Home AppBar; switching is immediate
  (ValueNotifier<Locale> rebuilds MaterialApp), no restart.
- Arabic = RTL, English = LTR via flutter_localizations delegates;
  Directionality follows locale automatically, so keypad, AppBar
  actions, rows and directional elements mirror per language.
- ALL interface strings localized: Home, Splash, Levels, Game
  (hints/feedback/proximity), Win, Lose, Settings, keypad, stats.
  Verified by scan: no Arabic strings remain outside lib/l10n/.
- Architecture: ARB source files lib/l10n/app_ar.arb + app_en.arb
  with a LocalizationsDelegate (AppStrings) mirroring them, so the
  project builds without code generation. When Flutter SDK is
  available, `flutter gen-l10n` can replace the delegate; keep keys
  in sync. NOTE: ARB files currently contain the core keys; expand
  to full key parity before switching to generated localization.
- Selected language persisted (shared_preferences language_code),
  loaded in main() before runApp.
- Dependency added: flutter_localizations (Flutter SDK).

## English QA (static only — app NOT run)
- Complete natural translation of every string; terminology matches
  Arabic (secret number, attempts, best score, win streak).
- English labels are generally shorter than Arabic; overflow risk
  lower, but "Back to Main Menu" / "Test your mind..." on small
  screens is UNVERIFIED.
- Small screens / landscape / large accessibility fonts in BOTH
  languages: NOT TESTED (no Flutter runtime/device here).
  Font scaling clamp 0.9–1.3 and scrollable Home/Game/Level apply
  to both languages; Win/Lose landscape overflow risk remains.
- Device checklist: toggle language on every screen, restart app
  (language must persist), keypad mirroring, feedback bidi text,
  large-font + landscape in ar and en.

## Localization architecture review (2026-12-24)
- Audit result: ARB files previously held only 8 core keys while the
  delegate held all strings — duplicated, manually maintained sources.
- FIXED: app_ar.arb and app_en.arb now contain ALL 37 translation
  keys with complete parity (verified programmatically: identical
  key sets, placeholders {score}/{n}/{max}/{proximity} in both).
- Every visible string comes from AppStrings (localization system);
  scan confirms no Arabic/English UI strings hardcoded in screens.
- gen-l10n prepared: l10n.yaml (arb-dir lib/l10n, template
  app_en.arb, output app_localizations.dart) and
  `flutter: generate: true` in pubspec.yaml.
- Remaining limitation: the hand-written AppStrings delegate still
  mirrors ARB values in Dart because gen-l10n cannot run here (no
  Flutter SDK). On Windows: run `flutter gen-l10n`, then replace
  AppStrings with generated AppLocalizations and delete the mirror —
  ARB files are already the single source of truth for keys/values.
  Until then, edit ARB + delegate together.
- Language persistence + immediate switching: code-traced
  (shared_preferences language_code, ValueNotifier rebuild).
  Runtime verification NOT performed — app not executed here.
- GitHub untouched; features/UI preserved.

## Finalization attempt (2026-12-24)
- This environment is Linux without Flutter SDK (not the requested
  Windows machine). Attempted installing Flutter stable here:
  git clone succeeded (229MB) but Dart SDK download/unpack did not
  complete after ~10 minutes on limited CPU and was stopped.
- Therefore NOT performed: flutter gen-l10n, delegate replacement,
  flutter analyze, flutter test, build/launch, RTL/LTR runtime
  switching test, restart persistence test. No build success or
  visual device testing is claimed.
- Prepared FINALIZE_LOCALIZATION_WINDOWS.md with exact commands and
  migration steps. ARB files remain single source of truth (37 keys).
- GitHub untouched; design/gameplay/sounds/animations preserved.

## Full localization implementation (2026-12-24, GitHub request)
Implemented locally: Settings language selector (العربية/English
segmented control), immediate switching, SharedPreferences
persistence, Arabic default first launch, saved preference never
overwritten, RTL/LTR via delegates, 37-key ARB parity, all strings
localized, localization tests added (default, persistence, RTL,
LTR, immediate switch) in test/localization_test.dart.
NOT executed: flutter pub get/gen-l10n/analyze/test (no Flutter SDK
in this Linux environment; earlier install attempt timed out).
Generated AppLocalizations replacement therefore NOT done; AppStrings
delegate still mirrors ARB. GitHub branch/PR NOT created: no git
push credentials here, and the GitHub repo still holds the old
incomplete version, so pushing the rebuilt project is a large
replacement she should review first. Awaiting her choice of push
route (she pushes the zip, browser upload, or secure token).

## AppStrings -> AppLocalizations migration (2026-12-24)
- AppStrings deleted; zero references in lib/ and test/ (verified by grep).
- AppLocalizations classes generated FROM the ARB files by script
  (37 keys, ar+en subclasses, delegate, supportedLocales) in
  lib/l10n/app_localizations.dart; LocaleController split into
  lib/l10n/locale_controller.dart. All screens/widgets/tests now use
  AppLocalizations.of(context).
- l10n.yaml + pubspec generate:true configured; MaterialApp uses
  AppLocalizations.delegate + supportedLocales + global delegates.
- Arabic first-launch default, SharedPreferences persistence,
  immediate switching, RTL/LTR: preserved by design, code-traced.
- NOT performed: actual `flutter gen-l10n`, `flutter analyze`,
  `flutter test`, runtime/visual verification — no Flutter SDK in
  this environment. The generated-style file must be regenerated
  with flutter gen-l10n on Windows (it will overwrite
  app_localizations.dart from ARB) and analyze/test run there.
- Nothing pushed to GitHub.

## Compile-error fixes (2026-12-24)
- Nullable access: AppLocalizations.of now returns AppLocalizations?
  (matching real gen-l10n); every call site uses of(context)!.
  (verified by grep: no remaining of(context). without !).
- const: no const expressions contain localized strings (grep verified);
  unrelated const preserved.
- Missing members: levelName/isArabic moved to extension
  lib/l10n/app_localizations_x.dart (no hardcoded translations);
  new ARB key `language` added to both files (38 keys, parity).
- NOT executed: flutter gen-l10n / analyze / test / run -d chrome
  (no Flutter SDK in this environment). No success claimed.
  Run those on Windows and report output for further fixes.
