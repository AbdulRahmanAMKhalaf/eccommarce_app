import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart' hide State;
import 'package:quickmind_app/src/auth/presentation/bloc/auth_bloc.dart';

class ForgetContent extends StatefulWidget {
  const ForgetContent({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _ForgetContentState createState() => _ForgetContentState();
}

class _ForgetContentState extends State<ForgetContent> {
  late TextEditingController _emailController;
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    _emailController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.password,
                  color: Theme.of(context).primaryColor,
                  size: 30,
                ),
                SizedBox(width: 10),
                Text(
                  'Oops! Forgot Your Password?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ],
            ),
            VerticalSpacing(height: 2),
            Text(
              'Enter your email below, and we\'ll send a secure link to reset it and get you back to shopping!',
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            VerticalSpacing(height: 2),
            CustomEmailTextField(controller: _emailController),
            VerticalSpacing(height: 4),
            SizedBox(
              width: double.infinity,
              child: BlocBuilder<AuthBloc, AuthState>(
                buildWhen: (previous, current) =>
                    current.maybeWhen(orElse: () => false, loading: () => true),
                builder: (context, state) {
                  return CustomButton(
                    isText: true,
                    text:
                        state.maybeWhen(
                          orElse: () => false,
                          loading: () => true,
                          fail: (reason) => true,
                          successForgetPassword: (message) => true,
                        )
                        ? 'Please Wait...'
                        : 'Send Reset Password Link',
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                          AuthEvent.forgetPassword(
                            emailAddress: _emailController.text,
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
