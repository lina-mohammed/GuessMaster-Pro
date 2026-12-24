import 'package:flutter/material.dart';

import 'app.dart';
import 'l10n/app_localizations.dart';
import 'l10n/locale_controller.dart';
import 'services/settings_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SettingsService.load();
  LocaleController.locale.value = Locale(SettingsService.languageCode);
  runApp(const GuessMasterApp());
}
