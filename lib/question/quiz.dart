import 'package:first_app/question/question_screen.dart';
import 'package:first_app/question/questions.dart';
import 'package:first_app/question/quiz_start_screen.dart';
import 'package:first_app/question/results_screen.dart';
import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  var activeScreen = 'start-screen';
  List<String> selectedAnswers = [];

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  void restartQuiz() {
    // 재시작 함수 추가
    setState(() {
      selectedAnswers = []; // 선택한 답변 초기화
      activeScreen = 'start-screen'; // 시작 화면으로 이동
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = QuizStartScreen(switchScreen);

    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionScreen(onSelectAnswer: chooseAnswer);
    }

    if (activeScreen == 'results-screen') {
      screenWidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
        onRestart: restartQuiz, // 재시작 함수 전달
      );
    }

    return screenWidget;
  }
}
