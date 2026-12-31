import 'package:flutter/material.dart';
import '../widgets/terms_item.dart';
import '../widgets/next_button.dart';
import 'profile_screen.dart';

class TermsScreen extends StatefulWidget {
  const TermsScreen({super.key});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  // 약관별 동의 상태
  bool _serviceAgreed = false;
  bool _privacyAgreed = false;
  bool _sensitiveAgreed = false;
  bool _marketingAgreed = false;

  // 전체 동의 여부
  bool get _allAgreed =>
      _serviceAgreed &&
      _privacyAgreed &&
      _sensitiveAgreed &&
      _marketingAgreed;

  // 필수 약관 동의 여부
  bool get _canContinue =>
      _serviceAgreed &&
      _privacyAgreed &&
      _sensitiveAgreed;

  // 전체 동의 및 해제
  void _toggleAll() {
    final newValue = !_allAgreed;

    setState(() {
      _serviceAgreed = newValue;
      _privacyAgreed = newValue;
      _sensitiveAgreed = newValue;
      _marketingAgreed = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final bottomPadding = bottomInset > 32 ? bottomInset : 32.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 335),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 20),

                          // TODO: 기존 단계 표시 컴포넌트 연결
                          const SizedBox(height: 12),

                          const SizedBox(height: 40),

                          // 제목
                          const Text(
                            '약관에 동의해주세요',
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
                            '마인드로그 이용을 위한 약관이에요',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              height: 1.45,
                              color: Color(0xFF747886),
                            ),
                          ),

                          const SizedBox(height: 50),

                          // 전체 동의하기
                          Align(
                            alignment: Alignment.centerRight,
                            child: Semantics(
                              checked: _allAgreed,
                              button: true,
                              child: GestureDetector(
                                onTap: _toggleAll,
                                behavior: HitTestBehavior.opaque,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 18,
                                      height: 18,
                                      decoration: BoxDecoration(
                                        color: _allAgreed
                                            ? const Color(0xFFFF5E00)
                                            : Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(5),
                                        border: Border.all(
                                          color: _allAgreed
                                              ? const Color(0xFFFF5E00)
                                              : const Color(0x3870737C),
                                          width: 1.5,
                                        ),
                                      ),
                                      child: _allAgreed
                                          ? const Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 13,
                                            )
                                          : null,
                                    ),

                                    const SizedBox(width: 8),

                                    const Text(
                                      '전체 동의하기',
                                      style: TextStyle(
                                        fontFamily: 'Pretendard',
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        height: 1.45,
                                        color: Color(0xFF171719),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 21),

                          // 서비스 이용약관
                          TermsItem(
                            text: '[필수]서비스 이용약관',
                            isChecked: _serviceAgreed,
                            onTap: () {
                              setState(() {
                                _serviceAgreed = !_serviceAgreed;
                              });
                            },
                          ),

                          const SizedBox(height: 12),

                          // 개인정보 처리방침
                          TermsItem(
                            text: '[필수]개인정보 처리방침',
                            isChecked: _privacyAgreed,
                            onTap: () {
                              setState(() {
                                _privacyAgreed = !_privacyAgreed;
                              });
                            },
                          ),

                          const SizedBox(height: 12),

                          // 민감정보 수집 및 이용 동의
                          TermsItem(
                            text: '[필수]민감정보 수집 및 이용 동의',
                            isChecked: _sensitiveAgreed,
                            onTap: () {
                              setState(() {
                                _sensitiveAgreed = !_sensitiveAgreed;
                              });
                            },
                          ),

                          const SizedBox(height: 12),

                          // 마케팅 정보 수신 동의
                          TermsItem(
                            text: '[선택]마케팅 정보 수신 동의',
                            isChecked: _marketingAgreed,
                            isRequired: false,
                            onTap: () {
                              setState(() {
                                _marketingAgreed = !_marketingAgreed;
                              });
                            },
                          ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),

                  // 하단 다음 버튼
                  NextButton(
                    onPressed: _canContinue
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ProfileScreen(),
                              ),
                            );
                          }
                        : null,
                  ),

                  SizedBox(height: bottomPadding),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}