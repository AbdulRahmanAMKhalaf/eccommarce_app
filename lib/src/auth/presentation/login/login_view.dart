import 'package:quickmind_app/src/home/home_view.dart';
import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:quickmind_app/src/auth/presentation/login/login_content.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => locator<AuthBloc>(),
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () => null,
              successSignin: (message) async {
                await locator<CacheHelper>().setData('isLoggedIn', true);
                if (context.mounted) {
                  CustomSnackBar.showSuccess(
                    context: context,
                    message: message,
                  );
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomeView()),
                    (route) => false,
                  );
                }
              },
              fail: (reason) =>
                  CustomSnackBar.showError(context: context, message: reason),
            );
          },
          child: Builder(builder: (context) => LoginContent()),
        ),
      ),
    );
  }
}
