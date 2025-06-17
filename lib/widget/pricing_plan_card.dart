import 'package:flutter/material.dart';

import '../constant/app_colors.dart';
import '../constant/app_images.dart';
import '../constant/app_strings.dart';
import '../constant/app_textstyle.dart';
import '../presentation/utils/color_utils.dart';
import 'custom_button.dart';

class PricingPlanCard extends StatelessWidget {
  final String title;
  final String price;
  final String type;
  final List<String> features;
  final String buttonText;
  final VoidCallback onTap;
  final bool isMobile;
  final bool isFreePlan;

  const PricingPlanCard({
    required this.title,
    required this.price,
    required this.features,
    required this.buttonText,
    required this.onTap,
    required this.type,
    required this.isMobile,
    required this.isFreePlan,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
          side: BorderSide(
            color: hexToColor('#B99FE2'),
            width: 1,
          )),
      elevation: 4.0,
      child: SizedBox(
        width: isMobile ? 320.0 : 350.0,
        height: isMobile ? 530.0 : 500.0,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 25,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.0,
                      fontFamily: 'PlaypenSans',
                      color: hexToColor('#424376'),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  // const SizedBox(height: 8.0),
                  Text(
                    price,
                    style: TextStyle(
                      fontSize: 45.0,
                      fontFamily: 'PlaypenSans',
                      fontWeight: FontWeight.w500,
                      color: hexToColor('#424376'),
                    ),
                  ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.start,
                  //   children: [
                  //     Text(
                  //       price,
                  //       style: TextStyle(
                  //         fontSize: 45.0,
                  //         fontFamily: 'PlaypenSans',
                  //         fontWeight: FontWeight.w700,
                  //         color: hexToColor('#424376'),
                  //       ),
                  //     ),
                  // const SizedBox(width: 10),
                  // Text(
                  //   type,
                  //   style: TextStyle(
                  //     fontSize: 14.0,
                  //     fontFamily: 'PlaypenSans',
                  //     color: hexToColor('#B99FE2'),
                  //   ),
                  // ),
                  //   ],
                  // ),
                  const SizedBox(height: 16.0),
                  Container(
                    width: double.infinity,
                    height: 1.0,
                    color: hexToColor('#B99FE2'),
                  ),
                  const SizedBox(height: 16.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: features.map((feature) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          children: [
                            const Icon(Icons.check,
                                color: Colors.green, size: 16.0),
                            const SizedBox(width: 8.0),
                            Expanded(
                              child: Text(
                                feature,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontFamily: 'PlaypenSans',
                                    color: hexToColor('#424376')),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              Visibility(
                visible: !isFreePlan,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child:  CustomTextIconButton(
                      buttonName:  AppStrings.choosePlan,
                      iconName: AppImages.arrowRightIcon,
                      isIcon: false,
                      isTextOnly: false,
                      whiteBorderRadius: BorderRadius.circular(14),
                      height: 40,
                      buttonColor: AppColors.darkPinkClr,
                      textStyle: AppTextStyle.textStyleTwentyW700WhiteClr,
                      borderRadius: BorderRadius.circular(15),
                      onTap: onTap,
                  )


                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
