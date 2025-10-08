import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioManager {
  final AudioPlayer _player = AudioPlayer();
  List<String> audioUrls = [
    'audio/story_bg_music.mp3',
  ];

  AudioManager();

  Future<void> playBackgroundMusic() async {
    try {
      // Determine the audio source based on platform
      String audioSource = _resolveAudioSource();
      debugPrint('Background music source: $audioSource');

      // Set up audio player configuration
      await _player.setSource(AssetSource(audioSource));
      debugPrint('Background music source set successfully');
      
      await _player.setReleaseMode(ReleaseMode.loop);
      await _player.setVolume(0.08);
      debugPrint('Background music configuration set successfully');

      // Web-specific initialization
      if (kIsWeb) {
        // Ensure web audio context is initialized
        await _initializeWebAudioContext();
      }

      // Start playing
      await _player.resume();
      debugPrint('Background music started successfully');
    } catch (e) {
      debugPrint('Background Music Initialization Error: $e');
      // Implement fallback or error handling
    }
  }

  String _resolveAudioSource() {
    int index = getRandomIndex();
    String selectedAudio = audioUrls[index];
    return selectedAudio;
  }


  int getRandomIndex() {
    final random = Random();
    return random.nextInt(audioUrls.length);
  }

  Future<void> _initializeWebAudioContext() async {
    try {
      // Specific web audio context initialization
      // This might involve using platform channels or web-specific audio APIs
      debugPrint('Initializing web audio context');
    } catch (e) {
      debugPrint('Web Audio Context Initialization Error: $e');
    }
  }

  // Additional methods for pause, stop, etc.
  Future<void> pauseBackgroundMusic() async {
    await _player.pause();
  }

  Future<void> stopBackgroundMusic() async {
    await _player.stop();
  }

  Future<void> dispose() async {
    await _player.dispose();
  }
}
