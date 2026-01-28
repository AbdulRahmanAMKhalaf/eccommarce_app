import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_dialogs/custom_show_dialog.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';

class ContactSocialsSection extends StatelessWidget {
  const ContactSocialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSection(
      sectionTitle: 'Contact & Socials',
      sectionItems: [
        CustomListTile(
          icon: Icons.location_on_outlined,
          title: 'Our Newsroom',
          onTap: () => customShowDialog(
            context,
            'Our global newsroom operates 24/7 to bring you the latest news from around the world.',
            'Our Newsroom',
          ),
        ),
        CustomListTile(
          icon: Icons.link,
          title: 'Follow us',
          onTap: () => customShowDialog(
            context,
            'Stay updated with our latest stories on LinkedIn, Instagram, X, and Facebook.',
            'Follow us',
          ),
        ),
      ],
    );
  }
}
