import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_dialogs/custom_show_dialog.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';

class FaqsSection extends StatelessWidget {
  const FaqsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSection(
      sectionTitle: 'FAQs',
      sectionItems: [
        CustomListTile(
          title: 'How do I book a car wash appointment?',
          onTap: () {
            customShowDialog(
              context,
              'Tap "Book Now", choose your service, pick a time slot, and confirm.',
              'answer',
            );
          },
        ),
        CustomListTile(
          title: 'Can I pay at the station or only through the app?',
          onTap: () {
            customShowDialog(
              context,
              'You can pay securely in-app or at the station after your wash.',
              'answer',
            );
          },
        ),
        CustomListTile(
          title: 'What if I miss my appointment?',
          onTap: () {
            customShowDialog(
              context,
              'You can reschedule within 24 hours at no extra cost.',
              'answer',
            );
          },
        ),
        CustomListTile(
          title: 'Do you offer eco-friendly wash options?',
          onTap: () {
            customShowDialog(
              context,
              'Yes, we use water-saving methods and biodegradable products.',
              'answer',
            );
          },
        ),
      ],
    );
  }
}
