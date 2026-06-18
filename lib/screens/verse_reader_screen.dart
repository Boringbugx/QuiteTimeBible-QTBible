import 'package:flutter/material.dart';
import 'discover_screen.dart';

class VerseReaderScreen extends StatelessWidget {
  final String bookName;
  final int chapter;

  const VerseReaderScreen({
    super.key,
    required this.bookName,
    required this.chapter,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> verses = [
      "Blessed are the poor in spirit, for theirs is the kingdom of heaven.",
      "Blessed are those who mourn, for they shall be comforted.",
      "Blessed are the meek, for they shall inherit the earth.",
      "Blessed are those who hunger and thirst for righteousness.",
      "Blessed are the merciful, for they shall obtain mercy.",
      "Blessed are the pure in heart, for they shall see God.",
    ];

    return Scaffold(
      backgroundColor: const Color(0xff090909),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("$bookName $chapter"),

        actions: [
          IconButton(
            icon: const Icon(Icons.explore),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DiscoverScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Text(
              "CHAPTER $chapter",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 20),

            // 🔥 FULL CONTINUOUS TEXT (NO BREAKS)
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  height: 1.7,
                ),
                children: [
                  for (int i = 0; i < verses.length; i++) ...[
                    TextSpan(
                      text: "${i + 1} ",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.35),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text: "${verses[i]} ",
                    ),
                  ]
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}