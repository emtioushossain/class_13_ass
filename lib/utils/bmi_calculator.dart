import 'package:flutter/material.dart';

class BMIResult {
  final double bmi;
  final String category;
  final Color color;

  BMIResult(this.bmi, this.category, this.color);
}

class BMICalculator {
  static BMIResult? calculateBMI({
    required String weight,
    required String weightUnit,
    required String m,
    required String cm,
    required String ft,
    required String inch,
    required String heightUnit,
  }) {
    double? weightKg = double.tryParse(weight);
    if (weightKg == null) return null;

    if (weightUnit == "lb") {
      weightKg = weightKg * 0.45359237;
    }

    double heightM;

    if (heightUnit == "m") {
      heightM = double.tryParse(m) ?? 0;
    } else if (heightUnit == "cm") {
      heightM = (double.tryParse(cm) ?? 0) / 100;
    } else {
      double feet = double.tryParse(ft) ?? 0;
      double inches = double.tryParse(inch) ?? 0;

      if (inches >= 12) {
        feet += (inches ~/ 12);
        inches = inches % 12;
      }

      heightM = ((feet * 12) + inches) * 0.0254;
    }

    if (heightM <= 0) return null;

    double bmi = weightKg / (heightM * heightM);
    double result = double.parse(bmi.toStringAsFixed(1));

    // Category logic
    if (result < 18.5) {
      return BMIResult(result, "Underweight", Colors.blue);
    } else if (result < 25) {
      return BMIResult(result, "Normal", Colors.green);
    } else if (result < 30) {
      return BMIResult(result, "Overweight", Colors.orange);
    } else {
      return BMIResult(result, "Obese", Colors.red);
    }
  }
}
