import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GoogleLoginButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const GoogleLoginButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF121213),

          // 내부 패딩
          padding: const EdgeInsets.all(16),

          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.standard,

          // 테두리
          side: const BorderSide(
            color: Color(0xFFE7EAEE),
            width: 1,
          ),

          // 모서리
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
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

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 구글 로고
            SvgPicture.asset(
              'assets/images/google_logo.svg',
              width: 24,
              height: 24,
            ),

            const SizedBox(width: 12),

            // 버튼 텍스트
            const Flexible(
              child: Text(
                '구글 계정으로 로그인하기',
                style: TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  height: 1.45,
                  leadingDistribution: TextLeadingDistribution.even,
                  color: Color(0xFF121213),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}