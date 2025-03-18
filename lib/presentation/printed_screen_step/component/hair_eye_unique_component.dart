import 'package:diverse_dream/constant/app_images.dart';
import 'package:diverse_dream/constant/app_textstyle.dart';
import 'package:flutter/material.dart';
import '../../../constant/app_colors.dart';
import '../../../constant/app_strings.dart';
import '../../../widget/color_widget.dart';
import '../../../widget/custom_dropdown.dart';
import '../../../widget/hair_style_widget.dart';
import '../../../widget/text_field.dart';

class HairEyeUniqueComponent extends StatefulWidget {
  const HairEyeUniqueComponent({super.key});

  @override
  State<HairEyeUniqueComponent> createState() => _HairEyeUniqueComponentState();
}

class _HairEyeUniqueComponentState extends State<HairEyeUniqueComponent> {

  TextEditingController extraDetails = TextEditingController();
  List hairStyleList = [AppImages.linearLine,AppImages.waveIcon,AppImages.curveIcon];
  List<Color> hairColorList = [
    Colors.black,
    AppColors.rusticBrownClr,
    AppColors.pastelYellowClr,
    AppColors.lightCoralClr,
    AppColors.lightGrayClr,
  ];



  List<Color> eyeColorList = [
    AppColors.rusticBrownClr,
    AppColors.lightBlueClr,
    AppColors.sageGreenClr,
    AppColors.oliveGoldClr,
    AppColors.lightGrayClr,
  ];
  final List<String> uniqueTraitsList = [];
  String? selectedTopic;


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 80,),

        Text(AppStrings.hairStyle,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: 60,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  children: List.generate(hairStyleList.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: HairStyleWidget(hairStyleImage: hairStyleList[index]),
                    );
                  },
                  )
              )),
        ),
        SizedBox(height: 30,),
        Text(AppStrings.hairColor,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: 45,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  children: List.generate(5, (index) {
                    return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ColorWidget(bgColor: hairColorList[index],));
                  },
                  )
              )),
        ),
        SizedBox(height: 30,),
        Text(AppStrings.eyeColor,
          style: AppTextStyle.textStyleEighteenW700PinkClr,
        ),
        SizedBox(height: 10,),


        SizedBox(
          height: 45,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  children: List.generate(eyeColorList.length, (index) {
                    return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ColorWidget(bgColor: eyeColorList[index],));
                  },
                  )
              )),
        ),
        SizedBox(height: 30,),
        Row(
          children: [

            Text(AppStrings.uniqueTraits,
              style: AppTextStyle.textStyleEighteenW700PinkClr,
            ),
            SizedBox(width: 4,),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.5,
              child: CustomDropdown(
                preSelectedIndex: 0,
                options: uniqueTraitsList,
                value: selectedTopic,
                onChanged: (topic) {
                  setState(() {
                    selectedTopic = topic;
                  });
                  //  widget.onSelectedTopic(topic!);
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 30,),
        Row(
          children: [

            Text(AppStrings.extraDetails,
              style: AppTextStyle.textStyleEighteenW700PinkClr,
            ),
            SizedBox(width: 10,),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.45,
              child:   CustomTextField(
                width: double.infinity,
                controller: extraDetails,
                obscureText: false,
                labelText: AppStrings.pleaseSpecify,
              ),
            ),
          ],
        ),


        SizedBox(height: 10,),
      ],
    );
  }


}
