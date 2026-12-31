import 'package:flutter/material.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/next_button.dart';
import 'terms_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // 입력값 관리
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _emailController.addListener(_updateState);
    _passwordController.addListener(_updateState);
    _confirmPasswordController.addListener(_updateState);
  }

  void _updateState() {
    setState(() {});
  }

  // 다음 버튼 활성화 조건
  bool get _canContinue {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    final isEmailValid =
        RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);

    return isEmailValid &&
        password.isNotEmpty &&
        confirmPassword.isNotEmpty &&
        password == confirmPassword;
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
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
                            '기본 정보를 입력해주세요',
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
                            '로그인에 사용할 이메일이에요',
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

                          // 이메일
                          AuthTextField(
                            label: '이메일',
                            hintText: '이메일을 입력해주세요',
                            controller: _emailController,
                            keyboardType:
                                TextInputType.emailAddress,
                          ),

                          const SizedBox(height: 20),

                          // 비밀번호
                          AuthTextField(
                            label: '비밀번호',
                            hintText: '비밀번호를 입력하세요',
                            controller: _passwordController,
                            isPassword: true,
                          ),

                          const SizedBox(height: 42),

                          // 비밀번호 확인
                          AuthTextField(
                            label: '비밀번호 확인',
                            hintText: '비밀번호를 입력하세요',
                            controller:
                                _confirmPasswordController,
                            isPassword: true,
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
                                builder: (context) => const TermsScreen(),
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