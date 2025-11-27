import 'package:alumni_developer/colors.dart';
import 'package:alumni_developer/data/model/home/profile.dart';
import 'package:alumni_developer/presentation/intro/splash/splash_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Hive.initFlutter();
  Hive.registerAdapter(ProfileAdapter());
  runApp(GetMaterialApp(
    home: SplashPage(),
    color: mainColor,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: mainColor, primary: mainColor, onPrimary: Colors.white, secondary: mainColor, onSecondary: Colors.white),
    ),
    debugShowCheckedModeBanner: false,
  ));
}
