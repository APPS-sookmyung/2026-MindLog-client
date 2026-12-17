import 'package:flutter/material.dart';
import '../widgets/diary_reconstruction_banner.dart';
import '../widgets/ai_diary_draft_card.dart';
import '../widgets/anxiety_score_slider.dart';
import '../widgets/diary_primary_button.dart';

class DiaryReconstructionScreen extends StatefulWidget {
  const DiaryReconstructionScreen({super.key});

  @override
  State<DiaryReconstructionScreen> createState() =>
      _DiaryReconstructionScreenState();
}

class _DiaryReconstructionScreenState
    extends State<DiaryReconstructionScreen> {

  // 실제 불안 점수
  int _anxietyScore = 19;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // 1. AppBar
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

      // 2. 본문
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 12),

              // 일기 재구성 안내 배너
              const DiaryReconstructionBanner(),

              const SizedBox(height: 20),

              // AI 일기 초안 카드
              const AiDiaryDraftCard(
                initialText:
                    '교수님이 고개 숙인 게 부정적인 뜻은 아니었다. '
                    '팀원들 생각도 내 추측일 뿐, 확인된 건 없었으니까. '
                    '잠깐 멈칫한 순간 하나가 발표 전체나 나 전체를 '
                    '말해주는 것도 아니고, 지금까지 잘 준비해온 '
                    '순간들이 훨씬 많았다.',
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

              const SizedBox(height: 36),

              // 불안 수치 및 슬라이더
              AnxietyScoreSlider(
                score: _anxietyScore,
                onChanged: (value) {
                  setState(() {
                    _anxietyScore = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),

      // 3. 하단 고정 버튼
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(
          20, 20, 20, 34,
        ),
        child: DiaryPrimaryButton(
          text: '일기 재구성하기',
          onPressed: () {
            debugPrint('일기 재구성하기 버튼 클릭');
            debugPrint('실제 불안 점수: $_anxietyScore');
          },
        ),
      ),
    );
  }
}