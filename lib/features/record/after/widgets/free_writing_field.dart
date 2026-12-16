import 'package:flutter/material.dart';

class FreeWritingField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const FreeWritingField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 제목
        const Text(
          '머릿속에 떠오르는 생각을 작성해요',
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
          '생각나는 그대로, 짧게 적어도 괜찮아요',
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 15,
            fontWeight: FontWeight.w400,
            height: 1.45,
            color: Color(0xFF46474C),
          ),
        ),

        const SizedBox(height: 12),

        // 생각 입력 카드
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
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
              // 텍스트 입력창
              TextField(
                controller: controller,
                onChanged: onChanged,
                minLines: 2,
                maxLines: null,
                maxLength: 300,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                style: const TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.58,
                  color: Color(0xFF171719),
                ),
                decoration: const InputDecoration(
                  hintText:
                      '예) 오늘 발표에서 실수를 했어. 팀원들이 나를 원망하면 어떡하지?',
                  hintStyle: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.58,
                    color: Color.fromRGBO(55, 56, 60, 0.61),
                  ),
                  border: InputBorder.none,
                  isCollapsed: true,
                  contentPadding: EdgeInsets.zero,
                  counterText: '',
                ),
              ),

              const SizedBox(height: 12),

              // 실시간 글자 수
              Text(
                '${controller.text.characters.length}/300',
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