class CharacterModel {
  final String name;
  final String? age;
  final String? gender;
  final String? skinTone;
  final String? hairStyle;
  final String? hairColor;
  final String? eyeColor;
  final String? bodyType;

  CharacterModel({
    required this.name,
    this.age,
    this.gender,
    this.skinTone,
    this.hairStyle,
    this.hairColor,
    this.eyeColor,
    this.bodyType,
  });

  factory CharacterModel.fromMap(Map<String, dynamic> map) {
    return CharacterModel(
      name: map['name'] ?? '',
      age: map['age'],
      gender: map['gender'],
      skinTone: map['skinTone'],
      hairStyle: map['hairStyle'],
      hairColor: map['hairColor'],
      eyeColor: map['eyeColor'],
      bodyType: map['bodyType'],
    );
  }
}
