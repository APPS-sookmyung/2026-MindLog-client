import 'package:flutter/material.dart';
import 'cognitive_distortion_card.dart';

class CognitiveDistortionList extends StatelessWidget {
  final List<CognitiveDistortionCard> cards;

  const CognitiveDistortionList({
    super.key,
    required this.cards,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 영역 제목
        Text(
          '${cards.length}가지 왜곡 패턴을 발견했어요',
          style: const TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.4,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 16),

        // 가로 스크롤 영역
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = 0; i < cards.length; i++) ...[
                cards[i],

                if (i != cards.length - 1)
                  const SizedBox(width: 16),
              ],
            ],
          ),
        ),
      ],
    );
  }
}