import 'package:flutter/material.dart';

import '../presentation/utils/color_utils.dart';

class TextTooltip extends StatelessWidget {
  final String label;
  final String tooltipMessage;
  final String hexColor;
  final double screenWidth;
  final double fontSize;
  const TextTooltip({
    Key? key,
    required this.label,
    required this.tooltipMessage,
    required this.hexColor,
    required this.screenWidth,
    this.fontSize = 16,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Playpensans',
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            color: hexToColor(hexColor),
          ),
        ),
        const SizedBox(width: 8),
        Tooltip(
          message: tooltipMessage,
          child: Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              color: Color(0xFFB99FE2),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                "?",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: hexToColor(hexColor),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: screenWidth > 800 ? 28 : 10),
      ],
    );
  }
}
