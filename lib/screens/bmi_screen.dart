import 'package:flutter/material.dart';
import '../utils/bmi_calculator.dart';
import '../widgets/weight_input.dart';
import '../widgets/height_input.dart';
import '../widgets/result_card.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  // Controllers for weight & height
  final TextEditingController weightController = TextEditingController();
  String weightUnit = "kg";

  final TextEditingController mController = TextEditingController();
  final TextEditingController cmController = TextEditingController();
  final TextEditingController ftController = TextEditingController();
  final TextEditingController inchController = TextEditingController();
  String heightUnit = "cm";

  double? bmiValue;
  String category = "";
  Color categoryColor = Colors.grey.shade300;

  void showError(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  void calculate() {
    try {
      final result = BMICalculator.calculateBMI(
        weight: weightController.text,
        weightUnit: weightUnit,
        m: mController.text,
        cm: cmController.text,
        ft: ftController.text,
        inch: inchController.text,
        heightUnit: heightUnit,
      );

      if (result == null) {
        showError("Invalid input! Please check your values.");
        return;
      }

      setState(() {
        bmiValue = result.bmi;
        category = result.category;
        categoryColor = result.color;
      });
    } catch (e) {
      showError("Something went wrong!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BMI Calculator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            WeightInput(
              controller: weightController,
              unit: weightUnit,
              onUnitChanged: (u) => setState(() => weightUnit = u),
            ),

            const SizedBox(height: 20),

            HeightInput(
              heightUnit: heightUnit,
              onUnitChanged: (u) => setState(() => heightUnit = u),
              mController: mController,
              cmController: cmController,
              ftController: ftController,
              inchController: inchController,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calculate,
              child: const Text("Calculate BMI"),
            ),

            const SizedBox(height: 20),

            if (bmiValue != null)
              ResultCard(
                bmi: bmiValue!,
                category: category,
                color: categoryColor,
              ),
          ],
        ),
      ),
    );
  }
}
