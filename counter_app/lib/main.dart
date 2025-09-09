import 'package:flutter/material.dart';

void main() {
  runApp(const CounterPoints());
}

class CounterPoints extends StatefulWidget {
  const CounterPoints({super.key});

  @override
  State<CounterPoints> createState() => _CounterPointsState();
}

class _CounterPointsState extends State<CounterPoints> {
  int teamAPoints = 0;
  int teamBPoints = 0;

  void resetScores() {
    setState(() {
      teamAPoints = 0;
      teamBPoints = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          title: const Text('Score Board'),
          actions: [
            IconButton(icon: const Icon(Icons.refresh), onPressed: resetScores),
          ],
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Expanded(
                  child: Card(
                    color: Colors.deepPurple.shade400,
                    margin: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Team A',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '$teamAPoints',
                          style: const TextStyle(
                            fontSize: 120,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () => setState(() => teamAPoints += 1),
                              icon: const Icon(Icons.add_circle, size: 40),
                              color: Colors.greenAccent,
                            ),
                            IconButton(
                              onPressed: () => setState(() => teamAPoints += 2),
                              icon: const Icon(Icons.exposure_plus_2, size: 40),
                              color: Colors.blueAccent,
                            ),
                            IconButton(
                              onPressed: () => setState(() => teamAPoints += 3),
                              icon: const Icon(
                                Icons.exposure_plus_2_outlined,
                                size: 40,
                              ),
                              color: Colors.redAccent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Card(
                    color: Colors.teal.shade400,
                    margin: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Team B',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '$teamBPoints',
                          style: const TextStyle(
                            fontSize: 120,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () => setState(() => teamBPoints += 1),
                              icon: const Icon(Icons.add_circle, size: 40),
                              color: Colors.greenAccent,
                            ),
                            IconButton(
                              onPressed: () => setState(() => teamBPoints += 2),
                              icon: const Icon(Icons.exposure_plus_2, size: 40),
                              color: Colors.blueAccent,
                            ),
                            IconButton(
                              onPressed: () => setState(() => teamBPoints += 3),
                              icon: const Icon(
                                Icons.exposure_plus_2_outlined,
                                size: 40,
                              ),
                              color: Colors.redAccent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
