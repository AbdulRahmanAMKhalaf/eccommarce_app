import 'package:flutter_quill/flutter_quill.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/core/splash_screen/splash_screen.dart';
import 'package:quickmind_app/core/theme/bloc/theme_bloc.dart';
import 'package:quickmind_app/src/auth/presentation/login/login_view.dart';
import 'package:quickmind_app/src/home/home_view.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locator<ThemeBloc>(),
      child: BlocBuilder<ThemeBloc, ThemeState>(
        buildWhen: (previous, current) => current.maybeMap(
          orElse: () => false,
          success: (value) => true,
          loading: (value) => true,
        ),
        builder: (context, state) {
          return MaterialApp(
            title: 'Flutter Demo',
            localizationsDelegates: [FlutterQuillLocalizations.delegate],
            theme: locator<CacheHelper>().getBoolData('isDark') == true
                ? AppThemes.darkTheme
                : AppThemes.lightTheme,
            home: locator<CacheHelper>().getBoolData('isSplash') == false
                ? const SplashScreen()
                : locator<CacheHelper>().getBoolData('isLoggedIn') == false
                ? const LoginView()
                : const HomeView(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
