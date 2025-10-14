import 'package:diverse_dream/widget/fluid_press_button.dart';
import 'package:diverse_dream/widget/stroke_text_postfix_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_strings.dart';
import '../../constant/app_textstyle.dart';
import '../../core/localization/translation_manager.dart';
import '../../widget/custom_button.dart';
import '../../widget/loading_screen_quiz.dart';
import '../utils/color_utils.dart';
import 'cubit/quiz_cubit.dart';
import 'cubit/quiz_state.dart';

@widgetbook.UseCase(name: 'Quiz Screen', type: QuizScreen)
Widget QuizScreenUseCase(BuildContext context) {
  const story =
      'Once upon a time, in a land far, far away, there was a young princess named Aria who was known for her kindness and bravery. Aria lived in a castle with her parents, the king and queen, who loved her dearly. One day, while exploring the castle gardens, Aria stumbled upon a hidden door that led to a magical world filled with talking animals and enchanted creatures. The animals were delighted to meet her and invited her to join them in their world. Aria agreed, and together, they embarked on an adventure that would change her life forever.';
  const characterAge = '10';
  const language = 'English';

  return BlocProvider(
    create: (context) => QuizCubit(story, characterAge, language),
    child: QuizScreen(),
  );
}

class QuizScreen extends StatelessWidget {
  final translator = TranslationManager();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.read<QuizCubit>()..loadQuestions(),
      child: Scaffold(
        body: Stack(
          children: [
            BlocBuilder<QuizCubit, QuizState>(
              builder: (context, state) {
                if (state is QuizLoading) {
                  return const QuizLoadingScreen();
                } else if (state is QuizLoaded) {
                  // Check if questions list is empty
                  if (state.questions.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 80,
                            color: hexToColor('#EF5350'),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "Failed to load quiz questions",
                            style: TextStyle(
                              fontFamily: 'PlaypenSans',
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: hexToColor('#424376'),
                            ),
                          ),
                          const SizedBox(height: 40),
                          FluidPressButton(
                            width: 200,
                            height: 50,
                            topColor: hexToColor('#5B5D9E'),
                            bottomColor: hexToColor('#424376'),
                            borderColor: hexToColor('#363865'),
                            borderRadius: 15,
                            child: () => const Center(
                              child: Text(
                                'Go Back',
                                style: TextStyle(
                                  fontFamily: 'PlaypenSans',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            onPressed: () async {
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    );
                  }
                  return _buildQuizContent(context, state);
                }
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Something went wrong!",
                        style: TextStyle(
                          fontFamily: 'PlaypenSans',
                          fontSize: 18,
                          color: hexToColor('#424376'),
                        ),
                      ),
                      const SizedBox(height: 20),
                      FluidPressButton(
                        width: 150,
                        height: 50,
                        topColor: hexToColor('#5B5D9E'),
                        bottomColor: hexToColor('#424376'),
                        borderColor: hexToColor('#363865'),
                        borderRadius: 15,
                        child: () => const Center(
                          child: Text(
                            'Go Back',
                            style: TextStyle(
                              fontFamily: 'PlaypenSans',
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        onPressed: () async {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizContent(BuildContext context, QuizLoaded state) {
    final question = state.questions[state.currentIndex];
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Stack(
      children: [
        Container(
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                'assets/icons/mobile/bg_storygenerator_mobile.png',
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 50),

                // Question Box with playful cloud design
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Progress indicator circles (bottom)
                      Positioned(
                        bottom: -12,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            state.questions.length,
                            (i) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: i == state.currentIndex ? 24 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                gradient:
                                    i <= state.currentIndex
                                        ? LinearGradient(
                                          colors: [
                                            hexToColor('#4CAF50'),
                                            hexToColor('#8BC34A'),
                                          ],
                                        )
                                        : null,
                                color:
                                    i > state.currentIndex
                                        ? Colors.white.withOpacity(0.5)
                                        : null,
                                borderRadius: BorderRadius.circular(4),
                                boxShadow:
                                    i == state.currentIndex
                                        ? [
                                          BoxShadow(
                                            color: hexToColor(
                                              '#4CAF50',
                                            ).withOpacity(0.5),
                                            blurRadius: 8,
                                            offset: const Offset(0, 2),
                                          ),
                                        ]
                                        : null,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Main question container
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              hexToColor('#FFFFFF'),
                              hexToColor('#F0E6FF'),
                              hexToColor('#E6D5FF'),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius: BorderRadius.circular(35),
                          boxShadow: [
                            BoxShadow(
                              color: hexToColor('#B99FE2').withOpacity(0.3),
                              blurRadius: 25,
                              offset: const Offset(0, 12),
                              spreadRadius: 2,
                            ),
                            BoxShadow(
                              color: Colors.white.withOpacity(0.8),
                              blurRadius: 10,
                              offset: const Offset(-5, -5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Fun emoji header
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '🤔',
                                  style: TextStyle(
                                    fontSize: isMobile ? 32 : 40,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        hexToColor('#667EEA'),
                                        hexToColor('#764BA2'),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(25),
                                    boxShadow: [
                                      BoxShadow(
                                        color: hexToColor(
                                          '#667EEA',
                                        ).withOpacity(0.4),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    "Think Carefully!",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'PlaypenSans',
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  '💡',
                                  style: TextStyle(
                                    fontSize: isMobile ? 32 : 40,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            Text(
                              question.text,
                              style: TextStyle(
                                fontFamily: 'PlaypenSans',
                                fontSize: isMobile ? 19 : 24,
                                fontWeight: FontWeight.w700,
                                color: hexToColor('#424376'),
                                height: 1.5,
                                shadows: [
                                  Shadow(
                                    color: Colors.white.withOpacity(0.8),
                                    offset: const Offset(1, 1),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Answer Options - Bubble style
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: question.options.length,
                    itemBuilder: (context, index) {
                      return _buildBubbleOption(
                        context,
                        state,
                        question.options[index],
                        index,
                      );
                    },
                  ),
                ),

                // Next Button
                if (state.selectedAnswer != null)
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: FluidPressButton(
                      width: isMobile ? double.infinity : 200,
                      height: 56,
                      topColor: hexToColor('#5B5D9E'),
                      bottomColor: hexToColor('#424376'),
                      borderColor: hexToColor('#363865'),
                      borderRadius: 28,
                      child: () {
                        return Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                state.currentIndex == state.questions.length - 1
                                    ? AppStrings.finish
                                    : AppStrings.next,
                                style: const TextStyle(
                                  fontFamily: 'PlaypenSans',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 24,
                              ),
                            ],
                          ),
                        );
                      },
                      onPressed: () async {
                        _handleNextButtonPressed(context, state);
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 50,
          left: isMobile ? 15 : 10,
          child: FluidPressButton(
            width: 120,
            height: 40,
            topColor: hexToColor('#5B5D9E'),
            bottomColor: hexToColor('#424376'),
            borderColor: hexToColor('#363865'),
            borderRadius: 15,
            child: () {
              return Center(
                child: Text(
                  AppStrings.back,
                  style: AppTextStyle.textStyleTwentyW700WhiteClr,
                ),
              );
            },
            onPressed: () async {
              Navigator.of(context).pop();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBubbleOption(
    BuildContext context,
    QuizLoaded state,
    String option,
    int index,
  ) {
    bool isSelected = state.selectedAnswer == option;
    bool isCorrect = (state.isCorrect == true) && isSelected;
    bool isWrong = (state.isCorrect == false) && isSelected;
    final isMobile = MediaQuery.of(context).size.width < 800;

    // Only show color feedback for the selected answer
    bool showFeedback = isSelected && state.isCorrect != null;

    final labels = ['A', 'B', 'C', 'D'];

    // Creative gradient colors for each option
    final optionGradients = [
      [hexToColor('#FFE5F1'), hexToColor('#FFF0F7')], // Soft Pink
      [hexToColor('#E3F2FD'), hexToColor('#F0F7FF')], // Soft Blue
      [hexToColor('#FFF3E0'), hexToColor('#FFF8F0')], // Soft Orange
      [hexToColor('#F3E5F5'), hexToColor('#F8F0FA')], // Soft Purple
    ];

    final accentColors = [
      hexToColor('#FF6B9D'), // Pink
      hexToColor('#42A5F5'), // Blue
      hexToColor('#FFA726'), // Orange
      hexToColor('#AB47BC'), // Purple
    ];

    final accentColor = accentColors[index % 4];

    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 200 + (index * 80)),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: GestureDetector(
              onTap:
                  state.selectedAnswer == null
                      ? () => context.read<QuizCubit>().selectAnswer(option)
                      : null,
              child: Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient:
                      isCorrect
                          ? LinearGradient(
                            colors: [
                              hexToColor('#4CAF50'),
                              hexToColor('#66BB6A'),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                          : isWrong
                          ? LinearGradient(
                            colors: [
                              hexToColor('#EF5350'),
                              hexToColor('#E57373'),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                          : LinearGradient(
                            colors: optionGradients[index % 4],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color:
                        isCorrect
                            ? hexToColor('#4CAF50')
                            : isWrong
                            ? hexToColor('#EF5350')
                            : isSelected
                            ? accentColor
                            : accentColor.withOpacity(0.2),
                    width: isSelected ? 3 : 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color:
                          isSelected
                              ? accentColor.withOpacity(0.4)
                              : accentColor.withOpacity(0.15),
                      blurRadius: isSelected ? 20 : 10,
                      offset: Offset(0, isSelected ? 8 : 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Letter circle
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient:
                            isCorrect || isWrong
                                ? LinearGradient(
                                  colors: [
                                    Colors.white,
                                    Colors.white.withOpacity(0.9),
                                  ],
                                )
                                : LinearGradient(
                                  colors: [accentColor, hexToColor('#424376')],
                                ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color:
                                (isCorrect || isWrong)
                                    ? Colors.white.withOpacity(0.5)
                                    : accentColor.withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          labels[index],
                          style: TextStyle(
                            fontFamily: 'PlaypenSans',
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color:
                                isCorrect || isWrong
                                    ? (isCorrect
                                        ? hexToColor('#4CAF50')
                                        : hexToColor('#EF5350'))
                                    : Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 18),
                    // Option text
                    Expanded(
                      child: Text(
                        option,
                        style: TextStyle(
                          fontFamily: 'PlaypenSans',
                          fontSize: isMobile ? 15 : 18,
                          fontWeight: FontWeight.w500,
                          color:
                              isCorrect || isWrong
                                  ? Colors.white
                                  : hexToColor('#1E293B'),
                          height: 1.4,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Result icon
                    if (isSelected)
                      TweenAnimationBuilder<double>(
                        duration: const Duration(milliseconds: 300),
                        tween: Tween(begin: 0.0, end: 1.0),
                        curve: Curves.easeOutBack,
                        builder: (context, value, child) {
                          return Transform.scale(
                            scale: value,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.9),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                isCorrect
                                    ? Icons.check_rounded
                                    : Icons.close_rounded,
                                color:
                                    isCorrect
                                        ? hexToColor('#4CAF50')
                                        : hexToColor('#EF5350'),
                                size: 24,
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // New method to handle the next button press
  void _handleNextButtonPressed(BuildContext context, QuizLoaded state) {
    if (state.currentIndex == state.questions.length - 1) {
      // Show full screen score dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        useSafeArea: false,
        builder: (BuildContext bContext) {
          final percentage =
              (state.score / state.questions.length * 100).round();
          final isPerfect = state.score == state.questions.length;
          final isGood = percentage >= 70;

          return Material(
            color: Colors.transparent,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.7),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Emoji
                    TweenAnimationBuilder<double>(
                      duration: const Duration(milliseconds: 800),
                      tween: Tween(begin: 0.0, end: 1.0),
                      curve: Curves.elasticOut,
                      builder: (context, value, child) {
                        return Transform.scale(
                          scale: value,
                          child: Text(
                            isPerfect
                                ? '🏆'
                                : isGood
                                ? '🎉'
                                : '💪',
                            style: const TextStyle(fontSize: 100),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    // Title
                    Text(
                      isPerfect
                          ? "Perfect Score!"
                          : isGood
                          ? "Great Job!"
                          : "Keep Learning!",
                      style: GoogleFonts.rubik(
                        color:
                            isPerfect
                                ? hexToColor('#FFD93D')
                                : isGood
                                ? hexToColor('#66BB6A')
                                : hexToColor('#FF6B9D'),
                        fontSize: 45,
                        fontWeight: FontWeight.w900,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.8),
                            blurRadius: 8,
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 40),
                    // Score
                    Text(
                      'You scored ${state.score} out of ${state.questions.length}!',
                      style: const TextStyle(
                        fontFamily: 'PlaypenSans',
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                        shadows: [
                          Shadow(
                            color: Colors.black54,
                            blurRadius: 8,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '$percentage% Correct',
                      style: TextStyle(
                        fontFamily: 'PlaypenSans',
                        color: hexToColor('#FFD93D'),
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        shadows: const [
                          Shadow(
                            color: Colors.black54,
                            blurRadius: 8,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 300),
                    // Buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Row(
                        children: [
                          Expanded(
                            child: FluidPressButton(
                              width: double.infinity,
                              height: 60,
                              borderRadius: 10,
                              topColor: hexToColor('#5B5D9E'),
                              bottomColor: hexToColor('#424376'),
                              borderColor: hexToColor('#363865'),
                              defaultTopInset: 1.0,
                              defaultBottomInset: 1.0,
                              child:
                                  () => const Center(
                                    child: StrokeTextPostfixWidget(
                                      textSize: 18,
                                      text: 'Back to Story',
                                      strokeColor: Color(0xFF2A2A4A),
                                    ),
                                  ),
                              onPressed: () async {
                                Navigator.of(bContext).pop();
                                Navigator.of(context).pop();
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    } else {
      // Move to the next question
      context.read<QuizCubit>().nextQuestion();
    }
  }
}
