import 'package:quickmind_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart' hide State;
import 'package:quickmind_app/src/settings/presentation/bloc/settings_bloc.dart';

class ChangePasswordContent extends StatefulWidget {
  const ChangePasswordContent({super.key});

  @override
  State<ChangePasswordContent> createState() => _ChangePasswordContentState();
}

class _ChangePasswordContentState extends State<ChangePasswordContent> {
  late TextEditingController currentPasswordController;
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    currentPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    confirmPasswordController.dispose();
    newPasswordController.dispose();
    currentPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'For your security, please enter your current password'
            'and choose a strong new one.',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const VerticalSpacing(height: 3),
          // Current password
          BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (previous, current) => current.maybeMap(
              orElse: () => false,
              successToggle: (value) => true,
            ),
            builder: (context, state) {
              return CustomPasswordTextField(
                controller: currentPasswordController,
                label: 'Current Password',
                sufIcon: context.read<AuthBloc>().isSecure
                    ? Icons.remove_moderator_sharp
                    : Icons.shield,
                suffixButton: () => context.read()<AuthBloc>().add(
                  AuthEvent.tooglePasswordIcon(),
                ),
                secureText: context.read<AuthBloc>().isSecure ? true : false,
              );
            },
          ),
          const VerticalSpacing(),

          // New password
          BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (previous, current) => current.maybeMap(
              orElse: () => false,
              successToggle: (value) => true,
            ),
            builder: (context, state) {
              return CustomPasswordTextField(
                controller: newPasswordController,
                label: 'New Password',
                sufIcon: context.read<AuthBloc>().isSecure
                    ? Icons.remove_moderator_sharp
                    : Icons.shield,
                secureText: context.read<AuthBloc>().isSecure ? true : false,
                suffixButton: () => context.read()<AuthBloc>().add(
                  AuthEvent.tooglePasswordIcon(),
                ),
              );
            },
          ),
          VerticalSpacing(),

          // Confirm password
          BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (previous, current) => current.maybeMap(
              orElse: () => false,
              successToggle: (value) => true,
            ),
            builder: (context, state) {
              return CustomPasswordTextField(
                controller: confirmPasswordController,
                label: 'Confirm New Password',
                sufIcon: context.read<AuthBloc>().isSecure
                    ? Icons.remove_moderator_sharp
                    : Icons.shield,
                secureText: context.read<AuthBloc>().isSecure ? true : false,
                suffixButton: () => context.read()<AuthBloc>().add(
                  AuthEvent.tooglePasswordIcon(),
                ),
              );
            },
          ),
          const VerticalSpacing(height: 3),

          // Save button
          BlocBuilder<SettingsBloc, SettingsState>(
            buildWhen: (previous, current) => current.maybeWhen(
              orElse: () => false,
              fail: (message) => true,
              successChnagePassword: (message) => true,
              loading: () => true,
            ),
            builder: (context, state) =>
                state.maybeWhen(orElse: () => false, loading: () => true)
                ? CircularProgressIndicator()
                : BlocBuilder<SettingsBloc, SettingsState>(
                    buildWhen: (previous, current) => current.maybeWhen(
                      orElse: () => false,
                      loading: () => true,
                      fail: (message) => true,
                      successChnagePassword: (message) => true,
                    ),
                    builder: (context, state) {
                      return SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          isText: true,
                          text: 'Change Password',
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              context.read<SettingsBloc>().add(
                                SettingsEvent.changePassword(
                                  currentPassword:
                                      currentPasswordController.text,
                                  newPassword: newPasswordController.text,
                                  confirmNewPassword:
                                      confirmPasswordController.text,
                                ),
                              );
                            }
                          },
                        ),
                      );
                    },
                  ),
          ),
          VerticalSpacing(),
          Row(
            spacing: 10,
            children: [
              Icon(Icons.info, size: 18),
              Expanded(
                child: Text(
                  textAlign: TextAlign.start,
                  'Note: After changing your password, you will need to log in again using your new password.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
