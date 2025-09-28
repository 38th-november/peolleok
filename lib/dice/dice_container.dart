import 'package:first_app/dice/dice_roller.dart';
import 'package:flutter/material.dart';

class DiceContainer extends StatelessWidget {
  const DiceContainer(this.color1, this.color2, {super.key});

  final Color color1;
  final Color color2;

  DiceContainer.black({super.key})
    : color1 = Color.fromARGB(255, 0, 0, 0),
      color2 = Color.fromARGB(255, 45, 45, 45);

  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: [color1, color2],
          focalRadius: 10,
        ),
      ),
      child: Center(child: DiceRoller()),
    );
  }
}
