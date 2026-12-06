
import 'package:flutter/material.dart';
import 'package:medicine_reminder/features/settings/presentation/views/widgets/about_settings.dart';
import 'package:medicine_reminder/features/settings/presentation/views/widgets/appearance_settings.dart';
import 'package:medicine_reminder/features/settings/presentation/views/widgets/language_settings.dart';
import 'package:medicine_reminder/features/settings/presentation/views/widgets/reminders_settings.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        SizedBox(height: 10),
        AppearanceSettings(),
        SizedBox(height: 24),
        LanguageSettings(),
        SizedBox(height: 24),
        RemindersSettings(),
        SizedBox(height: 24),
        AboutSettings(),
        SizedBox(height: 32),
      ],
    );
  }
}
