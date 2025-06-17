import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:typed_data';

Future<Uint8List> SpeechService(String apiKey, String text) async {
  // Azure OpenAI TTS endpoint
  final url = Uri.parse(
      "https://ai-ahmet5046ai291561143014.openai.azure.com/openai/deployments/tts/audio/speech?api-version=2024-05-01-preview");

  final response = await http.post(
    url,
    headers: {
      'Content-Type': 'application/json',
      'api-key': apiKey, // Use Azure's API key header
    },
    body: jsonEncode({
      'input': text, // The text to convert to speech
      'voice': 'alloy', // Voice option (e.g., 'alloy', 'echo', 'fable', etc.)
      'response_format': 'mp3', // Output format (e.g., 'mp3', 'wav', etc.)
    }),
  );

  if (response.statusCode == 200) {
    // Return the raw bytes of the response (audio file)
    return response.bodyBytes;
  } else {
    // Handle the error
    throw Exception(
        'Failed to create speech. Status code: ${response.statusCode}, Response: ${response.body}');
  }
}
