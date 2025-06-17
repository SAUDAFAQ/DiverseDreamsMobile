import 'package:flutter/material.dart';

class ColorBox extends StatelessWidget {
  final Color color; // Background color of the container
  final bool isSelected; // Whether this color box is selected
  final VoidCallback onTap; // Action when the container is tapped

  const ColorBox({
    Key? key,
    required this.color,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final width = screenWidth > 900
        ? 80.0
        : screenWidth > 700
            ? 60.0
            : 35.0;

    final height = screenWidth > 900
        ? 60.0
        : screenWidth > 700
            ? 40.0
            : 25.0;

    // Responsive border radius
    final borderRadius = screenWidth > 900
        ? 12.0
        : screenWidth > 700
            ? 8.0
            : 6.0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: const Color(0xFFB99FE2),
            width: isSelected ? 1.0 : 0.0,
          ),
          boxShadow: [
            const BoxShadow(
              color: Color(0xFFB99FE2),
              offset: Offset(0, 4),
              blurRadius: 2,
              spreadRadius: 1,
            ),
            if (isSelected)
              BoxShadow(
                color: Colors.purple.shade500,
                offset: const Offset(0, 0),
                blurRadius: 12.0,
                spreadRadius: 2.0,
              ),
          ],
        ),
        height: height,
        width: width,
        margin: const EdgeInsets.symmetric(
            horizontal: 2.0), // Reduced spacing between boxes
      ),
    );
  }
}
