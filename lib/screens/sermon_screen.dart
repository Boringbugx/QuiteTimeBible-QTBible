import 'package:flutter/material.dart';

class SermonScreen extends StatelessWidget {
  const SermonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xff090909),
      body: Center(
        child: Text(
          "Sermon",
          style: TextStyle(fontSize: 28),
        ),
      ),
    );
  }
}