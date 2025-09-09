import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.name, required this.icon});
  final String name;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        //suffix: Icon(Icons.email),
        suffixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        labelText: name,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),

          borderSide: BorderSide(width: 8, color: Colors.blueGrey),
        ),
      ),
    );
  }
}
