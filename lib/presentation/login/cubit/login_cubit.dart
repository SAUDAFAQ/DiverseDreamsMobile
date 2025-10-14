import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../widget/email_verification.dart';
import '../../utils/validation/email_validation.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final BuildContext context;

  LoginCubit(this.context) : super(const LoginState.initial());

  Future<void> loginWithEmailPassword(String email, String password) async {
    emit(const LoginState.loading());

    try {
      final result = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      final user = result.user;
      if (user != null) {
        if (user.email == "admin@gmail.com") {
          emit(const LoginState.success('/orders', false));

          return;
        }
        emit(const LoginState.success('/story-creation-information', false));

        ///TODO: Uncomment this when we have email verification
        // if (!user.emailVerified) {
        //   await user.sendEmailVerification();
        //   showVerificationPopup(email);
        //   monitorEmailVerification();
        // } else {
        //   emit(const LoginState.success());
        // }
      } else {
        emit(const LoginState.error("User not found"));
      }
    } on FirebaseAuthException catch (e) {
      emit(LoginState.error("Login failed: ${e.message}"));
      _showErrorDialog("Login failed: ${e.message}");
    }
  }

  Future<void> signup(String email, String password) async {
    // emit(const LoginState.loading());

    try {
      final emailError = Validation.validateEmail(email);
      final passwordError = Validation.validatePassword(password);

      if (emailError != null) {
        emit(LoginState.error(emailError));
        return;
      }

      if (passwordError != null) {
        emit(LoginState.error(passwordError));
        return;
      }

      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = userCredential.user;

      if (user != null) {
        final userId = user.uid;
        final subscriptionData = {
          'subscriptionType': 'free',
          'credits': 3,
          'status': 'inactive',
          'customerId': '',
          'productId': '',
        };

        await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .set({'subscription': subscriptionData}, SetOptions(merge: true));

        emit(const LoginState.success('/story-creation-information', true));

        ///TODO: Uncomment this when we have email verification
        // await user.sendEmailVerification();
        // showVerificationPopup(email);
        // await _monitorEmailVerification(user);
      }
    } on FirebaseAuthException catch (e) {
      emit(LoginState.error(_mapFirebaseErrorToMessage(e)));
    }
  }

  void showVerificationPopup(String email) {
    showDialog(
      context: context,
      builder: (context) => EmailVerificationPopup(
        email: email,
        onClose: () => Navigator.of(context).pop(),
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Login Error'),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }



  Future<void> monitorEmailVerification() async {
    try {
      User? user = _auth.currentUser;

      if (user == null) {
        emit(const LoginState.error("No user found."));
        return;
      }

      bool isVerified = false;

      while (!isVerified) {
        await Future.delayed(const Duration(seconds: 2));
        await user!.reload();
        user = _auth.currentUser;

        isVerified = user?.emailVerified ?? false;
      }

      emit(const LoginState.success('/story-creation-information', false));
    } catch (e) {
      emit(const LoginState.error(
          "An error occurred while monitoring email verification."));
    }
  }

  Path drawStar(Size size) {
    // Method to convert degrees to radians
    double degToRad(double deg) => deg * (pi / 180.0);

    const numberOfPoints = 5;
    final halfWidth = size.width / 2;
    final externalRadius = halfWidth;
    final internalRadius = halfWidth / 2.5;
    final degreesPerStep = degToRad(360 / numberOfPoints);
    final halfDegreesPerStep = degreesPerStep / 2;
    final path = Path();
    final fullAngle = degToRad(360);
    path.moveTo(size.width, halfWidth);

    for (double step = 0; step < fullAngle; step += degreesPerStep) {
      path.lineTo(halfWidth + externalRadius * cos(step),
          halfWidth + externalRadius * sin(step));
      path.lineTo(halfWidth + internalRadius * cos(step + halfDegreesPerStep),
          halfWidth + internalRadius * sin(step + halfDegreesPerStep));
    }
    path.close();
    return path;
  }

  Future<void> signInWithGoogle() async {
    emit(const LoginState.loading());

    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        // The user canceled the sign-in
        emit(const LoginState.error('Google Sign-In canceled.'));
        return;
      }

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;
      final String? accessToken = googleAuth.accessToken;
      final String? idToken = googleAuth.idToken;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: accessToken,
        idToken: idToken,
      );

      final UserCredential userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);
      final User? user = userCredential.user;

      if (user != null) {
        final String userId = user.uid;

        final DocumentSnapshot userDoc =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();

        if (userDoc.exists) {
          emit(const LoginState.success('/story-creation-information', false));
        } else {
          final Map<String, dynamic> subscriptionData = {
            'subscriptionType': 'free',
            'credits': 3,
            'status': 'inactive',
            'customerId': '',
            'productId': '',
          };

          await FirebaseFirestore.instance
              .collection('users')
              .doc(userId)
              .set({'subscription': subscriptionData}, SetOptions(merge: true));

          emit(const LoginState.success('/story-creation-information', true));
        }
      }
    } on FirebaseAuthException catch (e) {
      emit(LoginState.error("Google Sign-In failed: ${e.message}"));
      _showErrorDialog( "Google Sign-In failed: ${e.message}");
    } catch (e) {
      emit(const LoginState.error("An unexpected error occurred."));
      _showErrorDialog( "An unexpected error occurred: ${e.toString()}");
    }
  }



  String _mapFirebaseErrorToMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'An account already exists for that email.';
      case 'invalid-email':
        return 'The email address is not valid.';
      default:
        return 'An unknown error occurred.';
    }
  }
}
