import 'package:diverse_dream/constant/app_strings.dart';
import 'package:diverse_dream/constant/app_textstyle.dart';
import 'package:flutter/material.dart';
import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../widget/custom_button.dart';
import 'component/age_gender_skiin_component.dart';
import 'component/child_story_theme.dart';
import 'component/hair_eye_unique_component.dart';

class PrintedScreenStep extends StatefulWidget {
  @override
  State<PrintedScreenStep> createState() => _PrintedScreenStepState();
}

class _PrintedScreenStepState extends State<PrintedScreenStep> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _nextPage() {
    if (_currentPage < 2) {
      setState(() {
        _currentPage++;
      });
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
    }
  }
  void _previousPage() {
      setState(() {
        _currentPage--;
      });
      _pageController.animateToPage(
        _currentPage,
        duration: Duration(seconds: 1),
        curve: Curves.easeInOut,
      );

  }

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
                    top: -50,
                    left: -10,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(AppImages.childrenIcon),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 30),
                          child: Container(
                            height: 700,
                            width: MediaQuery.of(context).size.width,// Adjust height as needed
                            child: PageView(
                              controller: _pageController,
                              physics: NeverScrollableScrollPhysics(),
                              // Prevent swipe navigation
                              children: [
                                AgeGenderSkiinComponent(),
                                HairEyeUniqueComponent(),
                                ChildStoryTheme(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 20,
                    top: 30,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                      height: 100,
                      width: 180,
                      decoration: BoxDecoration(
                        color: AppColors.whiteClr,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.pinkClr,
                          width: 2,
                          style: BorderStyle.solid,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.pinkClr,

                            offset: Offset(0, 7),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Column(
                              children: [
                                Text(
                                  AppStrings.youHaveTwoOfFiveCredits,
                                  style:
                                      AppTextStyle
                                          .textStyleSixteenW500DarkBlueGryClr,
                                ),
                                SizedBox(height: 10),
                                LinearProgressIndicator(
                                  value: 0.3,
                                  minHeight: 15,
                                  borderRadius: BorderRadius.circular(10),
                                  backgroundColor: AppColors.lightPinkClr,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppColors.darkPinkClr,
                                  ),
                                ),
                              ],
                            ),

                            Positioned(
                              top: -35,
                              right: -20,
                              child: Image.asset(AppImages.subscriptionIcon),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),



                  if(_currentPage != 0)
                  Positioned(
                    left: 20,
                    bottom: 20,
                    child: CustomTextIconButton(
                      buttonName: "",
                      iconName: AppImages.arrowLeftIcon,
                      isIcon: true,
                      isTextOnly: false,
                      height: 50,
                      width: 50,
                      buttonColor: AppColors.darkPinkClr,
                      textStyle: AppTextStyle.textStyleSixteenW500WhiteClr,
                      borderRadius: BorderRadius.circular(20),
                      whiteBorderRadius: BorderRadius.circular(20),
                      onTap: _previousPage,
                    ),
                  ),

                  Positioned(
                    right: _currentPage !=  2 ? 20 : null,
                    left: _currentPage ==  2 ? 100 : null,
                    bottom: 20,
                    child: CustomTextIconButton(
                      buttonName:  _currentPage ==  2  ? AppStrings.getPrintedBook :"",
                      iconName:  AppImages.arrowRightIcon ,
                      isIcon: _currentPage != 2 ? true : false,
                      isTextOnly:  false,
                      height: 50,
                      width: _currentPage ==  2 ? 240:  50,

                      buttonColor: AppColors.darkPinkClr,
                      textStyle: AppTextStyle.textStyleSixteenW500WhiteClr,
                      borderRadius: BorderRadius.circular(20),
                      whiteBorderRadius: BorderRadius.circular(20),
                      onTap: _nextPage,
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
}
