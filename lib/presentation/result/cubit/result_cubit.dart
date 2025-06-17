import 'dart:typed_data';
import 'dart:convert';
import 'package:diverse_dream/presentation/result/cubit/result_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../data/services/speechService.dart' as createSpeechHttp;
import '../../utils/helper/download_helper_mobile.dart';

class ResultCubit extends Cubit<ResultState> {
  ResultCubit() : super(const ResultState.initial());

  final AudioPlayer player = AudioPlayer();
  bool isAudioSetupDone = false;

  Future<void> setupAudio(String apiKey, String paragraph) async {
    // emit(const ResultState.loading());
    try {
      var speechBytes = await createSpeechHttp.SpeechService(apiKey, paragraph);
      String base64Audio = base64Encode(speechBytes);
      String audioDataUri = 'data:audio/mp3;base64,$base64Audio';
      await player.setAudioSource(AudioSource.uri(Uri.parse(audioDataUri)));
      isAudioSetupDone = true;
      emit(const ResultState.audioReady());
    } catch (e) {
      emit(ResultState.error('Error setting up audio: $e'));
    }
  }

  void playAudio() {
    if (isAudioSetupDone) {
      player.play();
    }
  }

  void pauseAudio() {
    player.pause();
  }

  Future<void> redirectToCheckout(
      String storyId, int amount, String currency) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      emit(const ResultState.error('User not authenticated.'));
      return;
    }

    try {
      HttpsCallable callable =
          FirebaseFunctions.instance.httpsCallable('createCheckoutSession');
      final results = await callable.call({
        'storyId': storyId,
        'amount': amount,
        'currency': currency,
      });
      emit(ResultState.printReady(results.data['url']));
    } catch (e) {
      emit(ResultState.error('Error creating checkout session: $e'));
    }
  }

  void downloadPdf(String resultText, Uint8List? imageBytes) async {
    final pdf = pw.Document();

    pw.MemoryImage? pdfImage;
    if (imageBytes != null) {
      pdfImage = pw.MemoryImage(imageBytes);
    }

    List<String> storyParagraphs = resultText.split('\n\n');

    // Add a MultiPage to the PDF document
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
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
    // downloadPDF
    downloadPDF(pdfBytes);
  }
}
