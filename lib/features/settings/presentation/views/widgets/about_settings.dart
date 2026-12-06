
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:medicine_reminder/core/constants/assets.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:medicine_reminder/generated/l10n.dart';

import 'settings_section.dart';
import 'settings_tile.dart';

class AboutSettings extends StatefulWidget {
  const AboutSettings({super.key});

  @override
  State<AboutSettings> createState() => _AboutSettingsState();
}

class _AboutSettingsState extends State<AboutSettings> {
  late final Future<PackageInfo> _packageInfoFuture;

  @override
  void initState() {
    super.initState();
    _packageInfoFuture = PackageInfo.fromPlatform();
  }

  Future<void> _showAboutDialog(BuildContext context) async {
    final localization = S.of(context);
    final packageInfo = await _packageInfoFuture;

    if (!context.mounted) return;

    showDialog(
      context: context,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);

        return AlertDialog(
          icon: SvgPicture.asset(
            Assets.resourceImagesAppIcon,
            width: 64,
            height: 64,
          ),
          title: Text(
            '${localization.appName} ${localization.appName1}'.trim(),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                localization.splashTitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                '${localization.version} ${packageInfo.version}',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(localization.close),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final localization = S.of(context);

    return SettingsSection(
      title: localization.about,
      children: [
        SettingsTile(
          icon: Icons.info_outline,
          title: localization.aboutApp,
          subtitle: localization.learnMoreAboutApp,
          onTap: () => _showAboutDialog(context),
        ),

        const Divider(height: 1, indent: 72),

        SettingsTile(
          icon: Icons.privacy_tip_outlined,
          title: localization.privacyPolicy,
          subtitle: localization.readPrivacyPolicy,
          onTap: () {
            // TODO: Open Privacy Policy URL.
          },
        ),

        const Divider(height: 1, indent: 72),

        SettingsTile(
          icon: Icons.star_outline,
          title: localization.rateApp,
          subtitle: localization.shareFeedback,
          onTap: () {
            // TODO: Open Google Play listing.
          },
        ),

        const Divider(height: 1, indent: 72),

        FutureBuilder<PackageInfo>(
          future: _packageInfoFuture,
          builder: (context, snapshot) {
            final version = snapshot.hasData
                ? snapshot.data!.version
                : '...';

            return SettingsTile(
              icon: Icons.code,
              title: localization.appVersion,
              subtitle: '${localization.version} $version',
              trailing: const SizedBox.shrink(),
            );
          },
        ),
      ],
    );
  }
}
