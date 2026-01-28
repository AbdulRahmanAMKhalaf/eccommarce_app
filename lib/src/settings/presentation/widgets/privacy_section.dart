import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/change_password/change_password_view.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/terms/terms_view.dart';

class PrivacySection extends StatelessWidget {
  const PrivacySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomSection(
          sectionTitle: 'Privecy & Security',
          sectionItems: [
            CustomListTile(
              title: 'Change Password',
              icon: Icons.lock,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ChangePasswordView()),
              ),
            ),

            CustomListTile(
              title: 'Policies & Terms',
              icon: Icons.security_outlined,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TermsView()),
              ),
            ),
          ],
        ),
        const VerticalSpacing(height: 3),
      ],
    );
  }
}
