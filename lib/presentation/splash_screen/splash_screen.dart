import 'package:diverse_dream/constant/app_colors.dart';
import 'package:diverse_dream/presentation/auth_screen/login_signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show SystemChrome, SystemUiMode, SystemUiOverlay;

import '../../constant/app_images.dart';
import '../../routes/routes.dart';
import '../dashboard/dashboard.dart';
import '../story_archive/story_archive_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _logoAnimation;
  User? _user;
  bool isAdmin = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    // Initialize Animation Controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Fade Animation for all elements
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    // Logo Animation (Top-to-Bottom)
    _logoAnimation = Tween<Offset>(
      begin: Offset(0, -1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    // Start animations
    _controller.forward();

    Future.delayed(Duration(seconds: 2), () {
      _initializeUser();
    });
  }

  Future<void> _initializeUser() async {
    User? user = FirebaseAuth.instance.currentUser;
    setState(() {
      _user = user;
      isAdmin = user?.email == "admin@gmail.com";
      _isLoading = false; // <-- Mark as loaded
    });

    if (user == null) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route) => false);
    } else if (isAdmin) {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.dashboard, (route) => false);
    } else {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.storyArchive, (route) => false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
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
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SlideTransition(
                position: _logoAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SizedBox(
                    height: 300,
                    width: 300,
                    child: Image.asset(AppImages.appLogo),
                  ),
                ),
              ),
              // First Text (Bottom-to-Top)
            ],
          ),
        ),
      ),
    );
  }
}
