import 'package:flutter/material.dart';
import 'package:medicine_reminder/generated/l10n.dart';

import 'settings_section.dart';
import 'settings_tile.dart';

class RemindersSettings extends StatefulWidget {
  const RemindersSettings({super.key});

  @override
  State<RemindersSettings> createState() => _RemindersSettingsState();
}

class _RemindersSettingsState extends State<RemindersSettings> {
  bool _notificationsEnabled = true;

  String _selectedSound = 'default';

  @override
  Widget build(BuildContext context) {
    final localization = S.of(context);
    final theme = Theme.of(context);

    return SettingsSection(
      title: localization.reminders,
      children: [
        SettingsTile(
          icon: Icons.notifications_active_outlined,
          title: localization.notifications,
          subtitle: localization.receiveReminders,
          trailing: Switch.adaptive(
            value: _notificationsEnabled,
            activeTrackColor: theme.colorScheme.primary,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
          onTap: () {
            setState(() {
              _notificationsEnabled = !_notificationsEnabled;
            });
          },
        ),
        const Divider(height: 1, indent: 72),
        SettingsTile(
          icon: Icons.volume_up_outlined,
          title: localization.reminderSound,
          subtitle: _selectedSound == 'default'
              ? localization.defaultSound
              : localization.silent,
          onTap: () => _showSoundOptions(context),
        ),
      ],
    );
  }

  void _showSoundOptions(BuildContext context) {
    final localization = S.of(context);

    showModalBottomSheet(
      context: context,
      builder: (bottomSheetContext) {
        final theme = Theme.of(bottomSheetContext);

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  localization.reminderSound,
                  style: theme.textTheme.titleLarge,
                ),
                RadioGroup<String>(
                  groupValue: _selectedSound,
                  onChanged: (value) {
                    if (value == null) return;

                    setState(() {
                      _selectedSound = value;
                    });

                    Navigator.pop(bottomSheetContext);
                  },
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        value: 'default',
                        title: Text(localization.defaultSound),
                      ),
                      RadioListTile<String>(
                        value: 'silent',
                        title: Text(localization.silent),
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
}
