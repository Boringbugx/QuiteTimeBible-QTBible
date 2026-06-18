import 'package:flutter/material.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xff090909),
      body: Center(
        child: Text(
          "Prayer",
          style: TextStyle(fontSize: 28),
        ),
      ),
    );
  }
}