import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:quickmind_app/src/auth/presentation/forget_password/forget_content.dart';
import 'package:quickmind_app/src/auth/presentation/login/login_view.dart';

class ForgetView extends StatelessWidget {
  const ForgetView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Forgot Password')),
      body: BlocProvider(
        create: (context) => locator<AuthBloc>(),
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () => null,
              successForgetPassword: (message) {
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
          child: ForgetContent(),
        ),
      ),
    );
  }
}
