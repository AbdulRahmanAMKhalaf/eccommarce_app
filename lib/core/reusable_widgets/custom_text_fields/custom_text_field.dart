import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.sufIcon,
    this.preIcon,
    required this.controller,
    this.onFieldSubmitted,
    this.secureText = false,
    required this.label,
    this.suffixButton,
    this.onTap,
    this.readOnly = false,
    this.keyboardType = TextInputType.text,
    this.expands = false,
  });

  final String label;
  final TextEditingController controller;
  final void Function(String)? onFieldSubmitted;
  final bool secureText;

  final IconData? preIcon;
  final IconData? sufIcon;

  final void Function()? suffixButton;
  final void Function()? onTap;
  final bool readOnly;
  final TextInputType? keyboardType;
  final bool expands;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textAlignVertical: TextAlignVertical.top,
      readOnly: readOnly,
      expands: expands,
      enableSuggestions: true,
      maxLines: null,
      minLines: null,
      // ignore: deprecated_member_use
      toolbarOptions: ToolbarOptions(
        copy: true,
        cut: true,
        paste: true,
        selectAll: true,
      ),
      stylusHandwritingEnabled: true,
      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      decoration: InputDecoration(
        label: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            textHeightBehavior: TextHeightBehavior(
              applyHeightToFirstAscent: true,
              leadingDistribution: TextLeadingDistribution.even,
            ),
            selectionColor: Theme.of(context).brightness == Brightness.light
                ? Colors.red
                : Colors.white,
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.never,

        ///--------------------[ Icons ]---------------------///
        suffixIcon: sufIcon != null
            ? Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 4.0,
                  vertical: 4.0,
                ),
                child: IconButton(onPressed: suffixButton, icon: Icon(sufIcon)),
              )
            : null,
        prefixIcon: preIcon != null ? Icon(preIcon) : null,
      ),
      keyboardType: keyboardType,
      onTap: onTap,
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter your $label';
        }
        return null;
      },
      onFieldSubmitted: onFieldSubmitted,
      controller: controller,
      autocorrect: true,
      cursorColor: Theme.of(context).brightness == Brightness.light
          ? Colors.black
          : Colors.white,
      showCursor: true,
      obscureText: secureText,
    );
  }
}
