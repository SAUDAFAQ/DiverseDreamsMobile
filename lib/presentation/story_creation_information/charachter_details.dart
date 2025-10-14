import 'package:diverse_dream/widget/fluid_press_button.dart';
import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_strings.dart';
import '../../constant/app_textstyle.dart';
import '../../core/localization/translation_manager.dart';
import '../../widget/choice_chip.dart';
import '../../widget/color_shade_box.dart';
import '../../widget/credit_widget.dart';
import '../../widget/custom_button.dart';
import '../../widget/custom_dropdown.dart';
import '../../widget/text_field.dart';
import '../../widget/text_tooltip.dart';
import '../utils/color_utils.dart';

class CharacterDetailstep extends StatefulWidget {
  final Function() onNextButtonPressed;
  final Function() onBackButtonPressed;
  final TextEditingController hairColorController;
  final TextEditingController eyeColorController;
  final TextEditingController hairStyleController;
  final TextEditingController extraDetailsController;
  final ValueChanged<String> onSelectedHairStyle;
  final ValueChanged<String> onSelectedHairColor;
  final ValueChanged<String> onSelectedEyeColor;
  final ValueChanged<String> onSelectedSuperPower;
  final List<String> superPowers;
  final Map<Color, String> hairColors;
  final Map<Color, String> eyeColors;
  final Map<String, String> hairStyle;
  final String userJourneyType;
  final int credits;

  const CharacterDetailstep({
    super.key,
    required this.onNextButtonPressed,
    required this.onBackButtonPressed,
    required this.hairColorController,
    required this.hairStyleController,
    required this.eyeColorController,
    required this.extraDetailsController,
    required this.onSelectedHairStyle,
    required this.onSelectedHairColor,
    required this.onSelectedEyeColor,
    required this.onSelectedSuperPower,
    required this.superPowers,
    required this.hairColors,
    required this.eyeColors,
    required this.hairStyle,
    required this.userJourneyType,
    required this.credits,
  });

  @override
  _CharacterDetailstepState createState() => _CharacterDetailstepState();
}

class _CharacterDetailstepState extends State<CharacterDetailstep> {
  String selectedHairStyle = '';
  String selectedHairColor = '';
  String selectedEyeColor = '';
  String selectedSuperPower = '';
  int selectedHairColorIndex = -1;
  int selectedEyeColorIndex = -1;
  String? selectedOption;
  bool isStoryGeneratorUserJourney = false;
  final translator = TranslationManager();

  void _onHairStyleSelected(String hairStyle) {
    widget.onSelectedHairStyle(hairStyle);
    setState(() {
      selectedHairStyle = hairStyle;
    });
  }

  void _onHairColorSelected(String hairColor) {
    widget.onSelectedHairColor(hairColor);
    setState(() {
      selectedHairColor = hairColor;
    });
  }

  @override
  void initState() {
    super.initState();

    widget.hairColorController.addListener(() {
      if (widget.hairColorController.text.isNotEmpty) {
        selectedHairColor = '';
      }
    });

    widget.hairColorController.addListener(() {
      if (widget.hairColorController.text.isNotEmpty) {
        selectedHairColorIndex = -1;
      }
    });

    widget.eyeColorController.addListener(() {
      if (widget.eyeColorController.text.isNotEmpty) {
        selectedEyeColorIndex = -1;
      }
    });

    isStoryGeneratorUserJourney = widget.userJourneyType == 'StoryGenerator';
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool isMobileView = constraints.maxWidth <= 500;
        final screenWidth = MediaQuery.of(context).size.width;
        final screenHeight = MediaQuery.of(context).size.height;

        // Calculate dynamic padding and dimensions based on screen size
        final double horizontalPadding =
            constraints.maxWidth > 900
                ? 100
                : constraints.maxWidth > 800
                ? 60
                : 20; // Adjust padding for large, medium, and small screens
        final double maxWidth =
            constraints.maxWidth > 800 ? 1600 : constraints.maxWidth * 0.9;

        debugPrint('Width $maxWidth');
        debugPrint('Height $screenHeight');

        return SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.only(right: screenWidth > 500 ? 40 : 15),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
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
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: translator.translate('hair_style'),
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: isMobileView ? 14 : 16,
                                      fontWeight: FontWeight.w700,
                                      color: hexToColor('#424376'),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "*",
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: isMobileView ? 14 : 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 11),
                            constraints.maxWidth <= 500
                                ? Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children:
                                      widget.hairStyle.entries.map((entry) {
                                        return ConstrainedBox(
                                          constraints: const BoxConstraints(
                                            maxWidth: 100,
                                          ),
                                          child: CustomChoiceChip(
                                            icon: entry.key,
                                            isSelected:
                                                selectedHairStyle ==
                                                entry.value,
                                            onSelected:
                                                () => _onHairStyleSelected(
                                                  entry.value,
                                                ),
                                          ),
                                        );
                                      }).toList(),
                                )
                                : Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: 20,
                                      runSpacing: 10,
                                      children:
                                          widget.hairStyle.entries.map((entry) {
                                            return ConstrainedBox(
                                              constraints: BoxConstraints(
                                                maxWidth:
                                                    constraints.maxWidth > 800
                                                        ? 200
                                                        : 100,
                                              ),
                                              child: CustomChoiceChip(
                                                icon: entry.key,
                                                isSelected:
                                                    selectedHairStyle ==
                                                    entry.value,
                                                onSelected:
                                                    () => _onHairStyleSelected(
                                                      entry.value,
                                                    ),
                                              ),
                                            );
                                          }).toList(),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: CustomTextField(
                                        controller: widget.hairStyleController,
                                        labelText: "Other (Please specify)",
                                        width: 250,
                                      ),
                                    ),
                                  ],
                                ),
                            const SizedBox(height: 32),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: translator.translate('hair_color'),
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: isMobileView ? 14 : 16,
                                      fontWeight: FontWeight.w700,
                                      color: hexToColor('#424376'),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "*",
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: isMobileView ? 14 : 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 7),
                            isMobileView
                                ? Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children:
                                      widget.hairColors.entries.map((entry) {
                                        final color = entry.key;
                                        final colorName = entry.value;
                                        final index = widget.hairColors.keys
                                            .toList()
                                            .indexOf(color);
                                        return ColorBox(
                                          color: color,
                                          isSelected:
                                              index == selectedHairColorIndex,
                                          onTap: () {
                                            setState(() {
                                              selectedHairColorIndex = index;
                                            });
                                            widget.onSelectedHairColor(
                                              colorName,
                                            );
                                          },
                                        );
                                      }).toList(),
                                )
                                : Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    ...widget.hairColors.entries.map((entry) {
                                      final color = entry.key;
                                      final colorName = entry.value;
                                      final index = widget.hairColors.keys
                                          .toList()
                                          .indexOf(color);

                                      return ColorBox(
                                        color: color,
                                        isSelected:
                                            index == selectedHairColorIndex,
                                        onTap: () {
                                          setState(() {
                                            selectedHairColorIndex =
                                                index; // Update selected color index
                                          });
                                          widget.onSelectedHairColor(
                                            colorName,
                                          ); // Use the color name
                                        },
                                      );
                                    }),
                                    const SizedBox(
                                      width: 16,
                                    ), // Add spacing before the TextField
                                    Expanded(
                                      child: CustomTextField(
                                        controller: widget.hairColorController,
                                        labelText: translator.translate(
                                          'other_please_specify',
                                        ),
                                        width:
                                            constraints.maxWidth > 800
                                                ? 300
                                                : constraints.maxWidth * 0.7,
                                      ),
                                    ),
                                  ],
                                ),
                            const SizedBox(height: 32),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: translator.translate('eye_color'),
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: isMobileView ? 14 : 16,
                                      fontWeight: FontWeight.w700,
                                      color: hexToColor('#424376'),
                                    ),
                                  ),
                                  TextSpan(
                                    text: "*",
                                    style: TextStyle(
                                      fontFamily: 'Playpensans',
                                      fontSize: isMobileView ? 14 : 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 7),
                            constraints.maxWidth <= 500
                                ? Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children:
                                      widget.eyeColors.entries.map((entry) {
                                        final color = entry.key;
                                        final colorName = entry.value;
                                        final index = widget.eyeColors.keys
                                            .toList()
                                            .indexOf(color);
                                        return ColorBox(
                                          color: color,
                                          isSelected:
                                              index == selectedEyeColorIndex,
                                          onTap: () {
                                            setState(() {
                                              selectedEyeColorIndex = index;
                                            });
                                            widget.onSelectedEyeColor(
                                              colorName,
                                            );
                                          },
                                        );
                                      }).toList(),
                                )
                                : Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    ...widget.eyeColors.entries.map((entry) {
                                      final color = entry.key;
                                      final colorName = entry.value;
                                      final index = widget.eyeColors.keys
                                          .toList()
                                          .indexOf(color);
                                      return ColorBox(
                                        color: color,
                                        isSelected:
                                            index == selectedEyeColorIndex,
                                        onTap: () {
                                          setState(() {
                                            selectedEyeColorIndex = index;
                                          });
                                          widget.onSelectedEyeColor(colorName);
                                        },
                                      );
                                    }),
                                    if (!isMobileView) ...[
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: CustomTextField(
                                          controller: widget.eyeColorController,
                                          labelText: translator.translate(
                                            'other_please_specify',
                                          ),
                                          width:
                                              constraints.maxWidth > 800
                                                  ? 300
                                                  : constraints.maxWidth * 0.7,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                            const SizedBox(height: 32),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                TextTooltip(
                                  label: translator.translate('unique_traits'),
                                  fontSize: screenWidth > 800 ? 16 : 14,
                                  tooltipMessage: translator.translate(
                                    'please_provide_details_in_story_idea_section',
                                  ),
                                  hexColor: '#424376',
                                  screenWidth: screenWidth,
                                ),
                                SizedBox(width: screenWidth > 800 ? 28 : 10),
                                Flexible(
                                  child: Padding(
                                    padding: const EdgeInsets.all(0.0),
                                    child: CustomDropdown(
                                      preSelectedIndex: 0,
                                      options: widget.superPowers,
                                      value: selectedOption,
                                      onChanged: (superPower) {
                                        widget.onSelectedSuperPower(
                                          superPower!,
                                        );
                                        setState(() {
                                          selectedOption = superPower;
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),
                            Row(
                              children: [
                                Text(
                                  translator.translate('extra_visual_details'),
                                  style: TextStyle(
                                    fontFamily: 'Playpensans',
                                    fontSize: isMobileView ? 14 : 16,
                                    fontWeight: FontWeight.w700,
                                    color: hexToColor('#424376'),
                                  ),
                                ),
                                SizedBox(width: screenWidth > 800 ? 28 : 10),
                                Expanded(
                                  child: CustomTextField(
                                    controller: widget.extraDetailsController,
                                    labelText: translator.translate(
                                      'extra_visual_details_example',
                                    ),
                                    width:
                                        constraints.maxWidth > 800
                                            ? 300
                                            : constraints.maxWidth * 0.7,
                                  ),
                                ),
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
                                        widget.onBackButtonPressed();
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
                                        widget.onNextButtonPressed();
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

class ColorOption {
  final Color? color; // Solid color
  final Gradient? gradient; // Gradient

  ColorOption({this.color, this.gradient});
}
