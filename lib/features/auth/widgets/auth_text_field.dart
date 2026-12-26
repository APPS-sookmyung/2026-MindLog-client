import 'package:flutter/material.dart';

class AuthTextField extends StatefulWidget {
  final String label;
  final String hintText;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType? keyboardType;

  const AuthTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.isPassword = false,
    this.controller,
    this.keyboardType,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 334),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 입력 필드 라벨
            Text(
              widget.label,
              style: const TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                height: 1.5,
                color: Color(0xFF121213),
              ),
            ),

            const SizedBox(height: 4),

            // 입력 필드 외부 박스
            SizedBox(
              height: 48,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFE7EAEE),
                    width: 1.5,
                  ),
                ),

                // 좌우 패딩
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 16,
                    right: widget.isPassword ? 0 : 16,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // 텍스트 입력 영역
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 13,
                          ),
                          child: TextField(
                            controller: widget.controller,
                            keyboardType: widget.keyboardType,
                            obscureText:
                                widget.isPassword && _obscureText,
                            textAlignVertical: TextAlignVertical.center,
                            autocorrect: false,
                            enableSuggestions: !widget.isPassword,

                            // 입력 텍스트 스타일
                            style: const TextStyle(
                              fontFamily: 'Pretendard',
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              height: 1.45,
                              leadingDistribution:
                                  TextLeadingDistribution.even,
                              color: Color(0xFF171719),
                            ),

                            decoration: InputDecoration(
                              hintText: widget.hintText,

                              // Placeholder 스타일
                              hintStyle: const TextStyle(
                                fontFamily: 'Pretendard',
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                height: 1.45,
                                leadingDistribution:
                                    TextLeadingDistribution.even,
                                color: Color(0xFF747886),
                              ),

                              // 기본 TextField 디자인 제거
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              hoverColor: Colors.transparent,
                              isCollapsed: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ),

                      // 비밀번호 표시 및 숨기기 아이콘
                      if (widget.isPassword)
                        SizedBox(
                          width: 52,
                          height: 48,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            tooltip: _obscureText
                                ? '비밀번호 표시'
                                : '비밀번호 숨기기',
                            onPressed: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            icon: Icon(
                              _obscureText
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 20,
                              color: const Color(0xFF9CA2B1),
                            ),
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
    );
  }
}