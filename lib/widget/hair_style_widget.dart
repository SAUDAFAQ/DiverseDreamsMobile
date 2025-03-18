import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constant/app_colors.dart';

class HairStyleWidget extends StatelessWidget {

  String hairStyleImage;


  HairStyleWidget({required  this.hairStyleImage});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 80,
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
          child: SvgPicture.asset(hairStyleImage),
        )
    );
  }
}
