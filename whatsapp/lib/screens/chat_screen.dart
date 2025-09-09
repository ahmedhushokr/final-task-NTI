import 'package:flutter/material.dart';

class ChatCard extends StatelessWidget {
  final String name;
  final String message;
  final String time;

  const ChatCard({
    super.key,
    required this.name,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(message),
      trailing: Text(
        time,
        style: const TextStyle(color: Colors.grey, fontSize: 12),
      ),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  final List<Map<String, String>> chats = const [
    {
      "name": "Ahmed Hassan",
      "message": "Hey, how are you?",
      "time": "10:20 AM",
    },
    {"name": "Mona Ali", "message": "Let’s meet tomorrow!", "time": "09:15 AM"},
    {
      "name": "Omar Khaled",
      "message": "I’ll send the files tonight.",
      "time": "Yesterday",
    },
    {
      "name": "Sara Mohamed",
      "message": "Call me when you’re free.",
      "time": "Yesterday",
    },
    {
      "name": "Youssef Adel",
      "message": "Thanks for your help!",
      "time": "Monday",
    },
    {"name": "Nourhan Fathy", "message": "😂😂😂", "time": "Sunday"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'WhatsApp',
          style: TextStyle(
            color: Color(0xFF1dac66),
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt_outlined, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFf6f5f3),
                borderRadius: BorderRadius.circular(20),
              ),
              height: 50,
              alignment: Alignment.center,
              child: const Row(
                children: [
                  SizedBox(width: 16),
                  Icon(Icons.search, color: Colors.black54),
                  SizedBox(width: 8),
                  Text("Search or start new chat"),
                ],
              ),
            ),
          ),
          // Chats
          Expanded(
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (context, index) {
                final chat = chats[index];
                return ChatCard(
                  name: chat["name"]!,
                  message: chat["message"]!,
                  time: chat["time"]!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
