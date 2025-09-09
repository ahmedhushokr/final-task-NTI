import 'package:bmi/feature/view/home/screens/gender_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BMICalculator());
}

class BMICalculator extends StatelessWidget {
  const BMICalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange, // اللون البرتقالي الأساسي
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrange, // لون AppBar إذا أردت توحيده
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange, // لون الأزرار
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const GenderScreen(),
    );
  }
}
