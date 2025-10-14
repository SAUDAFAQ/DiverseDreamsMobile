import 'package:cloud_functions/cloud_functions.dart';
import 'package:diverse_dream/core/stripe/stripe_config.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class StripeServiceV2 {
  static final StripeServiceV2 _instance = StripeServiceV2._internal();
  factory StripeServiceV2() => _instance;
  StripeServiceV2._internal();

  // Create a subscription using two-step process (Setup Intent + Subscription)
  Future<Map<String, dynamic>> createSubscription({
    required String priceId,
    required String planId,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      // Validate price ID format
      if (!priceId.startsWith('price_')) {
        throw Exception('Invalid price ID format');
      }

      // Step 1: Create setup intent to collect payment method
      final setupCallable = FirebaseFunctions.instance.httpsCallable(
        'createStripeSubscription',
      );

      final setupResult = await setupCallable.call({
        'priceId': priceId,
        'planId': planId,
        'userId': user.uid,
        'email': user.email,
      });

      final setupData = setupResult.data as Map<String, dynamic>;
      final setupIntentId = setupData['setupIntentId'] as String?;
      final clientSecret = setupData['clientSecret'] as String?;
      final ephemeralKey = setupData['ephemeralKey'] as String?;
      final customerId = setupData['customer'] as String?;

      if (clientSecret == null || clientSecret.isEmpty) {
        throw Exception('No setup intent client secret received from server.');
      }

      // Step 2: Present payment sheet to collect payment method
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          merchantDisplayName: StripeConfig.merchantDisplayName,
          customerId: customerId,
          customerEphemeralKeySecret: ephemeralKey,
          setupIntentClientSecret: clientSecret,
          style: ThemeMode.light,
          appearance: PaymentSheetAppearance(
            colors: PaymentSheetAppearanceColors(
              // primary: const Color(0xFF007AFF),
              // background: const Color(0xFFFFFFFF),
              // componentBackground: const Color(0xFFF2F2F7),
              // componentBorder: const Color(0xFFD1D1D6),
              // componentDivider: const Color(0xFFD1D1D6),
              // primaryText: const Color(0xFF000000),
              // secondaryText: const Color(0xFF3C3C43),
              // componentText: const Color(0xFF000000),
              // placeholderText: const Color(0xFF8E8E93),
            ),
            shapes: PaymentSheetShape(
              borderRadius: 12,
              borderWidth: 1,
            ),
            primaryButton: PaymentSheetPrimaryButtonAppearance(
              colors: PaymentSheetPrimaryButtonTheme(
                light: PaymentSheetPrimaryButtonThemeColors(
                  background: const Color(0xFF007AFF),
                  text: const Color(0xFFFFFFFF),
                  border: const Color(0xFF007AFF),
                ),
              ),
            ),
          ),
          billingDetailsCollectionConfiguration:
              const BillingDetailsCollectionConfiguration(
                name: CollectionMode.always,
                email: CollectionMode.always,
                phone: CollectionMode.never,
                address: AddressCollectionMode.never,
              ),
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      // Step 3: Create subscription with the collected payment method
      final subscriptionCallable = FirebaseFunctions.instance.httpsCallable(
        'createSubscriptionWithPaymentMethod',
      );

      final subscriptionResult = await subscriptionCallable.call({
        'setupIntentId': setupIntentId,
        'priceId': priceId,
        'planId': planId,
        'userId': user.uid,
        'email': user.email,
      });

      final subscriptionData = subscriptionResult.data as Map<String, dynamic>;
      final subscriptionId = subscriptionData['subscriptionId'] as String?;
      final success = subscriptionData['success'] as bool?;

      if (success == true && subscriptionId != null) {
        return {'success': true, 'subscriptionId': subscriptionId};
      } else {
        throw Exception('Subscription creation failed');
      }
    } on StripeException catch (e) {
      if (e.error.code == FailureCode.Canceled) {
        throw Exception('Payment cancelled by user');
      }
      throw Exception(
        'Payment failed: ${e.error.localizedMessage ?? e.error.message}',
      );
    } on FirebaseFunctionsException catch (e) {
      if (e.code == 'unauthenticated') {
        throw Exception('Please sign in to continue');
      } else if (e.code == 'unavailable') {
        throw Exception('Service temporarily unavailable');
      } else if (e.code == 'failed-precondition') {
        throw Exception('Subscription configuration error: ${e.message}');
      }
      throw Exception('Subscription failed: ${e.message ?? e.code}');
    } catch (e) {
      rethrow;
    }
  }

  // Get user's active subscriptions from Firestore
  Future<List<Map<String, dynamic>>> getActiveSubscriptions() async {
    try {
      // This would query Firestore for the user's subscriptions
      // For now, return empty list
      return [];
    } catch (e) {
      return [];
    }
  }

  // Check if user has active subscription
  Future<bool> hasActiveSubscription() async {
    try {
      final subscriptions = await getActiveSubscriptions();
      return subscriptions.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
