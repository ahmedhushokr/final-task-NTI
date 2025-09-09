import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String textElv;
  final VoidCallback onElevated;

  const MyButton({super.key, required this.textElv, required this.onElevated});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 70),
        backgroundColor: Color(0xff65B741),
        foregroundColor: Colors.white,
        padding: EdgeInsets.all(20),
      ),
      child: Text(textElv),
      onPressed: onElevated,
    );
  }
}
