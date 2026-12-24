import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/app_localizations_x.dart';
import '../l10n/locale_controller.dart';

import '../services/audio_manager.dart';
import '../services/settings_service.dart';

/// Language, music, sound effects, and motion settings (persisted).
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.settings), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ListTile(
            title: Text(AppLocalizations.of(context)!.language),
            subtitle: Text(AppLocalizations.of(context)!.isArabic ? 'العربية' : 'English'),
            trailing: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'ar', label: Text('العربية')),
                ButtonSegment(value: 'en', label: Text('English')),
              ],
              selected: {LocaleController.locale.value.languageCode},
              onSelectionChanged: (selection) async {
                final code = selection.first;
                LocaleController.locale.value = Locale(code);
                SettingsService.languageCode = code;
                await SettingsService.save();
                if (mounted) setState(() {});
              },
            ),
          ),
          const Divider(),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.backgroundMusic),
            value: SettingsService.musicEnabled,
            onChanged: (v) async {
              setState(() => SettingsService.musicEnabled = v);
              await SettingsService.save();
              if (v) {
                AudioManager.initMusic();
              } else {
                AudioManager.stopMusic();
              }
            },
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.soundEffects),
            value: SettingsService.soundEnabled,
            onChanged: (v) async {
              setState(() => SettingsService.soundEnabled = v);
              await SettingsService.save();
              if (v) AudioManager.playSFX('click_sound.wav');
            },
          ),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.motionEffects),
            subtitle: Text(AppLocalizations.of(context)!.motionSubtitle),
            value: SettingsService.animationsEnabled,
            onChanged: (v) async {
              setState(() => SettingsService.animationsEnabled = v);
              await SettingsService.save();
            },
          ),
        ],
      ),
    );
  }
}
