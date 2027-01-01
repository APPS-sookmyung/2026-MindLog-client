import 'package:flutter/material.dart';
import '../widgets/after_app_bar.dart';
import '../widgets/after_progress_indicator.dart';
import '../widgets/symptom_selector.dart';
import '../widgets/free_writing_field.dart';
import '../widgets/after_primary_button.dart';

class AfterInputScreen extends StatefulWidget {
  const AfterInputScreen({super.key});

  @override
  State<AfterInputScreen> createState() =>
      _AfterInputScreenState();
}

class _AfterInputScreenState
    extends State<AfterInputScreen> {

  // 사용자가 선택한 증상 목록
  final Set<String> _selectedSymptoms = {};

  // 사용자가 작성한 생각 관리
  final TextEditingController _thoughtController =
      TextEditingController();

  // 분석하기 버튼 표시 조건
  bool get _canAnalyze {
    return _selectedSymptoms.isNotEmpty &&
        _thoughtController.text.trim().isNotEmpty;
  }

  // 증상 선택 및 선택 해제
  void _toggleSymptom(String symptom) {
    setState(() {
      if (_selectedSymptoms.contains(symptom)) {
        _selectedSymptoms.remove(symptom);
      } else {
        _selectedSymptoms.add(symptom);
      }
    });
  }

  // 입력 내용 변경 시 화면 갱신
  void _onThoughtChanged(String value) {
    setState(() {});
  }

  // 분석하기 버튼 클릭
  void _onAnalyzePressed() {
    // 키보드 내리기
    FocusScope.of(context).unfocus();

    // 추후 API 연동 및 분석 결과 화면 이동
    debugPrint('분석하기 버튼 클릭');
  }

  // 화면이 제거될 때 컨트롤러 정리
  @override
  void dispose() {
    _thoughtController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    // 키보드가 올라와 있는지 확인
    final bool isKeyboardVisible =
        MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: Colors.white,

      // 상단 AppBar
      appBar: const AfterAppBar(),

      // 화면 본문
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // 단계별 진행 인디케이터
              AfterProgressIndicator(
                currentStep:
                    _selectedSymptoms.isEmpty ? 2 : 3,
              ),

              const SizedBox(height: 20),

              // 신체 증상 선택 영역
              SymptomSelector(
                selectedSymptoms: _selectedSymptoms,
                onSymptomTap: _toggleSymptom,
              ),

              // 증상을 하나 이상 선택하면 표시
              if (_selectedSymptoms.isNotEmpty) ...[
                const SizedBox(height: 20),

                // 구분선
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: Color.fromRGBO(
                    112, 115, 124, 0.22,
                  ),
                ),

                const SizedBox(height: 20),

                // 생각 프리 라이팅 입력 영역
                FreeWritingField(
                  controller: _thoughtController,
                  onChanged: _onThoughtChanged,
                ),
              ],

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),

      // 하단 분석하기 버튼
      bottomNavigationBar:
          _canAnalyze && !isKeyboardVisible
              ? SafeArea(
                  minimum: const EdgeInsets.fromLTRB(
                    20, 20, 20, 8,
                  ),
                  child: AfterPrimaryButton(
                    text: '분석하기',
                    onPressed: _onAnalyzePressed,
                  ),
                )
              : null,
    );
  }
}