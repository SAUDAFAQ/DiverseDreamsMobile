import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../presentation/story_creation_information/model/particle_model.dart';
import '../presentation/utils/color_utils.dart';

@widgetbook.UseCase(name: 'Loading Screen', type: LoadingScreen)
Widget LoadingScreenUseCase(BuildContext context) {
  return LoadingScreen();
}

class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _particleController;
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;

  final List<String> quotes = [
    "Believe in yourself!",
    "You are braver than you think!",
    "Dream big, little one!",
    "Mistakes help you learn!",
    "You can do anything you set your mind to!",
    "Every day is a new adventure!",
    "Be kind, be brave, be you!",
    "Your smile can change the world!",
    "Keep trying, never give up!",
    "You are unique and special!"
  ];

  final List<ParticleModel> particles = [];
  final Random random = Random();
  late PageController _pageController;

  @override
  void initState() {
    super.initState();

    // Initialize particles
    for (int i = 0; i < 30; i++) {
      particles.add(ParticleModel(random));
    }

    _particleController = AnimationController(
      duration: const Duration(milliseconds: 10000),
      vsync: this,
    )..addListener(() {
        for (var particle in particles) {
          particle.update();
        }
        setState(() {});
      });

    _particleController.repeat();
    _pageController = PageController(initialPage: 0);
    _startAutoScroll();
    // _startQuoteCarousel();

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 110),
    )..repeat(reverse: false);

    _progressAnimation =
        Tween<double>(begin: 0, end: 1).animate(_progressController);
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 6), () {
      if (_pageController.hasClients) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 3200),
          curve: Curves.easeInOut,
        );
      }
      _startAutoScroll();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();

    _particleController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final bool isSmallScreen = width < 800;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.purple[100]!, Colors.blue[100]!],
          ),
        ),
        child: Stack(
          children: [
            // Particle background
            ...particles.map((particle) => Positioned(
                  left: particle.x * width,
                  top: particle.y * height,
                  child: Opacity(
                    opacity: particle.opacity,
                    child: Icon(
                      Icons.star,
                      color: Colors.purple[300],
                      size: particle.size,
                    ),
                  ),
                )),

            // Main content
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Animated Circular Progress Bar
                  SizedBox(
                    width: isSmallScreen ? 360 : 560,
                    height: isSmallScreen ? 360 : 560,
                    child: AnimatedBuilder(
                      animation: _progressAnimation,
                      builder: (context, child) {
                        return CircularProgressIndicator(
                          value: _progressAnimation.value,
                          strokeWidth: 8,
                          backgroundColor: Colors.white.withOpacity(0.3),
                          valueColor:
                              AlwaysStoppedAnimation(hexToColor('#424376')),
                        );
                      },
                    ),
                  ),
                  // White circle with opacity
                  Container(
                    width: isSmallScreen ? 350 : 550,
                    height: isSmallScreen ? 350 : 550,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.3),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Hold Tight! Magic Takes a Moment",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: isSmallScreen ? 26 : 45,
                              fontFamily: 'PlaypenSans',
                              color: hexToColor('#424376'),
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Your story is being crafted with care, please wait a moment!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: 'PlaypenSans',
                              color: hexToColor('#424376'),
                            ),
                          ),
                          SizedBox(
                            width: 300,
                            height: 50,
                            child: PageView.builder(
                              controller: _pageController,
                              itemCount: quotes.length,
                              itemBuilder: (context, index) {
                                return Center(
                                  child: Text(
                                    quotes[index],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic,
                                      color: hexToColor('#424376'),
                                    ),
                                  ),
                                );
                              },
                              onPageChanged: (index) {
                                // Reset to the first quote when reaching the end
                                if (index == quotes.length - 1) {
                                  Future.delayed(const Duration(seconds: 2),
                                      () {
                                    _pageController.jumpToPage(0);
                                  });
                                }
                              },
                            ),
                          ),
                          LoadingAnimationWidget.twistingDots(
                            leftDotColor: const Color(0xFF1A1A3F),
                            rightDotColor: const Color(0xFFEA3799),
                            size: isSmallScreen ? 60 : 100,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
