import 'package:flutter/material.dart';

import '../constant/app_colors.dart';
import '../constant/app_strings.dart';
import '../constant/app_textstyle.dart';

class ShowAgeWidget extends StatelessWidget {
  String ageText;
  bool isAge;

   ShowAgeWidget({
    required  this.ageText,
    required  this.isAge,
  });

  @override
  Widget build(BuildContext context) {


    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      width: screenWidth * 0.2,
      decoration: BoxDecoration(
          color: AppColors.whiteClr,
          borderRadius: BorderRadius.circular(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(ageText,
            style: AppTextStyle.textStyleSixteenW400DarkBlueGryClr,
          ),
          if(isAge)
            Text(AppStrings.years,
              style: AppTextStyle.textStyleSixteenW400DarkBlueGryClr,
            ),

        ],
      ),
    );
  }
}
