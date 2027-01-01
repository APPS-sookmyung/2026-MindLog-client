import 'package:flutter/material.dart';

class BeforeRecordInfo extends StatelessWidget {
  final String date;
  final String name;
  final int anxietyScore;

  const BeforeRecordInfo({
    super.key,
    required this.date,
    required this.name,
    required this.anxietyScore,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 제목 행
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 4,
          ),
          child: _buildRow(
            dateText: '날짜',
            nameText: '이름',
            scoreText: '불안 수치',
            textColor: const Color(0xFF46474C),
            scoreColor: const Color(0xFF46474C),
          ),
        ),

        // 데이터 행
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 16,
          ),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: Color(0xFFEAEBEC),
                width: 1,
              ),
            ),
          ),
          child: _buildRow(
            dateText: date,
            nameText: name,
            scoreText: '$anxietyScore점',
            textColor: Colors.black,
            scoreColor: const Color(0xFFFF5E00),
          ),
        ),
      ],
    );
  }

  // 날짜, 이름, 불안 수치를 가로로 배치하는 함수
  Widget _buildRow({
    required String dateText,
    required String nameText,
    required String scoreText,
    required Color textColor,
    required Color scoreColor,
  }) {
    final textStyle = TextStyle(
      fontFamily: 'Pretendard',
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: textColor,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 날짜
        SizedBox(
          width: 60,
          child: Text(
            dateText,
            style: textStyle,
          ),
        ),

        const SizedBox(width: 8),

        // 이름
        Expanded(
          child: Text(
            nameText,
            style: textStyle,
          ),
        ),

        const SizedBox(width: 8),

        // 불안 수치
        SizedBox(
          width: 60,
          child: Text(
            scoreText,
            maxLines: 1,
            softWrap: false,
            style: textStyle.copyWith(
              color: scoreColor,
            ),
          ),
        ),
      ],
    );
  }
}