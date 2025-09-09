import 'package:flutter/material.dart';

class ScreemTwo extends StatefulWidget {
  const ScreemTwo({super.key});

  @override
  State<ScreemTwo> createState() => _ScreemTwoState();
}

class _ScreemTwoState extends State<ScreemTwo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'BMI ',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Color(0xffFFB534),
              ),
            ),
            Text(
              'Calculator ',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Color(0xff65B741),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
