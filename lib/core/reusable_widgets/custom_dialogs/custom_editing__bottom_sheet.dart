import 'package:flutter/material.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_buttons/custom_button.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_spacing/vertical_spacing.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_text_fields/custom_email_text_field.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_text_fields/custom_text_field.dart';

Future<void> customBottomSheet(BuildContext context) {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Top bar with close button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Edit Account Info',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const VerticalSpacing(height: 3),

              // Name field
              CustomTextField(
                controller: nameController,
                label: 'Username',
                preIcon: Icons.person,
              ),

              const VerticalSpacing(height: 2),

              // Email field
              CustomEmailTextField(controller: emailController),
              const VerticalSpacing(height: 2),

              // Phone field
              CustomTextField(
                controller: phoneController,
                label: 'Phone Number',
                keyboardType: TextInputType.phone,
                preIcon: Icons.phone_android,
              ),
              const VerticalSpacing(height: 3),

              // Save button
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  isText: true,
                  text: 'Save Changes',
                  onPressed: () {},
                ),
              ),
              const VerticalSpacing(height: 1),
            ],
          ),
        ),
      );
    },
  );
}
