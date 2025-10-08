import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constant/app_colors.dart';

class CustomTextIconButton extends StatelessWidget {
  double height;
  double? width;
  String buttonName,iconName;
  Color buttonColor;
  Color borderColor;
  Function onTap;
  bool isIcon,isTextOnly,isIconRightSide;

  TextStyle textStyle;
  BorderRadius borderRadius,whiteBorderRadius;

  CustomTextIconButton(
      {required this.buttonName,
        this.width,
        required this.height,
        required this.buttonColor,
         this.isIconRightSide  = true,
        required this.whiteBorderRadius,
        required this.textStyle,
         this.iconName = "",
        required this.isIcon,
        required this.isTextOnly,

        this.borderColor = Colors.transparent,
        required this.borderRadius,
        required this.onTap});
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double effectiveWidth = width ??
        (screenWidth > 600
            ? 220.0
            : screenWidth * 0.9); // Max 90% of screen width on small screens

    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.whiteClr,
        borderRadius:  whiteBorderRadius,
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 4,
              spreadRadius: 4,
          ),
        ],
      ),
      child: Container(
        height: height,
        width: effectiveWidth,
        decoration: BoxDecoration(color: buttonColor,
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.2),
              blurRadius: 2,
              spreadRadius: 2
            ),
          ],
          borderRadius: borderRadius,),
        child: MaterialButton(

          onPressed: () => onTap(),
          child: isIcon ?
              Center(
                child:  SvgPicture.asset(iconName,height: 20,),
              ) : isTextOnly ?

              Center(
                child:  Text(
                  buttonName,
                  style: textStyle,
                ),
              ) :


          isIconRightSide ?

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             Expanded(child:  Text(
               buttonName,
               style: textStyle,
             ),),
              SizedBox(width: 10,),

            SvgPicture.asset(iconName,height: 20,)
            ],
          ) :  Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               SvgPicture.asset(iconName,height: 20,),
              SizedBox(width: 10,),
              Expanded(child: Text(
                buttonName,
                style: textStyle,
              ),)



            ],
          ),
        ),
      ),
    );

  }
}
