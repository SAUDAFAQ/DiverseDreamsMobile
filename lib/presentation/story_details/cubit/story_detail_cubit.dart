import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/services/speechService.dart' as createSpeechHttp;
import '../../utils/config.dart';
import '../../utils/helper/download_helper_mobile.dart';
import 'story_detail_state.dart';
import 'package:http/http.dart' as http;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class StoryDetailCubit extends Cubit<StoryDetailState> {
  final AudioPlayer player;
  final Map<String, dynamic> storyData;

  StoryDetailCubit({required this.storyData})
      : player = AudioPlayer(),
        super(const StoryDetailState.loading()) {
    loadStory(storyData['storyText'], storyData['imageUrl']);
  }

  Future<void> loadStory(String storyText, String? imageUrl) async {
    try {
      final paragraphs = storyText.split(RegExp(r"\n\n"));
      emit(StoryDetailState.loaded(
        paragraphs: paragraphs,
        currentIndex: 0,
        imageUrl: imageUrl,
      ));
    } catch (e) {
      emit(StoryDetailState.error('Failed to load story: $e'));
    }
  }

  void nextParagraph() {
    state.maybeWhen(
      loaded: (paragraphs, currentIndex, imageUrl, isAudioSetupDone, pdfBytes) {
        if (currentIndex < paragraphs.length - 1) {
          emit(StoryDetailState.loaded(
            paragraphs: paragraphs,
            currentIndex: currentIndex + 1,
            imageUrl: imageUrl,
            isAudioSetupDone: false,
            pdfBytes: pdfBytes,
          ));
        }
      },
      orElse: () {},
    );
  }

  void previousParagraph() {
    state.maybeWhen(
      loaded: (paragraphs, currentIndex, imageUrl, isAudioSetupDone, pdfBytes) {
        if (currentIndex > 0) {
          emit(StoryDetailState.loaded(
            paragraphs: paragraphs,
            currentIndex: currentIndex - 1,
            imageUrl: imageUrl,
            isAudioSetupDone: false,
            pdfBytes: pdfBytes,
          ));
        }
      },
      orElse: () {},
    );
  }

  Future<void> playAudio() async {
    state.maybeWhen(
      loaded: (paragraphs, currentIndex, imageUrl, isAudioSetupDone,
          pdfBytes) async {
        if (!isAudioSetupDone) {
          try {
            // Fetch speech audio bytes
            var speechBytes = await createSpeechHttp.SpeechService(
                globalApiKey, paragraphs[currentIndex]);

            // Encode the bytes to base64 to create a data URI
            String base64Audio = base64Encode(speechBytes);
            String audioDataUri = 'data:audio/mp3;base64,$base64Audio';

            await player
                .setAudioSource(AudioSource.uri(Uri.parse(audioDataUri)));
            emit(StoryDetailState.loaded(
              paragraphs: paragraphs,
              currentIndex: currentIndex,
              imageUrl: imageUrl,
              isAudioSetupDone: true,
              pdfBytes: pdfBytes,
            ));
            player.play();
          } catch (e) {
            emit(StoryDetailState.error('Error playing audio: $e'));
          }
        } else {
          player.seek(Duration.zero);
        }
        player.play();
      },
      orElse: () {},
    );
  }

  void pauseAudio() {
    player.pause();
  }

  Future<void> handlePrintStory(String productId) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      debugPrint('User not authenticated');
      return;
    }

    try {
      HttpsCallable callable =
          FirebaseFunctions.instance.httpsCallable('createCheckoutSession');
      final results = await callable.call({
        'storyId': storyData['storyId'],
        'productId': productId, // Pass productId here
      });

      String checkoutUrl = results.data['url'];

      // Redirect the user to the checkout URL
      // For web platforms, use url_launcher
      if (kIsWeb) {
        await launchUrl(Uri.parse(checkoutUrl));
      } else {
        // For mobile platforms, you might want to handle this differently
        debugPrint('Checkout URL: $checkoutUrl');
      }

    } catch (e) {
      debugPrint('Error creating checkout session: $e');
    }
  }

  void savePDF() async {
    final pdf = pw.Document();

    // Download the image data from the URL
    pw.MemoryImage? pdfImage;
    if (storyData['imageUrl'] != null) {
      try {
        final response = await http.get(Uri.parse(storyData['imageUrl']!));
        if (response.statusCode == 200) {
          pdfImage = pw.MemoryImage(response.bodyBytes);
        } else {
          debugPrint(
              'Failed to download image, status code: ${response.statusCode}');
        }
      } catch (e) {
        debugPrint('Error downloading image: $e');
      }
    }

    List<String> storyParagraphs = storyData['storyText'].split('\n\n');

    // Add a MultiPage to the PDF document
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a3,
        build: (pw.Context context) {
          List<pw.Widget> content = [];

          // Add the image at the top
          if (pdfImage != null) {
            content.add(
              pw.Center(
                child: pw.Image(pdfImage, fit: pw.BoxFit.contain),
              ),
            );
            content.add(pw.SizedBox(height: 20));
          }

          // Add each paragraph as a separate Text widget
          for (var paragraph in storyParagraphs) {
            content.add(
              pw.Text(
                paragraph,
                style: const pw.TextStyle(fontSize: 14),
                textAlign: pw.TextAlign.justify,
              ),
            );
            content.add(pw.SizedBox(height: 10));
          }

          return content;
        },
      ),
    );

    // Save the PDF document as bytes
    final pdfBytes = await pdf.save();

    // Use the helper function to download the PDF
    downloadPDF(pdfBytes);
  }

  @override
  Future<void> close() {
    player.dispose();
    return super.close();
  }
}
