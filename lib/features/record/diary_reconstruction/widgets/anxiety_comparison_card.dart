import 'package:flutter/material.dart';

class AnxietyComparisonCard extends StatelessWidget {
  final String title;
  final int score;
  final Color scoreColor;
  final String description;

  const AnxietyComparisonCard({
    super.key,
    required this.title,
    required this.score,
    required this.scoreColor,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Before / After 제목
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            height: 1.5,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 8),

        // 불안 점수 및 단위
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              '$score',
              style: TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 32,
                fontWeight: FontWeight.w700,
                height: 1.5,
                color: scoreColor,
              ),
            ),

            const SizedBox(width: 4),

            const Text(
              '점',
              style: TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.5,
                color: Colors.black,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // 하단 설명 문구
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.35,
            color: Color(0xFF727272),
          ),
        ),
      ],
    );
  }
}