import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diverse_dream/presentation/story_archive/cubit/story_archive_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class StoryArchiveCubit extends Cubit<StoryArchiveState> {
  // static final List<Map<String, dynamic>> _initialStoryList = [
  //   {
  //     "address": null,
  //     "storyDetails": {},
  //     "storyId": "ba6fd466-a58a-4dae-bc31-f23779ee4db8",
  //     "characterDetails": {
  //       'name': 'John',
  //       'age': '3-5 years',
  //       'gender': 'Male'
  //     },
  //     "status": "pending_payment",
  //     "imageUrl": [
  //       'https://firebasestorage.googleapis.com/v0/b/taleteller-26c37.appspot.com/o/user_images%2FMDC6g7DTLVOJ7V9YaqoOVcESti03%2F1741861685733.png?alt=media&token=b90679d5-0f33-44bf-9f1d-1f318ee283da'
  //     ],
  //     "storyText": [],
  //     "timestamp": Timestamp(1741861705, 512000),
  //   },
  //   {
  //     "imageUrl": [
  //       'https://firebasestorage.googleapis.com/v0/b/taleteller-26c37.appspot.com/o/user_images%2FMDC6g7DTLVOJ7V9YaqoOVcESti03%2F1741861685733.png?alt=media&token=b90679d5-0f33-44bf-9f1d-1f318ee283da'
  //     ],
  //     "storyDetails": {},
  //     "address": null,
  //     "storyId": "cec2179b-e413-4e50-a6d4-64d0730a2a4f",
  //     "characterDetails": {
  //       'name': 'John',
  //       'age': '3-5 years',
  //       'gender': 'Male'
  //     },
  //     "status": "pending_payment",
  //     "timestamp": Timestamp(1741804892, 803000),
  //     "storyText": [],
  //   },
  //   {
  //     "imageUrl": [
  //       'https://firebasestorage.googleapis.com/v0/b/taleteller-26c37.appspot.com/o/user_images%2FMDC6g7DTLVOJ7V9YaqoOVcESti03%2F1741861685733.png?alt=media&token=b90679d5-0f33-44bf-9f1d-1f318ee283da'
  //     ],
  //     "storyDetails": {},
  //     "address": null,
  //     "storyId": "cec2179b-e413-4e50-a6d4-64d0730a2a4f",
  //     "characterDetails": {
  //       'name': 'John',
  //       'age': '3-5 years',
  //       'gender': 'Male'
  //     },
  //     "status": "pending_payment",
  //     "timestamp": Timestamp(1741804892, 803000),
  //     "storyText": [],
  //   },
  // ];

  // List<Map<String, dynamic>> storyList = _initialStoryList;

  StoryArchiveCubit() : super(const StoryArchiveState.loading());

  // Fetch stories from Firestore
  Future<void> fetchStories() async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    // Get current user details
    // Static User? get currentUser => _auth.currentUser;

    try {
      final user = auth.currentUser;
      if (user == null) {
        emit(const StoryArchiveState.unauthenticated());
        return;
      }

      final storiesSnapshot = await firestore
          .collection('users')
          .doc(user.uid)
          .collection('stories')
          .orderBy('timestamp', descending: true)
          .get();

      final stories = storiesSnapshot.docs.map((doc) => doc.data()).toList();

      emit(StoryArchiveState.loaded(stories));
    } catch (error) {
      emit(StoryArchiveState.error(error.toString()));
    }
  }

  List<String> getMergedParagraphs(List<String> paragraphs) {
    List<String> mergedParagraphs = [];
    for (int i = 0; i < paragraphs.length; i += 3) {
      String mergedPara = paragraphs[i];

      if (i + 1 < paragraphs.length) {
        // Check if the next paragraph starts with a space
        if (!paragraphs[i + 1].startsWith(' ')) {
          mergedPara += ' '; // Add a space if it doesn't
        }
        mergedPara += paragraphs[i + 1];
      }

      if (i + 2 < paragraphs.length) {
        // Check if the next paragraph starts with a space
        if (!paragraphs[i + 2].startsWith(' ')) {
          mergedPara += ' '; // Add a space if it doesn't
        }
        mergedPara += paragraphs[i + 2];
      }

      mergedParagraphs.add(mergedPara);
    }
    return mergedParagraphs;
  }

    Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
    } catch (e) {
      emit(const StoryArchiveState.error(
          'Error signing out. Please try again later.'));
    }
  }

  void saveFeedbackAndRating(String feedback, int rating) {
    try {
      final DateTime dateTime = DateTime.now();
      final String feedbackId = '${dateTime.millisecondsSinceEpoch}_${Random().nextInt(10000) + 1}';
      final userId = FirebaseAuth.instance.currentUser?.uid;
      final feedbackRef =
      FirebaseFirestore.instance.collection('general_feedbacks').doc(feedbackId);
      feedbackRef.set({
        'feedbackText': feedback,
        'feedbackRating': rating,
        'userId': userId,
        'timestamp': dateTime,
      });
      debugPrint('Feedback and rating saved successfully');
    } catch (e) {
      debugPrint('Error saving feedback and rating: $e');
    }
  }

  // Delete a story from Firebase
  Future<void> deleteStory(String storyId) async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      final user = auth.currentUser;
      if (user == null) {
        emit(const StoryArchiveState.unauthenticated());
        return;
      }

      // Delete the story document
      await firestore
          .collection('users')
          .doc(user.uid)
          .collection('stories')
          .where('storyId', isEqualTo: storyId)
          .get()
          .then((snapshot) {
        for (var doc in snapshot.docs) {
          doc.reference.delete();
        }
      });

      // Refresh the stories list
      await fetchStories();
    } catch (error) {
      debugPrint('Error deleting story: $error');
      emit(StoryArchiveState.error('Failed to delete story: ${error.toString()}'));
    }
  }

}
