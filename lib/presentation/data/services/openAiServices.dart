import 'dart:async';
import 'dart:convert';
import 'package:dart_openai/dart_openai.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../utils/config.dart';

class OpenAIService {
  static final OpenAIService _instance = OpenAIService._internal();
  String _apiKey = ''; // Default value to prevent LateInitializationError
  String _sessionStyleTemplate = "";
  final String azureApiKey =
      azureOpenAiKey; // Default value to prevent LateInitializationError
  final String _azureEndpoint = azureOpenAiEndpoint;
  // final String _apiVersion = "2025-01-01-preview";

  OpenAIService._internal();

  factory OpenAIService({required String apiKey}) {
    if (_instance._apiKey.isEmpty) {
      _instance._apiKey = apiKey;
    }
    return _instance;
  }

  static OpenAIService get instance {
    if (_instance._apiKey.isEmpty) {
      throw Exception(
          'You must set the API key before accessing the instance of this class.');
    }
    return _instance;
  }

  Future<String> generateStory({
    required String promptText,
  }) async {
    String completionResult =
        "Enter a prompt and press the button to get a response.";

    final userMessage = OpenAIChatCompletionChoiceMessageModel(
      content: [
        OpenAIChatCompletionChoiceMessageContentItemModel.text(
          promptText,
        ),
      ],
      role: OpenAIChatMessageRole.user,
    );

    final requestMessages = [userMessage];

    try {
      OpenAI.apiKey = _apiKey;
      OpenAIChatCompletionModel chatCompletion =
          await OpenAI.instance.chat.create(
        model: "gpt-4o",
        messages: requestMessages,
        // temperature: 0.2,
        // maxTokens: 4000,
      );

      completionResult =
          chatCompletion.choices.first.message.content?.first.text ??
              'Failed to get response';
    } catch (e) {
      completionResult = 'Failed to get response: $e';
    }

    completionResult = completionResult;
    debugPrint('completionResult: $completionResult');

    return completionResult;
  }

  Future<String> extractDetailsWithGPT({
    required String story,
    required String mainCharacterDetails,
  }) async {
    String completionResult =
        "Enter a prompt and press the button to get a response.";
    String textInput = """
                Your task is to extract important visual details from the following children's story. These details will be used for creating image prompts in DALL-E, so focus on vivid and specific descriptions.
                Key instructions:
                - Start by preserving the main character's given details: $mainCharacterDetails. 
                - You cannot change the key traits (e.g., hair color, hair style, eye color, gender, age group), but you can add more descriptive simple elements.
                - Identify any other characters and describe their appearance and relevant features with enough detail to create a visual image.
                - Focus on elements like facial features, clothing designs, expressions, accessories, and any unique characteristics that can make the characters visually distinctive.
                
                 These visual details should be sample enough no need to mention complex designs in clothing. It is hard to have the consistency when there is complex design.
                
                Skin tone should be one of those 5: Fair, Light, Medium Brown, Tan, Deep Chocolate

                Hair Style should be one of those 3 and it should be consistent with the previous paragraphs: Straight, Curly, Wavy in short or long length. Also make hair style consistent with the previous paragraphs.

                The main charachter has exaggerated features, such as a large expressive eyes, large and friendly face, and soft, joyful expressions.
                
                Do not add any additional visual elements or in a super basic level like 1-2 main items and with simple visual details.
                
                There should not be more than 1 characters. Also, The character is alone in the scene.
                
                Here is the story:
                $story
                
                Now, provide:
                1. A list of all characters with short descriptions, focusing on their appearance, clothing, and key features for image generation. You must have the skin tone, gender, age group, eye color, hair color, hair style, and cloth's color information. If they are not in the story generate them. Do not make it so long.
                2. The format does not need to be a list. It can be a simple sentence or two for each character.""";

    final userMessage = OpenAIChatCompletionChoiceMessageModel(
      content: [
        OpenAIChatCompletionChoiceMessageContentItemModel.text(
          textInput,
        ),
      ],
      role: OpenAIChatMessageRole.user,
    );

    final requestMessages = [userMessage];
    try {
      OpenAI.apiKey = _apiKey;
      OpenAIChatCompletionModel chatCompletion =
          await OpenAI.instance.chat.create(
        model: "o1-mini",
        messages: requestMessages,
        // temperature: 0.2,
        // maxTokens: 4000,
      );

      completionResult =
          chatCompletion.choices.first.message.content?.first.text ??
              'Failed to get response';
    } catch (e) {
      completionResult = 'Failed to get response: $e';
    }

    completionResult = completionResult;
    debugPrint('completionResult: $completionResult');
    return completionResult;
  }

  Future<List<String>> generateSummariesAndVisualDetails(
      List<String> paragraphs, String details) async {
    List<String> summaries = []; // Store summaries only
    const int maxRetries = 3; // Maximum number of retries

    for (var paragraph in paragraphs) {
      final userMessage = OpenAIChatCompletionChoiceMessageModel(
        content: [
          OpenAIChatCompletionChoiceMessageContentItemModel.text(
            """Please provide a short and simple summary or conclusion of the following paragraph: $paragraph. Make sure that summary shows the main idea of the paragraph. Additionally, extract any visual details mentioned in the paragraph.""",
            // """Can you generate me image prompts that I will use in my storybook illustration for this paragraph $paragraph"""
          ),
        ],
        role: OpenAIChatMessageRole.user,
      );

      final requestMessages = [userMessage];

      int retryCount = 0; // Initialize retry count
      bool success = false; // Track success of the request

      while (retryCount < maxRetries && !success) {
        try {
          OpenAI.apiKey = _apiKey;
          OpenAIChatCompletionModel chatCompletion =
              await OpenAI.instance.chat.create(
            model: "o1-mini",
            messages: requestMessages,
            // temperature: 0.2,
            // maxTokens: 4000,
          );

          final summary =
              chatCompletion.choices.first.message.content?.first.text ??
                  'Failed to get summary';
          summaries.add(summary); // Add summary to the list
          success = true; // Mark as successful
        } catch (e) {
          debugPrint('Failed to process paragraph: $e');
          retryCount++; // Increment retry count
          if (retryCount >= maxRetries) {
            summaries.add('Failed to get summary after $maxRetries attempts');
          }
        }
      }
    }

    return summaries; // Return a simple list of strings
  }

  Future<String> extractArtisticStyleWithGPT(String dallePrompt) async {
    String completionResult =
        "Enter a prompt and press the button to get a response.";
    final String orgiginaltextinput =
        """Your task is to analyze the following DALL·E image prompt and extract the details about the artistic style used. Focus on identifying elements such as the medium, techniques, visual aesthetics, and specific artistic features described in the prompt. Here is the DALL·E prompt: $dallePrompt .
        I do not want you to get any details about the characters visual details.
         You should precisely get only artistic style in few sentences. Now, provide a description of the artistic style used in the prompt. Use this format: "The artistic style is: [description of the style].""";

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
      OpenAI.apiKey = _apiKey;
      OpenAIChatCompletionModel chatCompletion =
          await OpenAI.instance.chat.create(
        model: "o1-mini",
        messages: requestMessages,
        // temperature: 0.2,
        // maxTokens: 4000,
      );

      completionResult =
          chatCompletion.choices.first.message.content?.first.text ??
              'Failed to get response';
    } catch (e) {
      completionResult = 'Failed to get response: $e';
    }

    completionResult = completionResult;
    debugPrint('completionResult: $completionResult');

    return completionResult;
  }

  Future<List<String>> generateImagesForParagraphs({
    required List<String> paragraphs,
    required String extractedDetails,
  }) async {
    List<String> imageUrls = [];
    List<String> revisedPrompts = [];
    const int batchSize = 5;
    List<int> failedIndices = []; // Track indices of failed image generations

    try {
      // Generate unique session ID for style consistency
      final sessionId = const Uuid().v4().substring(0, 8);
      final characterKey = _generateCharacterKey(extractedDetails);

      // Process paragraphs in batches
      for (int i = 0; i < paragraphs.length; i += batchSize) {
        List<Future<String?>> futures = [];

        for (int j = i; j < i + batchSize && j < paragraphs.length; j++) {
          final paragraph = paragraphs[j].trim();
          if (paragraph.isEmpty) continue;

          // Generate scene key based on paragraph content
          final sceneKey = _generateSceneKey(paragraph);

          // Build reinforced prompt
          final prompt = _buildConsistencyPrompt(
            paragraph: paragraph,
            extractedDetails: extractedDetails,
            characterKey: characterKey,
            sceneKey: sceneKey,
            sessionId: sessionId,
            isFirstInBatch: j == i,
          );

          futures.add(_generateImageWithRetry(
              prompt, j, revisedPrompts, _sessionStyleTemplate));
        }

        List<String?> results = await Future.wait(futures);
        imageUrls.addAll(results.whereType<String>());

        // Track failed indices
        for (int j = 0; j < results.length; j++) {
          if (results[j] == null) {
            failedIndices.add(i + j); // Store the index of the failed image
          }
        }

        // Update style template after each batch
        if (revisedPrompts.isNotEmpty) {
          _sessionStyleTemplate =
              await _getEnhancedStyleTemplate(revisedPrompts);
        }
      }

      // Retry generating images for failed indices
      for (int index in failedIndices) {
        final paragraph = paragraphs[index].trim();
        if (paragraph.isEmpty) continue;

        // Generate scene key based on paragraph content
        final sceneKey = _generateSceneKey(paragraph);

        // Build reinforced prompt
        final prompt = _buildConsistencyPrompt(
          paragraph: paragraph,
          extractedDetails: extractedDetails,
          characterKey: characterKey,
          sceneKey: sceneKey,
          sessionId: sessionId,
          isFirstInBatch: false, // Not the first in batch for retries
        );

        // Attempt to regenerate the image
        String? regeneratedImageUrl = await _generateImageWithRetry(
            prompt, index, revisedPrompts, _sessionStyleTemplate);

        if (regeneratedImageUrl != null) {
          imageUrls[index] = regeneratedImageUrl; // Update the image URL
        } else {
          imageUrls[index] =
              'Image generation failed'; // Placeholder for failed regeneration
        }
      }
    } catch (e) {
      debugPrint('Failed to process paragraphs: $e');
    }

    return imageUrls;
  }

  String _buildConsistencyPrompt({
    required String paragraph,
    required String extractedDetails,
    required String characterKey,
    required String sceneKey,
    required String sessionId,
    bool isFirstInBatch = false,
  }) {
    // 1. **Style**: A soft, colorful, whimsical and celebratory children's storybook illustration style. The lighting should be warm and inviting, and the background should complement the scene without overpowering the characters.

    return """
 Children's storybook illustration. Maintain visual consistency:

Style: Vibrant colors, expressive characters, cinematic lighting, and 3D-rendered background a warm, whimsical atmosphere in a Pixar-style, celebratory storybook aesthetic. Avoid text or collage elements'.

Character Description: ($characterKey) $extractedDetails – Keep identical features, story-appropriate poses, and expressions.

Scene: The Scene should not have more than 1 character, The character is alone in the scene, immersive background, slightly zoomed-in. Reflects: ${_summarizeScene(paragraph)}. Maintain perspective consistency. Only the main character is present.

Technical: 16:9 aspect ratio, 4K resolution, soft shadows, and gradients.

Details: "$paragraph"

Important: Keep visual consistency. No style drift or changes in character appearance.    """;
  }

  Future<String> _getEnhancedStyleTemplate(List<String> revisedPrompts) async {
    try {
      final latestStyle =
          await extractArtisticStyleWithGPT(revisedPrompts.last);
      final baseStyle = _sessionStyleTemplate.isNotEmpty
          ? _sessionStyleTemplate
          : "Soft, colorful, whimsical storybook style. Warm lighting. No text or collages.";

      return """
        $baseStyle
        Enhanced with:
        - ${latestStyle.replaceAll("The artistic style is:", "").trim()}
        - Consistent color palette across scenes
        - Unified lighting direction
        - Persistent environmental elements
      """;
    } catch (e) {
      return _sessionStyleTemplate;
    }
  }

  String _generateCharacterKey(String details) {
    return details
        .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
        .substring(0, 20)
        .toLowerCase();
  }

  String _generateSceneKey(String paragraph) {
    return paragraph
        .replaceAll(RegExp(r'[^a-zA-Z0-9]'), '')
        .substring(0, 30)
        .toLowerCase();
  }

  String _summarizeScene(String paragraph) {
    return paragraph
        .replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '')
        .split(' ')
        .take(10)
        .join(' ');
  }

  // Future<String?> _generateImageWithRetry(String prompt, int index,
  //     List<String> revisedPrompts, String newImageStylePrompt,
  //     {int retryCount = 0}) async {
  //   const int maxRetries = 4; // Maximum number of retries
  //   try {
  //     OpenAI.requestsTimeOut = const Duration(seconds: 60);
  //     var imageResponse = await OpenAI.instance.image.create(
  //       prompt: prompt.trim(),
  //       n: 1,
  //       size: OpenAIImageSize.size1024,
  //       model: "dall-e-3",
  //       responseFormat: OpenAIImageResponseFormat.b64Json,
  //     );

  //     String? base64Image = imageResponse.data[0].b64Json;

  //     // Handle the image data and save the story data to Firestore
  //     User? user = FirebaseAuth.instance.currentUser;
  //     String userId = user!.uid;

  //     // Decode base64 image data
  //     Uint8List imageBytes = base64Decode(base64Image ?? "");

  //     // Upload image to Firebase Storage
  //     FirebaseStorage storage = FirebaseStorage.instance;
  //     Reference ref = storage.ref().child(
  //         'user_images/$userId/${DateTime.now().millisecondsSinceEpoch}.png');
  //     UploadTask uploadTask = ref.putData(
  //       imageBytes,
  //       SettableMetadata(contentType: 'image/png'),
  //     );
  //     TaskSnapshot snapshot = await uploadTask;
  //     String downloadUrl = await snapshot.ref.getDownloadURL();

  //     String? imageRevisedPrompt = imageResponse.data.first.revisedPrompt;
  //     if (imageRevisedPrompt != null) {
  //       revisedPrompts.add(imageRevisedPrompt);
  //       if (index == 0) {
  //         // Update the artistic style prompt after the first iteration of the batch
  //         newImageStylePrompt =
  //             await extractArtisticStyleWithGPT(imageRevisedPrompt);
  //       }

  //       return downloadUrl; // Return the image URL
  //     }
  //   } catch (e) {
  //     debugPrint('Error generating image for paragraph ${index + 1}: $e');
  //     if (retryCount < maxRetries) {
  //       // Retry generating the image
  //       await Future.delayed(const Duration(seconds: 2));
  //       return await _generateImageWithRetry(
  //           prompt, index, revisedPrompts, newImageStylePrompt,
  //           retryCount: retryCount + 1);
  //     }
  //   }
  //   return null; // Return null in case of error after retries
  // }

  Future<String?> _generateImageWithRetry(String prompt, int index,
      List<String> revisedPrompts, String newImageStylePrompt,
      {int retryCount = 0}) async {
    const int maxRetries = 4; // Maximum number of retries
    try {
      final response = await http.post(
        Uri.parse(
            "$_azureEndpoint/openai/deployments/dall-e-3/images/generations?api-version=2024-02-01"),
        headers: {
          'Content-Type': 'application/json',
          'api-key': azureApiKey,
        },
        body: jsonEncode({
          "prompt": prompt.trim(),
          "n": 1,
          "size": "1024x1024",
          "response_format": "b64_json",
        }),
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        String? base64Image = responseBody['data'][0]['b64_json'];

        // Handle the image data and save the story data to Firestore
        User? user = FirebaseAuth.instance.currentUser;
        String userId = user!.uid;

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
        TaskSnapshot snapshot = await uploadTask;
        String downloadUrl = await snapshot.ref.getDownloadURL();

        String? imageRevisedPrompt = responseBody['data'][0]['revised_prompt'];
        if (imageRevisedPrompt != null) {
          revisedPrompts.add(imageRevisedPrompt);
          if (index == 0) {
            // Update the artistic style prompt after the first iteration of the batch
            newImageStylePrompt =
                await extractArtisticStyleWithGPT(imageRevisedPrompt);
          }

          return downloadUrl; // Return the image URL
        }
      }
    } catch (e) {
      debugPrint('Error generating image for paragraph ${index + 1}: $e');
      if (retryCount < maxRetries) {
        // Retry generating the image
        await Future.delayed(const Duration(seconds: 2));
        debugPrint('Error: revisedPrompts: $revisedPrompts');
        return await _generateImageWithRetry(
            prompt, index, revisedPrompts, newImageStylePrompt,
            retryCount: retryCount + 1);
      }
    }
    return null; // Return null in case of error after retries
  }

  Future<String> generateQuizQuestions(
      String story, String characterAge, String language) async {
    String completionResult =
        "Enter a prompt and press the button to get a response.";

    String prompt = """
Please generate a set of **five multiple-choice quiz questions** in $language language,that can be applied to this children's story. The questions should be engaging, simple, and educational for children aged $characterAge. Arrange the right answer at different position in the options. 

Each question should fit one of these categories:  
1️⃣ **Moral and emotional lessons** (e.g., kindness, teamwork, perseverance).  
2️⃣ **Problem-solving and decision-making** (e.g., what would you do in this situation?).  
3️⃣ **STEM-related learning** (basic science, nature, technology, logic).  
4️⃣ **General storytelling comprehension** (e.g., character roles, actions).  

**Format the response consistently as JSON** with the following structure:

{
  "questions": [
    {
      "question": "🌟 What is a good quality that the main character showed?",
      "options": ["Bravery", "Greed", "Anger", "Fear"],
      "correct_answer": "Bravery"
    },
    {
      "question": "🏞️ What lesson can we learn from the story?",
      "options": ["It's important to help others", "Being selfish is good", "Mistakes are bad", "It's best to work alone"],
      "correct_answer": "It's important to help others"
    },
    {
      "question": "🛠️ If the character faced a problem, what would be the best way to solve it?",
      "options": ["Ask for help", "Ignore it", "Get angry", "Give up"],
      "correct_answer": "Ask for help"
    },
    {
      "question": "🔬 What do living things need to survive?",
      "options": ["Water and food", "Toys and games", "Music and dancing", "TV and cartoons"],
      "correct_answer": "Water and food"
    },
    {
      "question": "🎯 If you were in the story, what would you do differently?",
      "options": ["Think before acting", "Not listen to anyone", "Ignore the problem", "Do nothing"],
      "correct_answer": "Think before acting"
    },
    {
      "question": "✨ Why is it important to be curious and ask questions?",
      "options": ["It helps us learn new things", "It makes people annoyed", "It's not important", "It slows us down"],
      "correct_answer": "It helps us learn new things"
    },
    {
      "question": "⚡ If the story included an invention or tool, what do you think it was used for?",
      "options": ["To make life easier", "For decoration", "To cause problems", "Just for fun"],
      "correct_answer": "To make life easier"
    }
  ]
}

The questions should be **universal and adaptable to any story** while still reinforcing key educational values. Avoid using specific character names from the story.  

Here is the story:  
$story
""";

    final userMessage = OpenAIChatCompletionChoiceMessageModel(
      content: [
        OpenAIChatCompletionChoiceMessageContentItemModel.text(
          prompt,
        ),
      ],
      role: OpenAIChatMessageRole.user,
    );

    final requestMessages = [userMessage];

    try {
      OpenAI.apiKey = _apiKey;
      OpenAIChatCompletionModel chatCompletion =
          await OpenAI.instance.chat.create(
        model: "o1-mini",
        messages: requestMessages,
      );

      completionResult =
          chatCompletion.choices.first.message.content?.first.text ??
              'Failed to get response';
    } catch (e) {
      completionResult = 'Failed to get response: $e';
    }

    return completionResult;
  }

  Future<Uint8List?> generateAndPlayTTS(
      String text, String language, String age) async {
    final url = Uri.parse('https://api.openai.com/v1/audio/speech');

    try {
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer $openApiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': 'gpt-4o-mini-tts',
          'voice': getVoiceForLanguage(language),
          'input': text,
          'instructions':
              'You are a friendly and expressive storyteller reading a children\'s story in $language . The story is intended for an $age year-old child, so read at a pace that is clear and easy to follow. Use a warm, engaging tone that brings the story to life with emotion and gentle personality. Add small, natural variations in your voice for different characters, without overacting. Pause briefly for important or emotional moments, and keep your delivery fun, clear, and age-appropriate.',
        }),
      );

      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        debugPrint('Error: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      debugPrint('Error generating audio: $e');
      return null;
    }
  }

  String getVoiceForLanguage(String language) {
    switch (language.toLowerCase()) {
      case 'en':
        return 'fable';
      case 'de':
        return 'shimmer'; // A voice that supports German better
      case 'tr':
        return 'onyx'; // A more suitable voice for Turkish
      default:
        return 'nova'; // A general fallback
    }
  }
}
