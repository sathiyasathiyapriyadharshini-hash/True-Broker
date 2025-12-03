import 'package:flutter/material.dart';
import 'walkthrough screen.dart';

class splashscreen extends StatefulWidget {
  const splashscreen({super.key});

  @override
  State<splashscreen> createState() => _splashscreenState();
}

class _splashscreenState extends State<splashscreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Walkthrough()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldBackgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      body: Center(
          child: Image.asset(
            'assets/splash screen.png',
            width: screenWidth * 0.8,
            height: (screenWidth * 0.8) * (9/16),
            fit: BoxFit.contain,
          )
      ),
    );
  }
}