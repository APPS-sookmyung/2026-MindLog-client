import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const LoginButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFFF5E00),
          foregroundColor: Colors.white,

          // 내부 패딩
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
            vertical: 12,
          ),

          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.standard,

          // 모서리
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          // 텍스트 스타일
          textStyle: const TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            height: 1.45,
            leadingDistribution: TextLeadingDistribution.even,
          ),
        ),
        child: Text(text),
      ),
    );
  }
}