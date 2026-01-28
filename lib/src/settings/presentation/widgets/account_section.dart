import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';

class AccountSection extends StatelessWidget {
  const AccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomSection(
          sectionTitle: 'Account',
          sectionItems: [
            CustomListTile(
              title: 'Edit Information',
              icon: Icons.edit_outlined,
              onTap: () => customBottomSheet(context),
            ),
            // CustomListTile(title: 'Payment Methods', icon: Icons.payment),
          ],
        ),
        const VerticalSpacing(height: 3),
      ],
    );
  }
}
