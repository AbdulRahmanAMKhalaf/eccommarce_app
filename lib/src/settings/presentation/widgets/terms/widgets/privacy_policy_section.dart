import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_dialogs/custom_show_dialog.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';

class PrivacyPolicySection extends StatelessWidget {
  const PrivacyPolicySection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSection(
      sectionTitle: 'Privacy Policy',
      sectionItems: [
        CustomListTile(
          icon: Icons.lock_outline,
          title: 'Data Collection',
          onTap: () {
            customShowDialog(
              context,
              'We collect reading preferences, bookmarks, and usage patterns to personalize your news experience and improve our service.',
              'Details',
            );
          },
        ),
        CustomListTile(
          icon: Icons.settings_outlined,
          title: 'Data Usage',
          onTap: () {
            customShowDialog(
              context,
              'We use your data to curate personalized news feeds, send relevant notifications, and enhance our content recommendations.',
              'Details',
            );
          },
        ),
        CustomListTile(
          icon: Icons.share_outlined,
          title: 'Content Sharing',
          onTap: () {
            customShowDialog(
              context,
              'When you share articles, we maintain attribution to original sources and respect copyright laws. We do not sell user data.',
              'Details',
            );
          },
        ),
        CustomListTile(
          icon: Icons.verified_user_outlined,
          title: 'Your Rights',
          onTap: () {
            customShowDialog(
              context,
              'You can manage your news preferences, delete saved articles, and control notification settings at any time.',
              'Details',
            );
          },
        ),
      ],
    );
  }
}
