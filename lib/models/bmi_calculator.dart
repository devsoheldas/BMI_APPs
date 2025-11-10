// lib/models/bmi_calculator.dart

import 'dart:math';

class BmiCalculator {
  // --- Input Data ---
  final double height; // in meters
  final double weight; // in kilograms

  double _bmiResult = 0.0;

  // Constructor to receive the user's data
  BmiCalculator({required this.height, required this.weight});

  // --- Core Calculation Logic ---
  double calculateBMI() {
    // Formula: weight (kg) / [height (m)]^2
    // Use pow(height, 2) for height squared
    _bmiResult = weight / pow(height, 2);
    // Return the result rounded to one decimal place
    return double.parse(_bmiResult.toStringAsFixed(1));
  }

  // --- Result Interpretation Logic ---
  String getResultText() {
    if (_bmiResult >= 25) {
      return 'Overweight';
    } else if (_bmiResult > 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  // --- Advice/Description Logic ---
  String getInterpretation() {
    if (_bmiResult >= 25) {
      return 'You have a higher than normal body weight. Try to exercise more.';
    } else if (_bmiResult > 18.5) {
      return 'You have a normal body weight. Good job!';
    } else {
      return 'You have a lower than normal body weight. You might need to eat a bit more.';
    }
  }
}