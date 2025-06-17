import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constant/app_colors.dart';

class HairStyleWidget extends StatelessWidget {

  String hairStyleImage;
  double paddingAll;


  HairStyleWidget({required  this.hairStyleImage,required this.paddingAll});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.all(paddingAll),
        width: screenWidth * 0.2,
        decoration: BoxDecoration(
            color: AppColors.whiteClr,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
                color: AppColors.pinkClr,
                width: 2,
                style: BorderStyle.solid
            ),
            boxShadow: [
              BoxShadow(
                  color: AppColors.pinkClr,
                  offset: Offset(0, 7)
              )
            ]
        ),
        child: Center(
          child: SvgPicture.asset(hairStyleImage,
            width: screenWidth * 0.2,
          ),
        )
    );
  }
}
