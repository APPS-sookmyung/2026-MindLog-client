import 'package:flutter/material.dart';

class ThoughtSummaryCard extends StatelessWidget {
  final int anxietyScore;
  final String content;

  const ThoughtSummaryCard({
    super.key,
    required this.anxietyScore,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 영역 제목
        const Text(
          '이렇게 생각했어요',
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.4,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 16),

        // 사용자 생각 요약 카드
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color.fromRGBO(
                112, 115, 124, 0.08,
              ),
              width: 1,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(18, 18, 19, 0.04),
                blurRadius: 16,
                spreadRadius: 0,
                offset: Offset(0, 0),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 불안 수치 배지
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFAF7),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '불안 $anxietyScore점',
                  style: const TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    height: 1.35,
                    color: Color(0xFFFF5E00),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // 사용자가 작성한 생각
              Text(
                content,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  color: Color(0xFF171719),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}