//!Custom Widgets
import 'package:first_app/dice_roller.dart';
import 'package:flutter/material.dart';

import 'package:first_app/styled_text.dart';

const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  // GradientContainer({Key}):super(key: Key);
  const GradientContainer(this.color1, this.color2, {super.key});

  const GradientContainer.yellow({super.key})
    : color1 = Colors.amberAccent,
      color2 = Colors.pink;

  final Color color1;
  final Color color2;

  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: const Center(child: DiceRoller()),
    );
  }
}
