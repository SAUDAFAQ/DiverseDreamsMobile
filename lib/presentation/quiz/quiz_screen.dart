import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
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
                  return _buildQuizContent(context, state);
                }
                return const Center(child: Text("Something went wrong!"));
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
                  'assets/icons/mobile/bg_storygenerator_mobile.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Question Box
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 8)
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        "🎉 ${translator.translate('question')} ${state.currentIndex + 1} 🎉",
                        style: TextStyle(
                          fontSize: 24,
                          fontFamily: 'PlaypenSans',
                          fontWeight: FontWeight.w500,
                          color: hexToColor('#424376'),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        question.text,
                        style: TextStyle(
                          fontFamily: 'PlaypenSans',
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: hexToColor('#424376'),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              // Answer Options
              ...question.options
                  .map((option) => _buildOption(
                      context, state, option, question.options.indexOf(option)))
                  .toList(),

              const SizedBox(height: 20),

              // Next Button
              if (state.selectedAnswer != null)


                CustomTextIconButton(
                  buttonName:  AppStrings.next,
                  isIconRightSide: true,

                  iconName: AppImages.arrowRightIcon,
                  isIcon: false,
                  isTextOnly: false,
                  whiteBorderRadius: BorderRadius.circular(14),
                  height: 40,
                  width:  150,
                  buttonColor: AppColors.darkPinkClr,
                  textStyle: AppTextStyle.textStyleTwentyW700WhiteClr,
                  borderRadius: BorderRadius.circular(15),
                  onTap: (){
                    _handleNextButtonPressed(context, state);
                  },
                )
            ],
          ),
        ),
        Positioned(
          top: isMobile ? 15 : 10,
          left: isMobile ? 15 : 10,
          child: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              color: AppColors.pinkClr,
              shape: BoxShape.circle
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: Icon(Icons.close,
                color: AppColors.whiteClr,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOption(
      BuildContext context, QuizLoaded state, String option, int index) {
    bool isSelected = state.selectedAnswer == option;
    bool isCorrect = state.isCorrect == true && isSelected;
    bool isWrong = state.isCorrect == false && isSelected;
    final isMobile = MediaQuery.of(context).size.width < 800;
    // Define the labels for the options
    List<String> labels = ['A', 'B', 'C', 'D'];

    return GestureDetector(
      onTap: state.selectedAnswer == null
          ? () => context.read<QuizCubit>().selectAnswer(option)
          : null,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isCorrect
              ? Colors.green[400]
              : isWrong
                  ? Colors.red[400]
                  : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 5)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                '${labels[index]}) $option', // Show the label with the option
                style: TextStyle(
                  fontFamily: 'PlaypenSans',
                  fontSize: isMobile ? 14 : 18,
                  fontWeight: FontWeight.w300,
                  color: hexToColor('#424376'),
                ),
                maxLines: 2,
                overflow: TextOverflow.visible,
              ),
            ),
            if (isSelected)
              Icon(
                isCorrect ? Icons.star : Icons.close,
                color: isCorrect ? Colors.yellow : Colors.white,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  // New method to handle the next button press
  void _handleNextButtonPressed(BuildContext context, QuizLoaded state) {
    if (state.currentIndex == state.questions.length - 1) {
      // Show score screen if it's the last question
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
              title: Text(
                "🎉 Congratulations! 🎉",
                style: TextStyle(
                  fontFamily: 'PlaypenSans',
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: hexToColor('#424376'),
                ),
                textAlign: TextAlign.center,
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    "You give ${state.score} correct answers out of ${state.questions.length}!",
                    style: TextStyle(
                      fontFamily: 'PlaypenSans',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: hexToColor('#424376'),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Visibility(
                    visible: state.score < 3,
                    child: Text(
                      "Improve your knowledge by reading the story again.",
                      style: TextStyle(
                        fontFamily: 'PlaypenSans',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: hexToColor('#424376'),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
              actions: [


                CustomTextIconButton(
                  buttonName:  AppStrings.finish,
                  isIconRightSide: false,
                  isIcon: false,
                  isTextOnly: true,
                  whiteBorderRadius: BorderRadius.circular(14),
                  height: 40,
                  width:  120,
                  buttonColor: AppColors.darkPinkClr,
                  textStyle: AppTextStyle.textStyleTwentyW700WhiteClr,
                  borderRadius: BorderRadius.circular(15),
                  onTap: () {
                Navigator.pop(context);
                Navigator.pop(context);
                  },
                )

              ]);
        },
      );
    } else {
      // Move to the next question
      context.read<QuizCubit>().nextQuestion();
    }
  }
}
