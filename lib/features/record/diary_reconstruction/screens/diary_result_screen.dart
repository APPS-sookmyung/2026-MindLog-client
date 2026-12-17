import 'package:flutter/material.dart';
import '../widgets/diary_insight_banner.dart';
import '../widgets/anxiety_comparison_graph.dart';
import '../widgets/anxiety_comparison_card.dart';
import '../widgets/diary_primary_button.dart';

class DiaryResultScreen extends StatelessWidget {
  const DiaryResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 56,
        centerTitle: true,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new,
              size: 24,
              color: Colors.black,
            ),
            onPressed: () {
              Navigator.maybePop(context);
            },
          ),
        ),
        title: const Text(
          '일기 재구성',
          style: TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 18,
            fontWeight: FontWeight.w500,
            height: 1.5,
            color: Colors.black,
          ),
        ),
      ),

      // 본문
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // AI 인사이트 피드백 배너
              const DiaryInsightBanner(
                message:
                    '비포 기록과 비교했을 때, 불안 수치가 63점 '
                    '낮아졌어요! 잘하고있어요 예선님!',
              ),

              const SizedBox(height: 20),

              // Before / After 불안 수치 그래프
              const AnxietyComparisonGraph(
                beforeScore: 82,
                afterScore: 19,
              ),

              const SizedBox(height: 20),

              // 구분선
              Container(
                width: double.infinity,
                height: 1,
                color: const Color.fromRGBO(
                  112, 115, 124, 0.22,
                ),
              ),

              const SizedBox(height: 20),

              // Before / After 수치 비교 영역
              const Center(
                child: SizedBox(
                  width: 301.5,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 2),
                    child: Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: AnxietyComparisonCard(
                            title: 'Before 예상 수치',
                            score: 82,
                            scoreColor: Colors.black,
                            description:
                                '발표를 망칠 것 같아요.',
                          ),
                        ),

                        SizedBox(width: 38.5),

                        Expanded(
                          child: AnxietyComparisonCard(
                            title: 'After 실제 수치',
                            score: 19,
                            scoreColor: Color(0xFFFF7B2E),
                            description:
                                '생각보다 잘 됐어요.',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // 하단 고정 저장하기 버튼
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(
          20, 20, 20, 34,
        ),
        child: DiaryPrimaryButton(
          text: '저장하기',
          onPressed: () {
            debugPrint('저장하기 버튼 클릭');
          },
        ),
      ),
    );
  }
}