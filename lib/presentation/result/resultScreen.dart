import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:html' as html;
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../data/services/speechService.dart' as createSpeechHttp;
import '../utils/config.dart';
import '../utils/helper/download_helper_mobile.dart';

class ResultScreen extends StatefulWidget {
  final String resultText;
  final String? base64Image;
  final String? storyId; // Add this line

  const ResultScreen(
      {super.key, required this.resultText, this.base64Image, this.storyId});

  @override
  _ResultScreenState createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late List<String> paragraphs;
  bool isAudioSetupDone = false;
  int currentIndex = 0;
  final AudioPlayer player = AudioPlayer();
  Uint8List? imageBytes;

  void redirectToCheckout(String sessionId) {
    final String checkoutUrl = 'https://checkout.stripe.com/pay/$sessionId';
    html.window.location.href = checkoutUrl;
  }

  Future<void> handlePrintStory() async {
    // Ensure the user is authenticated
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      // Handle unauthenticated state, maybe navigate to login screen
      debugPrint('User not authenticated');
      return;
    }

    // Create the Checkout Session
    try {
      int amount = 99; // Amount in cents ($19.99)
      String currency = 'eur';

      HttpsCallable callable =
          FirebaseFunctions.instance.httpsCallable('createCheckoutSession');
      final results = await callable.call({
        'storyId': widget.storyId,
        'amount': amount,
        'currency': currency,
      });

      String checkoutUrl = results.data['url'];

      // Redirect the user to the checkout URL
      html.window.location.href = checkoutUrl;
    } catch (e) {
      print('Error creating checkout session: $e');
      // Optionally, show an error message to the user
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Error creating checkout session: $e'),
      ));
    }
  }

  @override
  void initState() {
    super.initState();
    paragraphs = widget.resultText.split(RegExp(r"\n\n"));
    if (widget.base64Image != null) {
      imageBytes = base64Decode(widget.base64Image!);
    }
  }

  void _downloadPDF() async {
    final pdf = pw.Document();

    pw.MemoryImage? pdfImage;
    if (imageBytes != null) {
      pdfImage = pw.MemoryImage(imageBytes!);
    }

    List<String> storyParagraphs = widget.resultText.split('\n\n');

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
    downloadPDF(pdfBytes);
  }

  @override
  Widget build(BuildContext context) {
    double pixelRatio = MediaQuery.of(context).devicePixelRatio;
    double imageSize = 1024 / pixelRatio;

    // Decode base64 image data
    Uint8List? imageBytes;
    if (widget.base64Image != null) {
      imageBytes = base64Decode(widget.base64Image!);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Story'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  imageBytes != null
                      ? Image.memory(
                          imageBytes,
                          width: imageSize,
                          height: imageSize,
                          fit: BoxFit.contain,
                        )
                      : const Text('No image available'),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(paragraphs[currentIndex]),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: currentIndex > 0
                            ? () => setState(
                                  () {
                                    currentIndex--;
                                    isAudioSetupDone = false;
                                  },
                                )
                            : null,
                        child: const Text('Previous'),
                      ),
                      ElevatedButton(
                        onPressed: currentIndex < paragraphs.length - 1
                            ? () => setState(() {
                                  currentIndex++;
                                  isAudioSetupDone = false;
                                })
                            : null,
                        child: const Text('Next'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () async {
                      if (!isAudioSetupDone) {
                        try {
                          // Fetch speech audio bytes
                          var speechBytes =
                              await createSpeechHttp.SpeechService(
                                  globalApiKey, paragraphs[currentIndex]);

                          // Encode the bytes to base64 to create a data URI
                          String base64Audio = base64Encode(speechBytes);

                          // Create a data URI with the base64-encoded audio
                          String audioDataUri =
                              'data:audio/mp3;base64,$base64Audio';

                          // Load and play the audio from the data URI
                          await player.setAudioSource(
                              AudioSource.uri(Uri.parse(audioDataUri)));

                          isAudioSetupDone = true;
                        } catch (e) {
                          print('Error: $e');
                        }
                      }

                      // Call the API once and store the result
                      //var speechBytes = await createSpeechHttp.createSpeechHttp(globalApiKey, paragraphs[currentIndex]);
                      //print(speechBytes);

                      // Use the stored result for both purposes
                      //await player.setAudioSource(AudioSource.uri(Uri.dataFromBytes(speechBytes)));

                      else {
                        player.seek(Duration.zero);
                      }
                      player.play();
                    },
                    child: const Text('Play Audio'),
                  ),

                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () => player.pause(),
                    child: const Text('Pause Audio'),
                  ),

                  const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: () async {
                      // Handle the print functionality here
                      await handlePrintStory();
                    },
                    child: const Text('Print Story'),
                  ),

                  const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: _downloadPDF,
                    child: const Text('Report'),
                  ),

//                 ElevatedButton(
//                   onPressed: () {
//                     // Add your report functionality here
//                     print('Report button pressed');
//                   },
//                   child: Text('Report'),
// )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
