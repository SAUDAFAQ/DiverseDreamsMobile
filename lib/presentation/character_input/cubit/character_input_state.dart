import 'package:freezed_annotation/freezed_annotation.dart';

part 'character_input_state.freezed.dart';

@freezed
class CharacterInputState with _$CharacterInputState {
  const factory CharacterInputState.initial() = CharacterInputInitial;
  const factory CharacterInputState.loading() = CharacterInputLoading;
  const factory CharacterInputState.loaded({
    required String savedName,
    required String age,
    required String selectedGender,
    required String? specifiedGender,
    required String skinTone,
    required String selectedHairStyle,
    required String selectedHairColor,
    required String selectedEyeColor,
    required String bodyType,
    required List<String> selectedSuperpowers,
  }) = CharacterInputLoaded;
  const factory CharacterInputState.error(String message) = CharacterInputError;
}
