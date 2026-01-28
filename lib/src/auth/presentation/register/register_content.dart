import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart' hide State;
import 'package:quickmind_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:quickmind_app/src/auth/presentation/login/login_view.dart';

class RegisterContent extends StatefulWidget {
  const RegisterContent({super.key});

  @override
  State<RegisterContent> createState() => _RegisterContentState();
}

class _RegisterContentState extends State<RegisterContent> {
  final _formKey = GlobalKey<FormState>(); // Key for form validation
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _fNameController;
  late TextEditingController _lNameController;
  late TextEditingController _phoneNumberController;
  @override
  void initState() {
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _fNameController = TextEditingController();
    _lNameController = TextEditingController();
    _phoneNumberController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _fNameController.dispose();
    _lNameController.dispose();
    _phoneNumberController.dispose();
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
            VerticalSpacing(height: 1),
            Text(
              'Welcome To QuickMind !',
              style: Theme.of(
                context,
              ).textTheme.titleLarge!.copyWith(fontSize: 26),
            ),
            VerticalSpacing(height: 1),
            Text(
              'Enter Info To Create Your Account',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w700),
            ),
            VerticalSpacing(height: 3),
            Row(
              spacing: 14,
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _fNameController,
                    label: 'First Name',
                    preIcon: Icons.person_outline,
                    keyboardType: TextInputType.name,
                  ),
                ),
                Expanded(
                  child: CustomTextField(
                    controller: _lNameController,
                    label: 'Last Name',
                    preIcon: Icons.person_outline,
                    keyboardType: TextInputType.name,
                  ),
                ),
              ],
            ),
            VerticalSpacing(height: 2),
            CustomTextField(
              controller: _phoneNumberController,
              label: 'Phone Number',
              preIcon: Icons.phone_android_rounded,
              keyboardType: TextInputType.phone,
            ),
            VerticalSpacing(height: 2),
            CustomEmailTextField(controller: _emailController),
            VerticalSpacing(height: 2),
            BlocBuilder<AuthBloc, AuthState>(
              buildWhen: (previous, current) => current.maybeMap(
                orElse: () => false,
                fail: (reason) => true,
                successCreateAccount: (message) => true,
                loading: (value) => true,
              ),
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
            VerticalSpacing(height: 2),
            Row(
              spacing: 5,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.info, size: 18),
                Text(
                  'By signing up you agree to our Terms & Conditions',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            VerticalSpacing(height: 2),
            BlocBuilder<AuthBloc, AuthState>(
              buildWhen: (previous, current) => current.maybeWhen(
                orElse: () => false,
                fail: (reason) => true,
                successCreateAccount: (message) => true,
              ),

              builder: (context, state) {
                return CustomButton(
                  isText: true,
                  text:
                      state.maybeWhen(
                        orElse: () => false,
                        loading: () => true,
                        successCreateAccount: (message) => true,
                        fail: (reason) => true,
                      )
                      ? 'Please Wait...'
                      : 'Create Account',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<AuthBloc>().add(
                        AuthEvent.register(
                          firstName: _fNameController.text,
                          lastName: _lNameController.text,
                          phoneNumber: _phoneNumberController.text,
                          emailAddress: _emailController.text,
                          password: _passwordController.text,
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
                  "Have an account? ",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w700),
                ),
                CustomTextButton(
                  text: 'SignIn Now',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginView()),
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
