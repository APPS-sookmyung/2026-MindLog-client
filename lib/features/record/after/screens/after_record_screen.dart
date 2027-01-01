import 'package:flutter/material.dart';
import '../widgets/after_app_bar.dart';
import '../widgets/after_progress_indicator.dart';
import '../widgets/before_notice_banner.dart';
import '../widgets/before_record_info.dart';
import '../widgets/worst_scenario_card.dart';
import '../widgets/ai_feedback_card.dart';

class AfterRecordScreen extends StatelessWidget {
  const AfterRecordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AfterAppBar(),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 12),

              AfterProgressIndicator(currentStep: 1),

              SizedBox(height: 20),

              BeforeNoticeBanner(),

              SizedBox(height: 20),

              // Before 기록 정보 (더미 데이터)
              BeforeRecordInfo(
                date: '26.05.24',
                name: '팀 발표',
                anxietyScore: 82,
              ),

              SizedBox(height: 24),

              WorstScenarioCard(
                content:
                    '발표를 생각하니 두려워요. 발표를 하다가 머리가 새하얘져서 멈춰버릴 것만 같아요.',
              ),
              SizedBox(height: 32),
              AiFeedbackCard(
                content:
                    '발표 도중 완전히 멈춰버리는 상황의 실제 발생률은 약 2% 미만이에요. 잠깐 더듬거리는 것과 완전히 멈추는 건 전혀 다른 일이에요.',
                highlight: '약 2% 미만',
              ),

              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}