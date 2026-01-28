import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_dialogs/custom_show_dialog.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';

class ValuesSection extends StatelessWidget {
  const ValuesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSection(
      sectionTitle: 'Our Values',
      sectionItems: [
        CustomListTile(
          icon: Icons.fact_check_outlined,
          title: 'Accuracy',
          onTap: () => customShowDialog(
            context,
            'We are committed to fact-based reporting and thorough verification of all our stories.',
            'Accuracy',
          ),
        ),
        CustomListTile(
          icon: Icons.access_time,
          title: 'Timeliness',
          onTap: () => customShowDialog(
            context,
            'We deliver breaking news and updates as they happen, keeping you informed 24/7.',
            'Timeliness',
          ),
        ),
        CustomListTile(
          icon: Icons.public,
          title: 'Global Coverage',
          onTap: () => customShowDialog(
            context,
            'We bring you news from around the world, covering topics that matter to you.',
            'Global Coverage',
          ),
        ),
      ],
    );
  }
}
