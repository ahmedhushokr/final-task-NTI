import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/feature/home/view/screens/cubit/text_cubit.dart';
import 'package:islamic_app/feature/home/view/screens/cubit/text_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.indigo.shade700,
        title: const Text(
          "أذكار المسلم",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 6,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            BlocBuilder<TextCubit, TextState>(
              builder: (context, state) {
                String text = "بسم الله الرحمن الرحيم";
                Color startColor = Colors.indigo.shade400;
                Color endColor = Colors.indigo.shade200;

                if (state is AlamdulAlah) {
                  text = "الحمد لله";
                  startColor = Colors.red.shade400;
                  endColor = Colors.red.shade200;
                }
                if (state is SobhanAlah) {
                  text = "سبحان الله";
                  startColor = Colors.purple.shade400;
                  endColor = Colors.purple.shade200;
                }
                if (state is AlahAkbar) {
                  text = "الله أكبر";
                  startColor = Colors.green.shade400;
                  endColor = Colors.green.shade200;
                }
                if (state is LaElahElaAlah) {
                  text = "لا إله إلا الله";
                  startColor = Colors.orange.shade400;
                  endColor = Colors.orange.shade200;
                }
                if (state is LaQoutaElaBAlah) {
                  text = "لا حول ولا قوة إلا بالله";
                  startColor = Colors.blue.shade400;
                  endColor = Colors.blue.shade200;
                }

                return Container(
                  width: double.infinity,
                  height: 160,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [startColor, endColor]),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: const Offset(4, 4),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    text,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _buildZekrTile(
                    context,
                    "الحمد لله",
                    Colors.red,
                    "audio/الحمد لله.mp3",
                    () => context.read<TextCubit>().alamdulAlah(),
                  ),
                  _buildZekrTile(
                    context,
                    "سبحان الله",
                    Colors.purple,
                    "audio/سبحان الله.mp3",
                    () => context.read<TextCubit>().sobhanAlah(),
                  ),
                  _buildZekrTile(
                    context,
                    "الله أكبر",
                    Colors.green,
                    "audio/الله اكبر.mp3",
                    () => context.read<TextCubit>().alahAkbar(),
                  ),
                  _buildZekrTile(
                    context,
                    "لا إله إلا الله",
                    Colors.orange,
                    "audio/لا اله الا الله.mp3",
                    () => context.read<TextCubit>().laElahElaAlah(),
                  ),
                  _buildZekrTile(
                    context,
                    "لا حول ولا قوة إلا بالله",
                    Colors.blue,
                    "audio/لا حول ولا قوة الا بالله.mp3",
                    () => context.read<TextCubit>().laQoutaElaBAlah(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildZekrTile(
    BuildContext context,
    String label,
    Color color,
    String audio,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: () {
        AudioPlayer().play(AssetSource(audio));
        onTap();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color.withOpacity(0.7), color]),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: const Offset(3, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
