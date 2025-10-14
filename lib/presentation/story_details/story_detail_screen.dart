import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../utils/config.dart';
import 'cubit/story_detail_cubit.dart';
import 'cubit/story_detail_state.dart';

class StoryDetailScreen extends StatelessWidget {
  final bool isArchive;
  const StoryDetailScreen(
    this.isArchive, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double pixelRatio = MediaQuery.of(context).devicePixelRatio;

    double imageSize = 1024 / pixelRatio;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Story'),
      ),
      body: SafeArea(
        child: BlocBuilder<StoryDetailCubit, StoryDetailState>(
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => Container(
                height: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/icons/mobile/bg_storygenerator_mobile.png',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
              loaded: (paragraphs, currentIndex, imageUrl, isAudioSetupDone,
                  pdfBytes) {
                if (paragraphs.isEmpty) {
                  return const Center(child: Text('No paragraphs available.'));
                }
        
                if (currentIndex < 0 || currentIndex >= paragraphs.length) {
                  return const Center(child: Text('Invalid current index.'));
                }
        
                return SingleChildScrollView(
                  child: Center(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.8,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Display image if available
                            if (imageUrl != null && imageUrl.isNotEmpty)
                              isArchive
                                  ? Image.network(
                                      imageUrl,
                                      fit: BoxFit.contain,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                        if (loadingProgress == null) return child;
                                        return Center(
                                          child: CircularProgressIndicator(
                                            value: loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                        .cumulativeBytesLoaded /
                                                    loadingProgress
                                                        .expectedTotalBytes!
                                                : null,
                                          ),
                                        );
                                      },
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Text('Failed to load image');
                                      },
                                    )
                                  : Image.memory(
                                      base64Decode(imageUrl),
                                      width: imageSize,
                                      height: imageSize,
                                      fit: BoxFit.cover,
                                    )
                            else
                              const Text('No image available'),
        
                            // Display the current paragraph
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(paragraphs[currentIndex]),
                            ),
        
                            // Navigation buttons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ElevatedButton(
                                  onPressed: currentIndex > 0
                                      ? () => context
                                          .read<StoryDetailCubit>()
                                          .previousParagraph()
                                      : null,
                                  child: const Text('Previous'),
                                ),
                                ElevatedButton(
                                  onPressed: currentIndex < paragraphs.length - 1
                                      ? () => context
                                          .read<StoryDetailCubit>()
                                          .nextParagraph()
                                      : null,
                                  child: const Text('Next'),
                                ),
                              ],
                            ),
        
                            const SizedBox(height: 20),
        
                            // Audio buttons
                            ElevatedButton(
                              onPressed: () async {
                                await context
                                    .read<StoryDetailCubit>()
                                    .playAudio();
                              },
                              child: const Text('Play Audio'),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () {
                                context.read<StoryDetailCubit>().pauseAudio();
                              },
                              child: const Text('Pause Audio'),
                            ),
                            const SizedBox(height: 10),
        
                            // PDF download button
                            ElevatedButton(
                              onPressed: () =>
                                  context.read<StoryDetailCubit>().savePDF(),
                              child: const Text('Download PDF'),
                            ),
        
                            const SizedBox(height: 10),
        
                            // Print button
                            ElevatedButton(
                              onPressed: () => context
                                  .read<StoryDetailCubit>()
                                  .handlePrintStory(printBookProductId),
                              child: const Text('Print your story'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
              error: (message) => Center(
                child: Text(
                  'Error: $message',
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }
}
