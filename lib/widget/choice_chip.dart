import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class CustomChoiceChip extends StatelessWidget {
  final String? text;
  final String? icon;
  final bool isSelected;
  final VoidCallback onSelected;

  const CustomChoiceChip({
    super.key,
    this.text,
    this.icon,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // More responsive dimensions based on screen width
    double height = screenWidth > 1200
        ? 75.0
        : screenWidth > 1000
            ? 70.0
            : screenWidth > 900
                ? 65.0
                : screenWidth > 800
                    ? 55.0
                    // : screenWidth > 700
                    //     ? 55.0
                    //     : screenWidth > 600
                    //         ? 50.0
                    : screenWidth > 500
                        ? 45.0
                        : screenWidth > 400
                            ? 40.0
                            : 35.0;

    double horizontalPadding = screenWidth > 1200
        ? 30.0
        : screenWidth > 1000
            ? 28.0
            : screenWidth > 750
                ? 22.0
                : screenWidth > 600
                    ? 18.0
                    : 15.0;

    double fontSize = screenWidth > 900
        ? 18.0
        : screenWidth > 800
            ? 12.0
            : screenWidth > 500
                ? 11.0
                : 12.0;

    // Simplified icon size calculation
    double iconSize = screenWidth > 1200
        ? 50.0
        : screenWidth > 1000
            ? 47.0
            : screenWidth > 800
                ? 35.0
                : screenWidth > 600
                    ? 28.0
                    : 30.0;

    // Calculate proportional vertical padding based on height
    double verticalPadding = height * 0.15; // 15% of height

    // Defining decoration for both selected and unselected states
    final BoxDecoration chipDecoration = BoxDecoration(
      color: isSelected ? const Color(0xFFF3E8FF) : Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: isSelected ? const Color(0xFFB99FE2) : const Color(0xFFF3E8FF),
        width: 1.0,
      ),
      boxShadow: const [
        BoxShadow(
          color: Color(0xFFB99FE2),
          offset: Offset(0, 4),
          blurRadius: 2,
          spreadRadius: 1,
        ),
      ],
    );

    return GestureDetector(
      onTap: onSelected,
      child: IntrinsicWidth(
        child: Container(
          height: height,
          padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding, vertical: verticalPadding),
          decoration: chipDecoration,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (icon != null) ...[
                icon!.toLowerCase().endsWith('.svg')
                    ? SvgPicture.asset(
                        icon!,
                      )
                    : icon!.toLowerCase().endsWith('.json')
                        ? Lottie.asset(
                            icon!,
                            height: iconSize,
                            width: iconSize,
                            fit: BoxFit.contain,
                          )
                        : Image.asset(
                            icon!,
                            height: iconSize,
                            width: iconSize,
                            fit: BoxFit.contain,
                          ),
                const SizedBox(width: 8),
              ],
              if (text != null)
                Text(
                  text!,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontFamily: 'PlaypenSans',
                    color: const Color(0xFF424376),
                    fontWeight: FontWeight.w300,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Function to build the appropriate icon widget
  Widget buildIcon() {
    if (icon == null) return const SizedBox.shrink();

    return const SizedBox.shrink(); // Fallback for unsupported formats
  }
}
