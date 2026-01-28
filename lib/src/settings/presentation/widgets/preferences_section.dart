import 'package:flutter/material.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_list_tile/custom_list_tile.dart';
import 'package:quickmind_app/core/reusable_widgets/custom_section/custom_section.dart';
import 'package:quickmind_app/core/theme/bloc/theme_bloc.dart';
import 'package:quickmind_app/src/settings/presentation/bloc/settings_bloc.dart';

class PreferencesSection extends StatelessWidget {
  const PreferencesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomSection(
          sectionTitle: 'Preferances',
          sectionItems: [
            // CustomListTile(
            //   title: 'Language',
            //   icon: Icons.language,
            //   trailing: CustomToggleButtons(
            //     isSelected: [true, false],
            //     labels: ['ar', 'en'],
            //     onPressed: (index) => index == 1 ? true : false,
            //   ),
            // ),
            BlocBuilder<SettingsBloc, SettingsState>(
              buildWhen: (previous, current) => current.maybeMap(
                orElse: () => false,
                fail: (value) => true,
                successtogglePFcm: (value) => true,
              ),
              builder: (context, state) => CustomListTile(
                title: 'Notifications',
                icon: Icons.notifications,
                trailing: CustomToggleButtons(
                  isSelected: [
                    state.maybeMap(
                          orElse: () => false,
                          successtogglePFcm: (value) =>
                              value.isActivate == true,
                        ) ||
                        locator<CacheHelper>().getBoolData('isEnabled') == true,
                    state.maybeMap(
                          orElse: () => false,
                          successtogglePFcm: (value) =>
                              value.isActivate == false,
                        ) ||
                        locator<CacheHelper>().getBoolData('isEnabled') ==
                            false,
                  ],
                  labels: ['on', 'off'],
                  onPressed: (index) {
                    context.read<SettingsBloc>().add(
                      SettingsEvent.accessNotifications(),
                    );
                    state.maybeMap(
                          orElse: () => false,
                          successtogglePFcm: (value) =>
                              value.isActivate == true,
                        )
                        ? index = 0
                        : index = 1;
                  },
                ),
              ),
            ),
            BlocBuilder<ThemeBloc, ThemeState>(
              buildWhen: (previous, current) => current.maybeMap(
                orElse: () => false,
                success: (value) => true,
              ),
              builder: (context, state) {
                return CustomListTile(
                  title: 'Dark Theme',
                  icon: Icons.dark_mode_rounded,
                  trailing: CustomToggleButtons(
                    isSelected: [
                      locator<CacheHelper>().getBoolData('isDark') == true,
                      locator<CacheHelper>().getBoolData('isDark') == false,
                    ],
                    labels: ['on', 'off'],
                    onPressed: (index) {
                      context.read<ThemeBloc>().add(ThemeEvent.changeTheme());
                      locator<CacheHelper>().getBoolData('isDark') == true
                          ? index = 0
                          : index = 1;
                    },
                  ),
                );
              },
            ),
          ],
        ),
        const VerticalSpacing(height: 3),
      ],
    );
  }
}
