import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/login_button.dart';
import '../widgets/google_login_button.dart';
import 'signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 335,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 95.5),

                  // MindLog 로고
                  Center(
                    child: SvgPicture.asset(
                      'assets/images/mindlog_logo.svg',
                      width: 165.741,
                      height: 47.848,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // 소개 문구
                  const Text(
                    '감정을 기록하고 나를 더 잘 이해해요',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Pretendard',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      height: 1.45,
                      color: Color(0xFF747886),
                    ),
                  ),

                  const SizedBox(height: 60),

                  // 이메일 입력 필드
                  const AuthTextField(
                    label: '이메일',
                    hintText: '이메일을 입력해주세요',
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 20),

                  // 비밀번호 입력 필드
                  const AuthTextField(
                    label: '비밀번호',
                    hintText: '비밀번호를 입력하세요',
                    isPassword: true,
                  ),

                  const SizedBox(height: 24),

                  // 로그인 버튼
                  LoginButton(
                    text: '로그인',
                    onPressed: () {
                      // TODO: 로그인 API 연동
                    },
                  ),

                  const SizedBox(height: 23.15),

                  // 구분선
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: Color(0xFFF4F6F8),
                  ),

                  const SizedBox(height: 24),

                  // 구글 로그인 버튼
                  GoogleLoginButton(
                    onPressed: () {
                      // TODO: 구글 로그인 API 연동
                    },
                  ),

                  const SizedBox(height: 32),

                  // 회원가입 버튼
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupScreen(),
                        ),
                      );
                    },

                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF747886),
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.standard,
                    ).copyWith(
                      // Hover 효과 제거
                      overlayColor:
                          WidgetStateProperty.resolveWith<Color?>(
                        (states) {
                          if (states.contains(WidgetState.pressed)) {
                            return null;
                          }
                          if (states.contains(WidgetState.hovered)) {
                            return Colors.transparent;
                          }
                          return null;
                        },
                      ),
                    ),

                    child: const Text(
                      '회원가입하기',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        height: 1.45,
                        color: Color(0xFF747886),
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFF747886),
                        decorationStyle: TextDecorationStyle.solid,
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}