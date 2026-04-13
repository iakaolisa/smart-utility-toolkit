import 'package:flutter/material.dart';
import 'package:unit_converter/splash_screen.dart';
import 'converter_screen.dart';

void main() {
  runApp(const ConverterApp());
}

class ConverterApp extends StatelessWidget {
  const ConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/converter': (context) => ConverterScreen(),
      },
    );
  }
}
