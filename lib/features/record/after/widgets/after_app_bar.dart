import 'package:flutter/material.dart';

class AfterAppBar extends StatelessWidget
    implements PreferredSizeWidget {

  // AppBar 제목
  final String title;

  const AfterAppBar({
    super.key,
    this.title = 'After 기록하기',
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      toolbarHeight: 56,
      centerTitle: true,
      leadingWidth: 64,

      // 뒤로가기 버튼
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

      // 화면 제목
      title: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Pretendard',
          fontSize: 18,
          fontWeight: FontWeight.w500,
          height: 1.5,
          color: Colors.black,
        ),
      ),
    );
  }
}