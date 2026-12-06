
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/core/localization/cubit/local_cubit.dart';
import 'package:medicine_reminder/generated/l10n.dart';

import 'settings_section.dart';
import 'settings_tile.dart';

class LanguageSettings extends StatelessWidget {
  const LanguageSettings({super.key});

  void _showLanguageOptions(
    BuildContext context,
    Locale currentLocale,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (bottomSheetContext) {
        final localization = S.of(bottomSheetContext);

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localization.chooseLanguage,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                RadioGroup<String>(
                  groupValue: currentLocale.languageCode,
                  onChanged: (value) {
                    if (value == null) return;

                    context.read<LocaleCubit>().changeLocale(
                      Locale(value),
                    );

                    Navigator.pop(bottomSheetContext);
                  },
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        value: 'ar',
                        title: Text(localization.arabic),
                      ),
                      RadioListTile<String>(
                        value: 'en',
                        title: Text(localization.english),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) {
        final localization = S.of(context);

        final languageName = locale.languageCode == 'ar'
            ? localization.arabic
            : localization.english;

        return SettingsSection(
          title: localization.language,
          children: [
            SettingsTile(
              icon: Icons.language_outlined,
              title: localization.appLanguage,
              subtitle: localization.choosePreferredLanguage,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    languageName,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                  ),
                ],
              ),
              onTap: () => _showLanguageOptions(context, locale),
            ),
          ],
        );
      },
    );
  }
}
