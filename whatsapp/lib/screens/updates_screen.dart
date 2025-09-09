import 'package:flutter/material.dart';
import 'package:whatsapp/screens/widgets/updates_widgets.dart';

class UpdateScreen extends StatelessWidget {
  const UpdateScreen({super.key});

  final List<Map<String, String>> updates = const [
    {
      "name": "User_01",
      "image": "https://via.placeholder.com/150/808080/FFFFFF?text=?",
    },
    {
      "name": "Anon_42",
      "image": "https://via.placeholder.com/150/696969/FFFFFF?text=?",
    },
    {
      "name": "Guest_99",
      "image": "https://via.placeholder.com/150/A9A9A9/FFFFFF?text=?",
    },
    {
      "name": "X_User",
      "image": "https://via.placeholder.com/150/2F4F4F/FFFFFF?text=?",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Updates', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1dac66),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: Text("My Status"),
              subtitle: Text("Tap to add status update"),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "Recent updates",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: updates.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final update = updates[index];
                return UpdateCard(
                  name: update["name"]!,
                  image: update["image"]!,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
