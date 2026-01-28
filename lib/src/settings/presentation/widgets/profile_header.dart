import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/domain/entities/user_entity.dart';
import 'package:quickmind_app/src/settings/presentation/bloc/settings_bloc.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    UserEntity? myUser;
    return BlocBuilder<SettingsBloc, SettingsState>(
      buildWhen: (previous, current) => current.maybeWhen(
        orElse: () => false,
        fail: (message) => true,
        successGetInfo: (user) => true,
      ),
      builder: (context, state) {
        bool successState = state.maybeWhen(
          orElse: () => false,
          successGetInfo: (user) {
            myUser = user;
            return true;
          },
        );
        return Column(
          children: [
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  Positioned(
                    left: 72,
                    top: 75,
                    height: 35,
                    width: 35,
                    child: BlocBuilder<SettingsBloc, SettingsState>(
                      buildWhen: (previous, current) => current.maybeMap(
                        orElse: () => false,
                        fail: (value) => true,
                        successUpdateInfo: (value) => true,
                      ),
                      builder: (context, state) => IconButton.filled(
                        iconSize: 20,
                        onPressed: () => customBottomSheet(context),
                        icon: Icon(Icons.edit),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const VerticalSpacing(height: 1),
            Text(
              successState ? myUser!.userName : 'Not Avaliable',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: Theme.of(context).brightness == Brightness.light
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            const VerticalSpacing(height: 0.3),
            Text(
              successState ? myUser!.emailAddress : 'Not Avaliable',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Theme.of(context).brightness == Brightness.light
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
            const VerticalSpacing(height: 3),
          ],
        );
      },
    );
  }
}
