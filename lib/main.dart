import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'Login_Screen.dart';
import 'MarketplaceScreem.dart';

void main() {
  runApp(const ManosUnidasApp());
}

class ManosUnidasApp extends StatelessWidget {
  const ManosUnidasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manos Unidas',
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xffF8F5F0),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff0F8B8D),
          primary: const Color(0xff0F8B8D),
          secondary: const Color(0xffD4A017),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/login': (context) => const AuthScreen(),
        '/marketplace': (context) => const Market_place(),
      },
    );
  }
}
