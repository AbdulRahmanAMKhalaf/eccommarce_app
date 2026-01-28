import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart' hide State;
import 'package:quickmind_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:quickmind_app/src/auth/presentation/forget_password/forget_view.dart';
import 'package:quickmind_app/src/auth/presentation/register/register_view.dart';

class LoginContent extends StatefulWidget {
  const LoginContent({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _LoginContentState createState() => _LoginContentState();
}

class _LoginContentState extends State<LoginContent> {
  final _formKey = GlobalKey<FormState>(); // Key for form validation
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  @override
  void initState() {
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(24.0),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 64),
              child: CustomImage(
                isNetworkImage: false,
                assetPath: 'assets/images/logo.png',
                height: MediaQuery.of(context).size.height * 0.3,
              ),
            ),
            Text(
              'Welcome Back!',
              style: Theme.of(
                context,
              ).textTheme.titleLarge!.copyWith(fontSize: 26),
            ),
            VerticalSpacing(height: 1),
            Text(
              'Enter email and password to continue',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w700),
            ),
            VerticalSpacing(height: 3),
            CustomEmailTextField(controller: _emailController),
            VerticalSpacing(height: 2),
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                return CustomPasswordTextField(
                  controller: _passwordController,
                  suffixButton: () {
                    context.read<AuthBloc>().add(
                      AuthEvent.tooglePasswordIcon(),
                    );
                  },
                  sufIcon: context.read<AuthBloc>().isSecure
                      ? Icons.remove_moderator_sharp
                      : Icons.shield,
                  secureText: context.read<AuthBloc>().isSecure ? true : false,
                );
              },
            ),
            VerticalSpacing(height: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomTextButton(
                  text: 'Foreget Password?',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ForgetView()),
                    );
                  },
                ),
              ],
            ),
            VerticalSpacing(height: 2),
            BlocBuilder<AuthBloc, AuthState>(
              buildWhen: (previous, current) => current.maybeWhen(
                orElse: () => false,
                loading: () => true,
                fail: (reason) => true,
                successSignin: (message) => true,
              ),
              builder: (context, state) {
                return CustomButton(
                  isText: true,
                  text:
                      state.maybeWhen(orElse: () => false, loading: () => true)
                      ? 'Please Wait...'
                      : 'Login',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<AuthBloc>().add(
                        AuthEvent.login(
                          email: _emailController.text.trim(),
                          password: _passwordController.text.trim(),
                        ),
                      );
                    }
                  },
                );
              },
            ),
            VerticalSpacing(height: 3),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account? ",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w700),
                ),
                CustomTextButton(
                  text: 'Register Now',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterView()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
