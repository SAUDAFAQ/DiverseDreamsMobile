import 'package:flutter/material.dart';

import '../constant/app_colors.dart';

class ColorWidget extends StatelessWidget {

  Color bgColor;

   ColorWidget({required  this.bgColor});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      width: screenWidth * 0.15,
      decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
                color: AppColors.pinkClr,

                offset: Offset(0, 7)
            )
          ]
      ),
    );
  }
}
