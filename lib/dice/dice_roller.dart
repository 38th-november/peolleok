import 'dart:math';
import 'package:flutter/material.dart';
import 'package:first_app/dice/styled_text.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller>
    with SingleTickerProviderStateMixin {
  var currentDiceRoll = 2;
  late AnimationController _controller;
  late Animation<double> _rotation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _rotation = Tween<double>(begin: 0.5, end: 0.0)
        .chain(
          CurveTween(curve: Curves.bounceIn),
        )
        .animate(_controller);
  }

  void rollDice() {
    _controller.forward(from: 0.5); // 애니메이션 다시 시작
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        StyledText(
          'DICE GAME',
          color: const Color.fromARGB(255, 163, 213, 0),
          fontSize: 50,
        ),
        const SizedBox(height: 30),
        StyledText(
          'Roll the Dice!',
          color: Colors.white,
          fontSize: 20,
          isItalic: true,
        ),
        const SizedBox(height: 30),
        MouseRegion(
          cursor: SystemMouseCursors.click, // 마우스 포인터를 클릭 가능한 손 모양으로 변경
          child: GestureDetector(
            onTap: rollDice,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _rotation.value,
                  child: child,
                );
              },
              child: Image.asset(
                'assets/images/dice-$currentDiceRoll.png',
                width: 100,
                height: 100,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),
        const StyledText('🍀GOOD LUCK🍀', fontSize: 15, isFontStyleDNF: false),
      ],
    );
  }
}
