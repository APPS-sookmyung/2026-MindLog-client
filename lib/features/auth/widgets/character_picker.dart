import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CharacterPicker extends StatelessWidget {
  final int? selectedCharacter;
  final ValueChanged<int> onChanged;

  const CharacterPicker({
    super.key,
    required this.selectedCharacter,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 화면 크기에 맞춰 한 줄에 4개 배치
        final boxSize = ((constraints.maxWidth - 39) / 4)
            .clamp(0.0, 74.0)
            .toDouble();

        return Wrap(
          spacing: 13,
          runSpacing: 13,
          children: List.generate(7, (index) {
            final characterNumber = index + 1;
            final isSelected =
                selectedCharacter == characterNumber;

            return Semantics(
              label: '캐릭터 $characterNumber',
              selected: isSelected,
              button: true,
              child: GestureDetector(
                onTap: () => onChanged(characterNumber),
                child: Container(
                  width: boxSize,
                  height: boxSize,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFFEEEE5)
                        : Colors.white,

                    borderRadius: BorderRadius.circular(12),

                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFFF5E00)
                          : const Color(0xFFE1E2E4),
                      width: 1,
                    ),
                  ),

                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(13),
                      child: SvgPicture.asset(
                        'assets/images/CH_Basic_$characterNumber.svg',
                        width: 46,
                        height: 46,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}