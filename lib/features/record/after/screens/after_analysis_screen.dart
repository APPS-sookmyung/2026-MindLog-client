import 'package:flutter/material.dart';
import '../widgets/after_app_bar.dart';
import '../widgets/thought_summary_card.dart';
import '../widgets/cognitive_distortion_card.dart';
import '../widgets/cognitive_distortion_list.dart';
import '../widgets/analysis_feedback_card.dart';
import '../widgets/after_primary_button.dart';

class AfterAnalysisScreen extends StatelessWidget {
  const AfterAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: const AfterAppBar(
        title: 'After 분석',
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12),

              // 사용자 생각 요약 카드
              ThoughtSummaryCard(
                anxietyScore: 72,
                content:
                    '발표 도중 교수님이 고개를 숙였어.. 내가 실수한 걸 눈치챈걸까? 나는 발표를 너무 못하는 것 같아. 팀원들도 나를 원망하고 있을거야.',
              ),

              SizedBox(height: 20),

              // 인지 왜곡 분석 카드 목록
              CognitiveDistortionList(
                cards: [
                  CognitiveDistortionCard(
                    imagePath: 'assets/images/CH_before.svg',
                    title: '마음읽기',
                    quote: '교수님이 고개를 숙였어',
                    feedback:
                        '발표 내용을 메모하고 있었을 수 있어요.',
                  ),

                  CognitiveDistortionCard(
                    imagePath: 'assets/images/CH_after.svg',
                    title: '일반화',
                    quote: '나는 발표를 너무 못하는 것 같아',
                    feedback:
                        '한 번의 실수가 전부는 아니에요.',
                  ),
                ],
              ),

              SizedBox(height: 20),

              // AI 분석 피드백 영역 제목
              Text(
                '이렇게 분석했어요',
                style: TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 16),

              // 첫 번째 피드백 카드
              AnalysisFeedbackCard(
                category: '마음읽기',
                title: '팀원들 마음을 단정 지을 수 없어요',
                content:
                    '팀원들이 실망했다는 건 내 추측일 뿐이에요. 잠깐 멈칫했다고 해서 팀원들이 어떻게 느꼈는지는 아무도 몰라요.',
              ),

              SizedBox(height: 16),

              // 두 번째 피드백 카드
              AnalysisFeedbackCard(
                category: '일반화',
                title: '한 번의 실수가 전부가 아니에요',
                content:
                    '머릿속이 하얘진 그 순간 하나로 발표 전체를, 혹은 나라는 사람 전체를 평가할 수는 없어요. 지금까지 잘 준비해온 수많은 순간들이 그 한 번보다 훨씬 많아요.',
              ),

              SizedBox(height: 16),

              // 세 번째 피드백 카드
              AnalysisFeedbackCard(
                category: '회복력',
                title: '잠깐 흔들려도 금방 돌아올 수 있어요',
                content:
                    '발표 중 머릿속이 비는 건 누구에게나 일어나는 일이에요. 천천히 숨을 고르고 다시 시작해 보세요.',
              ),

              const SizedBox(height: 40),

              // 일기 재구성하기 버튼
              AfterPrimaryButton(
                text: '일기 재구성하기',
                onPressed: () {
                  debugPrint('일기 재구성하기 버튼 클릭');
                },
              ),

              const SizedBox(height: 34),
            ],
          ),
        ),
      ),
    );
  }
}