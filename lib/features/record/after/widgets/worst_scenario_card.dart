import 'package:flutter/material.dart';

class WorstScenarioCard extends StatelessWidget {
  final String content;

  const WorstScenarioCard({
    super.key,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 제목
        const Text(
          '머릿속에 떠오르는 최악의 상황',
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 17,
            fontWeight: FontWeight.w600,
            height: 1.5,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 12),

        // 최악의 상황 기록 카드
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 기존 Before 기록 내용
              Text(
                content,
                style: const TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.58,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 12),

              // 글자 수 표시
              Text(
                '${content.characters.length}/300',
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  height: 1.35,
                  color: Color.fromRGBO(55, 56, 60, 0.61),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}