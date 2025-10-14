import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'stripe_config.dart';

/// Stripe Service using Firebase Stripe Extension
/// This uses the existing Firestore Stripe Payments extension
class StripeServiceFirestore {
  static final StripeServiceFirestore _instance = StripeServiceFirestore._internal();
  factory StripeServiceFirestore() => _instance;
  StripeServiceFirestore._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Create a checkout session for subscription
  Future<void> createSubscriptionCheckout({
    required String priceId,
    required String planId,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      debugPrint('Creating checkout session for user: ${user.uid}');
      debugPrint('Price ID: $priceId, Plan ID: $planId');

      // Create checkout session document
      final docRef = await _firestore
          .collection('customers')
          .doc(user.uid)
          .collection('checkout_sessions')
          .add({
        'price': priceId,
        'success_url': 'https://yourdomain.com/success',
        'cancel_url': 'https://yourdomain.com/cancel',
        'mode': 'subscription',
        'metadata': {
          'planId': planId,
          'userId': user.uid,
        },
      });

      debugPrint('Checkout session created: ${docRef.id}');

      // Listen for the checkout session to get the URL
      docRef.snapshots().listen((snapshot) async {
        final data = snapshot.data();
        if (data != null) {
          final url = data['url'] as String?;
          final error = data['error'] as Map<String, dynamic>?;

          if (error != null) {
            debugPrint('Checkout session error: ${error['message']}');
            throw Exception(error['message']);
          }

          if (url != null) {
            debugPrint('Opening checkout URL: $url');
            // Open the Stripe checkout page
            await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
          }
        }
      });
    } catch (e) {
      debugPrint('Error creating checkout session: $e');
      rethrow;
    }
  }

  /// Create a one-time payment checkout
  Future<void> createOneTimePaymentCheckout({
    required int amount,
    required String description,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      debugPrint('Creating one-time payment checkout: $amount cents');

      // For one-time payments, you'll need to create a price in Stripe first
      // Or use the existing createCheckoutSession function
      
      // This is a placeholder - adjust based on your needs
      final docRef = await _firestore
          .collection('customers')
          .doc(user.uid)
          .collection('checkout_sessions')
          .add({
        'line_items': [
          {
            'price_data': {
              'currency': StripeConfig.currency,
              'product_data': {
                'name': description,
              },
              'unit_amount': amount,
            },
            'quantity': 1,
          },
        ],
        'mode': 'payment',
        'success_url': 'https://yourdomain.com/success',
        'cancel_url': 'https://yourdomain.com/cancel',
        'metadata': metadata ?? {},
      });

      // Listen for the checkout session URL
      docRef.snapshots().listen((snapshot) async {
        final data = snapshot.data();
        if (data != null) {
          final url = data['url'] as String?;
          if (url != null) {
            await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
          }
        }
      });
    } catch (e) {
      debugPrint('Error creating one-time payment: $e');
      rethrow;
    }
  }

  /// Get user's active subscriptions
  Future<List<Map<String, dynamic>>> getActiveSubscriptions() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        return [];
      }

      final snapshot = await _firestore
          .collection('customers')
          .doc(user.uid)
          .collection('subscriptions')
          .where('status', whereIn: ['active', 'trialing'])
          .get();

      return snapshot.docs.map((doc) {
        return {
          'id': doc.id,
          ...doc.data(),
        };
      }).toList();
    } catch (e) {
      debugPrint('Error getting subscriptions: $e');
      return [];
    }
  }

  /// Check if user has active subscription
  Future<bool> hasActiveSubscription() async {
    try {
      final subscriptions = await getActiveSubscriptions();
      return subscriptions.isNotEmpty;
    } catch (e) {
      debugPrint('Error checking subscription status: $e');
      return false;
    }
  }

  /// Cancel subscription (using portal link)
  Future<void> openCustomerPortal() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('User not authenticated');
      }

      // Create portal link document
      final docRef = await _firestore
          .collection('customers')
          .doc(user.uid)
          .collection('checkout_sessions')
          .add({
        'returnUrl': 'https://yourdomain.com/account',
      });

      // Listen for the portal URL
      docRef.snapshots().listen((snapshot) async {
        final data = snapshot.data();
        if (data != null) {
          final url = data['url'] as String?;
          if (url != null) {
            await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
          }
        }
      });
    } catch (e) {
      debugPrint('Error opening customer portal: $e');
      rethrow;
    }
  }
}

