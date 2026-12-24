import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:game_of_guss/l10n/app_localizations.dart';
import 'package:game_of_guss/l10n/locale_controller.dart';
import 'package:game_of_guss/services/settings_service.dart';

Widget appWithLocale(Locale locale) {
  return MaterialApp(
    locale: locale,
    supportedLocales: const [Locale('ar'), Locale('en')],
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Builder(
      builder: (context) => Scaffold(
        body: Text(AppLocalizations.of(context)!.appTitle),
      ),
    ),
  );
}

void main() {
  test('Arabic is the default language on first launch', () async {
    SharedPreferences.setMockInitialValues({});
    await SettingsService.load();
    expect(SettingsService.languageCode, 'ar');
  });

  test('Saved language is restored and never overwritten by default',
      () async {
    SharedPreferences.setMockInitialValues({'language_code': 'en'});
    await SettingsService.load();
    expect(SettingsService.languageCode, 'en');
  });

  test('Selected language persists after save and reload', () async {
    SharedPreferences.setMockInitialValues({});
    SettingsService.languageCode = 'en';
    await SettingsService.save();
    SettingsService.languageCode = 'ar';
    await SettingsService.load();
    expect(SettingsService.languageCode, 'en');
  });

  testWidgets('Arabic renders RTL with Arabic title', (tester) async {
    await tester.pumpWidget(appWithLocale(const Locale('ar')));
    await tester.pumpAndSettle();
    expect(find.text('لعبة تخمين الرقم'), findsOneWidget);
    final context = tester.element(find.text('لعبة تخمين الرقم'));
    expect(Directionality.of(context), TextDirection.rtl);
  });

  testWidgets('English renders LTR with English title', (tester) async {
    await tester.pumpWidget(appWithLocale(const Locale('en')));
    await tester.pumpAndSettle();
    expect(find.text('Guess the Number'), findsOneWidget);
    final context = tester.element(find.text('Guess the Number'));
    expect(Directionality.of(context), TextDirection.ltr);
  });

  testWidgets('Switching locale updates strings immediately',
      (tester) async {
    LocaleController.locale.value = const Locale('ar');
    await tester.pumpWidget(
      ValueListenableBuilder<Locale>(
        valueListenable: LocaleController.locale,
        builder: (context, locale, _) => appWithLocale(locale),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('لعبة تخمين الرقم'), findsOneWidget);
    LocaleController.locale.value = const Locale('en');
    await tester.pumpAndSettle();
    expect(find.text('Guess the Number'), findsOneWidget);
  });
}
