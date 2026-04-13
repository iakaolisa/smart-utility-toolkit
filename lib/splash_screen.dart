import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:unit_converter/app_sizes.dart';
import 'package:unit_converter/converter_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToConverter();
    });
  }

  void _navigateToConverter() async {
    await Future.delayed(const Duration(seconds: 2));

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(microseconds: 1500),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const ConverterScreen(),

        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0A0A),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            SvgPicture.asset(
              'assets/logo.svg',
              width: context.wp(0.3),
              height: context.wp(0.3),
            ),
            const SizedBox(height: 20),
            Text(
              'Smart Utility ToolKit',
              style: TextStyle(
                fontSize: 20,
                fontWeight: .w400,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
