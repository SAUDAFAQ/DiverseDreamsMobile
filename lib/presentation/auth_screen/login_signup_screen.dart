import 'package:confetti/confetti.dart';
import 'package:diverse_dream/constant/app_images.dart';
import 'package:diverse_dream/constant/app_textstyle.dart';
import 'package:diverse_dream/presentation/auth_screen/cubit/login_cubit.dart';
import 'package:diverse_dream/presentation/auth_screen/cubit/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_strings.dart';
import '../../routes/routes.dart';
import '../../widget/custom_button.dart';
import '../../widget/text_field.dart';

class LoginSignUpScreen extends StatefulWidget {
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();
  final TextEditingController signupEmailController = TextEditingController();
  final TextEditingController signupPasswordController = TextEditingController();

  @override
  State<LoginSignUpScreen> createState() => _LoginSignUpScreenState();
}

class _LoginSignUpScreenState extends State<LoginSignUpScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  static ConfettiController confettiController =
  ConfettiController(duration: const Duration(seconds: 10));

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
      body: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () {},
              success: (path, isNewUser) {
                if (state is LoginSuccess) {
                  if (state.navigationPath == '/orders') {
                    Navigator.pop(context);
                    Navigator.pushNamed(
                      context,
                      AppRoutes.dashboard,
                    );
                  } else if (state.navigationPath ==
                      '/story-creation-information') {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.storyArchive,
                    );
                    if (state.isNewUser) {
                      _showPopup(context);
                    }
                  }
                }
              },
              error: (message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(message)),
                );
              },
            );
          },
          builder: (context, state) {
            return
              Center(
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
              );

          },
      ),
    );
  }



  void _showPopup(BuildContext context) {
    confettiController.play(); // Start confetti animation
    showDialog(
      context: context,
      barrierDismissible:
      true, // Allow dismissing the dialog by tapping outside
      builder: (BuildContext context) {
        return Center(
          child: Dialog(
            backgroundColor:
            Colors.transparent, // Set background to transparent
            elevation: 0, // Remove elevation for a flat look
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  width: 350,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [Colors.purple, Colors.blue],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, size: 50, color: Colors.yellow),
                      const SizedBox(height: 20),
                      const Text(
                        'Congratulations!',
                        style: TextStyle(
                          fontSize: 24,
                          fontFamily: 'PlaypenSans',
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'You earned free 3 credits to try AI generator!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'PlaypenSans',
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.yellow,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          confettiController.stop(); // Stop confetti animation
                          Navigator.of(context).pop(); // Close dialog
                        },
                        child: const Text(
                          'Let\'s Go!',
                          style: TextStyle(
                            fontFamily: 'PlaypenSans',
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: ConfettiWidget(
                    confettiController: confettiController,
                    blastDirectionality: BlastDirectionality
                        .explosive, // don't specify a direction, blast randomly
                    shouldLoop:
                    true, // start again as soon as the animation is finished
                    colors: const [
                      Colors.green,
                      Colors.blue,
                      Colors.pink,
                      Colors.orange,
                      Colors.purple
                    ], // manually specify the colors to be used
                    createParticlePath: context
                        .read<LoginCubit>()
                        .drawStar, // define a custom shape/path.
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
            textStyle: AppTextStyle.textStyleTwentyW700WhiteClr,
            borderRadius: BorderRadius.circular(15),
            onTap: () {
              final cubit =
              context.read<LoginCubit>();
              cubit.loginWithEmailPassword(
                widget.loginEmailController.text
                    .trim(),
                widget.loginPasswordController
                    .text
                    .trim(),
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
            textStyle: AppTextStyle.textStyleTwentyW700WhiteClr,
            borderRadius: BorderRadius.circular(15),
            onTap: () {
                 final email = widget.signupEmailController.text.trim();
                  final password =
    widget.signupPasswordController.text.trim();
    context
        .read<LoginCubit>()
        .signup(email, password);
    },
        ),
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
    return BlocBuilder<LoginCubit,LoginState>(
      builder: (state,contxt){
        final cubit = context.read<LoginCubit>();
        return GestureDetector(
          onTap: () => cubit.signInWithGoogle(),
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
      },
    );
  }

}
