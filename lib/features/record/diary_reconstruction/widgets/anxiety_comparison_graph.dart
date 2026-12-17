import 'dart:math' as math;
import 'package:flutter/material.dart';

class AnxietyComparisonGraph extends StatelessWidget {
  final int beforeScore;
  final int afterScore;

  const AnxietyComparisonGraph({
    super.key,
    required this.beforeScore,
    required this.afterScore,
  });

  @override
  Widget build(BuildContext context) {
    // 점수 차이에 따라 그래프 높이 계산
    final double difference =
        (beforeScore - afterScore).abs().toDouble();

    final double graphHeight = math.max(
      108.347,
      difference * (97.041 / 63) + 14,
    );

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 곡선 그래프
          CustomPaint(
            size: Size(207.223, graphHeight),
            painter: _AnxietyGraphPainter(
              beforeScore: beforeScore,
              afterScore: afterScore,
            ),
          ),

          const SizedBox(height: 22),

          // 그래프 하단 점수
          SizedBox(
            width: 207.223,
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 48,
                  child: Text(
                    '$beforeScore점',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Pretendard',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 1.35,
                      color: Color(0xFFDBDCDF),
                    ),
                  ),
                ),
                SizedBox(
                  width: 48,
                  child: Text(
                    '$afterScore점',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Pretendard',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 1.35,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// 그래프를 직접 그리는 클래스
class _AnxietyGraphPainter extends CustomPainter {
  final int beforeScore;
  final int afterScore;

  const _AnxietyGraphPainter({
    required this.beforeScore,
    required this.afterScore,
  });

  static const Color _graphColor = Color(0xFFFF7B2E);

  @override
  void paint(Canvas canvas, Size size) {
    const double left = 24;
    final double right = size.width - 24;

    const double top = 7;

    // 점수 차이에 따른 높이 계산
    final double difference =
        (beforeScore - afterScore).abs().toDouble();

    final double heightDifference =
        difference * (97.041 / 63);

    // 시작점과 끝점의 Y 좌표
    final double startY = beforeScore >= afterScore
        ? top
        : top + heightDifference;

    final double endY = beforeScore >= afterScore
        ? top + heightDifference
        : top;

    final Offset start = Offset(left, startY);
    final Offset end = Offset(right, endY);

    final double bottom =
        math.max(startY, endY) + 2;

    final double graphWidth = right - left;

    // 1. 베지어 곡선 경로 생성
    final Path curvePath = Path()
      ..moveTo(start.dx, start.dy)
      ..cubicTo(
        left + graphWidth * 0.48,
        startY + (endY - startY) * 0.12,
        left + graphWidth * 0.42,
        endY,
        end.dx,
        end.dy,
      );

    // 2. 곡선 아래 그라데이션 영역
    final Path fillPath = Path.from(curvePath)
      ..lineTo(right, bottom)
      ..lineTo(left, bottom)
      ..close();

    final Paint fillPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color.fromRGBO(255, 123, 46, 0.44),
          Color.fromRGBO(255, 255, 255, 0),
        ],
      ).createShader(
        Rect.fromLTRB(
          left,
          math.min(startY, endY),
          right,
          bottom,
        ),
      );

    canvas.drawPath(fillPath, fillPaint);

    // 3. 왼쪽 세로 점선
    final Paint dashedLinePaint = Paint()
      ..color = const Color(0xFFC2C4C8)
      ..strokeWidth = 1.884;

    const double dashHeight = 5;
    const double dashSpace = 3;

    double currentY = startY;

    while (currentY < bottom) {
      canvas.drawLine(
        Offset(left, currentY),
        Offset(
          left,
          math.min(currentY + dashHeight, bottom),
        ),
        dashedLinePaint,
      );

      currentY += dashHeight + dashSpace;
    }

    // 4. 주황색 곡선
    final Paint curvePaint = Paint()
      ..color = _graphColor
      ..strokeWidth = 3.769
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(curvePath, curvePaint);

    // 5. 양 끝 원형 점
    final Paint circleFillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final Paint circleBorderPaint = Paint()
      ..color = _graphColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.884;

    // 테두리를 포함한 지름이 11.306px
    const double radius = (11.306 - 1.884) / 2;

    // 시작점
    canvas.drawCircle(
      start,
      radius,
      circleFillPaint,
    );

    canvas.drawCircle(
      start,
      radius,
      circleBorderPaint,
    );

    // 끝점
    canvas.drawCircle(
      end,
      radius,
      circleFillPaint,
    );

    canvas.drawCircle(
      end,
      radius,
      circleBorderPaint,
    );
  }

  // 점수가 변경되면 그래프 다시 그리기
  @override
  bool shouldRepaint(
    covariant _AnxietyGraphPainter oldDelegate,
  ) {
    return oldDelegate.beforeScore != beforeScore ||
        oldDelegate.afterScore != afterScore;
  }
}