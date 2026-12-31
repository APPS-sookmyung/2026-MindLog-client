import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/character_picker.dart';
import '../widgets/gender_selector.dart';
import '../widgets/year_dropdown.dart';
import '../widgets/next_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // 프로필 입력값 관리
  final _nicknameController = TextEditingController();

  int? _selectedCharacter;
  String _selectedGender = '여성';
  int? _selectedYear;

  @override
  void initState() {
    super.initState();
    _nicknameController.addListener(_updateState);
  }

  void _updateState() {
    setState(() {});
  }

  // 저장 버튼 활성화 조건
  bool get _canSave =>
      _nicknameController.text.trim().isNotEmpty &&
      _selectedCharacter != null &&
      _selectedYear != null;

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final bottomPadding =
        bottomInset > 32 ? bottomInset : 32.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                bottomPadding,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 335,
                    minHeight: math.max(
                      0.0,
                      constraints.maxHeight - bottomPadding,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                    children: [
                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 20),

                          // TODO: 기존 단계 표시 컴포넌트 연결
                          const SizedBox(height: 12),

                          const SizedBox(height: 40),

                          // 제목
                          const Text(
                            '프로필을 설정해요',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              height: 1.4,
                              color: Colors.black,
                            ),
                          ),

                          const SizedBox(height: 2),

                          // 부제목
                          const Text(
                            '나중에 바꿀 수 있어요',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              height: 1.45,
                              color: Color(0xFF747886),
                            ),
                          ),

                          const SizedBox(height: 40),

                          // 이름
                          AuthTextField(
                            label: '이름',
                            hintText: '이름을 입력해주세요',
                            controller: _nicknameController,
                          ),

                          const SizedBox(height: 30),

                          // 대표 캐릭터
                          _buildLabel('대표 캐릭터'),

                          const SizedBox(height: 4),

                          CharacterPicker(
                            selectedCharacter:
                                _selectedCharacter,
                            onChanged: (value) {
                              setState(() {
                                _selectedCharacter = value;
                              });
                            },
                          ),

                          const SizedBox(height: 30),

                          // 성별
                          _buildLabel('성별'),

                          const SizedBox(height: 4),

                          GenderSelector(
                            selectedGender: _selectedGender,
                            onChanged: (value) {
                              setState(() {
                                _selectedGender = value;
                              });
                            },
                          ),

                          const SizedBox(height: 30),

                          // 연령
                          _buildLabel('연령'),

                          const SizedBox(height: 4),

                          YearDropdown(
                            selectedYear: _selectedYear,
                            minYear: 1960,
                            maxYear: DateTime.now().year - 14,
                            onChanged: (value) {
                              setState(() {
                                _selectedYear = value;
                              });
                            },
                          ),
                        ],
                      ),

                      // 저장하기 버튼
                      Padding(
                        padding: const EdgeInsets.only(top: 34),
                        child: NextButton(
                          text: _canSave
                              ? '저장하기'
                              : '다음으로',
                          onPressed: _canSave
                              ? () {
                                  // TODO: 회원가입 API 연동
                                }
                              : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // 공통 라벨
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: 'Pretendard',
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.5,
        color: Color(0xFF121213),
      ),
    );
  }
}