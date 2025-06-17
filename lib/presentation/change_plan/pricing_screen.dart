import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../widget/pricing_card.dart';
import 'cubit/pricing_cubit.dart';
import 'cubit/pricing_state.dart';

class PricingScreen extends StatelessWidget {
  const PricingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PricingCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pricing'),
        ),
        body: BlocListener<PricingCubit, PricingState>(
          listener: (context, state) {
            state.whenOrNull(
              success: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Action successful')),
                );
              },
              error: (message) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error: $message')),
                );
              },
            );
          },
          child: SingleChildScrollView(
            child: LayoutBuilder(
              builder: (context, constraints) {
                bool isWideScreen = constraints.maxWidth > 1400;
                return Center(
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.7,
                            child: const Text(
                              'Get started immediately with no fees with the free tier or upgrade for an endless influx of stories generated specifically for your child...',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                      isWideScreen
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: createPricingCards(context)
                                  .map((card) => Flexible(child: card))
                                  .toList(),
                            )
                          : Column(
                              children: createPricingCards(context)
                                  .map((card) => Center(
                                      child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.7,
                                          child: card)))
                                  .toList(),
                            ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> createPricingCards(BuildContext context) {
    return [
      PricingCard(
        plan: 'Starter Plan',
        price: '€1',
        features: const [
          'Have stories created with your child as the main protagonist',
          'Have stories created to specifically represent your child\'s background',
          'Choose your own adventure (Not Available)',
          'Get stories read automatically (Not Available)',
        ],
        onPressed: () {
          context.read<PricingCubit>().startSubscription();
        },
      ),
      PricingCard2(
        plan: 'Manage Subscription',
        price: '',
        features: const [],
        onPressed: () {
          context.read<PricingCubit>().manageSubscription();
        },
      ),
    ];
  }
}
