import 'package:flutter/material.dart';

class TermsItem extends StatelessWidget {
  final String text;
  final bool isChecked;
  final bool isRequired;
  final VoidCallback onTap;

  const TermsItem({
    super.key,
    required this.text,
    required this.isChecked,
    required this.onTap,
    this.isRequired = true,
  });

  @override
  Widget build(BuildContext context) {
    const selectedColor = Color(0xFFFF5E00);
    const unselectedColor = Color(0x6EFF5E00);

    return DecoratedBox(
      // 하단 구분선
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFF4F6F8),
            width: 1,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            // 약관 선택 영역
            Expanded(
              child: Semantics(
                checked: isChecked,
                button: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onTap,
                  child: Row(
                    children: [
                      // 체크 아이콘
                      SizedBox(
                        width: 24,
                        child: Center(
                          child: Container(
                            width: 19.8,
                            height: 19.8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isChecked
                                  ? selectedColor
                                  : Colors.transparent,
                              border: Border.all(
                                color: isChecked
                                    ? selectedColor
                                    : unselectedColor,
                                width: 1.5,
                              ),
                            ),
                            child: Icon(
                              Icons.check,
                              size: 13,
                              color: isChecked
                                  ? Colors.white
                                  : unselectedColor,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      // 약관 텍스트
                      Expanded(
                        child: Text(
                          text,
                          style: TextStyle(
                            fontFamily: 'Pretendard',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            height: 1.5,
                            color: !isRequired && !isChecked
                                ? const Color(0xFFBFC0C4)
                                : const Color(0xFF171719),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(width: 8),

            // 상세 약관 화살표
            // TODO: 상세 약관 화면 완성 후 이동 기능 연결
            SizedBox(
              width: 8,
              height: 16,
              child: Center(
                child: Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: const Color(0xFFC7C7C7),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}