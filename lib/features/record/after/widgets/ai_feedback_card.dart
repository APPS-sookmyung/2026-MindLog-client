import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AiFeedbackCard extends StatelessWidget {
  final String content;
  final String highlight;

  const AiFeedbackCard({
    super.key,
    required this.content,
    required this.highlight,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // AI 반박 피드백 제목
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/images/ic_sparkles.svg',
              width: 24,
              height: 24,
            ),

            const SizedBox(width: 2),

            const Text(
              'AI 반박 피드백',
              style: TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 17,
                fontWeight: FontWeight.w600,
                height: 1.5,
                color: Color(0xFF171719),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // AI 피드백 내용 카드
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.05),
                blurRadius: 16,
                spreadRadius: 0,
                offset: Offset(0, 0),
              ),
            ],
          ),
          child: Text.rich(
            TextSpan(
              children: _buildTextSpans(),
            ),
            style: const TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 1.42,
              color: Color(0xFF171719),
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  // 강조할 문구를 찾아 별도의 스타일 적용
  List<TextSpan> _buildTextSpans() {
    final int index = content.indexOf(highlight);

    // 강조할 문구가 없는 경우
    if (highlight.isEmpty || index == -1) {
      return [TextSpan(text: content)];
    }

    return [
      TextSpan(
        text: content.substring(0, index),
      ),
      TextSpan(
        text: highlight,
        style: const TextStyle(
          color: Color(0xFFFF5E00),
          fontWeight: FontWeight.w600,
        ),
      ),
      TextSpan(
        text: content.substring(index + highlight.length),
      ),
    ];
  }
}