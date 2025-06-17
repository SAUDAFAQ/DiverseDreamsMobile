import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;
import 'package:webview_flutter/webview_flutter.dart';
import '../../widget/pricing_plan_card.dart';
import '../utils/color_utils.dart';
import '../utils/config.dart';
import 'cubit/subscription_cubit.dart';
import 'cubit/subscription_state.dart';

@widgetbook.UseCase(name: 'Subscription Screen', type: SubscriptionScreen)
Widget SubscriptionScreenUseCase(BuildContext context) {
  return SubscriptionScreen();
}

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isMobile = width < 800;
    final isTablet = width >= 800 && width < 1200;
    return Scaffold(
      body: BlocProvider(
        create: (context) => SubscriptionCubit(),
        child: BlocBuilder<SubscriptionCubit, SubscriptionState>(
          builder: (context, state) {
            return SingleChildScrollView(
              child: Stack(
                children: [
                  Center(
                    child: Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(
                          horizontal: isMobile ? 0.0 : 0.0,
                          vertical: isMobile ? 0.0 : 0.0),
                      padding: EdgeInsets.symmetric(
                          horizontal: isMobile
                              ? 30
                              : isTablet
                                  ? 100
                                  : 250.0,
                          vertical: 100),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8.0,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Center(
                                  child: Text(
                                    "Imagination On Demand",
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: isMobile ? 30.0 : 45.0,
                                      fontFamily: 'PlaypenSans',
                                      fontWeight: FontWeight.w700,
                                      color: hexToColor('#424376'),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18.0),
                          Text(
                            "Start for free with our no-cost tier and explore personalized stories tailored to your child. Upgrade to unlock unlimited stories with stunning image generation, interactive choose-your-own-adventure experiences, automatic read-aloud mode, and the option to print your child's favorite story—all for an immersive storytelling journey.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14.0,
                              fontFamily: 'PlaypenSans',
                              color: hexToColor('#424376'),
                            ),
                          ),
                          const SizedBox(height: 24.0),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              if (constraints.maxWidth < 600) {
                                // Mobile layout
                                return Column(
                                  children: [
                                    PricingPlanCard(
                                      isMobile: isMobile,
                                      title: "Free Plan",
                                      price: "Free",
                                      features: context
                                          .read<SubscriptionCubit>()
                                          .getFreePlan(),
                                      buttonText: "Choose Plan",
                                      type: "per month",
                                      isFreePlan: true,
                                      onTap: () {
                                        // Handle Free Plan Selection
                                      },
                                    ),
                                    const SizedBox(height: 12.0),
                                    PricingPlanCard(
                                      isMobile: isMobile,
                                      title: "Starter Plan",
                                      price: "€4.99/w",
                                      features: context
                                          .read<SubscriptionCubit>()
                                          .getStarterPlan(),
                                      buttonText: "Choose Plan",
                                      type: "per week",
                                      isFreePlan: false,
                                      onTap: () {
                                        context
                                            .read<SubscriptionCubit>()
                                            .handleSubscription(
                                                starterPlanProductId);
                                        // Handle Starter Plan Selection
                                      },
                                    ),
                                    const SizedBox(height: 12.0),
                                    PricingPlanCard(
                                      isMobile: isMobile,
                                      title: "Bookworm Plan",
                                      price: "€11.99/m",
                                      features: context
                                          .read<SubscriptionCubit>()
                                          .getBookwormPlan(),
                                      buttonText: "Choose Plan",
                                      type: "per month",
                                      isFreePlan: false,
                                      onTap: () {
                                        context
                                            .read<SubscriptionCubit>()
                                            .handleSubscription(
                                                bookwormPlanProductId);
                                      },
                                    ),
                                  ],
                                );
                              } else {
                                // Desktop layout
                                return Row(
                                  // ✅ Remove Expanded from here
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: PricingPlanCard(
                                        isMobile: isMobile,
                                        title: "Free Plan",
                                        price: "Free",
                                        features: context
                                            .read<SubscriptionCubit>()
                                            .getFreePlan(),
                                        buttonText: "Choose Plan",
                                        type: "per month",
                                        onTap: () {},
                                        isFreePlan: true,
                                      ),
                                    ),
                                    const SizedBox(width: 12.0),
                                    Expanded(
                                      child: PricingPlanCard(
                                        isMobile: isMobile,
                                        title: "Starter Plan",
                                        price: "€4.99/w",
                                        features: context
                                            .read<SubscriptionCubit>()
                                            .getStarterPlan(),
                                        buttonText: "Choose Plan",
                                        type: "per week",
                                        onTap: () {
                                          context
                                              .read<SubscriptionCubit>()
                                              .handleSubscription(
                                                  starterPlanProductId);
                                        },
                                        isFreePlan: false,
                                      ),
                                    ),
                                    const SizedBox(width: 12.0),
                                    Expanded(
                                      child: PricingPlanCard(
                                        isMobile: isMobile,
                                        title: "Bookworm Plan",
                                        price: "€11.99/m",
                                        features: context
                                            .read<SubscriptionCubit>()
                                            .getBookwormPlan(),
                                        buttonText: "Choose Plan",
                                        type: "per month",
                                        onTap: () {
                                          context
                                              .read<SubscriptionCubit>()
                                              .handleSubscription(
                                                  bookwormPlanProductId);
                                        },
                                        isFreePlan: false,
                                      ),
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 50, // Adjust the top position as needed
                    left: 0,
                    right: 0,// Adjust the left position as needed
                    child: Image.asset(
                      'assets/icons/app_logo.png', // Path to your logo image
                      height: isMobile ? 30 : 40, // Adjust the height as needed
                      // width: 50, // Adjust the width as needed
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}



