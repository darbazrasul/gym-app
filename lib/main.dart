import 'package:flutter/material.dart';
import 'screens/auth_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const UstGymApp());
}

class UstGymApp extends StatelessWidget {
  const UstGymApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UST Gym',
      debugShowCheckedModeBanner: false,
      theme: buildNeonDarkTheme(),
      home: const AuthScreen(),
    );
  }
}
