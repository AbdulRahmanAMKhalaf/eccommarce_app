import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/presentation/bloc/settings_bloc.dart';

class AccountActions extends StatelessWidget {
  const AccountActions({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      buildWhen: (previous, current) => current.maybeWhen(
        orElse: () => false,
        loading: () => true,
        successSignout: (message) => true,
      ),
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: double.infinity,
            child: BlocBuilder<SettingsBloc, SettingsState>(
              buildWhen: (previous, current) => current.maybeWhen(
                orElse: () => false,
                loading: () => true,
                successSignout: (message) => true,
                fail: (message) => true,
              ),
              builder: (context, state) {
                return CustomButton(
                  isText: true,
                  onPressed: () {
                    context.read<SettingsBloc>().add(SettingsEvent.signout());
                  },
                  text:
                      state.maybeWhen(orElse: () => true, loading: () => false)
                      ? 'Logout'
                      : 'Please wait...',
                );
              },
            ),
          ),

          const VerticalSpacing(height: 1.5),
          SizedBox(
            width: double.infinity,
            child: BlocBuilder<SettingsBloc, SettingsState>(
              buildWhen: (previous, current) => current.maybeWhen(
                orElse: () => false,
                loading: () => true,
                successDeleteAccount: (message) => true,
                fail: (message) => true,
              ),
              builder: (context, state) {
                return CustomButton(
                  isText: true,
                  onPressed: () => customShowDialog(
                    context,
                    onPressed: () => context.read<SettingsBloc>().add(
                      SettingsEvent.deleteAccount(),
                    ),
                    'Are you sure you want to delete your account?',
                    'Delete Account',
                    buttontext: 'I\'m Sure',
                  ),
                  text: 'Delete Account',
                );
              },
            ),
          ),
          const VerticalSpacing(height: 3),
        ],
      ),
    );
  }
}
