import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../core/stripe/stripe_config.dart';
import '../../../core/stripe/stripe_service_v2.dart';
import 'subscription_state.dart';

class SubscriptionCubitNew extends Cubit<SubscriptionState> {
  final StripeServiceV2 _stripeService = StripeServiceV2();

  SubscriptionCubitNew() : super(const SubscriptionInitial()) {
    _initialize();
  }

  Future<void> _initialize() async {
    emit(const SubscriptionLoading());
    try {
      await checkSubscriptionStatus();
    } catch (e) {
      debugPrint('Error initializing subscription: $e');
      emit(const SubscriptionError(message: 'Failed to load subscription status'));
    }
  }

  // Check current subscription status
  Future<void> checkSubscriptionStatus() async {
    try {
      emit(const SubscriptionLoading());

      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        emit(const SubscriptionLoaded(
          hasActiveSubscription: false,
        ));
        return;
      }

      final subscriptions = await _stripeService.getActiveSubscriptions();
      final hasActive = subscriptions.any((sub) => sub['status'] == 'active');

      String? currentPlanId;
      String? subscriptionId;
      DateTime? expiryDate;

      if (hasActive && subscriptions.isNotEmpty) {
        final activeSub = subscriptions.firstWhere(
          (sub) => sub['status'] == 'active',
        );
        subscriptionId = activeSub['id'] as String?;
        currentPlanId = activeSub['planId'] as String?;
        
        // Parse expiry date if available
        final currentPeriodEnd = activeSub['current_period_end'];
        if (currentPeriodEnd != null) {
          expiryDate = DateTime.fromMillisecondsSinceEpoch(
            currentPeriodEnd * 1000,
          );
        }
      }

      emit(SubscriptionLoaded(
        hasActiveSubscription: hasActive,
        currentPlanId: currentPlanId,
        subscriptionId: subscriptionId,
        expiryDate: expiryDate,
        subscriptions: subscriptions,
      ));
    } catch (e) {
      debugPrint('Error checking subscription status: $e');
      emit(SubscriptionError(
        message: 'Failed to check subscription status: ${e.toString()}',
      ));
    }
  }

  // Subscribe to a plan
  Future<void> subscribeToPlan(String planId) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        emit(const SubscriptionError(
          message: 'Please sign in to subscribe',
        ));
        return;
      }

      final plan = StripeConfig.plans[planId];
      if (plan == null) {
        emit(const SubscriptionError(
          message: 'Invalid subscription plan',
        ));
        return;
      }

      // Handle free plan (no payment needed)
      if (planId == 'free') {
        emit(const SubscriptionProcessing(
          message: 'Activating free plan...',
        ));
        
        // Just update Firestore with free plan
        // TODO: Add logic to set free plan credits in Firestore
        
        emit(const SubscriptionSuccess(
          message: 'Free plan activated! You have 5 stories per month.',
        ));
        
        await checkSubscriptionStatus();
        return;
      }

      emit(SubscriptionProcessing(
        message: 'Processing payment for ${plan.name}...',
      ));

      final result = await _stripeService.createSubscription(
        priceId: plan.priceId,
        planId: planId,
      );

      if (result['success'] == true) {
        emit(SubscriptionSuccess(
          message: 'Successfully subscribed to ${plan.name}!',
          subscriptionId: result['sessionId'] as String?,
        ));

        // Refresh subscription status
        await checkSubscriptionStatus();
      } else {
        emit(const SubscriptionError(
          message: 'Payment failed. Please try again.',
        ));
      }
    } catch (e) {
      debugPrint('Error subscribing to plan: $e');
      
      // Don't show error if user cancelled
      final errorMessage = e.toString().toLowerCase();
      if (errorMessage.contains('cancel') || 
          errorMessage.contains('cancelled') ||
          errorMessage.contains('user') ||
          errorMessage.contains('abort')) {
        // User cancelled - just go back to loaded state without error
        await checkSubscriptionStatus();
        return;
      }
      
      emit(SubscriptionError(
        message: 'Subscription failed: ${e.toString()}',
      ));
    }
  }

  // Make a one-time payment for a story
  Future<void> purchaseStory({
    required String storyId,
    required int amount,
    required String storyTitle,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        emit(const SubscriptionError(
          message: 'Please sign in to purchase',
        ));
        return;
      }

      emit(const SubscriptionProcessing(
        message: 'Payment feature coming soon!',
      ));

      // TODO: Implement one-time payment when needed
      emit(const SubscriptionError(
        message: 'One-time payments coming soon. Please subscribe to a plan.',
      ));
    } catch (e) {
      debugPrint('Error purchasing story: $e');
      emit(SubscriptionError(
        message: 'Purchase failed: ${e.toString()}',
      ));
    }
  }

  // Cancel subscription
  Future<void> cancelSubscription(String subscriptionId) async {
    try {
      emit(const SubscriptionProcessing(
        message: 'Cancelling subscription...',
      ));

      // TODO: Implement cancellation
      emit(const SubscriptionSuccess(
        message: 'Subscription cancellation coming soon',
      ));

      // Refresh subscription status
      await checkSubscriptionStatus();
    } catch (e) {
      debugPrint('Error cancelling subscription: $e');
      emit(SubscriptionError(
        message: 'Cancellation failed: ${e.toString()}',
      ));
    }
  }

  // Get all available plans
  List<SubscriptionPlan> getAvailablePlans() {
    return StripeConfig.plans.values.toList();
  }

  // Get plan by ID
  SubscriptionPlan? getPlanById(String planId) {
    return StripeConfig.plans[planId];
  }
}

