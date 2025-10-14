import 'package:diverse_dream/widget/fluid_press_button.dart';
import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_strings.dart';
import '../../constant/app_textstyle.dart';
import '../../core/localization/translation_manager.dart';
import '../../widget/credit_widget.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_dropdown.dart';
import '../../widget/flag_container.dart';
import '../../widget/text_field.dart';
import '../../widget/text_tooltip.dart';
import '../utils/color_utils.dart';

class StoryInformationStep extends StatefulWidget {
  final Function() onBackButtonPressed;
  final Function() onPrintStoryPressed;
  final List<String> topicsOption;
  final List<String> motivationOptions;
  final Map<String, String> flagPaths;
  final String userJourneyType;

  final TextEditingController storyIdeaController;
  final ValueChanged<String> onSelectedTopic;
  final ValueChanged<String> onSelectedMotivation;
  final ValueChanged<String> onSelectedLanguage;
  final TextEditingController hobbiesController;
  final int credits;
  // Constructor to accept the callback
  const StoryInformationStep({
    super.key,
    required this.onBackButtonPressed,
    required this.storyIdeaController,
    required this.onSelectedMotivation,
    required this.onSelectedTopic,
    required this.onSelectedLanguage,
    required this.onPrintStoryPressed,
    required this.topicsOption,
    required this.motivationOptions,
    required this.flagPaths,
    required this.hobbiesController,
    required this.userJourneyType,
    required this.credits,
  });

  @override
  _StoryInformationStepState createState() => _StoryInformationStepState();
}

class _StoryInformationStepState extends State<StoryInformationStep> {
  String? selectedTopic;
  String? selectedMotivation;
  bool isStoryGeneratorUserJourney = false;
  String selectedFlag = 'en'; // Default selected flag
  final translator = TranslationManager();
  @override
  void initState() {
    super.initState();
    isStoryGeneratorUserJourney = widget.userJourneyType == 'StoryGenerator';
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final double maxWidth =
            constraints.maxWidth > 800 ? 1600 : constraints.maxWidth * 0.9;
        final double horizontalPadding =
            constraints.maxWidth > 900
                ? 100
                : constraints.maxWidth > 800
                ? 60
                : 20;

        return SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.only(right: screenWidth > 500 ? 40 : 15),
              child: Container(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Visibility(
                        visible: isStoryGeneratorUserJourney,
                        child: InkWell(
                          onTap: () {
                            // Navigator.of(context).push(
                            //   MaterialPageRoute(
                            //     builder: (context) => const SubscriptionScreen(),
                            //   ),
                            // );
                          },
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .end, // Aligns children to the end (right)
                            children: [
                              SizedBox(
                                width:
                                    MediaQuery.of(context).size.width > 600
                                        ? 230
                                        : 210, // Responsive width
                                child: CreditsWidget(
                                  usedCredits:
                                      widget.credits, // Example used credits
                                  totalCredits: 100, // Example total credits
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        padding:
                            constraints.maxWidth <= 500
                                ? const EdgeInsets.fromLTRB(15, 0, 15, 20)
                                : EdgeInsets.fromLTRB(
                                  horizontalPadding,
                                  0,
                                  horizontalPadding,
                                  20,
                                ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: isStoryGeneratorUserJourney ? 0 : 32,
                            ),
                            Text(
                              translator.translate('what_does_your_child_love'),
                              style: TextStyle(
                                fontFamily: 'PlaypenSans',
                                fontSize: screenWidth > 800 ? 16 : 14,
                                fontWeight: FontWeight.w700,
                                color: hexToColor('#424376'),
                              ),
                            ),
                            const SizedBox(height: 14),
                            CustomTextField(
                              controller: widget.hobbiesController,
                              labelText: translator.translate(
                                'what_does_your_child_love_example',
                              ),
                              width: maxWidth,
                              maxLines: 2,
                            ),
                            SizedBox(height: screenWidth > 800 ? 32 : 24),
                            TextTooltip(
                              label: translator.translate(
                                'what_should_the_story_be_about',
                              ),
                              fontSize: screenWidth > 800 ? 16 : 13.9,
                              tooltipMessage: translator.translate(
                                'what_should_the_story_be_about_example',
                              ),
                              hexColor: '#424376',
                              screenWidth: screenWidth,
                            ),
                            const SizedBox(height: 14),
                            CustomTextField(
                              controller: widget.storyIdeaController,
                              labelText: translator.translate(
                                'what_should_the_story_be_about_example',
                              ),
                              width: maxWidth,
                              maxLines: 3,
                            ),
                            SizedBox(height: screenWidth > 800 ? 32 : 24),
                            Text(
                              translator.translate('story_theme'),
                              style: TextStyle(
                                fontFamily: 'PlaypenSans',
                                fontSize: screenWidth > 800 ? 16 : 14,
                                fontWeight: FontWeight.w700,
                                color: hexToColor('#424376'),
                              ),
                            ),
                            const SizedBox(height: 14),
                            CustomDropdown(
                              preSelectedIndex: 0,
                              options: widget.topicsOption,
                              value: selectedTopic,
                              onChanged: (topic) {
                                setState(() {
                                  selectedTopic = topic;
                                });
                                widget.onSelectedTopic(topic!);
                              },
                            ),
                            SizedBox(height: screenWidth > 800 ? 32 : 24),
                            screenWidth > 800
                                ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      translator.translate('story_language'),
                                      style: TextStyle(
                                        fontFamily: 'PlaypenSans',
                                        fontSize: screenWidth > 800 ? 16 : 14,
                                        fontWeight: FontWeight.w700,
                                        color: hexToColor('#424376'),
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    SelectableFlags(
                                      flags: widget.flagPaths,
                                      initialSelectedFlag: 'en',
                                      onFlagSelected: (selectedLanguage) {
                                        widget.onSelectedLanguage(
                                          selectedLanguage,
                                        );
                                      },
                                    ),
                                  ],
                                )
                                : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      translator.translate('story_language'),
                                      style: TextStyle(
                                        fontFamily: 'PlaypenSans',
                                        fontSize: screenWidth > 800 ? 16 : 14,
                                        fontWeight: FontWeight.w700,
                                        color: hexToColor('#424376'),
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: SelectableFlags(
                                        flags: widget.flagPaths,
                                        initialSelectedFlag: 'en',
                                        onFlagSelected: (selectedLanguage) {
                                          widget.onSelectedLanguage(
                                            selectedLanguage,
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                            SizedBox(height: screenWidth > 800 ? 28 : 24),
                            Row(
                              // crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                FluidPressButton(
                                  width: 100,
                                  height: 45,
                                  topColor: hexToColor('#5B5D9E'),
                                  bottomColor: hexToColor('#424376'),
                                  borderColor: hexToColor('#363865'),
                                  borderRadius: 15,
                                  child: () {
                                    return Center(
                                      child: Text(
                                        AppStrings.back,
                                        style:
                                            AppTextStyle
                                                .textStyleTwentyW700WhiteClr,
                                      ),
                                    );
                                  },
                                  onPressed: () async {
                                    widget.onBackButtonPressed();
                                  },
                                ),

                                FluidPressButton(
                                  width: 180,
                                  height: 45,
                                  topColor: hexToColor('#5B5D9E'),
                                  bottomColor: hexToColor('#424376'),
                                  borderColor: hexToColor('#363865'),
                                  borderRadius: 15,
                                  child: () {
                                    return Center(
                                      child: Text(
                                        widget.userJourneyType == 'printBook'
                                            ? AppStrings.printBooks
                                            : AppStrings.createStory,
                                        style:
                                            AppTextStyle
                                                .textStyleTwentyW700WhiteClr,
                                      ),
                                    );
                                  },
                                  onPressed: () async {
                                    widget.onPrintStoryPressed();
                                  },
                                ),

                                // CustomTextIconButton(
                                //   buttonName:  AppStrings.back,
                                //   iconName: AppImages.arrowLeftIcon,
                                //   isIcon: false,
                                //   isTextOnly: false,
                                //   isIconRightSide: false,
                                //   whiteBorderRadius: BorderRadius.circular(14),
                                //   height: 40,
                                //   width: constraints.maxWidth > 500 ? 100.0 : 100,
                                //   buttonColor: AppColors.darkPinkClr,
                                //   textStyle: AppTextStyle.textStyleFourteenW700WhiteClr,
                                //   borderRadius: BorderRadius.circular(15),
                                //   onTap: widget.onBackButtonPressed,
                                // ),
                                // SizedBox(width: 10),

                                // CustomTextIconButton(
                                //   buttonName:
                                //       widget.userJourneyType == 'printBook'
                                //           ? AppStrings.printBooks
                                //           : AppStrings.createStory,
                                //   iconName: AppImages.arrowRightIcon,
                                //   isIcon: false,
                                //   isTextOnly: false,
                                //   whiteBorderRadius: BorderRadius.circular(14),
                                //   height: 40,
                                //   width:
                                //       constraints.maxWidth > 500 ? 50.0 : 150,
                                //   buttonColor: AppColors.darkPinkClr,
                                //   textStyle:
                                //       AppTextStyle
                                //           .textStyleFourteenW700WhiteClr,
                                //   borderRadius: BorderRadius.circular(15),
                                //   onTap: widget.onPrintStoryPressed,
                                // ),
                              ],
                            ),
                            SizedBox(height: screenWidth > 800 ? 10 : 8),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
