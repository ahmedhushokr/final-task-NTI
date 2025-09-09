import 'package:flutter/material.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Recent Calls',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 2,
        leading: const Icon(Icons.phone, color: Colors.green),
      ),
      body: ListView.separated(
        itemCount: 8,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green[200],
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text("Contact ${index + 1}"),
            subtitle: Text("Yesterday, 8:${index}0 PM"),
            trailing: Icon(
              index % 2 == 0 ? Icons.call_received : Icons.call_made,
              color: index % 2 == 0 ? Colors.red : Colors.green,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.green,
        child: const Icon(Icons.add_call),
      ),
    );
  }
}
