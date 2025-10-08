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
  // Add your methods here
  Future<void> handleSubscription(
      String productId,
      ) async {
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
        'userId': user.uid, // Pass productId here
      });

      String checkoutUrl = results.data['url'];

      try {
        User? user = FirebaseAuth.instance.currentUser;
        if (user == null) {
          debugPrint('Error: User is not authenticated');
          return;
        }

        debugPrint('Paid story saved successfully!');
      } catch (e) {
        debugPrint('Error saving paid story: $e');
      }


    } catch (e) {
      debugPrint('Error creating checkout session: $e');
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
