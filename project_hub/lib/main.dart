import 'package:flutter/material.dart';
import 'welcome.dart';

void main() {
  runApp(const MyNavbarApp());
}

class MyNavbarApp extends StatelessWidget {
  const MyNavbarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomeScreen(),
    );
  }
}