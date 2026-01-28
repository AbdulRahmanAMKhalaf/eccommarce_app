import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';

class MissionSection extends StatelessWidget {
  const MissionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSection(
      sectionTitle: 'Our Mission',
      sectionItems: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Our mission is to deliver accurate, timely, and relevant news to our readers, empowering them with knowledge and insights about the world around them.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
