// lib/features/splash/animated_splash_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:irma_shop_2025start/features/main/view/main_page.dart'; // We will navigate to this page

class AnimatedSplashScreen extends StatefulWidget {
  const AnimatedSplashScreen({super.key});

  @override
  State<AnimatedSplashScreen> createState() => _AnimatedSplashScreenState();
}

class _AnimatedSplashScreenState extends State<AnimatedSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500), // Animation duration
    );

    // This creates the "bounce" effect shown in the video.
    // It grows, overshoots, and settles back.
    _scaleAnimation = Tween<double>(begin: 0.0, end: 3.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut, // The magic curve for the bounce!
      ),
    );

    // Start the animation as soon as the screen loads
    _controller.forward();

    // After a delay, navigate to the main part of the app
    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) { // Ensure the widget is still on screen before navigating
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const MainPage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Match the native splash background
      body: Center(
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Image.network(
            'https://img.freepik.com/free-vector/shop-with-sign-open-design_23-2148544029.jpg?semt=ais_hybrid&w=740&q=80',
            width: 150, // Adjust the final logo size as needed
          ),
        ),
      ),
    );
  }
}
