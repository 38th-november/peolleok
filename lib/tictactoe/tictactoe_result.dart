import 'package:flutter/material.dart';

class GameResult extends StatelessWidget {
  final String message;
  const GameResult(this.message, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      padding: const EdgeInsets.all(5),
      margin: const EdgeInsets.only(bottom: 30),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontFamily: 'KoPubWorldDotumMedium',
        ),
      ),
    );
  }
}
