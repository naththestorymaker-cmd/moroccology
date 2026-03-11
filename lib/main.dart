import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:morocology/providers/saved_provider.dart';
import 'package:morocology/screens/splash_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => SavedProvider(),
      child: const MorocologyApp(),
    ),
  );
}

class MorocologyApp extends StatelessWidget {
  const MorocologyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}