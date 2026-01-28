import 'package:flutter/material.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/about_us/about_us_content.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('About Us')),
      body: AboutUsContent(),
    );
  }
}
