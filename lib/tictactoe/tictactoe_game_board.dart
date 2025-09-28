import 'dart:math';

import 'package:first_app/tictactoe/message.dart';
import 'package:first_app/tictactoe/tictactoe_message.dart';
import 'package:first_app/tictactoe/tictactoe_player1.dart';
import 'package:first_app/tictactoe/tictactoe_player2.dart';
import 'package:first_app/tictactoe/tictactoe_result.dart';
import 'package:first_app/tictactoe/tictactoe_status.dart';
import 'package:first_app/tictactoe/tictactoe_title.dart';
import 'package:flutter/material.dart';

/// Tic Tac Toe 게임 보드 위젯
class GameBoard extends StatefulWidget {
  /// 게임 종료 시 호출되는 콜백
  final VoidCallback? onExit;

  const GameBoard({super.key, this.onExit});

  @override
  State<GameBoard> createState() => _GameBoardState();
}

class _GameBoardState extends State<GameBoard> {
  // Constants
  static const int _boardSize = 3;
  static const int _totalCells = _boardSize * _boardSize;
  static const String _playerOneSymbol = "APPLE";
  static const String _playerTwoSymbol = "ORANGE";
  static const String _emptyCell = "";

  // 이미지 경로 상수
  static const String _playerOneImage = "assets/images/image_apple.png";
  static const String _playerTwoImage = "assets/images/image_orange.png";

  // State variables
  late List<List<String>> _board;
  bool _isPlayerOneTurn = true;
  GameStatus _gameStatus = GameStatus.start;

  @override
  void initState() {
    super.initState();
    _initializeBoard();
  }

  /// 게임 보드 초기화
  void _initializeBoard() {
    _board = List.generate(
      _boardSize,
      (_) => List.filled(_boardSize, _emptyCell),
    );
  }

  /// 셀에 마크 표시
  void _markCell(int row, int col) {
    if (!_canMarkCell(row, col)) return;

    setState(() {
      _board[row][col] = _getCurrentPlayerSymbol();
      _isPlayerOneTurn = !_isPlayerOneTurn;
      _updateGameStatus();
    });
  }

  /// 셀에 마크할 수 있는지 확인
  bool _canMarkCell(int row, int col) {
    return _gameStatus == GameStatus.play && _board[row][col] == _emptyCell;
  }

  /// 현재 플레이어의 심볼 반환
  String _getCurrentPlayerSymbol() {
    return _isPlayerOneTurn ? _playerOneSymbol : _playerTwoSymbol;
  }

  /// 심볼에 해당하는 이미지 경로 반환
  String? _getImagePath(String symbol) {
    switch (symbol) {
      case _playerOneSymbol:
        return _playerOneImage;
      case _playerTwoSymbol:
        return _playerTwoImage;
      default:
        return null;
    }
  }

  /// 게임 상태 업데이트
  void _updateGameStatus() {
    final winner = _getWinner();

    if (winner == _playerOneSymbol) {
      _gameStatus = GameStatus.playerOneWin;
    } else if (winner == _playerTwoSymbol) {
      _gameStatus = GameStatus.playerTwoWin;
    } else if (_isBoardFull()) {
      _gameStatus = GameStatus.draw;
    }
  }

  /// 승자 확인
  String _getWinner() {
    // 가로, 세로 체크
    for (int i = 0; i < _boardSize; i++) {
      final rowWinner = _checkLine(_board[i]);
      if (rowWinner.isNotEmpty) return rowWinner;

      final colWinner = _checkLine([_board[0][i], _board[1][i], _board[2][i]]);
      if (colWinner.isNotEmpty) return colWinner;
    }

    // 대각선 체크
    final mainDiagonal = [_board[0][0], _board[1][1], _board[2][2]];
    final mainDiagonalWinner = _checkLine(mainDiagonal);
    if (mainDiagonalWinner.isNotEmpty) return mainDiagonalWinner;

    final antiDiagonal = [_board[0][2], _board[1][1], _board[2][0]];
    final antiDiagonalWinner = _checkLine(antiDiagonal);
    if (antiDiagonalWinner.isNotEmpty) return antiDiagonalWinner;

    return _emptyCell;
  }

  /// 한 줄의 승부 확인
  String _checkLine(List<String> line) {
    if (line.every((cell) => cell.isNotEmpty && cell == line[0])) {
      return line[0];
    }
    return _emptyCell;
  }

  /// 보드가 가득 찼는지 확인
  bool _isBoardFull() {
    return _board.every((row) => row.every((cell) => cell.isNotEmpty));
  }

  /// 새 게임 시작
  void _startNewGame() {
    setState(() {
      _gameStatus = GameStatus.play;
      _initializeBoard();
      _isPlayerOneTurn = Random().nextBool(); // 랜덤 시작
    });
  }

  /// 게임 종료
  void _exitGame() {
    if (widget.onExit != null) {
      widget.onExit!();
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 30),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            _buildPlayerDisplayContainer(),
            Align(alignment: Alignment.center, child: _buildGameGrid()),
            if (_gameStatus != GameStatus.play) _buildMenuOverlay(),
            if (_gameStatus == GameStatus.play) _buildGameMessage(),
          ],
        ),
      ),
    );
  }

  /// 플레이어 표시 컨테이너
  Widget _buildPlayerDisplayContainer() {
    return Container(
      margin: const EdgeInsets.only(top: 70),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PlayerOneDisplay(_isPlayerOneTurn),
          PlayerTwoDisplay(!_isPlayerOneTurn),
        ],
      ),
    );
  }

  /// 게임 그리드 생성
  Widget _buildGameGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _totalCells,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _boardSize,
      ),
      itemBuilder: (_, index) {
        final row = index ~/ _boardSize;
        final col = index % _boardSize;
        return _buildBoardCell(row, col);
      },
    );
  }

  /// 보드 셀 생성 (이미지 포함)
  Widget _buildBoardCell(int row, int col) {
    final cellValue = _board[row][col];
    final imagePath = _getImagePath(cellValue);

    return MouseRegion(
      cursor: _canMarkCell(row, col)
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: () => _markCell(row, col),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white70,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: imagePath != null
              ? Image.asset(
                  imagePath,
                  width: 80,
                  height: 80,
                  fit: BoxFit.contain,
                )
              : const SizedBox.shrink(), // 빈 셀일 때
        ),
      ),
    );
  }

  /// 게임 메시지 표시
  Widget _buildGameMessage() {
    final message = _isPlayerOneTurn
        ? Message.playerOneTurn
        : Message.playerTwoTurn;
    return GameMessage(message);
  }

  /// 메뉴 오버레이
  Widget _buildMenuOverlay() {
    return Align(
      alignment: Alignment.center,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 360),
        padding: const EdgeInsets.all(30),
        decoration: _buildMenuDecoration(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const GameTitle(),
            const SizedBox(height: 24),
            _buildGameResult(),
            _buildPlayButton(),
            const SizedBox(height: 12),
            if (_gameStatus != GameStatus.start) _buildExitButton(),
          ],
        ),
      ),
    );
  }

  /// 메뉴 데코레이션
  BoxDecoration _buildMenuDecoration() {
    return BoxDecoration(
      color: const Color.fromARGB(169, 0, 0, 0),
      borderRadius: BorderRadius.circular(30),
      border: Border.all(color: Colors.black, width: 1),
      boxShadow: const [
        BoxShadow(
          color: Color.fromARGB(150, 0, 0, 0),
          offset: Offset(3, 3),
          blurRadius: 5,
          spreadRadius: 2,
        ),
      ],
    );
  }

  /// 게임 결과 표시
  Widget _buildGameResult() {
    switch (_gameStatus) {
      case GameStatus.playerOneWin:
        return GameResult(Message.playerOneWin);
      case GameStatus.playerTwoWin:
        return GameResult(Message.playerTwoWin);
      case GameStatus.draw:
        return GameResult(Message.gameIsDraw);
      default:
        return const SizedBox.shrink();
    }
  }

  /// 플레이 버튼
  Widget _buildPlayButton() {
    final isGameOver =
        _gameStatus != GameStatus.start && _gameStatus != GameStatus.play;

    return SizedBox(
      width: 180,
      child: ElevatedButton(
        onPressed: _startNewGame,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          backgroundColor: const Color.fromARGB(179, 20, 52, 100),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Text(
            isGameOver ? "게임 다시 시작" : "게임 시작",
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.white,
              fontFamily: 'Galmuri14',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  /// 종료 버튼
  Widget _buildExitButton() {
    return SizedBox(
      width: 180,
      child: ElevatedButton(
        onPressed: _exitGame,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          backgroundColor: const Color.fromARGB(179, 137, 141, 27),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 15),
          child: Text(
            "게임 종료",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: Colors.white,
              fontFamily: 'Galmuri14',
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
