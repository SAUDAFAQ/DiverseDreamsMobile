import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<int> countStoriesThisMonthFireBase() async {
  try {
    // Ensure Firebase is initialized
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);

    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('User not logged in');
    }

    CollectionReference storiesCollection = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('stories');

    DateTime now = DateTime.now();
    DateTime startOfMonth = DateTime(now.year, now.month, 1);
    DateTime endOfMonth =
        DateTime(now.year, now.month + 1, 1).subtract(const Duration(days: 1));

    QuerySnapshot querySnapshot = await storiesCollection.get();
    int counter = 0;

    for (var doc in querySnapshot.docs) {
      // Cast doc.data() to Map<String, dynamic> to access 'containsKey'
      final data = doc.data() as Map<String, dynamic>?;
      if (data != null &&
          data.containsKey('timestamp') &&
          data['timestamp'] is Timestamp) {
        DateTime storyDate = (data['timestamp'] as Timestamp).toDate();

        if (storyDate
                .isAfter(startOfMonth.subtract(const Duration(seconds: 1))) &&
            storyDate.isBefore(endOfMonth.add(const Duration(seconds: 1)))) {
          counter++;
        }
      } else {
        debugPrint(
            "Document ${doc.id} does not contain a valid 'timestamp' field.");
      }
    }
    return counter;
  } catch (e) {
    debugPrint("Error in countStoriesThisMonthFireBase: $e");
    rethrow;
  }
}

Future<void> addCurrentDateToStoryDates() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  User? user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    throw Exception('User not logged in');
  }

  FirebaseFirestore.instance
      .collection('users')
      .doc(user.uid)
      .collection('stories');

  // Get the current date
  // try {
  //   await storiesCollection.doc(user.uid).set({
  //     'storyDates': FieldValue.arrayUnion([now])
  //   }, SetOptions(merge: true));
  // } catch (e) {
  //   if (e is FirebaseException) {
  //     print("Error adding date: ${e.message}, Details: ${e.plugin}");
  //   } else {
  //     print("Error adding date: $e");
  //   }
  // }
}

Future<void> createCheckoutSession() async {
  User? user = FirebaseAuth.instance.currentUser;
  if (user != null) {
    DocumentSnapshot stripeDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc('userid')
        .collection('StripeCustomer')
        .doc(user.uid)
        .get();

    if (stripeDoc.exists) {
      String? stripeCustomerId = stripeDoc.get('stripeId');

      if (stripeCustomerId != null) {
        final response = await http.post(
          Uri.parse(
              'https://us-central1-taleteller-26c37.cloudfunctions.net/createCheckoutSession'), // Use the Cloud Function URL
          headers: {
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'customer_id': stripeCustomerId,
            // Replace with your actual price ID
          }),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final checkoutUrl = data['url'];

          final Uri uri = Uri.parse(checkoutUrl);

          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          } else {
            throw 'Could not launch $checkoutUrl';
          }
        } else {
          throw Exception('Failed to create checkout session');
        }
      } else {
        throw Exception('Stripe customer ID not found');
      }
    } else {
      throw Exception('Stripe document does not exist');
    }
  } else {
    throw Exception('No user is signed in');
  }
}

Future<String> getSubscriptionStatus() async {
  // Get the current user
  User? user = FirebaseAuth.instance.currentUser;

  if (user != null) {
    try {
      // Navigate to the user's Stripe subscription document
      QuerySnapshot subscriptionSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc('userid')
          .collection('StripeCustomer')
          .doc(user.uid)
          .collection('subscriptions')
          .orderBy('created', descending: true)
          .limit(1)
          .get();

      if (subscriptionSnapshot.docs.isNotEmpty) {
        DocumentSnapshot doc = subscriptionSnapshot.docs.first;

        // Extract the subscription status
        String? status = doc.get('status');

        if (status != null) {
          return status;
        } else {
          debugPrint('Subscription status not found.');
          throw Exception('Subscription status not found for this user');
        }
      } else {
        throw Exception('No subscriptions found for this user');
      }
    } catch (e) {
      throw Exception('Error retrieving subscription status for this user');
    }
  } else {
    throw Exception('No user is signed in');
  }
}
