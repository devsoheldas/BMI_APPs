import 'package:flutter/material.dart';
import '../models/bmi_calculator.dart'; // Import your logic class
import 'result_page.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  // --- Text Field Controllers ---
  // Controllers to capture input from TextFields
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _feetController = TextEditingController();
  final TextEditingController _inchController = TextEditingController();

  // --- Helper: Convert Feet/Inches to Meters ---
  double _convertToMeters(int feet, int inches) {
    // 1 foot = 12 inches
    // 1 inch = 0.0254 meters
    final totalInches = (feet * 12) + inches;
    return totalInches * 0.0254;
  }

  // --- Core Calculation and Navigation Logic ---
  void _calculateAndNavigate() {
    // 1. Parse Inputs (Handle Empty/Invalid input gracefully)
    final weight = double.tryParse(_weightController.text) ?? 0.0;
    final feet = int.tryParse(_feetController.text) ?? 0;
    final inches = int.tryParse(_inchController.text) ?? 0;

    // Check if essential values are provided and valid
    if (weight <= 0 || (feet <= 0 && inches <= 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid Weight, Feet, and Inches.')),
      );
      return;
    }

    // 2. Convert to Metric
    final heightInMeters = _convertToMeters(feet, inches);

    // 3. Create an instance of your calculator class
    BmiCalculator calculator = BmiCalculator(
      height: heightInMeters,
      weight: weight,
    );

    // 4. Perform calculations
    double bmi = calculator.calculateBMI();
    String result = calculator.getResultText();
    String interpretation = calculator.getInterpretation();

    // 5. Navigate to the results screen
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ResultPage(
          bmiResult: bmi.toString(),
          resultText: result,
          interpretation: interpretation,
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Clean up the controllers when the widget is disposed
    _weightController.dispose();
    _feetController.dispose();
    _inchController.dispose();
    super.dispose();
  }

  // --- UI Components ---
  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required String unit,
    int? maxLength,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      elevation: 5,
      color: const Color(0xFF1D1E33), // Darker shade for the card
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 18, color: Colors.white70),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    maxLength: maxLength,
                    style: const TextStyle(fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold),
                    decoration: InputDecoration(
                      hintText: '0',
                      hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.only(top: 15),
                      isDense: true,
                      counterText: '', // Hide default character counter
                    ),
                  ),
                ),
                Text(
                  unit,
                  style: const TextStyle(fontSize: 20, color: Colors.white70),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Calculator')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- 1. Weight Input Card ---
            _buildInputField(
              label: 'WEIGHT',
              controller: _weightController,
              unit: 'kg',
              maxLength: 5,
            ),

            // --- 2. Height Input Cards (Feet & Inches) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                children: [
                  Expanded(
                    child: _buildInputField(
                      label: 'HEIGHT (FEET)',
                      controller: _feetController,
                      unit: 'ft',
                      maxLength: 1,
                    ),
                  ),
                  Expanded(
                    child: _buildInputField(
                      label: 'HEIGHT (INCHES)',
                      controller: _inchController,
                      unit: 'in',
                      maxLength: 2,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // --- 3. Checker Button ---
            GestureDetector(
              onTap: _calculateAndNavigate,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.pink, // Accent color for the button
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'CHECK BMI',
                  style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}