import 'package:flutter/material.dart';

class GenderSelector extends StatelessWidget {
  final String selectedGender;
  final ValueChanged<String> onChanged;

  const GenderSelector({
    super.key,
    required this.selectedGender,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0x1470737C),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildOption('여성'),
          _buildOption('남성'),
        ],
      ),
    );
  }

  Widget _buildOption(String gender) {
    final isSelected = selectedGender == gender;

    return Expanded(
      child: Semantics(
        selected: isSelected,
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onChanged(gender),
          child: Container(
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.white
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(
              gender,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 15,
                fontWeight: FontWeight.w500,
                height: 1.45,
                leadingDistribution:
                    TextLeadingDistribution.even,
                color: isSelected
                    ? const Color(0xFF171719)
                    : const Color(0x9C37383C),
              ),
            ),
          ),
        ),
      ),
    );
  }
}