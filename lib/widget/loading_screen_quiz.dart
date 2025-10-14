import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

class QuizLoadingScreen extends StatefulWidget {
  final Duration duration;

  const QuizLoadingScreen({
    super.key,
    this.duration = const Duration(seconds: 8),
  });

  @override
  State<QuizLoadingScreen> createState() => _QuizLoadingScreenState();
}

class _QuizLoadingScreenState extends State<QuizLoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _bookController;
  late AnimationController _pageController;
  late AnimationController _magicController;
  late Animation<double> _sparkleAnimation;
  late AnimationController _floatController;
  late AnimationController _rotateController;

  final List<String> _magicWords = [
    "Abracadabra!",
    "Alakazam!",
    "Magic awaits!",
    "Here we go!",
  ];
  int _currentWordIndex = 0;
  Timer? _wordTimer;

  @override
  void initState() {
    super.initState();

    // Book animation controller
    _bookController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // Page turning animation controller
    _pageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    // Floating animation for elements
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    // Rotation animation for the crystal ball
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    // Magic sparkle animation
    _magicController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    _sparkleAnimation =
        Tween<double>(begin: 0.0, end: 1.0).animate(_magicController);

    // Start animations sequence
    _startAnimations();

    // Timer for changing magic words
    _wordTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      setState(() {
        _currentWordIndex = (_currentWordIndex + 1) % _magicWords.length;
      });
    });
  }

  void _startAnimations() async {
    // Open book animation
    await Future.delayed(const Duration(milliseconds: 500));
    _bookController.forward();

    // Page turning animations
    await Future.delayed(const Duration(seconds: 2));
    _pageController.forward();
    await Future.delayed(const Duration(milliseconds: 800));
    _pageController.reset();
    await Future.delayed(const Duration(milliseconds: 200));
    _pageController.forward();
    await Future.delayed(const Duration(milliseconds: 800));
    _pageController.reset();
    await Future.delayed(const Duration(milliseconds: 200));
    _pageController.forward();
  }

  @override
  void dispose() {
    _bookController.dispose();
    _pageController.dispose();
    _magicController.dispose();
    _floatController.dispose();
    _rotateController.dispose();
    _wordTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF8C6BAE), // Magical purple
              Color(0xFF3A3E92), // Deep blue
            ],
          ),
        ),
        child: Stack(
          children: [
            // Magic sparkles
            ..._buildSparkles(),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Book animation
                  _buildCrystalBall(),

                  const SizedBox(height: 40),

                  // Magic words
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.5),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      _magicWords[_currentWordIndex],
                      key: ValueKey<int>(_currentWordIndex),
                      style: const TextStyle(
                        fontFamily: 'PlaypenSans',
                        fontSize: 32,
                        // fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 10.0,
                            color: Color(0xFFFFB6C1),
                            offset: Offset(0, 0),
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

  Widget _buildCrystalBall() {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatController.value * 8 - 4),
          child: Container(
            width: 180,
            height: 180,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer glow
                Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.shade300.withOpacity(0.5),
                        blurRadius: 25,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                ),

                // Crystal ball
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.9),
                        Colors.blue.shade100.withOpacity(0.5),
                        Colors.blue.shade200.withOpacity(0.3),
                      ],
                      stops: [0.2, 0.7, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(5, 5),
                      ),
                    ],
                  ),
                ),

                // Inner sparkles - slow rotation
                AnimatedBuilder(
                  animation: _rotateController,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: _rotateController.value * 2 * math.pi,
                      child: Stack(
                        children: List.generate(8, (index) {
                          final angle = index * math.pi / 4;
                          final radius = 50.0;
                          return Positioned(
                            left: 80 + radius * math.cos(angle),
                            top: 80 + radius * math.sin(angle),
                            child: Icon(
                              Icons.star,
                              color: Colors.amber.withOpacity(0.7),
                              size: 15 + (index % 3) * 5,
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),

                // Center icon
                AnimatedBuilder(
                  animation: _floatController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: 1.0 + _floatController.value * 0.1,
                      child: Icon(
                        Icons.auto_stories,
                        size: 70,
                        color: Color.lerp(
                          Colors.deepPurple,
                          Colors.deepPurple.shade200,
                          _floatController.value,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildSparkles() {
    List<Widget> sparkles = [];
    final random = math.Random();

    for (int i = 0; i < 20; i++) {
      final double size = 10 + random.nextDouble() * 15;
      final double x = random.nextDouble() * MediaQuery.of(context).size.width;
      final double y = random.nextDouble() * MediaQuery.of(context).size.height;
      final double hue = random.nextDouble() * 360;

      sparkles.add(
        Positioned(
          left: x,
          top: y,
          child: AnimatedBuilder(
            animation: _sparkleAnimation,
            builder: (context, child) {
              final double opacity = (_sparkleAnimation.value + i / 20) % 1.0;
              return Opacity(
                opacity: math.sin(opacity * math.pi) * 0.8 + 0.2,
                child: Transform.rotate(
                  angle: _sparkleAnimation.value * 2 * math.pi,
                  child: CustomPaint(
                    painter: StarPainter(
                      color: HSVColor.fromAHSV(1.0, hue, 0.8, 1.0).toColor(),
                      size: size,
                    ),
                    size: Size(size, size),
                  ),
                ),
              );
            },
          ),
        ),
      );
    }

    return sparkles;
  }
}

// Custom Star Painter
class StarPainter extends CustomPainter {
  final Color color;
  final double size;

  StarPainter({required this.color, required this.size});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.0;

    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width / 2;
    final innerRadius = outerRadius * 0.4;
    final pointCount = 5;

    final path = Path();

    for (int i = 0; i < pointCount * 2; i++) {
      final radius = i.isEven ? outerRadius : innerRadius;
      final angle = i * math.pi / pointCount;
      final x = center.dx + radius * math.cos(angle - math.pi / 2);
      final y = center.dy + radius * math.sin(angle - math.pi / 2);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    path.close();
    canvas.drawPath(path, paint);

    // Add some glow
    final glowPaint = Paint()
      ..color = color.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0);

    canvas.drawPath(path, glowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
