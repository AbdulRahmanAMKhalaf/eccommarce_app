import 'package:flutter/material.dart';
import '../custom_spacing/vertical_spacing.dart';

class CustomSection extends StatelessWidget {
  const CustomSection({
    super.key,
    required this.sectionTitle,
    required this.sectionItems,
  });
  final String sectionTitle;
  final List<Widget> sectionItems;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(23.0),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).brightness == Brightness.light
                ? Theme.of(context).colorScheme.primary.withAlpha(51)
                : Theme.of(context).colorScheme.secondary.withAlpha(31),
            spreadRadius: 5,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(sectionTitle, style: Theme.of(context).textTheme.headlineSmall),
          const VerticalSpacing(height: 1),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: sectionItems,
          ),
        ],
      ),
    );
  }
}
