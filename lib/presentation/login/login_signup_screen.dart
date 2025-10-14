import 'package:confetti/confetti.dart';
import 'package:diverse_dream/constant/app_colors.dart';
import 'package:diverse_dream/constant/app_images.dart';
import 'package:diverse_dream/constant/app_strings.dart';
import 'package:diverse_dream/constant/app_textstyle.dart';
import 'package:diverse_dream/presentation/login/cubit/login_cubit.dart';
import 'package:diverse_dream/presentation/login/cubit/login_state.dart';
import 'package:diverse_dream/presentation/utils/color_utils.dart';
import 'package:diverse_dream/routes/routes.dart';
import 'package:diverse_dream/widget/fluid_press_button.dart';
import 'package:diverse_dream/widget/text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class LoginSignUpScreen extends StatefulWidget {
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();
  final TextEditingController signupEmailController = TextEditingController();
  final TextEditingController signupPasswordController =
      TextEditingController();

  LoginSignUpScreen({super.key});

  @override
  State<LoginSignUpScreen> createState() => _LoginSignUpScreenState();
}

class _LoginSignUpScreenState extends State<LoginSignUpScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  static ConfettiController confettiController = ConfettiController(
    duration: const Duration(seconds: 10),
  );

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
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              AppImages.appBg,
              fit: BoxFit.cover,
            ),
          ),
          // Main content
          BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              state.maybeWhen(
                orElse: () {},
                success: (path, isNewUser) {
                  if (state is LoginSuccess) {
                    if (state.navigationPath == '/orders') {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, AppRoutes.dashboard);
                    } else if (state.navigationPath ==
                        '/story-creation-information') {
                      Navigator.pushNamed(context, AppRoutes.storyArchive);
                      if (state.isNewUser) {
                        _showPopup(context);
                      }
                    }
                  }
                },
                error: (message) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(message)));
                },
              );
            },
            builder: (context, state) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: SingleChildScrollView(
                    // Prevents overflow
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center, // Centers content
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(AppImages.appLogo, height: 50),
                        const SizedBox(height: 10),
                        Text(
                          AppStrings.welcomeBack,
                          style: AppTextStyle.textStyleTwentyFiveW500DarkBlueGryClr,
                        ),
                        const SizedBox(height: 60),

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
                                        color:
                                            _tabController.index == 0
                                                ? Colors.white
                                                : Colors.black,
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
                                        color:
                                            _tabController.index == 1
                                                ? Colors.white
                                                : Colors.black,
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
                            children: [_buildLoginForm(), _buildSignUpForm()],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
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
                    blastDirectionality:
                        BlastDirectionality
                            .explosive, // don't specify a direction, blast randomly
                    shouldLoop:
                        true, // start again as soon as the animation is finished
                    colors: const [
                      Colors.green,
                      Colors.blue,
                      Colors.pink,
                      Colors.orange,
                      Colors.purple,
                    ], // manually specify the colors to be used
                    createParticlePath:
                        context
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
        SizedBox(height: 30),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: CustomTextField(
            width: double.infinity,
            controller: widget.loginEmailController,
            obscureText: false,
            labelText: AppStrings.email,
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: CustomTextField(
            width: double.infinity,
            controller: widget.loginPasswordController,
            labelText: AppStrings.password,
            obscureText: true,
            showPassword: true,
          ),
        ),
        const SizedBox(height: 20),
        FluidPressButton(
          width: 250,
          height: 50,
          topColor: hexToColor('#5B5D9E'),
          bottomColor: hexToColor('#424376'),
          borderColor: hexToColor('#363865'),
          borderRadius: 15,
          child: () {
            return Center(
              child: Text(
                AppStrings.login,
                style: AppTextStyle.textStyleTwentyW700WhiteClr,
              ),
            );
          },
          onPressed: () async {
            final cubit = context.read<LoginCubit>();
            cubit.loginWithEmailPassword(
              widget.loginEmailController.text.trim(),
              widget.loginPasswordController.text.trim(),
            );
          },
        ),
        const SizedBox(height: 20),
        _buildSwitchToSignUp(),
        const SizedBox(height: 20),
        _buildDividerWithOr(),
        const SizedBox(height: 20),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: _buildGoogleSignInButton(),
        ),
      ],
    );
  }

  Widget _buildSignUpForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 30),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: CustomTextField(
            width: double.infinity,
            controller: widget.signupEmailController,
            obscureText: false,
            labelText: AppStrings.email,
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: CustomTextField(
            width: double.infinity,
            controller: widget.signupPasswordController,
            labelText: AppStrings.password,
            obscureText: true,
            showPassword: true,
          ),
        ),
        const SizedBox(height: 20),
        FluidPressButton(
          width: 250,
          height: 50,
          topColor: hexToColor('#5B5D9E'),
          bottomColor: hexToColor('#424376'),
          borderColor: hexToColor('#363865'),
          borderRadius: 15,
          child: () {
            return Center(
              child: Text(
                AppStrings.signUp,
                style: AppTextStyle.textStyleTwentyW700WhiteClr,
              ),
            );
          },
          onPressed: () async {
            final email = widget.signupEmailController.text.trim();
            final password = widget.signupPasswordController.text.trim();
            context.read<LoginCubit>().signup(email, password);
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
          style: AppTextStyle.textStyleFourteenW300PinkClr,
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
          child: Divider(
            thickness: 1.0,
            color: AppColors.greyClr.withOpacity(0.2),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            AppStrings.orText,
            style: AppTextStyle.textStyleFourteenW500DarkBlueGryClr,
          ),
        ),
        Expanded(
          child: Divider(
            thickness: 1.0,
            color: AppColors.greyClr.withOpacity(0.2),
          ),
        ),
      ],
    );
  }

  Widget _buildGoogleSignInButton() {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (state, contxt) {
        final cubit = context.read<LoginCubit>();
        return GestureDetector(
          onTap: () => cubit.signInWithGoogle(),
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.whiteClr,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 1,
                ),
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
                SizedBox(width: 10),
                Text(
                  AppStrings.signInWithGoogle,
                  style: AppTextStyle.textStyleSixteenW500DarkBlueGryClr,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
