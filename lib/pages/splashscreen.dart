import 'dart:async';
import 'package:app/main.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const DarkS1nWolfHome()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      // Dark background to match app theme
      backgroundColor: const Color(0xff1a001f),
      body: SizedBox(
        height: size.height,
        width: size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // App logo
            Image.asset(
              "assets/applogo.png",
              fit: BoxFit.fitWidth,
              height: 200,
            ),
            const SizedBox(height: 20),

            // Glowing circular progress indicator
            CircularProgressIndicator(
              strokeWidth: 5,
              color: const Color(0xffb56eff),
              backgroundColor: const Color(0xff3c0060),
            ),
            const SizedBox(height: 15),

            // App name under the logo
            const Text(
              "Darks1nWolf",
              style: TextStyle(
                fontSize: 24,
                color: Color(0xffb56eff),
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                shadows: [
                  Shadow(
                      color: Color(0xff8e44ff),
                      blurRadius: 20,
                      offset: Offset(0, 0)),
                  Shadow(
                      color: Color(0xff00aaff),
                      blurRadius: 40,
                      offset: Offset(0, 0)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
