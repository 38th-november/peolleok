import 'package:first_app/question/answer_button.dart';
import 'package:first_app/question/questions.dart';
import 'package:flutter/material.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key, required this.onSelectAnswer});

  final void Function(String answer) onSelectAnswer;

  @override
  State<StatefulWidget> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  var currentQuestionIndex = 0;

  void answerQuestion(String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);
    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++; // 재빌드 -> UI 새로 그리기
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion =
        questions[currentQuestionIndex]; // 바뀐 currentQuestionIndex를 기반으로 questions에서 다음 문제 가져옴

    return Container(
      margin: EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Q. ${currentQuestion.text}',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontFamily: 'RIDIBatang',
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          ...currentQuestion.getShuffledOptions().map(
            (option) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AnswerButton(
                onTap: () {
                  answerQuestion(option);
                },
                answerText: option,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
