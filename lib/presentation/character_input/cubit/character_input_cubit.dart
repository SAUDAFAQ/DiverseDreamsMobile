import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'character_input_state.dart';

class CharacterInputCubit extends Cubit<CharacterInputState> {
  CharacterInputCubit() : super(const CharacterInputState.loading()) {
    loadCharacterDetails();
  }

  final List<String> ageOptions = [
    '0–2 years (Toddler)',
    '3–5 years (Preschool)',
    '6–8 years (Early Elementary)',
    '9–12 years (Late Elementary)',
  ];

  final List<String> genderOptions = ['Boy', 'Girl', 'Other (please specify)'];
  final List<String> hairStyleOptions = [
    'Straight',
    'Wavy',
    'Curly',
    'Other (please specify)'
  ];
  final List<String> hairColorOptions = [
    'Black',
    'Brown',
    'Blonde',
    'Red',
    'Gray',
    'Other (please specify)'
  ];
  final List<String> eyeColorOptions = [
    'Brown',
    'Blue',
    'Green',
    'Hazel',
    'Gray',
    'Other (please specify)'
  ];
  // final List<String> superpowerOptions = [
  //   'Brilliant thinker',
  //   'Silent observer',
  //   'Visionary',
  //   'Calm heart'
  // ];

  final List<MultiSelectItem<String>> superpowerOptions = [
    MultiSelectItem('Brilliant thinker',
        'Brilliant thinker (Neurodiverse minds e.g. ADHD, anxiety, sensory sensitivity, etc)'),
    MultiSelectItem('Silent observer', 'Silent observer (Hearing impairments)'),
    MultiSelectItem('Visionary', 'Visionary (Visual impairments)'),
    MultiSelectItem('Calm heart', 'Calm heart (Emotional support needs)'),
    MultiSelectItem('Rainbow parents', 'Rainbow parents (LGBTQ parents)'),
    MultiSelectItem('Speech star', 'Speech star (Speech delay)'),
    MultiSelectItem('Diverse religion',
        'Diverse religion (Celebrating beliefs: Please specify in story idea)'),
    MultiSelectItem('Adaptive & innovative adventurer',
        'Adaptive & innovative adventurer (Users of prosthetics and adaptive devices like wheelchairs. Please specify in story idea)'),
    MultiSelectItem('Other (please specify)', 'Other (please specify)'),
  ];

  Future<void> loadCharacterDetails() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final querySnapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('stories')
            .orderBy('timestamp', descending: true)
            .limit(1)
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          final doc = querySnapshot.docs.first;
          final characterData =
              doc.data()['characterDetails'] as Map<String, dynamic>? ?? {};

          final isOther = characterData['gender'] != null &&
              !genderOptions.contains(characterData['gender']);

          emit(CharacterInputState.loaded(
            savedName: characterData['name'] ?? "",
            age: characterData['age'] ?? ageOptions.first,
            selectedGender: isOther
                ? 'Other (please specify)'
                : characterData['gender'] ?? genderOptions.first,
            specifiedGender: isOther ? characterData['gender'] : null,
            skinTone: characterData['skinTone'] ?? "",
            selectedHairStyle:
                characterData['hairStyle'] ?? hairStyleOptions.first,
            selectedHairColor:
                characterData['hairColor'] ?? hairColorOptions.first,
            selectedEyeColor:
                characterData['eyeColor'] ?? eyeColorOptions.first,
            bodyType: characterData['bodyType'] ?? "",
            selectedSuperpowers:
                List<String>.from(characterData['superpowers'] ?? []),
          ));
        } else {
          emit(
            CharacterInputState.loaded(
                savedName: "",
                age: ageOptions.first,
                selectedGender: genderOptions.first,
                specifiedGender: '',
                skinTone: "",
                selectedHairStyle: hairStyleOptions.first,
                selectedHairColor: hairColorOptions.first,
                selectedEyeColor: eyeColorOptions.first,
                bodyType: "",
                selectedSuperpowers: []),
          );
        }
      }
    } catch (e) {
      emit(CharacterInputState.error(
          "Error loading character details: ${e.toString()}"));
    }
  }

  void updateCharacterDetails({
    String? savedName,
    String? age,
    String? selectedGender,
    String? skinTone,
    String? selectedHairStyle,
    String? selectedHairColor,
    String? selectedEyeColor,
    String? bodyType,
    List<String>? selectedSuperpowers,
  }) {
    final currentState = state;
    if (currentState is CharacterInputLoaded) {
      final isOther =
          selectedGender != null && !genderOptions.contains(selectedGender);

      emit(
        CharacterInputState.loaded(
          savedName: savedName ?? currentState.savedName,
          age: age ?? currentState.age,
          // selectedGender: selectedGender ?? currentState.selectedGender,
          selectedGender: isOther ? 'Other (please specify)' : selectedGender!,
          specifiedGender: isOther ? selectedGender : null,
          skinTone: skinTone ?? currentState.skinTone,
          selectedHairStyle:
              selectedHairStyle ?? currentState.selectedHairStyle,
          selectedHairColor:
              selectedHairColor ?? currentState.selectedHairColor,
          selectedEyeColor: selectedEyeColor ?? currentState.selectedEyeColor,
          bodyType: bodyType ?? currentState.bodyType,
          selectedSuperpowers:
              selectedSuperpowers ?? currentState.selectedSuperpowers,
        ),
      );
    }
  }

  Map<String, Object> saveCharacteristics({
    required String name,
    required String otherGender,
    required String skinTone,
    required String otherHairStyle,
    required String otherHairColor,
    required String eyeColor,
    required String bodyType,
    required String otherSuperpower,
    required BuildContext context,
    required String age,
    required String selectedGender,
    required String selectedEyeColor,
    required String selectedHairColor,
    required String selectedHairStyle,
    required List<String> selectedSuperpowers,
  }) {
    final characterDetails = {
      'name': name,
      'age': age,
      'gender': selectedGender == 'Other (please specify)'
          ? otherGender
          : selectedGender,
      'skinTone': skinTone,
      'hairStyle': selectedHairStyle == 'Other (please specify)'
          ? otherHairStyle
          : selectedHairStyle,
      'hairColor': selectedHairColor == 'Other (please specify)'
          ? otherHairColor
          : selectedHairColor,
      'eyeColor': selectedEyeColor == 'Other (please specify)'
          ? otherHairColor
          : selectedEyeColor,
      'bodyType': bodyType,
      'superpowers': selectedSuperpowers.map((superpower) {
        return superpower == 'Other (please specify)'
            ? otherSuperpower
            : superpower;
      }).toList(),
    };

    return characterDetails;
  }
}
