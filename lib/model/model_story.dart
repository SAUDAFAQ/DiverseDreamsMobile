class StoryModel {
  final List<String> resultText;
  final List<String>? imageList;
  final List<String>? audioList;
  final String storyId;

  StoryModel({
    required this.resultText,
    required this.imageList,
    required this.audioList,
    required this.storyId,
  });

  // Convert StoryModel to a Map to use in Firebase or other DB
  Map<String, dynamic> toMap() {
    return {
      'resultText': resultText,
      'imageList': imageList,
      'audioList': audioList,
      'storyId': storyId,
    };
  }

  // Create a StoryModel from a Map (e.g., after fetching from DB)
  factory StoryModel.fromMap(Map<String, dynamic> map) {
    return StoryModel(
      resultText: map['resultText'] ?? '',
      imageList: map['imageList'] ?? '',
      audioList: map['audioList'] ?? '',
      storyId: map['storyId'] ?? '',
    );
  }
}
