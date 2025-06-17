import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:diverse_dream/presentation/story_creation_information/cubit/story_creation_information_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

import '../../../constant/app_images.dart';
import '../../../infrastructure/firebase_options.dart';
import '../../../model/model_story.dart';
import '../../data/services/openAiServices.dart';
import '../../utils/config.dart';
import '../../utils/validation/banned_charachters.dart';

class StoryCreationInformationCubit
    extends Cubit<StoryCreationInformationState> {
  final Map<String, dynamic>? characterDetails;
  final String userJourneyType;

  StoryCreationInformationCubit({
    this.characterDetails,
    required this.userJourneyType,
  }) : super(const StoryCreationInformationState.loading()) {
    loadInitialState();
  }

  void loadInitialState() async {
    // emit(const StoryCreationInformationState.loading());
    int credits = await fetchUserCredits();
    emit(StoryCreationInformationState.initial(credits));
  }

  List<String> getTopics() {
    return topics;
  }

  List<String> getMotivationOptions() {
    return motivationOptions;
  }

  List<String> getBodyTypeOptions() {
    return bodyTypeOptions;
  }

  List<String> getSuperPowers() {
    return superpowerOptions;
  }

  Map<Color, String> getHairColors() {
    return hairColorsMap;
  }

  Map<Color, String> getEyeColors() {
    return eyeColorsMap;
  }

  List<Color> getColors() {
    return colors;
  }

  List<String> getSkinColors() {
    return skinColors;
  }

  List<String> getTopicsOption() {
    return topicsOption;
  }

  Map<String, String> getFlagPaths() {
    return flagPaths;
  }

  Map<String, String> getHairStyleOptions() {
    return hairStyleOptions;
  }

  final Map<String, String> flagPaths = {
    'en': AppImages.englishFlag,
    'de': AppImages.germanFlag,
    'tr': AppImages.turkishFlag,
  };

  List<String> topicsOption = [
    'None',
    'Adventure',
    'Animal Loving',
    'Comedy',
    'Educational',
    'Friendship',
    'Inspirational',
    'Science Fiction',
    'Space Exploration',
    'Sports'
  ];

  List<String> motivationOptions = [
    'None',
    'Antiracism',
    'Building Confidence',
    'Celebrating Cultural Heritage',
    'Challenging Gender Norms',
    'Embracing Differences',
    'Gender Equality',
    'Multiculturalism',
    'Religious Harmony'
  ];

  final List<Color> colors = [
    const Color(0xFFFFE0CC), // Example light skin tone
    const Color(0xFFD2A679),
    const Color(0xFFB7773E),
    const Color(0xFF995A2A),
    const Color(0xFF3B1E1A),
  ];

  final List<String> skinColors = [
    // 'Pale Peach – Light, warm, and soft tone with a peachy tint.',
    // 'Sand Beige – Muted, earthy beige with a hint of tan.',
    // 'Golden Ochre – Rich and warm, leaning toward a golden-brown hue.',
    // 'Rust Brown – Deep, warm brown resembling the color of rust.',
    // 'Dark Cocoa – Very dark brown with chocolate-like depth.'
    'Fair',
    'Light',
    'Medium Brown',
    'Espresso',
    'Deep Chocolate'
  ];
  // Hair Colors
  final Map<Color, String> hairColorsMap = {
    const Color(0xFF000000): 'Black',
    const Color(0xFF8B5A4A): 'Brown',
    const Color(0xFFFFF176): 'Blonde',
    const Color(0xFFFF6F61): 'Red',
    const Color(0xFFD3D3D3): 'Gray',
  };

  final Map<String, String> hairStyleOptions = {
    AppImages.straightHairIcon: 'Straight Hair',
    AppImages.wavyHairIcon: 'Wavy Hair',
    AppImages.curlHairIcon: 'Curly Hair',
  };

// Eye Colors
  final Map<Color, String> eyeColorsMap = {
    const Color(0xFF8B5A4A): 'Brown',
    const Color(0xFFADD8E6): 'Blue',
    const Color(0xFF88BF69): 'Hazel Green',
    const Color(0xFFB3A352): 'Green',
    const Color(0xFFD3D3D3): 'Gray',
  };

  final List<String> bodyTypeOptions = [
    'None',
    'Slim',
    'Average Build',
    'Chubby',
    'Athletic',
    'Small',
    'Other'
  ];

  final List<String> superpowerOptions = [
    'None',
    'Hearing impairments',
    'Visual impairments',
    'Users of prosthetics and adaptive devices like wheelchairs',
    'Neurodiverse minds e.g. ADHD, anxiety, Autism spectrum disorder, Down syndrome',
    'Speech delay',
    'Cultural or Religious Practices e.g. specific dress codes, dietary restrictions',
    'LGBTQ parents',
  ];
  List<String> topics = [
    '---',
    'Adventure',
    'Animal Stories',
    'Comedy',
    'Educational',
    'Friendship Stories',
    'Inspirational',
    'Science Fiction',
    'Space Exploration',
    'Sports Stories'
  ];

  Future<void> handlePrintStory(
    String productId, {
    required String name,
    required String age,
    required String gender,
    required String skinTone,
    required String hairStyle,
    required String hairColor,
    required String eyeColor,
    required String bodyType,
    required String storyIdea,
    required String storyTitle,
    required String superpower,
    required String language,
    required String extraDetails,
    required String interestHobbies,
  }) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      debugPrint('User not authenticated');
      return;
    }

    try {
      emit(const StoryCreationInformationState.loading());
      HttpsCallable callable =
          FirebaseFunctions.instance.httpsCallable('createCheckoutSession');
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

        String userId = user.uid;

        // Create the paidStory map
        Map<String, dynamic> paidStory = {
          'userId': userId,
          'paymentIntent': null,
          'status': 'pending_payment',
          'address': null,
          'name': name,
          'age': age,
          'gender': gender,
          'skinTone': skinTone,
          'hairStyle': hairStyle,
          'hairColor': hairColor,
          'eyeColor': eyeColor,
          'bodyType': bodyType,
          'superpowers': superpower,
          'storyIdea': storyIdea,
          'storyTitle': storyTitle,
          'language': language,
          'delivered': false,
          'createdAt': FieldValue.serverTimestamp(), // Add a timestamp
          'extraDetails': extraDetails,
          'interestHobbies': interestHobbies,
        };

        // Save the paidStory to Firestore
        await FirebaseFirestore.instance
            .collection('print_stories')
            .doc(results.data['sessionId'])
            .set(paidStory);

        int credits = await fetchUserCredits();

        emit(StoryCreationInformationState.initial(credits));

        debugPrint('Paid story saved successfully!');
      } catch (e) {
        debugPrint('Error saving paid story: $e');
      }

    } catch (e) {
      debugPrint('Error creating checkout session: $e');
    }
  }

  Future<void> handleSubscription(
    String productId, {
    required String name,
    required String age,
    required String gender,
    required String skinTone,
    required String hairStyle,
    required String hairColor,
    required String eyeColor,
    required String bodyType,
    required String storyIdea,
    required String storyTitle,
    required String superpower,
    required String language,
    required String extraDetails,
    required String interestHobbies,
  }) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      debugPrint('User not authenticated');
      return;
    }

    try {
      emit(const StoryCreationInformationState.loading());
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

        String userId = user.uid;

        // Create the paidStory map
        Map<String, dynamic> paidStory = {
          'userId': userId,
          'paymentIntent': null,
          'status': 'pending_payment',
          'address': null,
          'name': name,
          'age': age,
          'gender': gender,
          'skinTone': skinTone,
          'hairStyle': hairStyle,
          'hairColor': hairColor,
          'eyeColor': eyeColor,
          'bodyType': bodyType,
          'superpowers': superpower,
          'storyIdea': storyIdea,
          'storyTitle': storyTitle,
          'language': language,
          'delivered': false,
          'createdAt': FieldValue.serverTimestamp(), // Add a timestamp
          'extraDetails': extraDetails,
          'interestHobbies': interestHobbies,
        };

        // Save the paidStory to Firestore
        await FirebaseFirestore.instance
            .collection('print_stories')
            .doc(results.data['sessionId'])
            .set(paidStory);

        int credits = await fetchUserCredits();
        emit(StoryCreationInformationState.initial(credits));

        debugPrint('Paid story saved successfully!');
      } catch (e) {
        debugPrint('Error saving paid story: $e');
      }
    } catch (e) {
      debugPrint('Error creating checkout session: $e');
    }
  }

  Future<void> updateStory() async {
    try {
      final result = await FirebaseFirestore.instance
          // .collection('users')
          // .doc('oSGMUYDsDZPK4zZ1cMNVNgxTMu72')
          .collection('print_stories')
          .get();

      debugPrint('Document successfully updated! Count: ${result.docs.length}');
      for (var doc in result.docs) {
        debugPrint('doc: ${doc.id}');
      }
    } catch (e) {
      debugPrint('Failed to update document: $e');
    }
  }

  Future<void> savePaidStory({
    required String name,
    required int age,
    required String gender,
    required String skinTone,
    required String hairStyle,
    required String hairColor,
    required String eyeColor,
    required String bodyType,
    required String superpower,
  }) async {
    try {
      emit(const StoryCreationInformationState.loading());
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        debugPrint('Error: User is not authenticated');
        return;
      }

      String userId = user.uid;

      // Create the paidStory map
      Map<String, dynamic> paidStory = {
        'userId': userId,
        'paymentIntent': null,
        'status': 'pending_payment',
        'address': null,
        'name': name,
        'age': age,
        'gender': gender,
        'skinTone': skinTone,
        'hairStyle': hairStyle,
        'hairColor': hairColor,
        'eyeColor': eyeColor,
        'bodyType': bodyType,
        'superpowers': superpower,
        'createdAt': FieldValue.serverTimestamp(), // Add a timestamp
      };

      // Save the paidStory to Firestore
      await FirebaseFirestore.instance
          .collection('paid_stories')
          .doc(userId)
          .set(paidStory);

      int credits = await fetchUserCredits();
      emit(StoryCreationInformationState.initial(credits));

      debugPrint('Paid story saved successfully!');
    } catch (e) {
      debugPrint('Error saving paid story: $e');
    }
  }

  Future<void> addCurrentDateToStoryDates() async {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('User not logged in');
    }

    FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('stories');
  }

  Future<void> generateStory(
      String characterName,
      String characterAge,
      String characterGender,
      String characterSkinTone,
      String characterBodyType,
      String hairStyle,
      String hairColor,
      String eyeColor,
      String extraDetails,
      String uniqueTrait,
      String selectedTopic,
      String childInterestsLine,
      String storyAbout,
      String storyLanguage) async {
    emit(const StoryCreationInformationState.generating());

    try {
      final openAI = OpenAIService(apiKey: openApiKey);

      var uuid = const Uuid();
      String storyId = uuid.v4();
      String userId = FirebaseAuth.instance.currentUser!.uid;

      final name = characterName == '' ? "Alexa" : characterName;
      final ageGroup = characterAge == '' ? "3-5 years" : characterAge;
      final gender = characterGender == '' ? "girl" : characterGender;
      final skinTone = characterSkinTone == '' ? "fair" : characterSkinTone;
      final hairLength = gender == "girl" ? "long" : "medium";
      final bodyType = characterBodyType == '' ? "average" : characterBodyType;
      String topicLine =
          "The story should subtly incorporate the theme of $selectedTopic.";
      final storyLength = characterAge == "0-2 years"
          ? '50 to 60 words'
          : characterAge == "3-5 years"
              ? '80 to 120 words'
              : '120 to 180 words';
      final languageSimplification = characterAge == "0-2 years"
          ? 'Please use a very short sentence, simplified language for 2 years child and you can use the repetition, rhtymes, and rhymes, '
          : characterAge == "3-5 years"
              ? ' Please use a simplified language for 4 years child. Use very short, clear sentences, and a balance of simple vocabulary with a bit of new vocabulary to learn.'
              : 'Please use a simplified language for 6-8 years child. Use very short, clear sentences, and a balance of simple vocabulary with a bit of new vocabulary to learn.';
      final selectedLanguage = {
            '': 'English',
            'en': 'English',
            'de': 'German',
            'tr': 'Turkish',
          }[storyLanguage] ??
          'English'; // Optimized language selection
      String promptText =
          """Create a children's short story in $selectedLanguage language. The story should have strictly not more than  $storyLength. You do not need to provide parts as Part1, Part2 etc. Only paragraphs!
            The main character is : {$name, a $ageGroup old, $gender with $skinTone tone skin, $bodyType build, $hairStyle $hairLength $hairColor hair, and $eyeColor eyes.} $extraDetails. $uniqueTrait.
            $childInterestsLine. $storyAbout. $topicLine
              
                The story should be very short and simple. Use short senetences and simple vocabulary for the story.
                The story must be exactly 14 paragraphs long. Each paragraph represents one part of the story. Do not generate more or fewer than 14 paragraphs.
                Ensure the story is enjoyable, relatable, and subtly educational.
                Ensure the story has a gentle conflict. Introduce a simple problem/quest/challenge that the character need to solve.
                Ensure that every input I provided here should not be overtly stated! They do not need to be in each paragraph. The story should be natural and authentic like human-generated, not forced or overly moralistic.
                Please ensure that the story's world and characters are naturally inclusive and diverse without making this the central theme.
                The story should not have more than 1 characters.
                Please make sure the story is appropriate for the $ageGroup age group.
                The story should not discus about the visual details of the character inside paragraphs
                
                
                  Please Take care of the following this while generating the story:

                1. Language Simplification: $languageSimplification. Ensure the story remains engaging and age-appropriate without losing its meaning or charm.
                
                2. Bias Detection and Correction: Check the story for any kind of biases, including but not limited to:
                  - Gender stereotypes
                  - Racial or cultural insensitivity
                  - Ableism
                  - Socioeconomic bias
                  - Other forms of prejudice or exclusion
                  
                  Revise any biased language or concepts to make the story more inclusive, respectful, and unbiased.

                3. General Improvements: If there are opportunities to improve the flow, structure, or clarity of the story while maintaining its intended message, please suggest or implement these changes.
                4. Failure to follow the 14-part rule is unacceptable. Ensure there are precisely 14 paragraphs, no more, no less.
                5. In the result, dont show that changes you made and dont start the story with any sentence like 'Here is the story' or something like that, just directly start the story. just only return the review story paragraphs like the way i provide the story.""";

      String story = await openAI.generateStory(promptText: promptText);
      if (story.isEmpty) {
        emit(const StoryCreationInformationState.error(
            'Failed to generate story.'));
        return;
      }

      // Combine review and detail extraction into a single async call
      // String reviewStory = await openAI.reviewStory(story);
      String mainCharacterDescription =
          "$name, a $ageGroup old, $gender with $skinTone tone skin, "
          "$bodyType build, $hairStyle $hairColor hair, and $eyeColor eyes. and $extraDetails.";

      final details = await openAI.extractDetailsWithGPT(
        story: story,
        mainCharacterDetails: mainCharacterDescription,
      );

      List<String> paragraphs = story.split('\n\n');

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

      List<String> audiosUri = [];
      List<Future<String>> uploadTasks = []; // List to hold upload futures

      for (var paragraph in mergedParagraphs) {
        final bytes =
            await openAI.generateAndPlayTTS(paragraph, storyLanguage, ageGroup);
        if (bytes != null) {
          // Prepare the upload task
          String audioFilePath =
              'audios/${DateTime.now().millisecondsSinceEpoch}.mp3';
          UploadTask uploadTask =
              FirebaseStorage.instance.ref(audioFilePath).putData(bytes);

          // Add the future to the list
          uploadTasks.add(
              uploadTask.then((snapshot) => snapshot.ref.getDownloadURL()));
        }
      }

      // Wait for all uploads to complete
      audiosUri = await Future.wait(uploadTasks); // Get all URLs

      // Await the details extraction while generating summaries
      List<String> paragraphsList =
          await openAI.generateSummariesAndVisualDetails(
        mergedParagraphs,
        details,
      );
      // String details = await detailsFuture; // Await the details extraction

      // Generate images for paragraphs in parallel
      List<String> images = await openAI.generateImagesForParagraphs(
        paragraphs: paragraphsList,
        extractedDetails: details,
      );

      // Save the story data to Firestore
      Map<String, dynamic> storyData = {
        'storyId': storyId,
        'characterDetails': {
          'name': name,
          'age': ageGroup,
          'gender': gender,
          'skinTone': skinTone,
          'hairStyle': hairStyle,
          'hairColor': hairColor,
          'eyeColor': eyeColor,
          'bodyType': bodyType,
          'uniqueTrait': uniqueTrait,
        },
        'storyDetails': {
          'selectedTopic': selectedTopic,
          'childInterests': childInterestsLine,
          'storyAbout': storyAbout,
          'storyLanguage': storyLanguage,
          'extraDetails': extraDetails,
        },
        'storyText': paragraphs,
        'imageUrl': images,
        'audioUrl': audiosUri,
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'pending_payment',
        'address': null,
      };

      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('stories')
          .doc(storyId)
          .set(storyData);

      // Update user credits
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();
      int currentCredits = userDoc['subscription']['credits'];
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .update({'subscription.credits': currentCredits - 1});

      emit(
        StoryCreationInformationState.success(
          StoryModel(
            resultText: mergedParagraphs,
            imageList: images,
            audioList: audiosUri,
            storyId: storyId,
          ),
        ),
      );
      debugPrint('Story saved successfully.');
    } catch (e) {
      debugPrint('Error: $e');
      emit(const StoryCreationInformationState.error(
          'An unexpected error occurred.'));
    }
  }

  /// Fetches the number of credits for the current user from Firebase.
  Future<int> fetchUserCredits() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      String userId = user!.uid;

      final userRef =
          FirebaseFirestore.instance.collection('users').doc(userId);
      final userDoc = await userRef.get();

      if (userDoc.exists) {
        // Access credits under subscription
        final currentCredits = userDoc.get('subscription.credits') ??
            0; // Default to 0 if not found
        return currentCredits;
      } else {
        throw Exception('User document does not exist.');
      }
    } catch (e) {
      emit(const StoryCreationInformationState.error(
          'Failed to fetch credits.'));
      throw Exception('Failed to fetch credits: $e');
    }
  }

  String? containsBannedCharacter(String userInput) {
    final bannedCharacterName = BannedCharacters.isBannedAdvanced(userInput);
    if (bannedCharacterName != null) {
      return bannedCharacterName;
    }
    return null;
  }
}
