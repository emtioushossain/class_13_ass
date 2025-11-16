import 'package:flutter/material.dart';

class WeightInput extends StatelessWidget {
  final TextEditingController controller;
  final String unit;
  final Function(String) onUnitChanged;

  const WeightInput({
    super.key,
    required this.controller,
    required this.unit,
    required this.onUnitChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Weight", style: TextStyle(fontSize: 18)),

        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Enter weight"),
              ),
            ),
            const SizedBox(width: 12),
            ToggleButtons(
              isSelected: [unit == "kg", unit == "lb"],
              onPressed: (index) =>
                  onUnitChanged(index == 0 ? "kg" : "lb"),
              children: const [Text("kg"), Text("lb")],
            ),
          ],
        )
      ],
    );
  }
}
