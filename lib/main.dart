// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/input_page.dart';

void main() => runApp(const BMICalculator());

class BMICalculator extends StatelessWidget {
  const BMICalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      // Define a custom theme for an awesome UI
      theme: ThemeData.dark().copyWith(
          primaryColor: const Color(0xFF0A0E21), // Dark blue background for AppBar
          scaffoldBackgroundColor: const Color(0xFF0A0E21), // Dark blue app background
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0A0E21),
          )
      ),
      home: const InputPage(),
    );
  }
}