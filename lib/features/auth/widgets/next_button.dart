import 'package:flutter/material.dart';

class NextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const NextButton({
    super.key,
    this.text = '다음으로',
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          // 활성화 상태
          backgroundColor: const Color(0xFFFF5E00),
          foregroundColor: Colors.white,

          // 비활성화 상태
          disabledBackgroundColor: const Color(0xFFF4F4F4),
          disabledForegroundColor: const Color(0xE02E2F33),

          // 내부 패딩
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 12,
          ),

          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.standard,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          textStyle: const TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 16,
            fontWeight: FontWeight.w500,
            height: 1.5,
            leadingDistribution: TextLeadingDistribution.even,
          ),
        ).copyWith(
          // Hover 효과 제거
          overlayColor: WidgetStateProperty.resolveWith<Color?>(
            (states) {
              if (states.contains(WidgetState.pressed)) {
                return null;
              }
              if (states.contains(WidgetState.hovered)) {
                return Colors.transparent;
              }
              return null;
            },
          ),
        ),
        child: Text(text),
      ),
    );
  }
}