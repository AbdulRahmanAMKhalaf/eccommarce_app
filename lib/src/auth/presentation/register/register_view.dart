import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:quickmind_app/src/auth/presentation/login/login_view.dart';
import 'package:quickmind_app/src/auth/presentation/register/register_content.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locator<AuthBloc>(),
      child: Scaffold(
        body: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () => null,
              successCreateAccount: (message) {
                CustomSnackBar.showSuccess(context: context, message: message);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginView()),
                  (route) => false,
                );
              },
              fail: (reason) =>
                  CustomSnackBar.showSuccess(context: context, message: reason),
            );
          },
          child: RegisterContent(),
        ),
      ),
    );
  }
}
