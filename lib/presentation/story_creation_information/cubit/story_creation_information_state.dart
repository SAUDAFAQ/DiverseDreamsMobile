
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../model/model_story.dart';

part 'story_creation_information_state.freezed.dart';

@freezed
class StoryCreationInformationState with _$StoryCreationInformationState {
  const factory StoryCreationInformationState.initial(int credits) =
      StoryCreationInformationStateInitial;

  const factory StoryCreationInformationState.loading() =
      StoryCreationInformationStateLoading;

  const factory StoryCreationInformationState.generating() =
      StoryCreationInformationStateGenerating;

  const factory StoryCreationInformationState.loaded(String message) =
      StoryCreationInformationStateLoaded;

  const factory StoryCreationInformationState.success(StoryModel story) =
      StoryCreationInformationStateSuccess;
  const factory StoryCreationInformationState.error(String errorMessage) =
      StoryCreationInformationStateError;
}
