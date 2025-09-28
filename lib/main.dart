import 'package:first_app/dice/dice_container.dart';
import 'package:first_app/question/quiz.dart';
import 'package:first_app/question/quiz_container.dart';
import 'package:first_app/tictactoe/tictactoe_container.dart';
import 'package:first_app/tictactoe/tictactoe_game_board.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: MainScreen(),
      ),
    ),
  );
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  String currentScreen = 'main'; // 'main', 'dice', 'quiz'
  bool _isDiceHovering = false;
  bool _isQuizHovering = false;
  bool _isTictactoeHovering = false;

  void goToDice() {
    setState(() {
      currentScreen = 'dice';
    });
  }

  void goToQuiz() {
    setState(() {
      currentScreen = 'quiz';
    });
  }

  void goToMain() {
    setState(() {
      currentScreen = 'main';
    });
  }

  void goToTictactoe() {
    setState(() {
      currentScreen = 'tictactoe';
    });
  }

  // 반응형 패딩 계산
  EdgeInsets _getResponsivePadding(double screenWidth) {
    if (screenWidth > 1200) {
      return const EdgeInsets.symmetric(horizontal: 200); // 데스크톱
    } else if (screenWidth > 800) {
      return const EdgeInsets.symmetric(horizontal: 100); // 태블릿
    } else if (screenWidth > 600) {
      return const EdgeInsets.symmetric(horizontal: 50); // 큰 모바일
    } else {
      return const EdgeInsets.symmetric(horizontal: 20); // 모바일
    }
  }

  // 반응형 버튼 높이 계산
  double _getButtonHeight(double screenWidth) {
    if (screenWidth > 800) {
      return 60; // 데스크톱/태블릿
    } else {
      return 70; // 모바일 (더 큰 터치 영역)
    }
  }

  // 반응형 폰트 크기 계산
  double _getFontSize(double screenWidth) {
    if (screenWidth > 800) {
      return 17; // 데스크톱/태블릿
    } else {
      return 15; // 모바일 (더 큰 폰트)
    }
  }

  // 반응형 아이콘 크기 계산
  double _getIconSize(double screenWidth) {
    if (screenWidth > 800) {
      return 30; // 데스크톱/태블릿
    } else {
      return 35; // 모바일 (더 큰 아이콘)
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // 화면 전환
    if (currentScreen == 'dice') {
      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          toolbarHeight: 70,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
          title: Text(
            '주사위 게임',
            style: TextStyle(
              fontFamily: 'DNFBitBitv2',
              fontSize: _getFontSize(screenWidth),
            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: goToMain,
          ),
        ),
        body: DiceContainer.black(),
      );
    }

    if (currentScreen == 'quiz') {
      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          toolbarHeight: 70,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black,
          title: Text(
            '퀴즈 게임',
            style: TextStyle(
              fontFamily: 'DNFBitBitv2',
              fontSize: _getFontSize(screenWidth),
            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: goToMain,
          ),
        ),
        body: QuizContainer.white(
          Stack(
            children: [
              Quiz(),
            ],
          ),
        ),
      );
    }

    if (currentScreen == 'tictactoe') {
      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          toolbarHeight: 70,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.white,
          title: Text(
            'Tic Tac Toe',
            style: TextStyle(
              fontFamily: 'DNFBitBitv2',
              fontSize: _getFontSize(screenWidth),
            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: goToMain,
          ),
        ),
        body: TictactoeContainer(
          Stack(
            children: [
              GameBoard(onExit: goToMain),
            ],
          ),
        ),
      );
    }

    // 메인 화면
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        toolbarHeight: screenWidth > 600 ? 100 : 80, // 모바일에서 더 작은 앱바
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/icons/icon_tomato.png',
              width: screenWidth > 600 ? 40 : 30, // 모바일에서 더 작은 아이콘
              height: screenWidth > 600 ? 40 : 30,
            ),
            const SizedBox(width: 8),
            Flexible(
              // 텍스트가 넘칠 경우 대비
              child: Text(
                '게임을 선택해주세요.',
                style: TextStyle(
                  fontFamily: 'DNFBitBitv2',
                  fontSize: screenWidth > 600 ? 17 : 15, // 모바일에서 더 작은 폰트
                  color: Colors.black,
                ),
                overflow: TextOverflow.ellipsis, // 텍스트 넘침 처리
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/image_sky.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        width: double.infinity,
        child: Column(
          children: [
            // 메인 콘텐츠 영역
            Expanded(
              child: Padding(
                padding: _getResponsivePadding(screenWidth),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 주사위 게임 버튼
                    MouseRegion(
                      onEnter: (_) => setState(() => _isDiceHovering = true),
                      onExit: (_) => setState(() => _isDiceHovering = false),
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: goToDice,
                        child: Container(
                          height: _getButtonHeight(screenWidth),
                          decoration: BoxDecoration(
                            color: _isDiceHovering
                                ? const Color.fromARGB(99, 0, 204, 255)
                                : Colors.transparent,
                            border: Border.all(
                              color: const Color.fromARGB(184, 0, 162, 255),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(
                              8,
                            ), // 모바일 친화적인 둥근 모서리
                            boxShadow: const [
                              BoxShadow(
                                color: Color.fromARGB(73, 40, 129, 143),
                                offset: Offset(2, 2),
                                blurRadius: 0,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/icon_dice_pixel.png',
                                width: _getIconSize(screenWidth),
                                height: _getIconSize(screenWidth),
                              ),
                              SizedBox(width: screenWidth > 600 ? 12 : 8),
                              Text(
                                '주사위 게임',
                                style: TextStyle(
                                  fontSize: _getFontSize(screenWidth),
                                  fontFamily: 'Galmuri14',
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(
                      height: screenWidth > 600 ? 30 : 25,
                    ), // 모바일에서 더 작은 간격
                    // 퀴즈 게임 버튼
                    MouseRegion(
                      onEnter: (_) => setState(() => _isQuizHovering = true),
                      onExit: (_) => setState(() => _isQuizHovering = false),
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: goToQuiz,
                        child: Container(
                          height: _getButtonHeight(screenWidth),
                          decoration: BoxDecoration(
                            color: _isQuizHovering
                                ? const Color.fromARGB(97, 255, 208, 0)
                                : Colors.transparent,
                            border: Border.all(
                              color: const Color.fromARGB(179, 246, 255, 0),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: const [
                              BoxShadow(
                                color: Color.fromARGB(144, 177, 175, 58),
                                offset: Offset(2, 2),
                                blurRadius: 0,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/icon_quiz_pixel.png',
                                width:
                                    _getIconSize(screenWidth) -
                                    2, // 퀴즈 아이콘은 조금 더 작게
                                height: _getIconSize(screenWidth) - 2,
                              ),
                              SizedBox(width: screenWidth > 600 ? 12 : 8),
                              Text(
                                '퀴즈 게임',
                                style: TextStyle(
                                  fontSize: _getFontSize(screenWidth),
                                  fontFamily: 'Galmuri14',
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: screenWidth > 600 ? 30 : 25),

                    // Tic Tac Toe 게임 버튼
                    MouseRegion(
                      onEnter: (_) =>
                          setState(() => _isTictactoeHovering = true),
                      onExit: (_) =>
                          setState(() => _isTictactoeHovering = false),
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: goToTictactoe,
                        child: Container(
                          height: _getButtonHeight(screenWidth),
                          decoration: BoxDecoration(
                            color: _isTictactoeHovering
                                ? const Color.fromARGB(95, 255, 0, 128)
                                : Colors.transparent,
                            border: Border.all(
                              color: const Color.fromARGB(184, 255, 0, 195),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: const [
                              BoxShadow(
                                color: Color.fromARGB(70, 143, 40, 95),
                                offset: Offset(2, 2),
                                blurRadius: 0,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/icon_shootingstar.png',
                                width:
                                    _getIconSize(screenWidth) +
                                    3, // 별 아이콘은 조금 더 크게
                                height: _getIconSize(screenWidth) + 3,
                              ),
                              SizedBox(width: screenWidth > 600 ? 12 : 8),
                              Text(
                                'Tic Tac Toe',
                                style: TextStyle(
                                  fontSize: _getFontSize(screenWidth),
                                  fontFamily: 'Galmuri14',
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Footer - Copyright 문구 (전체 폭 사용)
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                bottom: screenWidth > 600 ? 20 : 15, // 모바일에서 더 작은 여백
              ),
              child: Text(
                '© 2025 Jinah Park. All rights reserved.',
                style: TextStyle(
                  fontSize: screenWidth > 600 ? 12 : 10, // 모바일에서 더 작은 폰트
                  color: const Color.fromARGB(221, 255, 255, 255),
                  fontFamily: 'Galmuri14',
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
