import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:game_of_guss/app.dart';
import 'package:game_of_guss/l10n/locale_controller.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('GuessMaster Pro launches with Arabic splash title',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    LocaleController.locale.value = const Locale('ar');

    await tester.pumpWidget(const GuessMasterApp());
    await tester.pump();

    // Splash screen shows the Arabic app title by default.
    expect(find.text('لعبة تخمين الرقم'), findsOneWidget);
  });
}
