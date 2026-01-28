import 'package:flutter/material.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/terms/terms_content.dart';

class TermsView extends StatelessWidget {
  const TermsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Policies & Terms')),
      body: TermsContent(),
    );
  }
}
