import 'package:flutter/material.dart';

class CommunitiesScreen extends StatelessWidget {
  const CommunitiesScreen({super.key});

  final List<Map<String, String>> communities = const [
    {
      "name": "Flutter Devs",
      "message": "New meetup scheduled next week 🎉",
      "time": "08:15",
    },
    {
      "name": "AI Researchers",
      "message": "Check out the new paper on LLMs 🤖",
      "time": "Yesterday",
    },
    {
      "name": "Gaming Squad",
      "message": "Tonight: PUBG tournament 🔥",
      "time": "Monday",
    },
    {
      "name": "Book Lovers",
      "message": "This month we read 'Atomic Habits' 📚",
      "time": "Sunday",
    },
    {
      "name": "Tech News",
      "message": "Apple event highlights available now 🍏",
      "time": "Saturday",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Communities',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: communities.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final community = communities[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.deepPurple.shade200,
              child: Text(
                community["name"]![0], // أول حرف من الاسم
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              community["name"]!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(community["message"]!),
            trailing: Text(
              community["time"]!,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          );
        },
      ),
    );
  }
}
