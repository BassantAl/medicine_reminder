
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/core/theme/cubit/theme_cubit.dart';
import 'package:medicine_reminder/generated/l10n.dart';

import 'settings_section.dart';
import 'settings_tile.dart';

class AppearanceSettings extends StatelessWidget {
  const AppearanceSettings({super.key});

  String _getThemeName(BuildContext context, ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return S.of(context).light;
      case ThemeMode.dark:
        return S.of(context).dark;
      case ThemeMode.system:
        return S.of(context).system;
    }
  }

  void _showThemeOptions(BuildContext context, ThemeMode currentMode) {
    showModalBottomSheet(
      context: context,
      builder: (bottomSheetContext) {
        final localization = S.of(bottomSheetContext);
        final theme = Theme.of(bottomSheetContext);

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localization.chooseTheme,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                RadioGroup<ThemeMode>(
                  groupValue: currentMode,
                  onChanged: (value) {
                    if (value == null) return;

                    context.read<ThemeCubit>().changeTheme(value);
                    Navigator.pop(bottomSheetContext);
                  },
                  child: Column(
                    children: ThemeMode.values.map((mode) {
                      return RadioListTile<ThemeMode>(
                        value: mode,
                        title: Text(
                          _getThemeName(bottomSheetContext, mode),
                        ),
                        activeColor: theme.colorScheme.primary,
                      );
                    }).toList(),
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
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final localization = S.of(context);

        return SettingsSection(
          title: localization.appearance,
          children: [
            SettingsTile(
              icon: Icons.palette_outlined,
              title: localization.theme,
              subtitle: localization.choosePreferredTheme,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _getThemeName(context, themeMode),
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
              onTap: () => _showThemeOptions(context, themeMode),
            ),
          ],
        );
      },
    );
  }
}
