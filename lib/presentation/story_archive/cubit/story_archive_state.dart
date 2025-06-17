import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_archive_state.freezed.dart';

@freezed
class StoryArchiveState with _$StoryArchiveState {
  const factory StoryArchiveState.loading() = StoryArchiveStateLoading;
  const factory StoryArchiveState.loaded(List<Map<String, dynamic>> stories) =
      StoryArchiveStateLoaded;
  const factory StoryArchiveState.error(String message) =
      StoryArchiveStateError;
  const factory StoryArchiveState.unauthenticated() =
      StoryArchiveStateUnauthenticated;
}
