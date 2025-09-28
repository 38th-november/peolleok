import 'package:first_app/question/question_summary.dart';
import 'package:first_app/question/questions.dart';
import 'package:flutter/material.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onRestart, // 콜백 함수 추가
  });

  final List<String> chosenAnswers;
  final void Function() onRestart; // 재시작 함수

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  bool _isHovering = false;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < widget.chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answer,
        'user_answer': widget.chosenAnswers[i],
      });
    }

    return summary;
  }

  // 반응형 마진 계산
  EdgeInsets _getResponsiveMargin(double screenWidth) {
    if (screenWidth > 800) {
      return const EdgeInsets.all(40); // 데스크톱/태블릿
    } else if (screenWidth > 600) {
      return const EdgeInsets.all(25); // 큰 모바일
    } else {
      return const EdgeInsets.all(15); // 모바일
    }
  }

  // 반응형 제목 폰트 크기 계산
  double _getTitleFontSize(double screenWidth) {
    if (screenWidth > 800) {
      return 24; // 데스크톱/태블릿
    } else if (screenWidth > 600) {
      return 20; // 큰 모바일
    } else {
      return 18; // 모바일
    }
  }

  // 반응형 부제목 폰트 크기 계산
  double _getSubtitleFontSize(double screenWidth) {
    if (screenWidth > 800) {
      return 20; // 데스크톱/태블릿
    } else if (screenWidth > 600) {
      return 18; // 큰 모바일
    } else {
      return 16; // 모바일
    }
  }

  // 반응형 아이콘 크기 계산
  double _getIconSize(double screenWidth) {
    if (screenWidth > 800) {
      return 100; // 데스크톱/태블릿
    } else if (screenWidth > 600) {
      return 80; // 큰 모바일
    } else {
      return 70; // 모바일
    }
  }

  // 반응형 간격 계산
  double _getSpacing(double screenWidth, double baseSpacing) {
    if (screenWidth > 800) {
      return baseSpacing; // 데스크톱/태블릿
    } else if (screenWidth > 600) {
      return baseSpacing * 0.8; // 큰 모바일 (20% 감소)
    } else {
      return baseSpacing * 0.6; // 모바일 (40% 감소)
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;

    return SingleChildScrollView(
      // 스크롤 가능하게 만들기
      child: Container(
        constraints: BoxConstraints(
          minHeight: screenHeight, // 최소 높이를 화면 높이로 설정
        ),
        margin: _getResponsiveMargin(screenWidth),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 제목 텍스트 (반응형)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 600 ? 0 : 10, // 모바일에서 추가 패딩
              ),
              child: Text(
                '당신은 $numTotalQuestions문제 중에 $numCorrectQuestions문제를 맞혔어요!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'RIDIBatang',
                  fontSize: _getTitleFontSize(screenWidth),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: _getSpacing(screenWidth, 70)),

            // 질문 요약 (반응형)
            Container(
              constraints: BoxConstraints(
                maxHeight: screenHeight * 0.8,
              ),
              child: QuestionSummary(summaryData),
            ),

            SizedBox(height: _getSpacing(screenWidth, 50)),

            // 재시작 버튼 영역
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '다시 풀래요!',
                  style: TextStyle(
                    color: Colors.brown,
                    fontSize: _getSubtitleFontSize(screenWidth),
                    fontFamily: 'GumiRomance',
                  ),
                ),

                SizedBox(height: _getSpacing(screenWidth, 10)),

                // 재시작 아이콘 버튼
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  onEnter: (_) => setState(() => _isHovering = true),
                  onExit: (_) => setState(() => _isHovering = false),
                  child: GestureDetector(
                    onTap: widget.onRestart,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      // 모바일에서 더 큰 터치 영역을 위한 패딩
                      padding: screenWidth <= 600
                          ? const EdgeInsets.all(10)
                          : EdgeInsets.zero,
                      child: ColorFiltered(
                        colorFilter: _isHovering
                            ? const ColorFilter.matrix([
                                1.2, 0, 0, 0, 30, // 빨강 증가
                                0, 1.2, 0, 0, 30, // 초록 증가
                                0, 0, 1.2, 0, 30, // 파랑 증가
                                0, 0, 0, 1, 0, // 알파 유지
                              ])
                            : const ColorFilter.matrix([
                                1,
                                0,
                                0,
                                0,
                                0,
                                0,
                                1,
                                0,
                                0,
                                0,
                                0,
                                0,
                                1,
                                0,
                                0,
                                0,
                                0,
                                0,
                                1,
                                0,
                              ]),
                        child: Image.asset(
                          'assets/icons/icon_restart.png',
                          width: _getIconSize(screenWidth),
                          height: _getIconSize(screenWidth),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
