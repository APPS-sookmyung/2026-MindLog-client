import 'package:flutter/material.dart';

class YearDropdown extends StatefulWidget {
  final int? selectedYear;
  final int minYear;
  final int maxYear;
  final ValueChanged<int> onChanged;

  const YearDropdown({
    super.key,
    required this.selectedYear,
    required this.minYear,
    required this.maxYear,
    required this.onChanged,
  });

  @override
  State<YearDropdown> createState() => _YearDropdownState();
}

class _YearDropdownState extends State<YearDropdown> {
  bool _isOpen = false;

  final ScrollController _scrollController =
      ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final years = List.generate(
      widget.maxYear - widget.minYear + 1,
      (index) => widget.minYear + index,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 연령 선택 박스
        Center(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              setState(() {
                _isOpen = !_isOpen;
              });
            },
            child: Container(
              width: 334,
              height: 48,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFE7EAEE),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.selectedYear == null
                          ? '연령을 선택해주세요'
                          : '${widget.selectedYear}년',
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                        leadingDistribution:
                            TextLeadingDistribution.even,
                        color: widget.selectedYear == null
                            ? const Color(0xFF747886)
                            : const Color(0xFF171719),
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Icon(
                    _isOpen
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 16,
                    color: const Color(0xFFC7C7C7),
                  ),
                ],
              ),
            ),
          ),
        ),

        // 드롭다운 목록
        if (_isOpen) ...[
          const SizedBox(height: 4),

          Container(
            height: 416,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFE7EAEE),
                width: 1,
              ),
            ),
            child: Scrollbar(
              controller: _scrollController,
              thumbVisibility: true,
              thickness: 3,
              radius: const Radius.circular(3),
              child: ListView.separated(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                ),
                itemCount: years.length,

                separatorBuilder: (context, index) {
                  return const SizedBox(height: 4);
                },

                itemBuilder: (context, index) {
                  final year = years[index];

                  final isSelected =
                      widget.selectedYear == year;

                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      widget.onChanged(year);

                      setState(() {
                        _isOpen = false;
                      });
                    },
                    child: Container(
                      height: 48,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 8,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFF4F4F4)
                            : Colors.white,
                        borderRadius:
                            BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$year년',
                        style: const TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          height: 1.5,
                          color: Color(0xFF171719),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ],
    );
  }
}