import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_spacing/vertical_spacing.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/help_support/widgets/contact_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/help_support/widgets/faqs_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/help_support/widgets/support_message.dart';

class SupportContent extends StatelessWidget {
  const SupportContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FaqsSection(),
          VerticalSpacing(height: 3),
          ContactSection(),
          VerticalSpacing(height: 2),
          SupportMessage(),
        ],
      ),
    );
  }
}
