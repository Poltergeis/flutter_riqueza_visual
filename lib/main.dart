// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riqueza_visual/provider/profile_provider.dart';
import 'package:flutter_riqueza_visual/view/profile_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileViewModel(),
      child: MaterialApp(
        title: 'Game Profile',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: const Color(0xFF667EEA),
          scaffoldBackgroundColor: const Color(0xFFF5F7FA),
          colorScheme: ColorScheme.fromSwatch().copyWith(
            primary: const Color(0xFF667EEA),
            secondary: const Color(0xFFF5576C),
          ),
          textTheme: const TextTheme(
            headlineLarge: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF667EEA),
            ),
            bodyLarge: TextStyle(
              fontSize: 16,
              color: Color(0xFF5A5A5A),
            ),
          ),
          useMaterial3: true,
        ),
        home: const ProfileScreen(),
      ),
    );
  }
}