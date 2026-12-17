import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DiaryReconstructionBanner extends StatelessWidget {
  const DiaryReconstructionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAE3),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 노란색 캐릭터
          SvgPicture.asset(
            'assets/images/CH_nudge.svg',
            width: 46,
            height: 46,
          ),

          const SizedBox(width: 12),

          // 텍스트 영역
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 제목
                Text(
                  '일기를 재구성해요',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                    color: Colors.black,
                  ),
                ),

                SizedBox(height: 2),

                // 본문
                Text(
                  '불안 수치를 다시 구성해볼까요?',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.42,
                    color: Color(0xFF5A5C63),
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