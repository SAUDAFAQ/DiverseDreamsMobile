import 'package:diverse_dream/constant/app_textstyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_strings.dart';
import '../../widget/custom_button.dart';
import '../printed_screen_step/printed_screen_step.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.lightBrownClr, // Change to your desired colors
              AppColors.lightBrownClr, // Change to your desired colors
              AppColors.pinkClr,
              AppColors.pinkClr,
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            top: 100.0,
            left: 30,
            right: 30,
            bottom: 40,
          ),
          child: Center(
            child: Container(
              height: double.infinity,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.whiteClr.withOpacity(0.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 1,
                  ),
                ],
                borderRadius: BorderRadius.circular(40),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 70,
                    left: 0,
                    right: 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(AppImages.appLogo, width: 250,),
                        SizedBox(height: 40,),
                        Text(AppStrings.welcome,
                        style: AppTextStyle.textStyleTwentyFiveW500DarkBlueGryClr,
                        ),
                        SizedBox(height: 70,),
                        buildPrintedAiGeneratorWidget(bgImage: AppImages.printedBookBg,
                        btnName: AppStrings.getPrintedBook,
                            btnOnTap: (){
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => PrintedScreenStep()),
                              );
                            }

                        ),
                        SizedBox(height: 30,),
                        buildPrintedAiGeneratorWidget(
                            bgImage: AppImages.trayAiGeneratorBG,
                          btnName: AppStrings.tryAiGenerator,
                          btnOnTap: (){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => PrintedScreenStep()),
                            );
                          }


                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildPrintedAiGeneratorWidget({required String bgImage,required Function btnOnTap,required String btnName}){
    return Container(
      height: 170,
      width: 400,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(image: AssetImage(bgImage),

        fit: BoxFit.fitHeight
        )
      ),
      child: Center(
        child: CustomTextIconButton(
          buttonName: btnName,
          iconName:  AppImages.arrowRightIcon ,
          isIcon:  false,
          isTextOnly:  false,
          height: 50,
          width:  240,
          buttonColor: AppColors.darkPinkClr,
          textStyle: AppTextStyle.textStyleSixteenW500WhiteClr,
          borderRadius: BorderRadius.circular(20),
          whiteBorderRadius: BorderRadius.circular(20),
          onTap: () => btnOnTap(),
        ),
      ),
    );
  }
}
