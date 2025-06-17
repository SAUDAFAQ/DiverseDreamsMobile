import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:typed_data';

part 'story_detail_state.freezed.dart';

@freezed
class StoryDetailState with _$StoryDetailState {
  const factory StoryDetailState.loading() = StoryDetailStateLoading;
  const factory StoryDetailState.loaded({
    required List<String> paragraphs,
    required int currentIndex,
    String? imageUrl,
    @Default(false) bool isAudioSetupDone,
    Uint8List? pdfBytes,
  }) = StoryDetailStateLoaded;
  const factory StoryDetailState.error(String message) = StoryDetailStateError;
  const factory StoryDetailState.unauthenticated() =
      StoryDetailStateUnauthenticated;
}
