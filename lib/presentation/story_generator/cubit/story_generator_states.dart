import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_generator_states.freezed.dart';

@freezed
class StoryGeneratorState with _$StoryGeneratorState {
  const factory StoryGeneratorState.initial() = StoryGeneratorInitial;
  const factory StoryGeneratorState.loading() = StoryGeneratorLoading;
  const factory StoryGeneratorState.savingPDF() = StoryGeneratorSavingPDF;
  const factory StoryGeneratorState.savedPDF() = StoryGeneratorSavedPDF;
  const factory StoryGeneratorState.loaded({
    required int currentPage,
    required String currentStory,
    required String currentImage,
    required bool isAudioPlaying,
    required int totalPages,
  }) = StoryGeneratorLoaded;
  const factory StoryGeneratorState.error({
    required String message,
  }) = StoryGeneratorError;
}
