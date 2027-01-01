import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BeforeNoticeBanner extends StatelessWidget {
  const BeforeNoticeBanner({super.key});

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
          // 로기 캐릭터
          SvgPicture.asset(
            'assets/images/CH_nudge.svg',
            width: 48,
            height: 48,
          ),

          const SizedBox(width: 12),

          // 안내 문구
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '비포 기록을 연결해요',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                    color: Color(0xFF000000),
                  ),
                ),

                SizedBox(height: 2),

                Text(
                  '로기가 비교해줄게요',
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