import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_spacing/vertical_spacing.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/about_us/widgets/contact_socials_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/about_us/widgets/mission_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/about_us/widgets/story_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/about_us/widgets/values_section.dart';

class AboutUsContent extends StatelessWidget {
  const AboutUsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Mission Section
        MissionSection(),

        const VerticalSpacing(height: 2.2),
        // Story Section
        StorySection(),

        const VerticalSpacing(height: 2.2),

        // Values Section
        ValuesSection(),

        const VerticalSpacing(height: 2.2),
        // Contact Section
        ContactSocialsSection(),
        const VerticalSpacing(height: 2.2),
      ],
    );
  }
}
