import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // TODO: Navigate to the next screen after a delay
    // Timer(const Duration(seconds: 3), () {
    //   Navigator.pushReplacementNamed(context, '/login'); 
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFC0CB), // Customizable pink color
      body: Center(
        child: Image.asset(
          'assets/images/logo.png',
          width: 250, // Adjust width as needed
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
