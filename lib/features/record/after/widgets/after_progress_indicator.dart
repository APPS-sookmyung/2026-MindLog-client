import 'package:flutter/material.dart';

class AfterProgressIndicator extends StatelessWidget {
  final int currentStep;

  const AfterProgressIndicator({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildDot(1),
        const SizedBox(width: 10),
        _buildDot(2),
        const SizedBox(width: 10),
        _buildDot(3),
      ],
    );
  }

  // 단계별 점을 생성하는 함수
  Widget _buildDot(int step) {
    final bool isActive = currentStep == step;

    return Container(
      width: isActive ? 10 : 8,
      height: isActive ? 10 : 8,
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFFFF5E00)
            : const Color(0xFFFEE6D5),
        shape: BoxShape.circle,
      ),
    );
  }
}