
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../model/model_story.dart';

part 'story_input_details_state.freezed.dart';

@freezed
class StoryInputDetailState with _$StoryInputDetailState {
  const factory StoryInputDetailState.initial() = StoryInputDetailStateInitial;
  const factory StoryInputDetailState.loading() = StoryInputDetailStateLoading;
  const factory StoryInputDetailState.loaded(
    int storyCount,
  ) = StoryInputDetailStateLoaded;
  const factory StoryInputDetailState.success(StoryModel story) =
      StoryInputDetailStateSuccess;
  const factory StoryInputDetailState.error(String message) =
      StoryInputDetailStateError;
  const factory StoryInputDetailState.unauthenticated() =
      StoryInputDetailStateUnauthenticated;
}
