import 'package:flutter/material.dart';

void customShowDialog(
  BuildContext context,
  String text,
  String title, {
  String? buttontext,
  void Function()? onPressed,
}) => showDialog(
  requestFocus: true,
  context: context,
  builder: (BuildContext context) => AlertDialog(
    title: Text(title),
    content: Text(text),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Close'),
      ),
      buttontext != null
          ? TextButton(
              onPressed:
                  onPressed ??
                  () {
                    // Add your action here
                    Navigator.pop(context);
                  },
              child: Text(buttontext),
            )
          : SizedBox(),
    ],
  ),
);
