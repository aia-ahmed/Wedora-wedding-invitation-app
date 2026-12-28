// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:wedding_app/screens/splash_screen.dart';

void main() {
  runApp(const Wedding_App());
}

class Wedding_App extends StatefulWidget {
  const Wedding_App({super.key});

  @override
  State<Wedding_App> createState() => _Wedding_AppState();
}

class _Wedding_AppState extends State<Wedding_App> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );

  }
}