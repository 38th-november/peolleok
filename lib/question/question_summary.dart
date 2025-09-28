import 'package:flutter/material.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary(this.summaryData, {super.key});
  final List<Map<String, Object>> summaryData;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final containerHeight = screenHeight * 0.5;

    return SizedBox(
      height: containerHeight,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.asMap().entries.map((entry) {
            final data = entry.value;
            return Container(
              margin: const EdgeInsets.only(bottom: 25),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 15,
                    backgroundColor: Colors.brown,
                    child: Text(
                      ((data['question_index'] as int) + 1).toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontFamily: 'KoPubWorldDotumBold',
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                data['question'] as String,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontFamily: 'KoPubWorldDotumBold',
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Image.asset(
                              (data['user_answer'] == data['correct_answer'])
                                  ? 'assets/icons/icon_o.png'
                                  : 'assets/icons/icon_x.png',
                              width: 40,
                              height: 40,
                            ),
                          ],
                        ),
                        Text(
                          '정답: ${data['correct_answer']}',
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
