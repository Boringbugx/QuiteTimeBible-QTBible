import 'package:flutter/material.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff090909),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Discover"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: const [
            Text(
              "Find Truth",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Explore faith, salvation, growth, and answers to life questions through scripture.",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            SizedBox(height: 30),

            DiscoverCard(
              title: "Faith",
              subtitle: "Understanding belief and trust in God",
            ),

            DiscoverCard(
              title: "Salvation",
              subtitle: "What it means and how it changes life",
            ),

            DiscoverCard(
              title: "Growth",
              subtitle: "Becoming stronger spiritually and mentally",
            ),

            DiscoverCard(
              title: "Ask the Bible AI (Coming Soon)",
              subtitle: "Get answers based only on scripture",
            ),
          ],
        ),
      ),
    );
  }
}

class DiscoverCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const DiscoverCard({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff171717),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}