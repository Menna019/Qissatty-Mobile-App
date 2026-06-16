// ignore_for_file: file_names

class SceneModel {
  final String image;
  final String text;
  final String audio;

  SceneModel({
    required this.image,
    required this.text,
    required this.audio,
  });
}

class StoryModel {
  final String title;
  final String coverImage;
  final List<SceneModel> scenes;
  bool isFavorite;

  StoryModel({
    required this.title,
    required this.coverImage,
    required this.scenes,
    this.isFavorite = false,
  });
}