import 'package:diverse_dream/presentation/story_creation_information/story_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'dart:ui';
import '../../constant/app_images.dart';
import '../../core/localization/translation_manager.dart';
import '../../routes/routes.dart';
import '../../widget/loading_screen.dart';
import '../../widget/stepper.dart';
import '../utils/color_utils.dart';
import '../utils/config.dart';
import 'charachter_details.dart';
import 'charachter_information.dart';
import 'cubit/story_creation_information_cubit.dart';
import 'cubit/story_creation_information_state.dart';
import 'model/stepper_data.dart'; // Import for BackdropFilter

class StoryCreationInformationScreen extends StatefulWidget {
  final String userJourneyType;
  const StoryCreationInformationScreen({
    required this.userJourneyType,
    super.key,
  });

  @override
  _StoryCreationInformationScreenState createState() =>
      _StoryCreationInformationScreenState();
}

class _StoryCreationInformationScreenState
    extends State<StoryCreationInformationScreen> {
  int _currentStep = 0;
  String selectedAge = '';
  String selectedGender = '';
  String selectedSkinColor = '';
  String characterName = '';
  String selectedHairColor = '';
  String selectedHairStyle = '';
  String selectedEyeColor = '';
  String bodyType = '';
  String extraDetails = '';
  String selectedSuperPower = '';
  String selectedTopic = '';
  String selectedMotivation = '';
  String selectedLanguauge = 'en';
  String storyIdea = '';
  List<String> superPowers = [];
  Map<Color, String> hairColors = {};
  Map<Color, String> eyeColors = {};
  List<Color> colors = [];
  List<String> skinColors = [];
  List<String> topicsOption = [];
  List<String> motivationOptions = [];
  Map<String, String> flagPaths = {};
  Map<String, String> hairStyleOptions = {};
  List<String> bodyTypeOptions = [];
  String interestHobbies = '';
  final translator = TranslationManager();
  // Controllers to hold form data
  final TextEditingController characterNameController = TextEditingController();
  final TextEditingController otherGenderController = TextEditingController();
  final TextEditingController skinToneController = TextEditingController();
  final TextEditingController hairColorController = TextEditingController();
  final TextEditingController extraDetailsController = TextEditingController();
  final TextEditingController eyeColorController = TextEditingController();
  final TextEditingController hairStyleController = TextEditingController();
  final TextEditingController storyIdeaController = TextEditingController();
  final TextEditingController bodyTypeController = TextEditingController();
  final TextEditingController hobbiesController = TextEditingController();

  @override
  void initState() {
    super.initState();

    superPowers =
        context.read<StoryCreationInformationCubit>().getSuperPowers();
    hairColors = context.read<StoryCreationInformationCubit>().getHairColors();
    eyeColors = context.read<StoryCreationInformationCubit>().getEyeColors();
    hairStyleOptions =
        context.read<StoryCreationInformationCubit>().getHairStyleOptions();
    colors = context.read<StoryCreationInformationCubit>().getColors();
    skinColors = context.read<StoryCreationInformationCubit>().getSkinColors();
    topicsOption =
        context.read<StoryCreationInformationCubit>().getTopicsOption();
    motivationOptions =
        context.read<StoryCreationInformationCubit>().getMotivationOptions();
    flagPaths = context.read<StoryCreationInformationCubit>().getFlagPaths();
    bodyTypeOptions =
        context.read<StoryCreationInformationCubit>().getBodyTypeOptions();
    bodyTypeController.addListener(() {
      setState(() {
        bodyType = bodyTypeController.text;
      });
    });
    hobbiesController.addListener(() {
      setState(() {
        interestHobbies = hobbiesController.text;
      });
    });
    otherGenderController.addListener(() {
      setState(() {
        selectedGender = otherGenderController.text;
      });
    });
    characterNameController.addListener(() {
      setState(() {
        characterName = characterNameController.text;
      });
    });
    hairColorController.addListener(() {
      setState(() {
        selectedHairColor = hairColorController.text;
      });
    });
    extraDetailsController.addListener(() {
      setState(() {
        extraDetails = extraDetailsController.text;
      });
    });
    eyeColorController.addListener(() {
      setState(() {
        selectedEyeColor = eyeColorController.text;
      });
    });
    hairStyleController.addListener(() {
      setState(() {
        selectedHairStyle = hairStyleController.text;
      });
    });

    storyIdeaController.addListener(() {
      setState(() {
        storyIdea = storyIdeaController.text;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_currentStep > 0) {
          setState(() {
            _currentStep--;
          });
          return false;
        }
        return true;
      },
      child: BlocConsumer<
        StoryCreationInformationCubit,
        StoryCreationInformationState
      >(
        listener: (context, state) {
          if (state is StoryCreationInformationStateError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
          }

          if (state is StoryCreationInformationStateGenerating) {
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  LoadingAnimationWidget.twistingDots(
                    leftDotColor: const Color(0xFF1A1A3F),
                    rightDotColor: const Color(0xFFEA3799),
                    size: 100,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'The AI will take up to 2-3 minutes to generate your personalized story.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'PlaypenSans',
                      fontWeight: FontWeight.w500,
                      fontSize:
                          MediaQuery.of(context).size.width > 600 ? 24 : 16,
                      color: hexToColor('#424376'),
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is StoryCreationInformationStateSuccess) {
            Navigator.pushNamed(
              context,
              AppRoutes.storyGenerator,
              arguments: {
                'characterAge': selectedAge,
                'language':
                    selectedLanguauge == '' ? 'English' : selectedLanguauge,
                'storyDetails': state.story,
                'isArchieve': false,
              },
            );
          }
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading:
                () => Container(
                  height: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        'assets/icons/mobile/bg_storygenerator_mobile.png',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Center(
                    child: LoadingAnimationWidget.twistingDots(
                      leftDotColor: const Color(0xFF1A1A3F),
                      rightDotColor: const Color(0xFFEA3799),
                      size: 100,
                    ),
                  ),
                ),
            generating: () => LoadingScreen(),
            initial:
                (int credits) => Scaffold(
                  body: LayoutBuilder(
                    builder: (
                      BuildContext context,
                      BoxConstraints constraints,
                    ) {
                      final bool isSmallScreen = constraints.maxWidth < 800;
                      final String backgroundImage =
                          constraints.maxWidth < 550
                              ? AppImages.backgroundSmall
                              : AppImages.backgroundLarge;

                      return Container(
                        height: constraints.maxHeight,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(backgroundImage),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Row(
                          children: [
                            // Left Side Stepper with Flex 1
                            if (!isSmallScreen)
                              Expanded(
                                flex: 1,
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.transparent,
                                  ),
                                  padding:
                                      constraints.maxWidth > 800
                                          ? const EdgeInsets.fromLTRB(
                                            80,
                                            20,
                                            40,
                                            20,
                                          )
                                          : const EdgeInsets.fromLTRB(
                                            20,
                                            10,
                                            20,
                                            10,
                                          ),
                                  child: Column(
                                    children: [
                                      InkWell(
                                        onTap: () => {},
                                        // Navigator.pushNamed(
                                        // context, AppRoutes.storyArchive),
                                        child: Padding(
                                          padding: const EdgeInsets.fromLTRB(
                                            0,
                                            0,
                                            0,
                                            10,
                                          ),
                                          child: Image.asset(
                                            'assets/images/logo.png',
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                      // Stepper
                                      ConstrainedBox(
                                        constraints: BoxConstraints(
                                          maxWidth:
                                              isSmallScreen
                                                  ? constraints.maxWidth * 0.8
                                                  : 300,
                                        ),
                                        child: SingleChildScrollView(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 10,
                                            ),
                                            child: StoryInputStepper(
                                              onStepChanged:
                                                  (step) => setState(
                                                    () => _currentStep = step,
                                                  ),
                                              currentStep: _currentStep,
                                              steps: [
                                                StepData(
                                                  title: translator.translate(
                                                    'character_information',
                                                  ),
                                                  credits: credits,
                                                  content: Center(
                                                    child: Text(
                                                      translator.translate(
                                                        'character_information',
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                StepData(
                                                  title: translator.translate(
                                                    'character_details',
                                                  ),
                                                  credits: credits,
                                                  content: Center(
                                                    child: Text(
                                                      translator.translate(
                                                        'character_details',
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                StepData(
                                                  title: translator.translate(
                                                    'story_information',
                                                  ),
                                                  credits: credits,
                                                  content: Center(
                                                    child: Text(
                                                      translator.translate(
                                                        'story_information',
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      const Spacer(),
                                    ],
                                  ),
                                ),
                              ),
                            // Right Side Content with Flex 2
                            Expanded(
                              flex: 3,
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  0,
                                  20,
                                  0,
                                  20,
                                ),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxWidth: constraints.maxWidth,
                                    maxHeight: constraints.maxHeight,
                                  ),
                                  child: _buildStepContent(credits),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
            orElse: () => Container(),
          );
        },
      ),
    );
  }

  // To navigate through steps
  void _onStepContinue() {
    if (_currentStep < 2) {
      setState(() {
        _currentStep++;
      });
    }
  }

  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  Widget _buildStepContent(int credits) {
    switch (_currentStep) {
      case 0:
        return CharacterInformationStep(
          userJourneyType: widget.userJourneyType,
          bodyTypeController: bodyTypeController,
          colors: colors,
          skinColors: skinColors,
          credits: credits,
          initialSelectedAge: selectedAge,
          initialSelectedGender: selectedGender,
          onInformationNextButtonPressed: (
            String name,
            String age,
            String gender,
            String genderInput,
          ) {
            _onStepContinue();
          },
          characterNameController: characterNameController,
          otherGenderController: otherGenderController,
          bodyTypeOptions: bodyTypeOptions,
          onBodyTypeSelected: (String bodyType) {
            setState(() {
              this.bodyType = bodyType;
            });
          },
          onSelectedAge: (String age) {
            setState(() {
              selectedAge = age;
            });
          },
          onSelectedGender: (String gender) {
            setState(() {
              selectedGender = gender;
            });
          },
          onSelectedSkinColor: (String skinColor) {
            setState(() {
              selectedSkinColor = skinColor;
            });
          },
        );
      case 1:
        return CharacterDetailstep(
          userJourneyType: widget.userJourneyType,
          superPowers: superPowers,
          hairColors: hairColors,
          eyeColors: eyeColors,
          hairStyle: hairStyleOptions,
          onNextButtonPressed: () {
            _onStepContinue();
          },
          onBackButtonPressed: () {
            _onStepCancel();
          },
          credits: credits,
          extraDetailsController: extraDetailsController,
          hairStyleController: hairStyleController,
          hairColorController: hairColorController,
          eyeColorController: eyeColorController,
          onSelectedHairStyle: (String hairStyle) {
            setState(() {
              selectedHairStyle = hairStyle;
            });
          },
          onSelectedHairColor: (String hairColor) {
            setState(() {
              selectedHairColor = hairColor;
            });
          },
          onSelectedSuperPower: (String superPower) {
            setState(() {
              selectedSuperPower = superPower;
            });
          },
          onSelectedEyeColor: (String eyeColor) {
            setState(() {
              selectedEyeColor = eyeColor;
            });
          },
        );
      case 2:
        return StoryInformationStep(
          userJourneyType: widget.userJourneyType,
          motivationOptions: motivationOptions,
          topicsOption: topicsOption,
          flagPaths: flagPaths,
          credits: credits,
          onBackButtonPressed: () {
            _onStepCancel();
          },
          storyIdeaController: storyIdeaController,
          hobbiesController: hobbiesController,
          onSelectedTopic: (String topic) {
            setState(() {
              selectedTopic = topic;
            });
          },
          onSelectedMotivation: (String motivation) {
            setState(() {
              selectedMotivation = motivation;
            });
          },
          onSelectedLanguage: (String language) {
            setState(() {
              selectedLanguauge = language;
            });
          },
          onPrintStoryPressed: () {
            if (widget.userJourneyType == 'printBook') {
              _showStoryCreationDialog(context);
            } else {
              String? bannedCharacterHobbies = context
                  .read<StoryCreationInformationCubit>()
                  .containsBannedCharacter(interestHobbies);

              String? bannedCharacterStoryIdea = context
                  .read<StoryCreationInformationCubit>()
                  .containsBannedCharacter(storyIdea);

              if (bannedCharacterHobbies != null) {
                showBannedCharacterDialog(
                  context,
                  'hobbies',
                  bannedCharacterHobbies,
                );
              } else if (bannedCharacterStoryIdea != null) {
                showBannedCharacterDialog(
                  context,
                  'story idea',
                  bannedCharacterStoryIdea,
                );
              } else if (credits > 0) {
                context.read<StoryCreationInformationCubit>().generateStory(
                  characterName,
                  selectedAge,
                  selectedGender,
                  selectedSkinColor,
                  bodyType,
                  selectedHairStyle,
                  selectedHairColor,
                  selectedEyeColor,
                  extraDetails,
                  selectedSuperPower,
                  selectedTopic,
                  interestHobbies,
                  storyIdea,
                  selectedLanguauge == '' ? 'English' : selectedLanguauge,
                );
              } else {
                Navigator.pushNamed(context, AppRoutes.subscription);
              }
            }
          },
        );
      default:
        return Container();
    }
  }

  Widget buildProcessStep(String number, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: const Color(0xFFAF93DA).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFAF93DA)),
          ),
          child: Text(
            number,
            style: const TextStyle(
              color: Color(0xFFAF93DA),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(child: Text(text)),
      ],
    );
  }

  void _showStoryCreationDialog(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final dialogWidth =
        screenSize.width < 600
            ? screenSize.width * 0.9
            : screenSize.width < 1200
            ? screenSize.width * 0.6
            : 600.0;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (BuildContext context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            elevation: 8,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: dialogWidth,
                maxHeight: screenSize.height * 0.8,
              ),
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.all(screenSize.width < 600 ? 16 : 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFAF93DA).withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.auto_stories,
                              color: Color(0xFFAF93DA),
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Text(
                              'Story Creation Process',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close),
                            color: Colors.grey,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      buildProcessStep(
                        '1',
                        'Your story details will be processed by our advanced AI system',
                      ),
                      const SizedBox(height: 12),
                      buildProcessStep(
                        '2',
                        'After successful payment, we will email you a preview of your story within 24 hours.',
                      ),
                      const SizedBox(height: 12),
                      buildProcessStep(
                        '3',
                        'Please review the preview and provide any feedback or confirm it for printing. ',
                      ),
                      const SizedBox(height: 24),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            try {
                              await context
                                  .read<StoryCreationInformationCubit>()
                                  .handlePrintStory(
                                    printBookProductId,
                                    name: characterName,
                                    age: selectedAge,
                                    gender: selectedGender,
                                    skinTone: selectedSkinColor,
                                    hairStyle: selectedHairStyle,
                                    hairColor: selectedHairColor,
                                    eyeColor: selectedEyeColor,
                                    bodyType: bodyType,
                                    storyIdea: storyIdea,
                                    storyTitle: selectedTopic,
                                    superpower: selectedSuperPower,
                                    extraDetails: extraDetails,
                                    language: selectedLanguauge,
                                    interestHobbies: interestHobbies,
                                  );
                              Navigator.of(context).pop();
                            } catch (e) {
                              // Handle the error (e.g., show a message to the user)
                              print('Error: $e');
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFAF93DA),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Continue',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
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
    );
  }
}

void showBannedCharacterDialog(
  BuildContext context,
  String inputType,
  String bannedCharacter,
) {
  showDialog(
    context: context,
    barrierColor: Colors.black54, // Dark background behind the dialog
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0), // Blur effect
        child: Dialog(
          backgroundColor:
              Colors.transparent, // Make dialog background transparent
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0), // Rounded corners
          ),
          child: Container(
            width: 300, // Set a limited width for the dialog
            padding: const EdgeInsets.all(20.0), // Padding inside the dialog
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(
                0.9,
              ), // Semi-transparent white background
              borderRadius: BorderRadius.circular(12.0), // Rounded corners
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Minimize size
              children: <Widget>[
                Text(
                  'Invalid Character',
                  style: TextStyle(
                    color: hexToColor('#424376'),
                    fontFamily: 'PlaypenSans',
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 10), // Space between title and content
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      color: hexToColor('#424376'),
                      fontFamily: 'PlaypenSans',
                      fontWeight: FontWeight.w300,
                      fontSize: 14,
                    ),
                    children: [
                      TextSpan(
                        text:
                            'The child\'s $inputType contains copyrighted character named',
                      ),
                      TextSpan(
                        text: ' \'$bannedCharacter\'',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ), // Make this text bold
                      ),
                      const TextSpan(
                        text:
                            '. Please remove those characters. Note that characters from Disney, Marvel, DC, and other franchises are protected by copyright laws and cannot be used without permission.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20), // Space before the button
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: hexToColor('#424376'), // Background color
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 10.0,
                    ), // Padding
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        8.0,
                      ), // Rounded corners
                    ),
                    // color: Colors.white, // Text color
                  ),
                  child: const Text(
                    'OK',
                    style: TextStyle(
                      fontFamily: 'PlaypenSans',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
