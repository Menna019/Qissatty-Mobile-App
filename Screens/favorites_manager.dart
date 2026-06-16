import 'package:qissatty/Models/story%20models.dart';


class FavoritesManager {
  static final List<StoryModel> favoriteStories = [];

  static void toggleFavorite(StoryModel story) {
    story.isFavorite = !story.isFavorite;

    if (story.isFavorite) {
      if (!favoriteStories.contains(story)) {
        favoriteStories.add(story);
      }
    } else {
      favoriteStories.remove(story);
    }
  }
  
}