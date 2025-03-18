import 'package:diverse_dream/constant/app_images.dart';
import 'package:diverse_dream/constant/app_textstyle.dart';
import 'package:diverse_dream/presentation/printed_screen_step/printed_screen_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_strings.dart';
import '../../widget/custom_button.dart';
import '../../widget/text_field.dart';

class LoginSignUpScreen extends StatefulWidget {
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();
  final TextEditingController signupEmailController = TextEditingController();
  final TextEditingController signupPasswordController =
      TextEditingController();

  @override
  State<LoginSignUpScreen> createState() => _LoginSignUpScreenState();
}

class _LoginSignUpScreenState extends State<LoginSignUpScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // Rebuild the UI when the tab changes
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: SingleChildScrollView( // Prevents overflow
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Centers content
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(AppImages.appLogo),
                const SizedBox(height: 20),
                Text(
                  AppStrings.welcomeBack,
                  style: AppTextStyle.textStyleTwentyFiveW500DarkBlueGryClr,
                ),
                const SizedBox(height: 20),

                // TabBar Section
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.darkBlueGrayClr,
                    ),
                    tabs: [
                      Tab(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Center(
                            child: Text(
                              AppStrings.login,
                              style: TextStyle(
                                fontFamily: 'PlaypenSans',
                                color: _tabController.index == 0 ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Tab(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Center(
                            child: Text(
                              AppStrings.signUpCapital,
                              style: TextStyle(
                                fontFamily: 'PlaypenSans',
                                color: _tabController.index == 1 ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.black,
                    indicatorSize: TabBarIndicatorSize.tab,
                  ),
                ),

                // TabBarView Section
                SizedBox(
                  height: 400, // Give a fixed height for scrollable view
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildLoginForm(),
                      _buildSignUpForm(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 30,),
        CustomTextField(
          width: double.infinity,
          controller: widget.loginEmailController,
          obscureText: false,
          labelText: AppStrings.email,
        ),
        const SizedBox(height: 20),
        CustomTextField(
          width: double.infinity,
          controller: widget.loginPasswordController,
          labelText: AppStrings.password,
          obscureText: true,
          showPassword: true,
        ),
        const SizedBox(height: 20),
        CustomTextIconButton(
            buttonName:  AppStrings.login,
            iconName: AppImages.arrowRightIcon,
            isIcon: false,
            isTextOnly: false,
            whiteBorderRadius: BorderRadius.circular(14),
            height: 40,
            width: 130,
            buttonColor: AppColors.darkPinkClr,
            textStyle: AppTextStyle.textStyleSixteenW500WhiteClr,
            borderRadius: BorderRadius.circular(15),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PrintedScreenStep()),
              );

            }),
        const SizedBox(height: 20),
        _buildSwitchToSignUp(),
        const SizedBox(height: 20),
        _buildDividerWithOr(),
        const SizedBox(height: 20),
        _buildGoogleSignInButton(),
      ],
    );
  }

  Widget _buildSignUpForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 30,),
        CustomTextField(
          width: double.infinity,
          controller: widget.signupEmailController,
          obscureText: false,
          labelText: AppStrings.email,
        ),
        const SizedBox(height: 20),
        CustomTextField(
          width: double.infinity,
          controller: widget.signupPasswordController,
          labelText: AppStrings.password,
          obscureText: true,
          showPassword: true,
        ),
        const SizedBox(height: 20),
        CustomTextIconButton(
            buttonName:  AppStrings.signUp,
            iconName: AppImages.arrowRightIcon,
            whiteBorderRadius: BorderRadius.circular(14),
            isIcon: false,
            isTextOnly: false,
            height: 40,
            width: 130,
            buttonColor: AppColors.darkPinkClr,
            textStyle: AppTextStyle.textStyleSixteenW500WhiteClr,
            borderRadius: BorderRadius.circular(15),
            onTap: () {

            }),
        const SizedBox(height: 20),
        _buildDividerWithOr(),
        const SizedBox(height: 20),
        _buildGoogleSignInButton(),
      ],
    );
  }

  Widget _buildSwitchToSignUp() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppStrings.dontHaveAnAccount,
          style: AppTextStyle.textStyleFourteenW300PinkClr
        ),
        GestureDetector(
          onTap: () {
            _tabController.animateTo(1); // Switch to Sign Up tab
          },
          child: Text(
            AppStrings.signUp,
            style: TextStyle(
              fontFamily: 'PlaypenSans',
              fontSize: 14,
              fontWeight: FontWeight.w300,
              color: AppColors.darkBlueGrayClr,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDividerWithOr() {
    return Row(
      children: [
        Expanded(
          child: Divider(thickness: 1.0, color: AppColors.greyClr.withOpacity(0.2)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            AppStrings.orText,
            style: AppTextStyle.textStyleFourteenW500DarkBlueGryClr,
          ),
        ),
        Expanded(
          child: Divider(thickness: 1.0, color: AppColors.greyClr.withOpacity(0.2)),
        ),
      ],
    );
  }

  Widget _buildGoogleSignInButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.whiteClr,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 1
            )
          ],
          border: Border.all(
            color: AppColors.darkBlueGrayClr,
            width: 0.5,
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppImages.googleSignInIcon),
            SizedBox(width: 10,),
            Text(AppStrings.signInWithGoogle,
            style: AppTextStyle.textStyleSixteenW500DarkBlueGryClr,
            )
          ],
        ),
      ),
    );
  }

}
