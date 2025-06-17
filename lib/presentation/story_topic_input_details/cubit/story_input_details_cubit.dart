import 'dart:convert';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_openai/dart_openai.dart';
import 'package:diverse_dream/presentation/story_topic_input_details/cubit/story_input_details_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../../infrastructure/countStoriesFirebase.dart';
import '../../utils/config.dart';

class StoryInputDetailCubit extends Cubit<StoryInputDetailState> {
  final Map<String, dynamic>? characterDetails;
  StoryInputDetailCubit({this.characterDetails})
      : super(const StoryInputDetailState.initial()) {
    loadedState();
  }

  List<String> getTopics() {
    return topics;
  }

  List<String> getMotivationOptions() {
    return motivationOptions;
  }

  void loadingState() {
    emit(const StoryInputDetailState.loading());
  }

  Future<void> loadedState() async {
    try {
      // Load data asynchronously
      final storyCount = await countStoriesThisMonthFireBase();

      emit(StoryInputDetailState.loaded(storyCount));
    } catch (error) {
      // Emit an error state if anything goes wrong
      emit(StoryInputDetailState.error(error.toString()));
    }
  }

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

  List<String> motivationOptions = [
    '---',
    'Antiracism',
    'Building Confidence',
    'Celebrating Cultural Heritage',
    'Challenging Gender Norms',
    'Embracing Differences',
    'Gender Equality',
    'Multiculturalism',
    'Religious Harmony'
  ];

  Future<void> fetchCompletion(String promptText, String? selectedTopic,
      String? selectedMotivation, String selectedStoryLength) async {
    String? storyId;
    String completionResult =
        "Enter a prompt and press the button to get a response.";
    final name = characterDetails?['name'] ?? '';
    final loadedAge = characterDetails?['age'] ?? '';
    final loadedGender = characterDetails?['gender'] ?? '';
    final loadedSkinTone = characterDetails?['skinTone'] ?? '';
    final loadedHairStyle = characterDetails?['hairStyle'] ?? '';
    final loadedHairColor = characterDetails?['hairColor'] ?? '';
    final loadedEyeColor = characterDetails?['eyeColor'] ?? '';
    final loadedBodyType = characterDetails?['bodyType'] ?? '';
    emit(const StoryInputDetailState.loading());

    try {
      OpenAI.apiKey = globalApiKey;
      String prompt = promptText;

      Map<String, dynamic> storyDetails = {
        'prompt': promptText,
        'selectedTopic': selectedTopic ?? "",
        'selectedMotivation': selectedMotivation ?? "",
        'storyLength': selectedStoryLength,
      };

      // Generate a unique story ID
      var uuid = const Uuid();
      storyId = uuid.v4();

      int maxTokensSelected;
      switch (selectedStoryLength) {
        case 'Short':
          maxTokensSelected = 2000; // Short story length
          break;
        case 'Medium':
          maxTokensSelected = 3000; // Medium story length
          break;
        case 'Long':
          maxTokensSelected = 4000; // Long story length
          break;
        default:
          maxTokensSelected = 2000; // Default value
      }

      if (prompt == '---') {
        prompt = selectedTopic!;
      }

      if (selectedMotivation != '---') {
      } else {}
      final String characterDescription = [
        if (name.isNotEmpty) name,
        if (loadedAge.isNotEmpty) '$loadedAge years old',
        if (loadedSkinTone.isNotEmpty) '$loadedSkinTone skin',
        if (loadedGender.isNotEmpty) loadedGender,
      ].join(' ');

      final String hairDescription = [
        if (loadedHairColor.isNotEmpty) loadedHairColor,
        if (loadedHairStyle.isNotEmpty) loadedHairStyle,
      ].join(' ');

      final String orgiginaltextinput = """
Write a simple and enchanting children's story with a fairy tale feel. The language should align with the ${loadedAge.isNotEmpty ? loadedAge : 'appropriate'} age group and be easy for young children to understand, with a focus on descriptive, imaginative, and magical elements.

The story should feature the main character: ${characterDescription.isNotEmpty ? characterDescription : 'a child'}. The child has ${hairDescription.isNotEmpty ? '$hairDescription hair,' : ''} ${loadedEyeColor.isNotEmpty ? loadedEyeColor + ' eyes.' : ''} ${loadedBodyType.isNotEmpty ? 'The child has a $loadedBodyType body type.' : ''} The story's topic is '$prompt' and the theme of "$selectedTopic", and the following prompt should guide the story: this prompt be anti-sexist, anti-racist, anti-bias, don't describe irrelevant details about appearance.

Ensure that:
- Each part moves the story forward, introducing a new, gentle challenge or discovery.
- The story has a warm, gentle, and magical tone throughout.
- The story should have a motivation '$selectedMotivation', but it should be felt throughout the story, not directly in specific sentences.
- The story should not always have a monotonous tone; instead, there should be some action, sometimes the tension should be high and sometimes low. It should be an exciting story with ups and downs.
""";
// Ensure that:
// - Each part moves the story forward, introducing a new, gentle challenge or discovery.
// - The story has a warm, gentle, and magical tone throughout.
// - The story should have a motivation '$selectedMotivation', but it should be felt throughout the story, not directly in specific sentences
// - The story should not always have a monotonous tone, instead there should be some action, sometimes the tension should be high and sometimes low. It should be an exciting story with ups and downs.
// """;

      final userMessage = OpenAIChatCompletionChoiceMessageModel(
        content: [
          OpenAIChatCompletionChoiceMessageContentItemModel.text(
            orgiginaltextinput,
          ),
        ],
        role: OpenAIChatMessageRole.user,
      );

      final requestMessages = [userMessage];

      try {
        OpenAIChatCompletionModel chatCompletion =
            await OpenAI.instance.chat.create(
          model: "gpt-3.5-turbo-1106",
          messages: requestMessages,
          seed: 6,
          temperature: 0.2,
          maxTokens: maxTokensSelected,
        );

        completionResult =
            chatCompletion.choices.first.message.content?.first.text ??
                'Failed to get response';
        addCurrentDateToStoryDates();
      } catch (e) {
        completionResult = 'Failed to get response: $e';
      }

      completionResult = completionResult;

      final String imageCharacterDescription = [
        if (name.isNotEmpty) name,
        if (loadedAge.isNotEmpty) '$loadedAge years old',
        if (loadedSkinTone.isNotEmpty) '$loadedSkinTone skin',
        if (loadedGender.isNotEmpty) loadedGender,
      ].join(' ');

      final String imageHairDescription = [
        if (loadedHairColor.isNotEmpty) loadedHairColor,
        if (loadedHairStyle.isNotEmpty) loadedHairStyle,
      ].join(' ');

      final imagePrompt = """
    Create a digital painting using techniques that mimic traditional media like watercolor or colored pencils. Ensure a soft, textured aesthetic with visible but subtle brushwork, enhancing the handcrafted feel. Design characters with exaggerated, endearing features like large, expressive eyes and oversized heads. The human character should have a soft, round face and a joyful expression. Avoid sharp or aggressive features. Don't change this prompt. Keep every word or I'll fire you. Do not add text. Just image, no letters with the following prompt: $completionResult. Here are the main character details: ${imageCharacterDescription.isNotEmpty ? '$imageCharacterDescription.' : ''} The child has ${imageHairDescription.isNotEmpty ? '$imageHairDescription hair,' : ''} ${loadedEyeColor.isNotEmpty ? loadedEyeColor + ' eyes.' : ''} ${loadedBodyType.isNotEmpty ? 'The child has a $loadedBodyType body type.' : ''}
    """;

      final image = await OpenAI.instance.image.create(
          prompt: imagePrompt,
          n: 1,
          size: OpenAIImageSize.size1024,
          model: "dall-e-3",
          responseFormat: OpenAIImageResponseFormat.b64Json);

      String? base64Image = image.data[0].b64Json;

      // Handle the image data and save the story data to Firestore
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        String userId = user.uid;

        // Decode base64 image data
        Uint8List imageBytes = base64Decode(base64Image ?? "");

        // Upload image to Firebase Storage
        FirebaseStorage storage = FirebaseStorage.instance;
        Reference ref = storage.ref().child(
            'user_images/$userId/${DateTime.now().millisecondsSinceEpoch}.png');
        UploadTask uploadTask = ref.putData(
          imageBytes,
          SettableMetadata(contentType: 'image/png'),
        );

        try {
          // Wait for the upload to complete and get the download URL
          TaskSnapshot snapshot = await uploadTask;
          String downloadUrl = await snapshot.ref.getDownloadURL();

          // Prepare characterDetails map
          Map<String, dynamic> characterDetails = {
            'name': name,
            'age': loadedAge,
            'gender': loadedGender,
            'skinTone': loadedSkinTone,
            'hairStyle': loadedHairStyle,
            'hairColor': loadedHairColor,
            'eyeColor': loadedEyeColor,
            'bodyType': loadedBodyType,
            // 'superpowers': loadedSuperPowers ?? [],
          };

          characterDetails
              .removeWhere((key, value) => value == null || value == '');

          // Prepare the story data
          Map<String, dynamic> storyData = {
            'storyId': storyId, // Add the storyId
            'characterDetails': characterDetails,
            'storyDetails': storyDetails,
            'storyText': completionResult,
            'imageUrl': downloadUrl,
            'timestamp': FieldValue.serverTimestamp(),
            'status': 'pending_payment',
            'address': null, // Set initial status
          };

          Map<String, dynamic> paidStory = {
            'userId': userId, // Add the storyId
            'paymentIntent': null,
            'status': 'pending_payment',
            'address': null, // Set initial status
          };

          // Save the story data to Firestore using the storyId
          await FirebaseFirestore.instance
              .collection('users')
              .doc(userId)
              .collection('stories')
              .doc(storyId) // Use the generated storyId
              .set(storyData);

          await FirebaseFirestore.instance
              .collection('paid_stories')
              .doc(storyId)
              .set(paidStory);

          // StoryModel story = StoryModel(
          //   resultText: completionResult,
          //   base64Image: base64Image,
          //   storyId: storyId,
          // );

          // emit(StoryInputDetailState.success(story));
          // debugPrint('Story saved successfully.');

          // Navigate to the ResultScreen
        } catch (e) {
          emit(StoryInputDetailState.error('$e'));

          debugPrint('Error saving story: $e');
        }
      } else {
        debugPrint('No user is currently signed in.');
        // Handle unauthenticated state
      }
    } catch (e) {
      emit(StoryInputDetailState.error('$e'));
      completionResult = 'Error fetching result: $e';
    }
  }
}
