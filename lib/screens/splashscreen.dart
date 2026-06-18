import 'dart:async';
import 'package:QTBible/navigation/bottom_nav.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

    @override
    void initState() {
      super.initState();

      controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 2),
      )..repeat(reverse: true);

      _navigate();
    }

    Future<void> _navigate() async {
      await Future.delayed(const Duration(seconds: 6));

      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => const BottomNav(),
        ),
      );
    }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, controller.value * -12),
              child: child,
            );
          },
          child: const Text(
            "SELAH",
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w300,
              letterSpacing: 12,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
