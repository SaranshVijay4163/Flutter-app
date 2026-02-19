
import 'dart:async';
import 'package:flutter/material.dart';
import 'home_page.dart'; // Update the path if necessary

class SplashScreen extends StatefulWidget {
   const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Set a timer to navigate to the HomePage after 10 seconds
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Optional: Set a background color
      body: Center(
        child: Image.asset(
          "assets/logo.png", // Ensure this matches the actual file path
          width: 200, // Adjust width if needed
          height: 200, // Adjust height if needed
          fit: BoxFit.contain, // Ensures the image scales nicely
        ),
      ),
    );
  }
}
