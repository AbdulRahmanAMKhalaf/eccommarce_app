import 'package:quickmind_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/presentation/login/login_view.dart';
import 'package:quickmind_app/src/settings/presentation/bloc/settings_bloc.dart';
import 'package:quickmind_app/src/settings/presentation/widgets/change_password/change_password_content.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Change Password')),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => locator<SettingsBloc>()),
          BlocProvider(create: (context) => locator<AuthBloc>()),
        ],
        child: BlocListener<SettingsBloc, SettingsState>(
          listener: (context, state) {
            state.maybeMap(
              orElse: () => false,
              fail: (value) => CustomSnackBar.showError(
                context: context,
                message: value.message,
              ),
              successChnagePassword: (value) {
                CustomSnackBar.showSuccess(
                  context: context,
                  message: value.message ?? 'Change Password Suucessfully',
                );
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginView()),
                  (route) => false,
                );
              },
            );
          },
          child: ChangePasswordContent(),
        ),
      ),
    );
  }
}
