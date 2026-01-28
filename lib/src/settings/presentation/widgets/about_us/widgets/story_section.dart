import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';

class StorySection extends StatelessWidget {
  const StorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSection(
      sectionTitle: 'Our Story',
      sectionItems: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Founded in 2025, we set out to revolutionize how people consume news in the digital age. '
            'We combine cutting-edge technology with journalistic excellence to bring you a personalized news experience.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
