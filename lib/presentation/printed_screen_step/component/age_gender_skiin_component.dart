import 'package:diverse_dream/widget/color_widget.dart';
import 'package:flutter/material.dart';

import '../../../constant/app_colors.dart';
import '../../../constant/app_strings.dart';
import '../../../constant/app_textstyle.dart';
import '../../../widget/custom_dropdown.dart';
import '../../../widget/show_age_widget.dart';
import '../../../widget/text_field.dart';

class AgeGenderSkiinComponent extends StatefulWidget {


  @override
  State<AgeGenderSkiinComponent> createState() => _AgeGenderSkiinComponentState();
}

class _AgeGenderSkiinComponentState extends State<AgeGenderSkiinComponent> {
  TextEditingController characterController = TextEditingController();

  List genderList = ["Girl","Boy"];
  List ageList = ["0-2","3-5","6-8","9-12"];
  List<Color> skinToneColorList = [
    AppColors.lightApricotClr,
    AppColors.lightCopperClr,
    AppColors.cinnamonBrownClr,
    AppColors.rustBrownClr,
    AppColors.chocolateBrownClr,
  ];
  final List<String> topicsOption = [];
  String? selectedTopic;



  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 80,),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.75,
          child:   CustomTextField(
            width: double.infinity,
            controller: characterController,
            obscureText: false,
            labelText: AppStrings.enterYourCharacterName,
          ),
        ),
        SizedBox(height: 20,),
        Text(AppStrings.age,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: 80,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  children: List.generate(ageList.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ShowAgeWidget(ageText: ageList[index],isAge: true),
                    );
                  },
                  )
              )),
        ),
        SizedBox(height: 30,),
        Text(AppStrings.gender,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: 60,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  children: List.generate(genderList.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ShowAgeWidget(ageText: genderList[index],isAge: false),
                    );
                  },
                  )
              )),
        ),
        SizedBox(height: 30,),
        Text(AppStrings.skinTone,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: 45,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  children: List.generate(skinToneColorList.length, (index) {
                    return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ColorWidget(bgColor: skinToneColorList[index],));
                  },
                  )
              )),
        ),
        SizedBox(height: 30,),
        Text(AppStrings.bodyType,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          width: MediaQuery.of(context).size.width*0.75,
          child: CustomDropdown(
            preSelectedIndex: 0,
            options: topicsOption,
            value: selectedTopic,
            onChanged: (topic) {
              setState(() {
                selectedTopic = topic;
              });
              //  widget.onSelectedTopic(topic!);
            },
          ),
        ),
        SizedBox(height: 10,),
      ],
    );
  }
}
