import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onTap,
  });

  final String answerText;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style:
          ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 255, 255, 255),
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 40),
            elevation: 8,
            shadowColor: const Color.fromARGB(
              255,
              255,
              255,
              255,
            ).withValues(alpha: 0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 20,
              fontFamily: 'KoPubWorldDotumBold',
              letterSpacing: 1,
            ),
          ).copyWith(
            overlayColor: WidgetStateProperty.resolveWith<Color?>(
              (Set<WidgetState> states) {
                if (states.contains(WidgetState.hovered)) {
                  return const Color.fromARGB(255, 255, 250, 249)
                      .withValues(alpha: 0.3)
                      .withValues(
                        alpha: 0.3,
                      );
                }
                if (states.contains(WidgetState.pressed)) {
                  return const Color.fromARGB(
                    255,
                    255,
                    146,
                    121,
                  ).withValues(alpha: 0.4); // 프레스 시 좀 더 진하게
                }
                return null;
              },
            ),
          ),
      child: Text(
        answerText,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
