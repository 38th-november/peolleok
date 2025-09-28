import 'package:first_app/question/bouncy_icon_button.dart';
import 'package:flutter/material.dart';

class QuizStartScreen extends StatefulWidget {
  const QuizStartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  State<QuizStartScreen> createState() => _QuizStartScreenState();
}

class _QuizStartScreenState extends State<QuizStartScreen>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/icons/icon_quiz.png', width: 400),
        Text(
          '전부 맞히면 진짜 대박!😲',
          style: TextStyle(
            fontFamily: 'GumiRomance', // 폰트 적용 예시
            fontSize: 20,
            color: Colors.black54,
          ),
        ),
        Text(
          '상식왕은 바로 당신?',
          style: TextStyle(
            fontFamily: 'GumiRomance', // 폰트 적용 예시
            fontSize: 20,
            color: const Color.fromARGB(255, 179, 119, 70),
          ),
        ),
        SizedBox(height: 30),
        BouncyIconButton(
          onPressed: () {
            widget.startQuiz();
          },
          icon: Image.asset('assets/icons/icon_start.png'),
          padding: EdgeInsets.only(left: 20, right: 20),
        ),
      ],
    );
  }
}
