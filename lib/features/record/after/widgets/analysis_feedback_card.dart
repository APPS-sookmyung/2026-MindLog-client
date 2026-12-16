import 'package:flutter/material.dart';

class AnalysisFeedbackCard extends StatelessWidget {
  final String category;
  final String title;
  final String content;

  const AnalysisFeedbackCard({
    super.key,
    required this.category,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),

      // 카드 디자인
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
            offset: Offset.zero,
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 주황색 체크 아이콘
          const Icon(
            Icons.check_circle,
            size: 24,
            color: Color(0xFFFF9200),
          ),

          const SizedBox(width: 8),

          // 텍스트 영역
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 인지 왜곡 유형 배지
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF4E6),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    category,
                    style: const TextStyle(
                      fontFamily: 'Pretendard',
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                      color: Color(0xFFFF9200),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // 피드백 제목
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                    color: Color(0xFF171719),
                  ),
                ),

                const SizedBox(height: 2),

                // 피드백 본문
                Text(
                  content,
                  style: const TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.58,
                    color: Color(0xFF171719),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}