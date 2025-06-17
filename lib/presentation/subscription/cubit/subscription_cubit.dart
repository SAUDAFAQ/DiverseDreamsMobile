import 'package:bloc/bloc.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:diverse_dream/presentation/subscription/cubit/subscription_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit() : super(const SubscriptionState.loading());

  List<String> freePlan = [
    "Have stories created with your child as the main protagonist",
    "Have stories created specifically to represent your child's background",
    "Up to 5 free stories per month",
  ];

  List<String> starterPlan = [
    "Personalized stories featuring your child as the main protagonist",
    "Custom-made stories specifically represent your child's background",
    "Enjoy up to 10 new and exciting stories every week.",
    "Engage fun and interactive quizzes related to your stories",
  ];

  List<String> bookwormPlan = [
    "Personalized stories featuring your child as the main protagonist",
    "Custom-made stories specifically represent your child's background",
    "Enjoy up to 25 new and exciting stories every month.",
    "Engage fun and interactive quizzes related to your stories",
    "Experience storytelling with automatic narration feature",
  ];

  // Add your methods here
  Future<void> handleSubscription(String productId) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      debugPrint('User not authenticated');
      return;
    }

    try {
      HttpsCallable callable = FirebaseFunctions.instance
          .httpsCallable('createStoryGeneratorCheckoutSession');
      final results = await callable.call({
        'productId': productId,
        'userId': user.uid,
      });

      String checkoutUrl = results.data['url'];

      debugPrint('Checkout URL: $checkoutUrl');

      // Attempt to open the checkout URL in a browser
      stripeUrl(checkoutUrl);

    } catch (e) {
      debugPrint('Error creating checkout session: $e');
    }
  }



  Future<void> stripeUrl(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      // Try in-app browser
      await launchUrl(
        uri,
        mode: LaunchMode.inAppBrowserView,
      );
    } else {
      // Fallback to external browser
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        debugPrint('Could not launch Stripe URL');
        throw 'Could not launch $url';
      }
    }
  }


  getFreePlan() {
    return freePlan;
  }

  getStarterPlan() {
    return starterPlan;
  }

  getBookwormPlan() {
    return bookwormPlan;
  }
}
