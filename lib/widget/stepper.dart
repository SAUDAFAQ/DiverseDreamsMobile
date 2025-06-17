import 'package:flutter/material.dart';
import '../presentation/story_creation_information/model/stepper_data.dart';
import '../presentation/utils/color_utils.dart';

class StoryInputStepper extends StatelessWidget {
  final List<StepData> steps;
  final int currentStep;
  final ValueChanged<int> onStepChanged;

  const StoryInputStepper({
    super.key,
    required this.steps,
    required this.currentStep,
    required this.onStepChanged,
  });

  @override
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // Dynamically adjust the size and spacing for different screen sizes
        final double stepCircleSize =
            constraints.maxWidth > 600 ? 40 : 40; // Circle size
        final double stepFontSize =
            MediaQuery.of(context).size.width > 800 ? 15 : 14; // Font size
        final double spacingBetweenSteps =
            MediaQuery.of(context).size.width > 600
                ? 60
                : 50; // Vertical spacing

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: steps.asMap().entries.map((entry) {
                int index = entry.key;
                StepData step = entry.value;

                return GestureDetector(
                  onTap: () {
                    onStepChanged(index);
                  },
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Step Circle with Stack
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: stepCircleSize,
                                height: stepCircleSize,
                                // margin: const EdgeInsets.symmetric(vertical: 8),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image:
                                        AssetImage('assets/images/stepper.png'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              currentStep > index
                                  ? Icon(
                                      Icons.check,
                                      color: hexToColor('#424376'),
                                      size: stepCircleSize *
                                          0.6, // Adjust icon size
                                    )
                                  : Text(
                                      '${index + 1}', // Step number
                                      style: TextStyle(
                                        color: currentStep == index
                                            ? Colors.white
                                            : Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: stepFontSize,
                                      ),
                                    ),
                            ],
                          ),
                          const SizedBox(width: 16),
                          // Step Title
                          Expanded(
                            child: Text(
                              step.title,
                              style: TextStyle(
                                fontSize: stepFontSize,
                                fontFamily: 'PlaypenSans',
                                fontWeight: FontWeight.w700,
                                color: hexToColor('#424376'),
                                overflow:
                                    TextOverflow.ellipsis, // Handle long titles
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: spacingBetweenSteps),
                    ],
                  ),
                );
              }).toList(),
            ),
            // const SizedBox(height: 14),
          ],
        );
      },
    );
  }
}
