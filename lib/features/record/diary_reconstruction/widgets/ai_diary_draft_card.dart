import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AiDiaryDraftCard extends StatefulWidget {
  final String initialText;
  final ValueChanged<String>? onAccepted;

  const AiDiaryDraftCard({
    super.key,
    required this.initialText,
    this.onAccepted,
  });

  @override
  State<AiDiaryDraftCard> createState() =>
      _AiDiaryDraftCardState();
}

class _AiDiaryDraftCardState
    extends State<AiDiaryDraftCard> {

  late final TextEditingController _controller;

  bool _isEditing = false;
  bool _isAccepted = false;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController(
      text: widget.initialText,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 수정하기 / 수정 완료
  void _toggleEditing() {
    if (_isEditing) {
      FocusScope.of(context).unfocus();
    }

    setState(() {
      _isEditing = !_isEditing;
      _isAccepted = false;
    });
  }

  // 사용하기
  void _acceptDiary() {
    if (_controller.text.trim().isEmpty) return;

    FocusScope.of(context).unfocus();

    setState(() {
      _isEditing = false;
      _isAccepted = true;
    });

    widget.onAccepted?.call(_controller.text);
  }

  // 일기 본문 텍스트 스타일
  static const _bodyStyle = TextStyle(
    fontFamily: 'Pretendard',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: Color(0xFF171719),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),

      // 카드 디자인
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color.fromRGBO(
            112, 115, 124, 0.08,
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(18, 18, 19, 0.04),
            blurRadius: 16,
            offset: Offset.zero,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // AI 초안 안내 배지
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 6,
              vertical: 3,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFAF7),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/images/is_sparkles.svg',
                  width: 12,
                  height: 12,
                ),

                const SizedBox(width: 4),

                const Text(
                  'AI가 작성한 초안이에요',
                  style: TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    height: 1.3,
                    color: Color(0xFFFF5E00),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // 일기 본문 영역
          SizedBox(
            width: double.infinity,
            height: 84,
            child: _isEditing
                ? TextField(
                    controller: _controller,
                    autofocus: true,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    style: _bodyStyle,
                    cursorColor: const Color(0xFFFF5E00),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isCollapsed: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  )
                : SingleChildScrollView(
                    child: Text(
                      _controller.text,
                      style: _bodyStyle,
                    ),
                  ),
          ),

          // 일기를 확정하지 않았을 때만 버튼 표시
          if (!_isAccepted) ...[
            const SizedBox(height: 8),

            // 하단 버튼 영역
            Row(
              children: [

                // 사용하기 버튼
                Expanded(
                  child: SizedBox(
                    height: 34,
                    child: ElevatedButton(
                      onPressed: _acceptDiary,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFFFF5E00),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        '사용하기',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          height: 1.45,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // 수정하기 버튼
                Expanded(
                  child: SizedBox(
                    height: 34,
                    child: ElevatedButton(
                      onPressed: _toggleEditing,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFFF4F4F5),
                        elevation: 0,
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        _isEditing ? '수정 완료' : '수정하기',
                        style: const TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                          color: Color.fromRGBO(
                            46, 47, 51, 0.88,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ], // 조건문은 버튼 Row가 끝난 후 닫기
        ],
      ),
    );
  }
}