import 'package:diverse_dream/constant/app_images.dart';
import 'package:diverse_dream/widget/fluid_press_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_strings.dart';
import '../../constant/app_textstyle.dart';
import '../../core/localization/translation_manager.dart';
import '../../widget/choice_chip.dart';
import '../../widget/color_shade_box.dart';
import '../../widget/credit_widget.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_dropdown.dart';
import '../../widget/text_field.dart';
import '../utils/color_utils.dart';

class CharacterInformationStep extends StatefulWidget {
  final Function(String, String, String, String)
  onInformationNextButtonPressed; // Callback signature
  final TextEditingController characterNameController;
  final TextEditingController otherGenderController;
  final ValueChanged<String> onSelectedAge;
  final ValueChanged<String> onSelectedGender;
  final ValueChanged<String> onSelectedSkinColor;
  final List<Color> colors;
  final List<String> skinColors;
  final ValueChanged<String> onBodyTypeSelected;
  final List<String> bodyTypeOptions;
  final TextEditingController bodyTypeController;
  final String userJourneyType;
  final int credits;
  // Add these two fields for state restoration
  final String initialSelectedAge;
  final String initialSelectedGender;

  // Constructor to accept the callback
  const CharacterInformationStep({
    super.key,
    required this.onInformationNextButtonPressed,
    required this.characterNameController,
    required this.otherGenderController,
    required this.onSelectedAge,
    required this.onSelectedGender,
    required this.onSelectedSkinColor,
    required this.colors,
    required this.skinColors,
    required this.onBodyTypeSelected,
    required this.bodyTypeOptions,
    required this.bodyTypeController,
    required this.userJourneyType,
    required this.credits,
    this.initialSelectedAge = '',
    this.initialSelectedGender = '',
  });

  @override
  _CharacterInformationStepState createState() =>
      _CharacterInformationStepState();
}

class _CharacterInformationStepState extends State<CharacterInformationStep> {
  late String selectedAge;
  late String selectedGender;
  String genderInput = '';
  int selectedIndex = -1;
  String? selectedBodyType;
  bool isStoryGeneratorUserJourney = false;
  final translator = TranslationManager();
  // Callback for when the Next button is pressed
  void _onNextButtonPressed() {
    // Call the passed-in callback function with selected data
    widget.onInformationNextButtonPressed(
      widget.characterNameController.text, // Pass name
      selectedAge, // Pass selected age
      selectedGender, // Pass selected gender
      selectedGender == 'Other'
          ? genderInput
          : '', // Pass other gender if selected
    );
  }

  void _onAgeSelected(String age) {
    widget.onSelectedAge(age);
    setState(() {
      selectedAge = age;
    });
  }

  void _onGenderSelected(String gender) {
    widget.onSelectedGender(gender);
    setState(() {
      selectedGender = gender;
    });
  }

  @override
  void initState() {
    super.initState();
    selectedAge = widget.initialSelectedAge;
    selectedGender = widget.initialSelectedGender;
    widget.otherGenderController.addListener(() {
      if (widget.otherGenderController.text.isNotEmpty) {
        selectedGender = '';
      }
    });
    selectedBodyType = widget.bodyTypeOptions[0];
    isStoryGeneratorUserJourney = widget.userJourneyType == 'StoryGenerator';
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // Update text size calculation
        final double titleFontSize = constraints.maxWidth <= 500 ? 14 : 16;

        // Calculate dynamic padding and dimensions based on screen size
        final double horizontalPadding =
            constraints.maxWidth > 900
                ? 100
                : constraints.maxWidth > 800
                ? 60
                : 20; // Adjust padding for large, medium, and small screens
        final double maxWidth =
            constraints.maxWidth > 800 ? 1600 : constraints.maxWidth * 0.9;

        return SingleChildScrollView(
          child: Center(
            child: Padding(
              // Adjust padding for mobile
              padding: EdgeInsets.only(right: screenWidth > 800 ? 40 : 5),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: maxWidth,
                  // minHeight: constraints.maxHeight,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(
                      0.6,
                    ), // Semi-transparent background
                    borderRadius: BorderRadius.circular(12), // Rounded corners
                  ),
                  child: Column(
                    children: [
                      Visibility(
                        visible: isStoryGeneratorUserJourney,
                        child: InkWell(
                          onTap: () {
                            // Navigator.of(context).push(
                            //   MaterialPageRoute(
                            //     builder: (context) =>
                            //         const SubscriptionScreen(),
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
                                ? const EdgeInsets.fromLTRB(15, 0, 15, 10)
                                : EdgeInsets.fromLTRB(
                                  horizontalPadding,
                                  0,
                                  horizontalPadding,
                                  10,
                                ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize:
                              MainAxisSize.min, // Allows flexible height
                          children: [
                            SizedBox(
                              height: isStoryGeneratorUserJourney ? 0 : 32,
                            ),

                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: translator.translate(
                                      'enter_character_name',
                                    ),
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: titleFontSize,
                                      fontWeight: FontWeight.w700,
                                      color: hexToColor('#424376'),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "*",
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: titleFontSize,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 11),
                            CustomTextField(
                              width: maxWidth,
                              controller: widget.characterNameController,
                              labelText: translator.translate(
                                'enter_your_character_name',
                              ),
                            ),
                            const SizedBox(height: 32),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: translator.translate('age'),
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: titleFontSize,
                                      fontWeight: FontWeight.w700,
                                      color: hexToColor('#424376'),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "*",
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: titleFontSize,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 11),
                            Wrap(
                              spacing: constraints.maxWidth > 600 ? 20 : 10,
                              runSpacing:
                                  10, // Add spacing between rows for small screens
                              children:
                                  [
                                    '0-2 ${translator.translate('years')}',
                                    '3-5 ${translator.translate('years')}',
                                    '6-8 ${translator.translate('years')}',
                                    '9-12 ${translator.translate('years')}',
                                  ].map((age) {
                                    return ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxWidth:
                                            constraints.maxWidth > 800
                                                ? 220
                                                : (constraints.maxWidth / 2) -
                                                    30,
                                      ),
                                      child: CustomChoiceChip(
                                        text: age,
                                        isSelected: selectedAge == age,
                                        onSelected: () => _onAgeSelected(age),
                                      ),
                                    );
                                  }).toList(),
                            ),
                            const SizedBox(height: 32),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: translator.translate('gender'),
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: titleFontSize,
                                      fontWeight: FontWeight.w700,
                                      color: hexToColor('#424376'),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "*",
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: titleFontSize,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 11),
                            // Modified gender section for better mobile layout
                            Row(
                              children: [
                                Wrap(
                                  spacing: 10,
                                  runSpacing:
                                      10, // Add spacing between rows for small screens
                                  children: [
                                    CustomChoiceChip(
                                      icon: AppImages.boyLottie,
                                      isSelected: selectedGender == "Boy",
                                      onSelected:
                                          () => _onGenderSelected("Boy"),
                                    ),
                                    CustomChoiceChip(
                                      icon: AppImages.girlLottie,
                                      isSelected: selectedGender == "Girl",
                                      onSelected:
                                          () => _onGenderSelected("Girl"),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: translator.translate('skin_tone'),
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: titleFontSize,
                                      fontWeight: FontWeight.w700,
                                      color: hexToColor('#424376'),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "*",
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontSize: titleFontSize,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 7),
                            // Modified skin tone section for mobile
                            constraints.maxWidth <= 500
                                ? Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: List.generate(
                                    widget.colors.length,
                                    (index) => ColorBox(
                                      color: widget.colors[index],
                                      isSelected: index == selectedIndex,
                                      onTap: () {
                                        setState(() {
                                          widget.onSelectedSkinColor(
                                            widget.skinColors[index],
                                          );
                                          selectedIndex = index;
                                        });
                                      },
                                    ),
                                  ),
                                )
                                : Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: List.generate(
                                    widget.colors.length,
                                    (index) => ColorBox(
                                      color: widget.colors[index],
                                      isSelected: index == selectedIndex,
                                      onTap: () {
                                        setState(() {
                                          widget.onSelectedSkinColor(
                                            widget.skinColors[index],
                                          );
                                          selectedIndex = index;
                                        });
                                      },
                                    ),
                                  ),
                                ),
                            const SizedBox(height: 32),
                            Row(
                              children: [
                                Text(
                                  translator.translate('body_type'),
                                  style: TextStyle(
                                    fontFamily: 'Playpensans',
                                    fontSize: titleFontSize,
                                    fontWeight: FontWeight.w700,
                                    color: hexToColor('#424376'),
                                  ),
                                ),

                                SizedBox(width: screenWidth > 800 ? 30 : 10),
                                Expanded(
                                  child: CustomDropdown(
                                    preSelectedIndex: 0,
                                    options: widget.bodyTypeOptions,
                                    value: selectedBodyType,
                                    onChanged: (bodyType) {
                                      setState(() {
                                        selectedBodyType = bodyType;
                                      });
                                      widget.onBodyTypeSelected(bodyType!);
                                    },
                                  ),
                                ),
                                // Add CustomTextField for "Other" body type
                                if (selectedBodyType == 'Other') ...[
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: CustomTextField(
                                      controller: widget.bodyTypeController,
                                      labelText: translator.translate(
                                        'other_please_specify',
                                      ),
                                      width: 25,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            SizedBox(height: screenWidth > 800 ? 28 : 24),

                            SizedBox(
                              width: double.infinity,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: FluidPressButton(
                                      width: 110,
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
                                        Navigator.pop(context);
                                      },
                                    ),
                                  ),

                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: FluidPressButton(
                                      width: 110,
                                      height: 45,
                                      topColor: hexToColor('#5B5D9E'),
                                      bottomColor: hexToColor('#424376'),
                                      borderColor: hexToColor('#363865'),
                                      borderRadius: 15,
                                      child: () {
                                        return Center(
                                          child: Text(
                                            AppStrings.next,
                                            style:
                                                AppTextStyle
                                                    .textStyleTwentyW700WhiteClr,
                                          ),
                                        );
                                      },
                                      onPressed: () async {
                                        _onNextButtonPressed();
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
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
