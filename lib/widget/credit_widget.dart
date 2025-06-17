import 'package:flutter/material.dart';

import '../presentation/utils/color_utils.dart';

class CreditsWidget extends StatelessWidget {
  final int usedCredits;
  final int totalCredits;

  const CreditsWidget({
    Key? key,
    required this.usedCredits,
    required this.totalCredits,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get the screen width
    final screenWidth = MediaQuery.of(context).size.width;

    // Set responsive font sizes
    final double fontSizeUsed =
        screenWidth > 600 ? 15 : 13; // Larger font for larger screens
    final double fontSizeTotal =
        screenWidth > 600 ? 14 : 12; // Smaller font for smaller screens

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    text: "You have ",
                    style: TextStyle(
                      color: hexToColor('#424376'),
                      fontSize: fontSizeUsed,
                      fontFamily: 'PlaypenSans',
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        text: "$usedCredits",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: fontSizeUsed,
                          fontFamily: 'PlaypenSans',
                          color: hexToColor('#424376'),
                        ),
                      ),
                      const TextSpan(text: " of "),
                      TextSpan(
                        text: "$totalCredits",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: fontSizeTotal,
                          fontFamily: 'PlaypenSans',
                          color: hexToColor('#424376'),
                        ),
                      ),
                      const TextSpan(text: " credits remaining"),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: usedCredits / totalCredits,
                    backgroundColor: Colors.purple[100],
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.purple),
                    minHeight: 8,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Icon(
            Icons.verified_rounded,
            color: Colors.yellow[700],
            size: screenWidth > 600 ? 36 : 30, // Responsive icon size
          ),
        ],
      ),
    );
  }
}
