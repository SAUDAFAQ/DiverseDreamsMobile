import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diverse_dream/model/model_story.dart';
import 'package:diverse_dream/presentation/story_generator/cubit/story_generator_states.dart';
import 'package:diverse_dream/presentation/utils/manager/audio_manager.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class StoryGeneratorCubit extends Cubit<StoryGeneratorState> {
  final StoryModel storyDetails;
  final String language;
  final AudioPlayer _audioPlayer = AudioPlayer();
  final AudioManager audioManager = AudioManager();

  int _currentPage = 0;
  List<String> _storyTexts = [];
  List<String> _imageUrls = [];
  List<String> _audioUrls = [];
  bool _isAudioPlaying = true;
  final bool _isAutoPlayEnabled = true;
  bool _isChangingPage = false;
  StreamSubscription? _playerStateSubscription;
    // Add this to your cubit or screen state
  final Map<String, ImageProvider> _imageCache = {};

  StoryGeneratorCubit(this.storyDetails, this.language)
      : super(StoryGeneratorLoaded(
          currentPage: 0,
          currentStory: storyDetails.resultText[0],
          currentImage: storyDetails.imageList?[0] ?? '',
          isAudioPlaying: true,
          totalPages: storyDetails.resultText.length,
        )) {
    _initialize();
  }

  int get totalPages => _storyTexts.length;

  Future<void> _initialize() async {
    try {
      await _configureAudioSession();

      _storyTexts = storyDetails.resultText;
      _imageUrls = storyDetails.imageList ?? [];
      _audioUrls = storyDetails.audioList ?? [];

      // Setup audio player listener
      _playerStateSubscription =
          _audioPlayer.playerStateStream.listen((state) async {
        if (state.processingState == ProcessingState.completed &&
            _isAutoPlayEnabled &&
            !_isChangingPage &&
            _currentPage < totalPages - 1) {
          await safeNextPage();
        }
      });

      emit(StoryGeneratorLoaded(
        currentPage: _currentPage,
        currentStory: _storyTexts[_currentPage],
        currentImage: _imageUrls[_currentPage],
        isAudioPlaying: true,
        totalPages: totalPages,
      ));

      // Start background music and first page audio after a small delay
      Future.delayed(const Duration(milliseconds: 500), () async {
        await playBackgroundMusic();
        await playAudio();
      });
    } catch (e) {
      debugPrint('Initialization error: $e');
      emit(const StoryGeneratorError(message: 'Initialization failed'));
    }
  }

  Future<void> preloadAllImages() async {
  List<String> imageList = storyDetails.imageList ?? [];
  for (final url in imageList) {
    await preloadImage(url);
  }
}

  Future<void> preloadImage(String url) async {
    if (_imageCache.containsKey(url)) return;

    final completer = Completer<void>();
    final image = NetworkImage(url);

    image.resolve(ImageConfiguration()).addListener(
          ImageStreamListener(
            (info, _) {
              _imageCache[url] = image;
              completer.complete();
            },
            onError: (e, stackTrace) {
              debugPrint('Image load failed: $e');
              completer.complete();
            },
          ),
        );

    return completer.future;
  }

  Future<void> safeNextPage() async {
    _isChangingPage = true;
    try {
      await nextPage();
    } catch (e) {
      debugPrint('Error in auto next page: $e');
    } finally {
      _isChangingPage = false;
    }
  }

  Future<void> safePreviousPage() async {
    _isChangingPage = true;
    try {
      await previousPage();
    } catch (e) {
      debugPrint('Error in auto previous page: $e');
    } finally {
      _isChangingPage = false;
    }
  }

  Future<void> _configureAudioSession() async {
    try {
      final session = await AudioSession.instance;
      await session.configure(const AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playback,
        avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.duckOthers,
        avAudioSessionMode: AVAudioSessionMode.spokenAudio,
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.music,
          usage: AndroidAudioUsage.media,
        ),
      ));
      await session.setActive(true);
      debugPrint('Audio session configured successfully');
    } catch (e) {
      debugPrint('Audio session configuration error: $e');
    }
  }

  Future<void> playBackgroundMusic() async {
    try {
      // await audioManager.setVolume(0.3);
      await audioManager.playBackgroundMusic();
    } catch (e) {
      debugPrint('Background music error: $e');
    }
  }

  Future<void> playAudio() async {
    try {
      if (_currentPage < _audioUrls.length) {
        await _audioPlayer.stop();
        await _audioPlayer.setUrl(_audioUrls[_currentPage]);
        await _audioPlayer.play();
        _isAudioPlaying = true;
        _isChangingPage = false;

        emit(StoryGeneratorLoaded(
          currentPage: _currentPage,
          currentStory: _storyTexts[_currentPage],
          currentImage: _imageUrls[_currentPage],
          isAudioPlaying: _isAudioPlaying,
          totalPages: totalPages,
        ));
      }
    } catch (e) {
      debugPrint('Play audio error: $e');
      emit(const StoryGeneratorError(message: 'Could not play audio'));
    }
  }

  Future<void> pauseAudio() async {
    try {
      await _audioPlayer.pause();
      await audioManager.pauseBackgroundMusic();
      await audioManager.stopBackgroundMusic();
      _isAudioPlaying = false;

      emit(StoryGeneratorLoaded(
        currentPage: _currentPage,
        currentStory: _storyTexts[_currentPage],
        currentImage: _imageUrls[_currentPage],
        isAudioPlaying: _isAudioPlaying,
        totalPages: totalPages,
      ));
    } catch (e) {
      debugPrint('Pause audio error: $e');
    }
  }

  Future<void> resumeAudio() async {
    try {
      // Check if audio needs to be initialized (especially for iPhone first page)
      if (_audioPlayer.audioSource == null && _currentPage < _audioUrls.length) {
        await _audioPlayer.setUrl(_audioUrls[_currentPage]);
      }
      await _audioPlayer.play();
      await audioManager.playBackgroundMusic();
      _isAudioPlaying = true;

      emit(StoryGeneratorLoaded(
        currentPage: _currentPage,
        currentStory: _storyTexts[_currentPage],
        currentImage: _imageUrls[_currentPage],
        isAudioPlaying: _isAudioPlaying,
        totalPages: totalPages,
      ));
    } catch (e) {
      debugPrint('Resume audio error: $e');
    }
  }

  Future<void> toggleAudio(bool isAudioPlaying) async {
    // Toggle the audio state
    _isAudioPlaying = !isAudioPlaying;

    // Emit the new state immediately
    emit(StoryGeneratorLoaded(
      currentPage: _currentPage,
      currentStory: _storyTexts[_currentPage],
      currentImage: _imageUrls[_currentPage],
      isAudioPlaying: _isAudioPlaying,
      totalPages: totalPages,
    ));

    // Perform the audio action based on the new state
    if (_isAudioPlaying) {

      await resumeAudio();
    } else {
      await pauseAudio();
    }
  }

  Future<void> nextPage() async {
    _isChangingPage = true;

    try {
      if (_currentPage < totalPages - 1) {
        await _audioPlayer.stop();
        _currentPage++;

        emit(StoryGeneratorLoaded(
          currentPage: _currentPage,
          currentStory: _storyTexts[_currentPage],
          currentImage: _imageUrls[_currentPage],
          isAudioPlaying: true,
          totalPages: totalPages,
        ));

        // Play audio for the new page after a small delay
        await Future.delayed(const Duration(milliseconds: 300));
          // await playBackgroundMusic();
          await playAudio();
        
      }
    } catch (e) {
      debugPrint('Next page error: $e');
      emit(const StoryGeneratorError(message: 'Failed to change page'));
    } finally {
      _isChangingPage = false;
    }
  }

  Future<void> previousPage() async {
    _isChangingPage = true;

    try {
      if (_currentPage > 0) {
        await _audioPlayer.stop();
        _currentPage--;

        emit(StoryGeneratorLoaded(
          currentPage: _currentPage,
          currentStory: _storyTexts[_currentPage],
          currentImage: _imageUrls[_currentPage],
          isAudioPlaying: true,
          totalPages: totalPages,
        ));

        // Play audio for the new page after a small delay
        await Future.delayed(const Duration(milliseconds: 300));
          // await playBackgroundMusic();
          await playAudio();
        
      }
    } catch (e) {
      debugPrint('Previous page error: $e');
    }
  }

  @override
  Future<void> close() async {
    stopAllAudio();
    await _playerStateSubscription?.cancel();

    return super.close();
  }

  Future<void> stopAllAudio() async {
    try {
      await _audioPlayer.stop();
      await audioManager.stopBackgroundMusic();
      await audioManager.pauseBackgroundMusic();
      await audioManager.dispose();
    } catch (e) {
      debugPrint('Error stopping audio: $e');
    }
  }

  void saveFeedbackAndRating(String feedback, int rating) {
    String storyId = storyDetails.storyId;
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      final feedbackRef =
          FirebaseFirestore.instance.collection('feedbacks').doc(storyId);
      feedbackRef.set({
        'feedbackText': feedback,
        'feedbackRating': rating,
        'userId': userId,
      });
      debugPrint('Feedback and rating saved successfully');
    } catch (e) {
      debugPrint('Error saving feedback and rating: $e');
    }
  }


}
