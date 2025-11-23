import 'package:flutter/material.dart';
import 'package:ui_flutter_pro/screens/launch_screen.dart';
import 'package:ui_flutter_pro/screens/login_screen.dart';
import 'package:ui_flutter_pro/screens/main_screen.dart';
import 'package:ui_flutter_pro/screens/out_boarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/launch_screen',
    routes: {
      '/launch_screen' : (context) => LaunchScreen(),
      '/out_boarding_screen' : (context) => OutBoardingScreen(),
      '/login_screen' : (context) => LoginScreen(),
      '/main_screen' : (context) => MainScreen(),
    },
    );
  }
}