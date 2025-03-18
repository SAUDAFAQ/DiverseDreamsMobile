import 'package:diverse_dream/constant/app_textstyle.dart';
import 'package:flutter/material.dart';

import '../../../constant/app_images.dart';
import '../../../constant/app_strings.dart';
import '../../../widget/custom_dropdown.dart';
import '../../../widget/hair_style_widget.dart';
import '../../../widget/text_field.dart';

class ChildStoryTheme extends StatefulWidget {
  const ChildStoryTheme({super.key});

  @override
  State<ChildStoryTheme> createState() => _ChildStoryThemeState();
}

class _ChildStoryThemeState extends State<ChildStoryTheme> {

  TextEditingController childLoveController = TextEditingController();
  TextEditingController aboutStoryController = TextEditingController();
  List storyLanguageWidget = [AppImages.unitedKingdomFlag,AppImages.germanyFlag,AppImages.turkeyFlag,AppImages.spainFlag,
  ];

  final List<String> storyThemeList = [];
  String? selectStoryThemeList;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 50,),
        Text(AppStrings.whatDoesYourChildLove,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.75,
          child:   CustomTextField(
            width: double.infinity,
            maxLines: 4,
            controller: childLoveController,
            obscureText: false,
            labelText: AppStrings.sheLovesPaintingAndBuildingPuzzles,
          ),
        ),
        SizedBox(height: 20,),
        Text(AppStrings.whatShouldTheStoryBeAbout,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.75,
          child:   CustomTextField(
            width: double.infinity,
            maxLines: 4,
            controller: aboutStoryController,
            obscureText: false,
            labelText: AppStrings.iWantStoryShouldBeAroundEatingHealthy,
          ),
        ),
        SizedBox(height: 20,),
        Text(AppStrings.storyTheme,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.75,
          child: CustomDropdown(
            preSelectedIndex: 0,
            options: storyThemeList,
            value: selectStoryThemeList,
            onChanged: (topic) {
              setState(() {
                selectStoryThemeList = topic;
              });
              //  widget.onSelectedTopic(topic!);
            },
          ),
        ),
        SizedBox(height: 20,),
        Text(AppStrings.storyLanguage,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: 60,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  children: List.generate(storyLanguageWidget.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: HairStyleWidget(hairStyleImage: storyLanguageWidget[index]),
                    );
                  },
                  )
              )),
        ),
      ],
    );
  }
}
