import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GreetingScreen extends StatelessWidget {
  final String nickname;

  const GreetingScreen({
    super.key,
    required this.nickname,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          final screenHeight = constraints.maxHeight;

          // 피그마 기준 화면 크기: 375 × 812
          final scaleX = screenWidth / 375;
          final scaleY = screenHeight / 812;

          return Stack(
            fit: StackFit.expand,
            clipBehavior: Clip.hardEdge,
            children: [
              // 노란색 그라데이션 원
              Positioned(
                left: -84 * scaleX,
                top: 119 * scaleY,
                child: Container(
                  width: 224 * scaleX,
                  height: 224 * scaleX,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 0.5,
                      colors: [
                        Color(0x33FBFCAC),
                        Color(0x00FBFCAC),
                      ],
                    ),
                  ),
                ),
              ),

              // 주황색 그라데이션 원
              Positioned(
                left: 88 * scaleX,
                top: 128 * scaleY,
                child: Container(
                  width: 542 * scaleX,
                  height: 542 * scaleX,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 0.5,
                      colors: [
                        Color(0x4DFED9C4),
                        Color(0x00FED9C4),
                      ],
                    ),
                  ),
                ),
              ),

              // 파란색 그라데이션 원
              Positioned(
                left: -138 * scaleX,
                top: 386 * scaleY,
                child: Container(
                  width: 378 * scaleX,
                  height: 378 * scaleX,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 0.5,
                      colors: [
                        Color(0xFFDCEEFF),
                        Color(0x00F7FBFF),
                      ],
                    ),
                  ),
                ),
              ),

              // 중앙 로고 및 인사 문구
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      'assets/images/mindlog_logo.svg',
                      width: 165.741,
                      height: 47.848,
                    ),

                    const SizedBox(height: 4),

                    Text(
                      '$nickname님, 반가워요',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        height: 1.45,
                        color: Color(0xFF747886),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}