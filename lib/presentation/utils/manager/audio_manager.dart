import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioManager {
  final AudioPlayer _player = AudioPlayer();
  List<String> audioUrls = [
    'assets/audio/story_bg_music.mp3',
  ];

  AudioManager();

  Future<void> playBackgroundMusic() async {
    try {
      // Determine the audio source based on platform
      String audioSource = _resolveAudioSource();

      // Set up audio player configuration
      await _player.setSource(AssetSource(audioSource));
      await _player.setReleaseMode(ReleaseMode.loop);
      await _player.setVolume(0.06);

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
    if (kIsWeb) {
      return 'audio/${audioUrls[getRandomIndex()].split('/').last}';
    }
    return audioUrls[getRandomIndex()];
  }

  String _getWebCompatibleUrl(String originalUrl) {
    // Ensure the URL is web-compatible
    // This might involve prepending 'assets/' or using a full URL
    return kIsWeb ? 'assets/$originalUrl' : originalUrl;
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
}
