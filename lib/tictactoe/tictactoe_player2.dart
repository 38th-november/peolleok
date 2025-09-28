import 'package:flutter/material.dart';

class PlayerTwoDisplay extends StatelessWidget {
  final bool isMyTurn;
  const PlayerTwoDisplay(this.isMyTurn, {super.key}); // const 추가

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisSize: MainAxisSize.min, // 컨텐츠 크기만큼만
        children: [
          Text(
            isMyTurn ? "Player2 " : "Player2 ",
            style: TextStyle(
              color: isMyTurn ? Colors.amberAccent : Colors.white,
              fontWeight: isMyTurn ? FontWeight.bold : FontWeight.normal,
              fontSize: 18,
            ),
          ),
          Image.asset(
            'assets/images/image_orange.png',
            width: 20, // 이미지 크기 조정
            height: 20,
          ),
          Text(
            isMyTurn ? " 순서입니다." : "",
            style: TextStyle(
              color: isMyTurn ? Colors.amberAccent : Colors.white,
              fontWeight: isMyTurn ? FontWeight.bold : FontWeight.normal,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
