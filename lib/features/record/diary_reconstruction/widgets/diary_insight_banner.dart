import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DiaryInsightBanner extends StatelessWidget {
  final String message;

  const DiaryInsightBanner({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),

      // 배너 디자인
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAFA),
        borderRadius: BorderRadius.circular(24),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 분홍색 캐릭터
          SvgPicture.asset(
            'assets/images/CH_Basic_7.svg',
            width: 46.287,
            height: 46,
          ),

          const SizedBox(width: 12),

          // AI 인사이트 피드백 문구
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.42,
                color: Color(0xFF171719),
              ),
            ),
          ),
        ],
      ),
    );
  }
}