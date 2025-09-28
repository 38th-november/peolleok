import 'package:flutter/material.dart';

class QuizContainer extends StatelessWidget {
  const QuizContainer(this.child, this.color1, this.color2, {super.key});

  final Widget child; //QuizStartScreen()
  final Color color1;
  final Color color2;

  QuizContainer.white(Widget widget, {super.key})
    : child = widget,
      color1 = Color.fromARGB(255, 255, 224, 217),
      color2 = Color.fromARGB(255, 255, 248, 222);

  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2],
          begin: Alignment(0.0, -0.5), // 좌상단
          end: Alignment(0.5, 0.3), // 우하단
        ),
      ),
      child: Center(child: child),
    );
  }
}
