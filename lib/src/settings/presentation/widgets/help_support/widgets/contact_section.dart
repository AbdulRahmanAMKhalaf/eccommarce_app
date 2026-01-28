import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_dialogs/custom_show_dialog.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSection(
      sectionTitle: 'Contact us',
      sectionItems: [
        CustomListTile(
          icon: Icons.headset_mic_outlined,
          title: 'Chat now',
          trailing: Text(
            'Coming Soon',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        CustomListTile(
          icon: Icons.email_outlined,
          title: 'Email support',
          onTap: () {
            customShowDialog(
              context,
              'Email us at abood.ayman135@gmail.com for immediate assistance.',
              'answer',
            );
          },
        ),
        CustomListTile(
          icon: Icons.call_outlined,
          title: 'Call us',
          onTap: () {
            customShowDialog(
              context,
              'Call us at +962770130018 for immediate assistance.',
              'answer',
            );
          },
        ),
      ],
    );
  }
}
