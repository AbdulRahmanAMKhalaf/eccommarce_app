import 'package:flutter/material.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/help_support/support_content.dart';

class SupportView extends StatelessWidget {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(title: Text('Help & Support')),
      body: SupportContent(),
    );
  }
}
