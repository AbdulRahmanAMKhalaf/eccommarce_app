import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/presentation/login/login_view.dart';
import 'package:quickmind_app/src/settings/presentation/settings_content.dart';
import 'package:quickmind_app/src/settings/presentation/bloc/settings_bloc.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(title: const Text('Settings')),
      body: BlocProvider(
        create: (context) =>
            locator<SettingsBloc>()..add(SettingsEvent.getInfo()),
        child: BlocListener<SettingsBloc, SettingsState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () => null,
              successSignout: (message) async {
                await locator<CacheHelper>().setData('isLoggedIn', false);
                if (context.mounted) {
                  CustomSnackBar.showSuccess(
                    context: context,
                    message: message ?? 'Signout Successfully',
                  );
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginView()),
                    (route) => false,
                  );
                }
              },
              successDeleteAccount: (message) async {
                await locator<CacheHelper>().setData('isLoggedIn', false);
                if (context.mounted) {
                  CustomSnackBar.showSuccess(
                    context: context,
                    message: message ?? 'Delete Account Successfully',
                  );
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginView()),
                  );
                }
              },
              fail: (message) =>
                  CustomSnackBar.showError(context: context, message: message),
              successUpdateInfo: (message) {
                CustomSnackBar.showSuccess(
                  context: context,
                  message: message ?? 'Update Account Successfully',
                );
                // Navigator.pushAndRemoveUntil(
                //   context,
                //   MaterialPageRoute(builder: (context) => HomeView()),
                //   (route) => false,
                // );
              },
            );
          },
          child: Builder(builder: (context) => SettingsContent()),
        ),
      ),
    );
  }
}
