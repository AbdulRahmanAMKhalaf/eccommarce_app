import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_dialogs/custom_show_dialog.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';

class TermsOfServiceSection extends StatelessWidget {
  const TermsOfServiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSection(
      sectionTitle: 'Terms of Service',
      sectionItems: [
        CustomListTile(
          icon: Icons.check_circle_outline,
          title: 'Content Usage',
          onTap: () {
            customShowDialog(
              context,
              'By using our app, you agree to respect copyright laws and not reproduce content without proper attribution.',
              'Details',
            );
          },
        ),
        CustomListTile(
          icon: Icons.person_outline,
          title: 'User Accounts',
          onTap: () {
            customShowDialog(
              context,
              'Keep your login credentials secure and maintain appropriate use of commenting and sharing features.',
              'Details',
            );
          },
        ),
        CustomListTile(
          icon: Icons.block_outlined,
          title: 'Prohibited Actions',
          onTap: () {
            customShowDialog(
              context,
              'Users may not post inappropriate comments, spread misinformation, or engage in harassment of any kind.',
              'Details',
            );
          },
        ),
        CustomListTile(
          icon: Icons.warning_amber_outlined,
          title: 'Account Actions',
          onTap: () {
            customShowDialog(
              context,
              'We may suspend accounts that violate our terms, spread misinformation, or engage in abusive behavior.',
              'Details',
            );
          },
        ),
      ],
    );
  }
}
