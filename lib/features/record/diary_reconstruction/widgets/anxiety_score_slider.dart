import 'package:flutter/material.dart';

class AnxietyScoreSlider extends StatelessWidget {
  final int score;
  final ValueChanged<int> onChanged;

  const AnxietyScoreSlider({
    super.key,
    required this.score,
    required this.onChanged,
  });

  // 불안 점수에 따른 상태 문구
  String get _description {
    if (score <= 20) {
      return '불안함이 거의 없어졌어요';
    } else if (score <= 40) {
      return '불안함이 조금 느껴져요';
    } else if (score <= 60) {
      return '어느 정도 불안해요';
    } else if (score <= 80) {
      return '많이 불안해요';
    } else {
      return '불안함이 매우 커요';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // 영역 제목
        const Text(
          '불안 수치를 다시 구성해요',
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 17,
            fontWeight: FontWeight.w600,
            height: 1.5,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 12),

        // 불안 수치 표시
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '$score',
                style: const TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                  color: Color(0xFFF55A00),
                ),
              ),

              const SizedBox(width: 2),

              const Text(
                '점',
                style: TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                  color: Color(0xFFF55A00),
                ),
              ),
            ],
          ),
        ),

        // 불안 상태 문구
        SizedBox(
          width: double.infinity,
          child: Text(
            _description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 13,
              fontWeight: FontWeight.w400,
              height: 1.35,
              color: Color(0xFF46474C),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // 슬라이더 전체 영역
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [

              // 슬라이더
              SizedBox(
                height: 68,
                child: Stack(
                  children: [
                    Positioned(
                      top: 20,
                      left: 0,
                      right: 0,
                      height: 48,
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 8,

                          activeTrackColor:
                              const Color(0xFFFF5E00),

                          inactiveTrackColor:
                              const Color(0xFFEAEBEC),

                          trackShape:
                              const _AnxietyTrackShape(),

                          thumbColor: Colors.white,

                          thumbShape:
                              const _AnxietyThumbShape(),

                          overlayShape:
                              SliderComponentShape.noOverlay,

                          tickMarkShape:
                              SliderTickMarkShape.noTickMark,

                          showValueIndicator:
                              ShowValueIndicator.never,
                        ),
                        child: Slider(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                          ),
                          min: 1,
                          max: 100,
                          divisions: 99,
                          value: score.toDouble(),
                          onChanged: (value) {
                            onChanged(value.round());
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 슬라이더 하단 숫자
              const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    _SliderLabel(
                      text: '1',
                      alignment: TextAlign.left,
                    ),
                    _SliderLabel(
                      text: '50',
                      alignment: TextAlign.center,
                    ),
                    _SliderLabel(
                      text: '100',
                      alignment: TextAlign.right,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}


// 슬라이더 하단 숫자 스타일
class _SliderLabel extends StatelessWidget {
  final String text;
  final TextAlign alignment;

  const _SliderLabel({
    required this.text,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      child: Text(
        text,
        textAlign: alignment,
        style: const TextStyle(
          fontFamily: 'Pretendard',
          fontSize: 14,
          fontWeight: FontWeight.w500,
          height: 1.4,
          color: Color(0xFF70737C),
        ),
      ),
    );
  }
}


// 활성 트랙과 비활성 트랙의 높이를 동일하게 설정
class _AnxietyTrackShape extends RoundedRectSliderTrackShape {
  const _AnxietyTrackShape();

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isDiscrete = false,
    bool isEnabled = false,
    double additionalActiveTrackHeight = 0,
  }) {
    super.paint(
      context,
      offset,
      parentBox: parentBox,
      sliderTheme: sliderTheme,
      enableAnimation: enableAnimation,
      textDirection: textDirection,
      thumbCenter: thumbCenter,
      secondaryOffset: secondaryOffset,
      isDiscrete: isDiscrete,
      isEnabled: isEnabled,
      additionalActiveTrackHeight: 0,
    );
  }
}


// 슬라이더 원형 손잡이 커스텀
class _AnxietyThumbShape extends SliderComponentShape {
  const _AnxietyThumbShape();

  @override
  Size getPreferredSize(
    bool isEnabled,
    bool isDiscrete,
  ) {
    return const Size(36, 36);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final Canvas canvas = context.canvas;

    const double radius = 18;

    // 손잡이 그림자
    final shadowPaint = Paint()
      ..color = const Color.fromRGBO(0, 0, 0, 0.25)
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        5,
      );

    canvas.drawCircle(
      center + const Offset(0, 1),
      radius,
      shadowPaint,
    );

    // 흰색 원형 손잡이
    final fillPaint = Paint()
      ..color = Colors.white;

    canvas.drawCircle(
      center,
      radius,
      fillPaint,
    );

    // 손잡이 테두리
    final borderPaint = Paint()
      ..color = const Color(0xFFDBDCDF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    canvas.drawCircle(
      center,
      radius - 0.25,
      borderPaint,
    );
  }
}