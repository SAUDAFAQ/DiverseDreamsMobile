import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';

import '../../routes/routes.dart';
import 'cubit/character_input_cubit.dart';
import 'cubit/character_input_state.dart';

class CharacterInputScreen extends StatefulWidget {
  const CharacterInputScreen({super.key});

  @override
  _CharacterInputScreenState createState() => _CharacterInputScreenState();
}

class _CharacterInputScreenState extends State<CharacterInputScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Enter Character Information')),
        body: BlocConsumer<CharacterInputCubit, CharacterInputState>(
          listener: (context, state) {
            state.maybeWhen(
              error: (msg) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(msg)));
              },
              orElse: () {},
            );
          },
          builder: (context, state) => state.maybeWhen(
            loading: () => const CharacterInputLoading(),
            loaded: (
              String savedName,
              String age,
              String selectedGender,
              String? specifiedGender,
              String skinTone,
              String selectedHairStyle,
              String selectedHairColor,
              String selectedEyeColor,
              String bodyType,
              List<String> selectedSuperpowers,
            ) =>
                CharacterInputLoaded(
              savedName: savedName,
              age: age,
              selectedGender: selectedGender,
              specifiedGender: specifiedGender,
              skinTone: skinTone,
              selectedHairStyle: selectedHairStyle,
              selectedHairColor: selectedHairColor,
              selectedEyeColor: selectedEyeColor,
              bodyType: bodyType,
              selectedSuperpowers: selectedSuperpowers,
            ),
            orElse: () {
              return Container();
            },
          ),
        ));
  }
}

class CharacterInputLoading extends StatelessWidget {
  const CharacterInputLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator.adaptive(),
    );
  }
}

class CharacterInputLoaded extends StatefulWidget {
  final String savedName;
  final String age;
  final String selectedGender;
  final String? specifiedGender;
  final String skinTone;
  final String selectedHairStyle;
  final String selectedHairColor;
  final String selectedEyeColor;
  final String bodyType;
  final List<String> selectedSuperpowers;
  const CharacterInputLoaded(
      {super.key,
      required this.savedName,
      required this.age,
      required this.selectedGender,
      this.specifiedGender,
      required this.skinTone,
      required this.selectedHairStyle,
      required this.selectedHairColor,
      required this.selectedEyeColor,
      required this.bodyType,
      required this.selectedSuperpowers});

  @override
  State<CharacterInputLoaded> createState() => _CharacterInputLoadedState();
}

class _CharacterInputLoadedState extends State<CharacterInputLoaded> {
  List<String> selectedSuperpowers = [];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _otherGenderController = TextEditingController();
  final TextEditingController _skinToneController = TextEditingController();
  final TextEditingController _otherHairStyleController =
      TextEditingController();
  final TextEditingController _otherHairColorController =
      TextEditingController();
  final TextEditingController _bodyTypeController = TextEditingController();
  final TextEditingController _otherEyeColorController =
      TextEditingController();

  final TextEditingController _otherSuperpowerController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    // context.read<CharacterInputCubit>().loadCharacterDetails();
    _nameController.text = widget.savedName;
    _skinToneController.text = widget.skinTone;
    _otherGenderController.text = widget.specifiedGender ?? '';
    _bodyTypeController.text = widget.bodyType;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharacterInputCubit, CharacterInputState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.05),
          child: Column(
            children: [
              TextField(
                controller: _nameController,
                decoration:
                    const InputDecoration(labelText: 'Name of the Character:'),
              ),
              DropdownButtonFormField<String>(
                value: widget.age,
                decoration: const InputDecoration(labelText: 'Age:'),
                items:
                    context.read<CharacterInputCubit>().ageOptions.map((age) {
                  return DropdownMenuItem(value: age, child: Text(age));
                }).toList(),
                onChanged: (age) => _updateCharacterDetails(age: age),
              ),
              DropdownButtonFormField<String>(
                value: widget.selectedGender,
                decoration: const InputDecoration(labelText: 'Gender:'),
                items: context
                    .read<CharacterInputCubit>()
                    .genderOptions
                    .map((gender) {
                  return DropdownMenuItem(value: gender, child: Text(gender));
                }).toList(),
                onChanged: (gender) =>
                    _updateCharacterDetails(selectedGender: gender),
              ),
              if (widget.selectedGender == 'Other (please specify)')
                TextField(
                  controller: _otherGenderController,
                  decoration:
                      const InputDecoration(labelText: 'Specify Gender:'),
                ),
              TextField(
                controller: _skinToneController,
                decoration: const InputDecoration(labelText: 'Skin Tone:'),
              ),
              DropdownButtonFormField<String>(
                value: widget.selectedHairStyle,
                decoration: const InputDecoration(labelText: 'Hair Style:'),
                items: context
                    .read<CharacterInputCubit>()
                    .hairStyleOptions
                    .map((style) {
                  return DropdownMenuItem(value: style, child: Text(style));
                }).toList(),
                onChanged: (style) =>
                    _updateCharacterDetails(selectedHairStyle: style),
              ),
              if (widget.selectedHairStyle == 'Other (please specify)')
                TextField(
                  controller: _otherHairStyleController,
                  decoration:
                      const InputDecoration(labelText: 'Specify Hair Style:'),
                ),
              DropdownButtonFormField<String>(
                value: widget.selectedHairColor,
                decoration: const InputDecoration(labelText: 'Hair Color:'),
                items: context
                    .read<CharacterInputCubit>()
                    .hairColorOptions
                    .map((color) {
                  return DropdownMenuItem(value: color, child: Text(color));
                }).toList(),
                onChanged: (color) =>
                    _updateCharacterDetails(selectedHairColor: color),
              ),
              if (widget.selectedHairColor == 'Other (please specify)')
                TextField(
                  controller: _otherHairColorController,
                  decoration:
                      const InputDecoration(labelText: 'Specify Hair Color:'),
                ),
              DropdownButtonFormField<String>(
                value: widget.selectedEyeColor,
                decoration: const InputDecoration(labelText: 'Eye Color:'),
                items: context
                    .read<CharacterInputCubit>()
                    .eyeColorOptions
                    .map((color) {
                  return DropdownMenuItem(value: color, child: Text(color));
                }).toList(),
                onChanged: (color) =>
                    _updateCharacterDetails(selectedEyeColor: color),
              ),
              if (widget.selectedEyeColor == 'Other (please specify)')
                TextField(
                  controller: _otherEyeColorController,
                  decoration:
                      const InputDecoration(labelText: 'Specify Eye Color:'),
                ),
              TextField(
                controller: _bodyTypeController,
                decoration: const InputDecoration(labelText: 'Body Type:'),
              ),
              MultiSelectDialogField<String>(
                items: context.read<CharacterInputCubit>().superpowerOptions,
                title: const Text('Select Superpower(s)'),
                buttonText: const Text('Select Superpower(s)'),
                onConfirm: (values) {
                  setState(() {
                    selectedSuperpowers = values;
                  });
                },
              ),
              if (selectedSuperpowers.contains('Other (please specify)'))
                TextField(
                  controller: _otherSuperpowerController,
                  decoration: const InputDecoration(
                    labelText: 'Please specify superpower:',
                  ),
                ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _saveCharacteristics(widget),
                child: const Text('Save Characteristics'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _updateCharacterDetails({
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
    context.read<CharacterInputCubit>().updateCharacterDetails(
          savedName: savedName,
          age: age,
          selectedGender: selectedGender,
          skinTone: skinTone,
          selectedHairStyle: selectedHairStyle,
          selectedHairColor: selectedHairColor,
          selectedEyeColor: selectedEyeColor,
          bodyType: bodyType,
          selectedSuperpowers: selectedSuperpowers,
        );
  }

  void _saveCharacteristics(CharacterInputLoaded state) {
    final characterDetails =
        context.read<CharacterInputCubit>().saveCharacteristics(
              age: state.age,
              selectedGender: state.selectedGender,
              selectedEyeColor: state.selectedEyeColor,
              selectedHairColor: state.selectedHairColor,
              selectedHairStyle: state.selectedHairStyle,
              selectedSuperpowers: state.selectedSuperpowers,
              name: _nameController.text,
              otherGender: _otherGenderController.text,
              skinTone: _skinToneController.text,
              otherHairStyle: _otherHairStyleController.text,
              otherHairColor: _otherHairColorController.text,
              eyeColor: _otherHairColorController.text,
              bodyType: _bodyTypeController.text,
              otherSuperpower: _otherSuperpowerController.text,
              context: context,
            );

    Navigator.pushNamed(
      context,
      AppRoutes.storyInputDetail,
      arguments: {
        'characterDetails': characterDetails,
      },
    );
  }
}
