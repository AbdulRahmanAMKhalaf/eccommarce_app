import 'package:flutter/material.dart';

class SupportMessage extends StatelessWidget {
  const SupportMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Car Wash Station support replies within 24–48 hours.',
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }
}
