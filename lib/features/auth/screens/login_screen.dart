import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../widgets/auth_text_field.dart';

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
            ],
          ),
        ),
      ),
    );
  }
}