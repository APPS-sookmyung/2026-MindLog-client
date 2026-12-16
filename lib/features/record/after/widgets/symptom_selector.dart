import 'package:flutter/material.dart';

class SymptomSelector extends StatelessWidget {
  final Set<String> selectedSymptoms;
  final ValueChanged<String> onSymptomTap;

  const SymptomSelector({
    super.key,
    required this.selectedSymptoms,
    required this.onSymptomTap,
  });

  // 선택할 수 있는 증상 목록
  static const List<String> symptoms = [
    '손 떨림',
    '식은땀',
    '어지러움',
    '복통',
    '긴장',
    '목소리 떨림',
    '심박수 증가',
    '기타',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 제목
        const Text(
          '지금 나의 상황은 어떤가요?',
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.4,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 2),

        // 부제목
        const Text(
          '가장 비슷한 증상을 골라주세요',
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 15,
            fontWeight: FontWeight.w400,
            height: 1.45,
            color: Color(0xFF46474C),
          ),
        ),

        const SizedBox(height: 12),

        // 증상 선택 버튼
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: symptoms.map((symptom) {
            return _buildSymptomChip(symptom);
          }).toList(),
        ),
      ],
    );
  }

  // 증상 버튼 하나를 생성하는 함수
  Widget _buildSymptomChip(String symptom) {
    final bool isSelected =
        selectedSymptoms.contains(symptom);

    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected
            ? const Color(0xFFFEEEE5)
            : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected
                ? const Color(0xFFF55A00)
                : const Color(0xFFE1E2E4),
            width: 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => onSymptomTap(symptom),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 8,
            ),
            child: Text(
              symptom,
              style: TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                height: 1.4,
                color: isSelected
                    ? const Color(0xFFF55A00)
                    : const Color(0xFF46474C),
              ),
            ),
          ),
        ),
      ),
    );
  }
}