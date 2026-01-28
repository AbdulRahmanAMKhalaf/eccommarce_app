import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/about_us/about_us_view.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/help_support/support_view.dart';

class HelpSupportSection extends StatelessWidget {
  const HelpSupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomSection(
          sectionTitle: 'Help & Support',
          sectionItems: [
            CustomListTile(
              title: 'Help & Support',
              icon: Icons.support_agent_outlined,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SupportView()),
              ),
            ),
            CustomListTile(
              title: 'About Us',
              icon: Icons.info,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutUsView()),
              ),
            ),
          ],
        ),
        const VerticalSpacing(height: 3),
      ],
    );
  }
}
