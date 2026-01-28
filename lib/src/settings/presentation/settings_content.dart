import 'package:flutter/material.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/account_actions.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/preferences_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/privacy_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/profile_header.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/help_support_section.dart';

class SettingsContent extends StatelessWidget {
  const SettingsContent({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        ProfileHeader(),
        // AccountSection(),
        PreferencesSection(),
        PrivacySection(),
        HelpSupportSection(),
        AccountActions(),
      ],
    );
  }
}
