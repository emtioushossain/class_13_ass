import 'package:flutter/material.dart';

class HeightInput extends StatelessWidget {
  final String heightUnit;
  final Function(String) onUnitChanged;

  final TextEditingController mController;
  final TextEditingController cmController;
  final TextEditingController ftController;
  final TextEditingController inchController;

  const HeightInput({
    super.key,
    required this.heightUnit,
    required this.onUnitChanged,
    required this.mController,
    required this.cmController,
    required this.ftController,
    required this.inchController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Height", style: TextStyle(fontSize: 18)),

        ToggleButtons(
          isSelected: [
            heightUnit == "m",
            heightUnit == "cm",
            heightUnit == "ft",
          ],
          onPressed: (i) => onUnitChanged(["m", "cm", "ft"][i]),
          children: const [
            Text("m"),
            Text("cm"),
            Text("ft+in"),
          ],
        ),

        const SizedBox(height: 12),

        if (heightUnit == "m")
          TextField(
            controller: mController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Meters (e.g., 1.72)"),
          ),

        if (heightUnit == "cm")
          TextField(
            controller: cmController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Centimeters (e.g., 172)"),
          ),

        if (heightUnit == "ft")
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: ftController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Feet"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: inchController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Inches"),
                  onChanged: (val) {
                    double? inch = double.tryParse(val);
                    if (inch != null && inch >= 12) {
                      double ft = double.tryParse(ftController.text) ?? 0;
                      ft += (inch ~/ 12);
                      inch = inch % 12;

                      ftController.text = ft.toString();
                      inchController.text = inch.toString();
                    }
                  },
                ),
              ),
            ],
          ),
      ],
    );
  }
}
