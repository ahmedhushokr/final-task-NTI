import 'package:flutter/material.dart';

class SonanScreen extends StatelessWidget {
  const SonanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> sonan = [
      {"name": "سنة الفجر", "rak3at": "ركعتان قبل الفجر"},
      {"name": "سنة الضحى", "rak3at": "ركعتان بعد الشروق"},
      {"name": "سنة الظهر", "rak3at": "ركعتان قبل الظهر + ركعتان بعده"},
      {"name": "سنة العصر", "rak3at": "لا سنة مؤكدة"},
      {"name": "سنة المغرب", "rak3at": "ركعتان بعد المغرب"},
      {"name": "سنة العشاء", "rak3at": "ركعتان بعد العشاء"},
      {"name": "الوتر", "rak3at": "ركعة أو ثلاث بعد العشاء"},
      {"name": "سنن التطوع", "rak3at": "ركعات مختلفة حسب الوقت"},
    ];

    final List<Color> colors = [
      Colors.deepPurple.shade400,
      Colors.teal.shade400,
      Colors.indigo.shade400,
      Colors.orange.shade400,
      Colors.pink.shade400,
      Colors.green.shade400,
      Colors.blue.shade400,
      Colors.brown.shade400,
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade700,
        title: const Text(
          "السنن الرواتب",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sonan.length,
        itemBuilder: (context, index) {
          final item = sonan[index];
          final color = colors[index % colors.length];

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withOpacity(0.7), color],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: const Offset(3, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                const Icon(Icons.mosque, color: Colors.white, size: 60),
                const SizedBox(height: 12),
                Text(
                  item["name"]!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item["rak3at"]!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.white70),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
