import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CognitiveDistortionCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String quote;
  final String feedback;

  const CognitiveDistortionCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.quote,
    required this.feedback,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 196,
      constraints: const BoxConstraints(
        minHeight: 169,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),

        // 테두리
        border: Border.all(
          color: const Color(0xFFF4F6F8),
          width: 1,
        ),

        // 그라데이션 배경
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Color(0x00FFFFFF),
          ],
          stops: [0.0664, 0.9308],
        ),

        // 그림자
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(18, 18, 19, 0.04),
            blurRadius: 16,
            spreadRadius: 0,
            offset: Offset.zero,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 캐릭터, 유형 이름, 화살표
          Row(
            children: [
              SvgPicture.asset(
                imagePath,
                width: 36,
                height: 36,
              ),

              const SizedBox(width: 2),

              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                    color: Color(0xFF121213),
                  ),
                ),
              ),

              const SizedBox(
                width: 24,
                height: 24,
                child: Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: Color(0xFFCAD1D6),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 사용자가 작성한 생각 인용문
          SizedBox(
            height: 40,
            width: double.infinity,
            child: Text(
              '“$quote”',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.4,
                color: Color(0xFF121213),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // 구분선
          const Divider(
            height: 1,
            thickness: 1,
            color: Color(0xFFE7EAEE),
          ),

          const SizedBox(height: 12),

          // 하단 AI 피드백
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(
                'assets/images/ic_sparkles.svg',
                width: 12,
                height: 12,
              ),

              const SizedBox(width: 4),

              Expanded(
                child: Text(
                  feedback,
                  style: const TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.35,
                    color: Color(0xFF747886),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}