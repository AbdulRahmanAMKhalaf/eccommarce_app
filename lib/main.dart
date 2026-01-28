import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/firebase_options.dart';
import 'package:quickmind_app/my_app.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await locatorSetup();
  await locator.allReady();
  await preAppSetup();
  await locator<CacheHelper>().setData('isSplash', true);
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}
