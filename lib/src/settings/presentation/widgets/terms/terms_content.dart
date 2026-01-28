import 'package:flutter/material.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/terms/widgets/privacy_policy_section.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/terms/widgets/terms_of_service_section.dart';

class TermsContent extends StatelessWidget {
  const TermsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const PrivacyPolicySection(),
          const SizedBox(height: 20),
          const TermsOfServiceSection(),
          const SizedBox(height: 20),
          Text(
            'For full details, please review the complete Privacy Policy and Terms of Service on our website.',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
