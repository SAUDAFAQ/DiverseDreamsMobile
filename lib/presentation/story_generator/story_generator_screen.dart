import 'package:diverse_dream/constant/app_strings.dart';
import 'package:diverse_dream/core/localization/translation_manager.dart';
import 'package:diverse_dream/model/model_story.dart';
import 'package:diverse_dream/presentation/story_generator/cubit/story_generator_cubit.dart';
import 'package:diverse_dream/presentation/story_generator/cubit/story_generator_states.dart';
import 'package:diverse_dream/presentation/utils/color_utils.dart';
import 'package:diverse_dream/routes/routes.dart';
import 'package:diverse_dream/widget/fluid_press_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import 'package:flutter/services.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

// @widgetbook.UseCase(name: 'Story Generator Screen', type: StoryGeneratorScreen)
// Widget StoryGeneratorScreenUseCase(BuildContext context) {
//   final StoryModel storyDetails = StoryModel(
//     resultText: [
//       '- You cannot change the key traits (e.g., hair color, eye color, gender, age  like facial features, clothing designs, expressions, accessories, and any unique characteristics that can make the characters visual'
//     ],
//     imageList: ['assets/images/test.png'],
//     audioList: [
//       'https://firebasestorage.googleapis.com/v0/b/taleteller-26c37.appspot.com/o/audios%2F1743800974583.mp3?alt=media&token=78ae3fcc-53d2-40b5-819c-0150cc50c978'
//     ],
//     storyId: '123',
//   );
//   return BlocProvider(
//     create: (_) => StoryGeneratorCubit(storyDetails, 'en', repository: AppBloc.repository),
//     child: const StoryGeneratorScreen(
//         isArchieve: true, characterAge: '4 to 6', language: 'en'),
//   );
// }

class StoryGeneratorScreen extends StatefulWidget {
  final bool isArchieve;
  final String characterAge;
  final String language;
  const StoryGeneratorScreen({
    super.key,
    required this.isArchieve,
    required this.characterAge,
    required this.language,
  });

  @override
  State<StoryGeneratorScreen> createState() => _StoryGeneratorScreenState();
}

class _StoryGeneratorScreenState extends State<StoryGeneratorScreen>
    with TickerProviderStateMixin {
  // Controllers for page transition animations
  late AnimationController _pageTransitionController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  // Controllers for continuous subtle animations
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // For background effects
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;

  final translator = TranslationManager();

  bool _showControls = false;

  @override
  void initState() {
    super.initState();

    // For page transitions
    _pageTransitionController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _pageTransitionController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _pageTransitionController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    // For subtle continuous animation
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // For background effects
    _backgroundController = AnimationController(
      duration: const Duration(milliseconds: 20000),
      vsync: this,
    )..repeat(reverse: true);

    _backgroundAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _backgroundController, curve: Curves.easeInOut),
    );

    // Start initial animations
    _pageTransitionController.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StoryGeneratorCubit>().preloadAllImages();
    });

    // Enter immersive mode
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    _toggleControls();
  }

  @override
  void dispose() {
    _pageTransitionController.dispose();
    _pulseController.dispose();
    _backgroundController.dispose();
    context.read<StoryGeneratorCubit>().stopAllAudio();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });

    // Auto-hide controls after 5 seconds
    if (_showControls) {
      Future.delayed(const Duration(seconds: 5), () {
        if (mounted) {
          setState(() {
            _showControls = false;
          });
        }
      });
    }
  }

  void onHover() {
    setState(() {
      _showControls = true;
    });

    if (_showControls) {
      Future.delayed(const Duration(seconds: 5), () {
        if (mounted) {
          setState(() {
            _showControls = false;
          });
        }
      });
    }
  }

  Future<void> _animateToNextPage() async {
    final cubit = context.read<StoryGeneratorCubit>();
    final state = cubit.state;

    if (state is StoryGeneratorLoaded) {
      if (state.currentPage < state.totalPages - 1) {
        // Start transition out
        await _pageTransitionController.reverse();

        // Change page in cubit
        cubit.safeNextPage();

        // Start transition in
        await _pageTransitionController.forward();
      }
    }
  }

  Future<void> _animateToPreviousPage() async {
    // if (_isTransitioning) return;

    final cubit = context.read<StoryGeneratorCubit>();
    final state = cubit.state;

    if (state is StoryGeneratorLoaded) {
      if (state.currentPage > 0) {
        // Start transition out
        await _pageTransitionController.reverse();

        // Change page in cubit
        cubit.safePreviousPage();

        // Start transition in
        await _pageTransitionController.forward();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isMobile = screenWidth < 600;

    return BlocConsumer<StoryGeneratorCubit, StoryGeneratorState>(
      listener: (context, state) {
        // Add listeners for state changes if needed
      },
      builder:
          (context, state) => state.maybeWhen(
            loaded: (
              currentPage,
              currentStory,
              currentImage,
              isAudioPlaying,
              totalPages,
            ) {
              return PopScope(
                canPop: widget.isArchieve ? true : false,
                onPopInvoked: (didPop) {
                  if (widget.isArchieve) {
                    Future.delayed(Duration.zero, () {
                      context.read<StoryGeneratorCubit>().stopAllAudio();
                      Navigator.of(context).pop();
                    });
                  } else {
                    _showFeedbackDialog(context);
                  }
                },
                child: Scaffold(
                  backgroundColor: Colors.black,
                  body: MouseRegion(
                    onHover: (_) => onHover(),
                    child: GestureDetector(
                      onTap: _toggleControls,
                      onHorizontalDragEnd: (details) {
                        if (details.primaryVelocity! < 0 &&
                            currentPage < totalPages - 1) {
                          _animateToNextPage();
                        } else if (details.primaryVelocity! > 0 &&
                            currentPage > 0) {
                          _animateToPreviousPage();
                        }
                      },
                      child: Stack(
                        children: [
                          // Animated background
                          AnimatedBuilder(
                            animation: _backgroundAnimation,
                            builder: (context, child) {
                              return Container(
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                      'assets/images/login_container.png',
                                    ),
                                    fit:
                                        BoxFit
                                            .cover, // Adjust the fit as needed
                                  ),
                                ),
                              );
                            },
                          ),

                          // Decorative elements
                          Positioned.fill(
                            child: Opacity(
                              opacity: 0.2,
                              child: Image.asset(
                                'assets/icons/mobile/bg_storygenerator_mobile.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          // Main content with animations
                          SafeArea(
                            child: Center(
                              child: FadeTransition(
                                opacity: _fadeAnimation,
                                child: ScaleTransition(
                                  scale: _scaleAnimation,
                                  child: ScaleTransition(
                                    scale: _pulseAnimation,
                                    child: Container(
                                      width:
                                          isMobile
                                              ? screenWidth * 0.92
                                              : screenWidth * 0.7,
                                      height: screenHeight * 0.9,
                                      decoration: BoxDecoration(
                                        color: hexToColor(
                                          '#F7F2F9',
                                        ).withOpacity(0.95),
                                        borderRadius: BorderRadius.circular(24),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.3,
                                            ),
                                            spreadRadius: 5,
                                            blurRadius: 15,
                                            offset: const Offset(0, 5),
                                          ),
                                        ],
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(24),
                                        child: Column(
                                          children: [
                                            // Progress indicator
                                            Padding(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                    16,
                                                    8,
                                                    16,
                                                    0,
                                                  ),
                                              child: Row(
                                                children: List.generate(
                                                  totalPages,
                                                  (index) => Expanded(
                                                    child: Container(
                                                      height: 4,
                                                      margin:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 3,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color:
                                                            index <= currentPage
                                                                ? const Color(
                                                                  0xFF424376,
                                                                )
                                                                : Colors.grey
                                                                    .withOpacity(
                                                                      0.3,
                                                                    ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),

                                            // Story image and text layout
                                            Expanded(
                                              flex: 6,
                                              child: Container(
                                                margin:
                                                    const EdgeInsets.fromLTRB(
                                                      12,
                                                      12,
                                                      12,
                                                      6,
                                                    ),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withOpacity(0.15),
                                                      spreadRadius: 2,
                                                      blurRadius: 8,
                                                    ),
                                                  ],
                                                ),
                                                child: Hero(
                                                  tag:
                                                      'story_image_$currentPage',
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
                                                        ),
                                                    child: Image.network(
                                                      currentImage,
                                                      fit: BoxFit.cover,
                                                      errorBuilder: (
                                                        context,
                                                        error,
                                                        stackTrace,
                                                      ) {
                                                        debugPrint(
                                                          'Error loading image: $error',
                                                        );
                                                        return Image.asset(
                                                          'assets/images/login_container.png',
                                                          fit: BoxFit.cover,
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),

                                            // Story text
                                            SingleChildScrollView(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.fromLTRB(
                                                      20,
                                                      12,
                                                      20,
                                                      16,
                                                    ),
                                                child: SingleChildScrollView(
                                                  physics:
                                                      const BouncingScrollPhysics(),
                                                  child: Text(
                                                    currentStory,
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontFamily: 'PlaypenSans',
                                                      color: const Color(
                                                        0xFF424376,
                                                      ),
                                                      fontSize:
                                                          isMobile ? 12 : 16,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      height: 1.5,
                                                      letterSpacing: 0.2,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Controls overlay - appears when tapped
                          AnimatedOpacity(
                            opacity: _showControls ? 1.0 : 0.0,
                            duration: const Duration(milliseconds: 300),
                            child: Container(
                              color: Colors.black.withOpacity(0.4),
                              child: SafeArea(
                                child: Column(
                                  children: [
                                    // Top controls - Close button
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          // Close button
                                          IconButton(
                                            icon: Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withOpacity(
                                                  0.6,
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.close_rounded,
                                                color: Colors.white,
                                                size: 24,
                                              ),
                                            ),
                                            onPressed: () {
                                              if (widget.isArchieve) {
                                                context
                                                    .read<StoryGeneratorCubit>()
                                                    .stopAllAudio();
                                                Navigator.of(context).pop();
                                                Navigator.pushNamed(
                                                  context,
                                                  AppRoutes.storyArchive,
                                                );
                                              } else {
                                                _showFeedbackDialog(context);
                                              }
                                            },
                                          ),

                                          // Page indicator
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12.0,
                                              vertical: 6.0,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.black.withOpacity(
                                                0.6,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            child: Text(
                                              '${currentPage + 1} / $totalPages',
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontFamily: 'PlaypenSans',
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Middle spacer
                                    const Spacer(),

                                    // Bottom controls - Navigation and audio
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 16.0,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          // Previous button
                                          IconButton(
                                            iconSize: 50,
                                            icon: Container(
                                              padding: const EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withOpacity(
                                                  0.6,
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(
                                                Icons.skip_previous_rounded,
                                                color:
                                                    currentPage > 0
                                                        ? Colors.white
                                                        : Colors.white
                                                            .withOpacity(0.3),
                                                size: 26,
                                              ),
                                            ),
                                            onPressed:
                                                currentPage > 0
                                                    ? _animateToPreviousPage
                                                    : null,
                                          ),

                                          const SizedBox(width: 16),

                                          // Play/Pause button
                                          IconButton(
                                            iconSize: 70,
                                            icon: Container(
                                              padding: const EdgeInsets.all(16),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withOpacity(
                                                  0.6,
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(
                                                isAudioPlaying
                                                    ? Icons.pause_rounded
                                                    : Icons.play_arrow_rounded,
                                                color: Colors.white,
                                                size: 38,
                                              ),
                                            ),
                                            onPressed: () {
                                              context
                                                  .read<StoryGeneratorCubit>()
                                                  .toggleAudio(isAudioPlaying);
                                            },
                                          ),

                                          const SizedBox(width: 16),

                                          // Next button
                                          IconButton(
                                            iconSize: 50,
                                            icon: Container(
                                              padding: const EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withOpacity(
                                                  0.6,
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(
                                                Icons.skip_next_rounded,
                                                color:
                                                    currentPage < totalPages - 1
                                                        ? Colors.white
                                                        : Colors.white
                                                            .withOpacity(0.3),
                                                size: 26,
                                              ),
                                            ),
                                            onPressed:
                                                currentPage < totalPages - 1
                                                    ? _animateToNextPage
                                                    : null,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Quiz button on last page
                          if (currentPage == totalPages - 1 &&
                              !widget.isArchieve)
                            Positioned(
                              bottom: 16,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: GestureDetector(
                                  onTap: () {
                                    try {
                                      context
                                          .read<StoryGeneratorCubit>()
                                          .stopAllAudio();
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.quiz,
                                        arguments: {
                                          'story': currentStory,
                                          'characterAge': widget.characterAge,
                                          'language': widget.language,
                                        },
                                      );
                                    } catch (e) {
                                      debugPrint('Error: $e');
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24.0,
                                      vertical: 12.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF424376),
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.3),
                                          spreadRadius: 1,
                                          blurRadius: 5,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      translator.translate('take_quiz'),
                                      style: const TextStyle(
                                        fontFamily: 'PlaypenSans',
                                        fontSize: 18,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
            orElse: () {
              return Container(
                color: Colors.black,
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              );
            },
          ),
    );
  }

  Future<bool> _showFeedbackDialog(BuildContext bContext) async {
    // Keep your original implementation
    int selectedRating = 0;
    TextEditingController feedbackController = TextEditingController();

    final result = await showDialog(
      context: bContext,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          title: const Text(
            'We Value Your Feedback',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'PlaypenSans',
              color: Color(0xFF424376),
              fontSize: 20.0,
            ),
            textAlign: TextAlign.center,
          ),
          content: SingleChildScrollView(
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Please let us know about your experience. Your feedback helps us improve!',
                  style: TextStyle(fontSize: 14.0, fontFamily: 'PlaypenSans'),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: feedbackController,
                  style: const TextStyle(
                    fontSize: 14.0,
                    fontFamily: 'PlaypenSans',
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Write your feedback here...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 1.0),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 12.0,
                      horizontal: 10.0,
                    ),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Rate Your Experience',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16.0,
                    fontFamily: 'PlaypenSans',
                    color: Color(0xFF424376),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return IconButton(
                      icon: Icon(
                        index < selectedRating ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 30.0,
                      ),
                      onPressed: () {
                        selectedRating = index + 1;
                        (context as Element).markNeedsBuild();
                      },
                    );
                  }),
                ),
              ],
            ),
          ),
          // actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            Row(
              children: [
                Expanded(
                  child: FluidPressButton(
                    width: double.infinity,
                    height: 40,
                    topColor: hexToColor('#5B5D9E'),
                    bottomColor: hexToColor('#424376'),
                    borderColor: hexToColor('#363865'),
                    borderRadius: 15,
                    child: () {
                      return Center(
                        child: Text(
                          style: TextStyle(
                            fontFamily: 'PlaypenSans',
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                          AppStrings.send,
                        ),
                      );
                    },
                    onPressed: () async {
                      String feedback = feedbackController.text;
                      int rating = selectedRating;

                      try {
                        bContext.read<StoryGeneratorCubit>().saveFeedbackAndRating(
                          feedback,
                          rating,
                        );

                        debugPrint('Feedback and rating saved successfully');
                      } catch (e) {
                        debugPrint('Error saving feedback and rating: $e');
                      }

                      if (!bContext.mounted) return;

                      // Stop audio and close the dialog
                      await bContext
                          .read<StoryGeneratorCubit>()
                          .stopAllAudio();
                      if (!bContext.mounted) return;
                      Navigator.of(bContext).pop();
                      Navigator.pushNamed(bContext, AppRoutes.storyArchive);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FluidPressButton(
                    width: double.infinity,
                    height: 40,
                    topColor: hexToColor('#5B5D9E'),
                    bottomColor: hexToColor('#424376'),
                    borderColor: hexToColor('#363865'),
                    borderRadius: 15,
                    child: () {
                      return Center(
                        child: Text(
                          style: TextStyle(
                            fontFamily: 'PlaypenSans',
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                          AppStrings.cancel,
                        ),
                      );
                    },
                    onPressed: () async {
                      try {
                        await bContext
                            .read<StoryGeneratorCubit>()
                            .stopAllAudio();
                        if (!bContext.mounted) return;
                        Navigator.of(bContext).pop();
                        Navigator.pushNamed(
                          bContext,
                          AppRoutes.storyArchive,
                        );
                      } catch (e) {
                        debugPrint('Error stopping audio: $e');
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
    return result;
  }
}
