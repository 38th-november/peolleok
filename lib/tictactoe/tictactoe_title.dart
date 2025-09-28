import 'package:flutter/material.dart';

class GameTitle extends StatelessWidget {
  const GameTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      alignment: Alignment.center,
      child: const Text(
        "Tic Tac Toe GAME",
        style: TextStyle(
          fontSize: 20,
          color: Colors.white,
          fontFamily: 'DNFBitBitv2',
        ),
      ),
    );
  }
}
